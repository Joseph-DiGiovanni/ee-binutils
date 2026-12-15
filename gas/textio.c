/* textio.c - Text files of a Win32 host.
   Copyright (C) 1999 Free Software Foundation, Inc.

   This file is part of GAS, the GNU Assembler.

   GAS is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2, or (at your option)
   any later version.

   GAS is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with GAS; see the file COPYING.  If not, write to the Free
   Software Foundation, 59 Temple Place - Suite 330, Boston, MA
   02111-1307, USA. */

/* For fopencookie, before any header.  */
#define _GNU_SOURCE
#include <errno.h>
#include <sys/types.h>
#include <sys/stat.h>
#include "as.h"

#ifdef EE_WIN32_TEXT_IO
/* On a Win32 host the standard input, output and error, and the files
   the assembler reads and writes as text, are in text mode: reading, CR
   LF becomes LF and a ^Z ends the file; writing, every LF becomes CR LF.
   The streams below do the same on a POSIX host, so that the assembler
   built for it writes the same files; the standard streams are replaced
   before main runs.  */

#define TEXT_BUFSIZE 4096

struct text_file
{
  FILE *f;			/* The file underneath.  */
  char buf[TEXT_BUFSIZE];	/* What was read last, as text.  */
  int len;			/* The number of characters in BUF.  */
  int next;			/* The next one to return.  */
  int lf;			/* BUF starts with the LF of a CR LF.  */
  int eof;			/* A ^Z was read.  */
};

/* Fill the buffer of T with the text of the next TEXT_BUFSIZE bytes.  */

static void
text_fill (t)
     struct text_file *t;
{
  char raw[TEXT_BUFSIZE];
  int size = t->eof ? 0 : fread (raw, 1, sizeof raw, t->f);
  int i, c;

  t->len = t->next = 0;
  t->lf = size > 0 && raw[0] == '\n';
  for (i = 0; i < size; i++)
    {
      if (raw[i] == 0x1a)
	{
	  t->eof = 1;
	  break;
	}
      if (raw[i] == '\r')
	{
	  if (i + 1 < size)
	    {
	      if (raw[i + 1] == '\n')
		continue;
	    }
	  else if ((c = getc (t->f)) != EOF)
	    {
	      ungetc (c, t->f);
	      if (c == '\n' && t->len > 0)
		continue;
	    }
	}
      t->buf[t->len++] = raw[i];
    }
}

static ssize_t
text_read (cookie, buf, size)
     void *cookie;
     char *buf;
     size_t size;
{
  struct text_file *t = (struct text_file *) cookie;
  size_t n = 0;

  while (n < size)
    {
      if (t->next == t->len)
	{
	  text_fill (t);
	  if (t->len == 0)
	    break;
	}
      buf[n++] = t->buf[t->next++];
    }
  return n;
}

static ssize_t
text_write (cookie, buf, size)
     void *cookie;
     const char *buf;
     size_t size;
{
  struct text_file *t = (struct text_file *) cookie;
  size_t i;

  for (i = 0; i < size; i++)
    {
      if (buf[i] == '\n' && putc ('\r', t->f) == EOF)
	return -1;
      if (putc (buf[i], t->f) == EOF)
	return -1;
    }
  return size;
}

/* Only what the listing needs: ftell, and fseek to a position it got
   from ftell, before anything is read.  The position is worked out from
   that of the file underneath and the text in the buffer, taking every
   LF for a CR LF; in a file with other line ends it is not exact.  */

static int
text_seek (cookie, off, whence)
     void *cookie;
     off64_t *off;
     int whence;
{
  struct text_file *t = (struct text_file *) cookie;
  long pos, end, size;
  int i;

  if (whence == SEEK_SET)
    {
      t->len = t->next = t->eof = 0;
      return fseek (t->f, (long) *off, SEEK_SET);
    }
  if (whence != SEEK_CUR || *off != 0)
    return -1;

  pos = ftell (t->f);
  if (t->next < t->len)
    {
      fseek (t->f, 0, SEEK_END);
      end = ftell (t->f);
      fseek (t->f, pos, SEEK_SET);
      if (pos == end)
	{
	  size = t->len + t->eof;
	  for (i = 0; i < t->len; i++)
	    size += t->buf[i] == '\n';
	}
      else
	size = TEXT_BUFSIZE + t->lf;
      pos += t->next - size;
      for (i = 0; i < t->next; i++)
	pos += t->buf[i] == '\n';
    }
  *off = pos;
  return 0;
}

static int
text_close (cookie)
     void *cookie;
{
  struct text_file *t = (struct text_file *) cookie;
  int ret = fclose (t->f);

  free (t);
  return ret;
}

static FILE *
text_stream (f, mode)
     FILE *f;
     const char *mode;
{
  struct text_file *t;
  cookie_io_functions_t io;

  t = (struct text_file *) xmalloc (sizeof *t);
  t->f = f;
  t->len = t->next = t->lf = t->eof = 0;
  io.read = text_read;
  io.write = text_write;
  io.seek = text_seek;
  io.close = text_close;
  return fopencookie (t, mode, io);
}

/* Open NAME as a text file, for reading if MODE is "r", else for
   writing.  A directory can't be opened.  */

FILE *
text_fopen (name, mode)
     const char *name;
     const char *mode;
{
  FILE *f = fopen (name, *mode == 'r' ? "r" : "w");
  struct stat st;

  if (f == NULL)
    return NULL;
  if (fstat (fileno (f), &st) == 0 && S_ISDIR (st.st_mode))
    {
      fclose (f);
      errno = EACCES;
      return NULL;
    }
  f = text_stream (f, *mode == 'r' ? "r" : "w");
  /* The text is in the buffer of the text_file; ftell must not find
     more of it in that of the stream.  */
  if (f != NULL && *mode == 'r')
    setvbuf (f, NULL, _IONBF, 0);
  return f;
}

static void text_io_init PARAMS ((void)) __attribute__ ((constructor));

static void
text_io_init ()
{
  FILE *f;

  if ((f = text_stream (stdin, "r")) != NULL)
    stdin = f;
  if ((f = text_stream (stdout, "w")) != NULL)
    stdout = f;
  if ((f = text_stream (stderr, "w")) != NULL)
    {
      setvbuf (f, NULL, _IONBF, 0);
      stderr = f;
    }
}

#endif /* EE_WIN32_TEXT_IO */
