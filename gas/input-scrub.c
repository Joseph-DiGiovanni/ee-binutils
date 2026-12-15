/* input_scrub.c - Break up input buffers into whole numbers of lines.
   Copyright (C) 1987, 90, 91, 92, 93, 94, 95, 96, 1997
   Free Software Foundation, Inc.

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

#include <errno.h>		/* Need this to make errno declaration right */
#include "as.h"
#include "input-file.h"
#include "sb.h"
#include "listing.h"

/*
 * O/S independent module to supply buffers of sanitised source code
 * to rest of assembler.  We get sanitised input data of arbitrary length.
 * We break these buffers on line boundaries, recombine pieces that
 * were broken across buffers, and return a buffer of full lines to
 * the caller.
 * The last partial line begins the next buffer we build and return to caller.
 * The buffer returned to caller is preceeded by BEFORE_STRING and followed
 * by AFTER_STRING, as sentinels. The last character before AFTER_STRING
 * is a newline.
 * Also looks after line numbers, for e.g. error messages.
 */

/*
 * We don't care how filthy our buffers are, but our callers assume
 * that the following sanitation has already been done.
 *
 * No comments, reduce a comment to a space.
 * Reduce a tab to a space unless it is 1st char of line.
 * All multiple tabs and spaces collapsed into 1 char. Tab only
 *   legal if 1st char of line.
 * # line file statements converted to .line x;.file y; statements.
 * Escaped newlines at end of line: remove them but add as many newlines
 *   to end of statement as you removed in the middle, to synch line numbers.
 */

#define BEFORE_STRING ("\n")
#define AFTER_STRING ("\0")	/* memcpy of 0 chars might choke. */
#define BEFORE_SIZE (1)
#define AFTER_SIZE  (1)

static char *buffer_start;	/*->1st char of full buffer area. */
static char *partial_where;	/*->after last full line in buffer. */
static int partial_size;	/* >=0. Number of chars in partial line in buffer. */
static char save_source[AFTER_SIZE];
/* Because we need AFTER_STRING just after last */
/* full line, it clobbers 1st part of partial */
/* line. So we preserve 1st part of partial */
/* line here. */
static unsigned int buffer_length;	/* What is the largest size buffer that */
/* input_file_give_next_buffer() could */
/* return to us? */

/* The index into an sb structure we are reading from.  -1 if none.  */
static int sb_index = -1;

/* If we are reading from an sb structure, this is it.  */
static sb from_sb;

/* The number of nested sb structures we have included.  */
int macro_nest;

/* For ps2eeas, where each line of the sb being read comes from (none
   if not known), and which one is being read; for the expansion of a
   macro, the macro (see read.c) and where it was called.  */
static struct sn_src *sb_lines;
static int sb_nlines;
static int sb_line;
static PTR sb_macro;
static char *sb_call_file;
static unsigned int sb_call_line;

/* For ps2eeas: a number for each source of lines being read (a file
   or an sb), for the repeats (see read.c); whether the sb holds the
   lines a repeat goes over again (each line knows the macros it was
   read in), or a statement whose "\NAME" have been replaced.  */
static int level_id;
static int last_level_id;
static int sb_replay;
static int sb_substituted;

/* We can have more than one source file open at once, though the info for all
   but the latest one are saved off in a struct input_save.  These files remain
   open, so we are limited by the number of open files allowed by the
   underlying OS. We may also sequentially read more than one source file in an
   assembly. */

/* We must track the physical file and line number for error messages. We also
   track a "logical" file and line number corresponding to (C?)  compiler
   source line numbers.  Whenever we open a file we must fill in
   physical_input_file. So if it is NULL we have not opened any files yet. */

static char *physical_input_file;
static char *logical_input_file;

typedef unsigned int line_numberT;	/* 1-origin line number in a source file. */
/* A line ends in '\n' or eof. */

static line_numberT physical_input_line;
static int logical_input_line;

/* Struct used to save the state of the input handler during include files */
struct input_save
  {
    char *buffer_start;
    char *partial_where;
    int partial_size;
    char save_source[AFTER_SIZE];
    unsigned int buffer_length;
    char *physical_input_file;
    char *logical_input_file;
    line_numberT physical_input_line;
    int logical_input_line;
    int sb_index;
    sb from_sb;
    struct sn_src *sb_lines;
    int sb_nlines;
    int sb_line;
    PTR sb_macro;
    char *sb_call_file;
    unsigned int sb_call_line;
    int level_id;
    int sb_replay;
    int sb_substituted;
    struct input_save *next_saved_file;	/* Chain of input_saves */
    char *input_file_save;	/* Saved state of input routines */
    char *saved_position;	/* Caller's saved position in buf */
  };

static struct input_save *input_scrub_push PARAMS ((char *saved_position));
static char *input_scrub_pop PARAMS ((struct input_save *arg));
static void as_1_char PARAMS ((unsigned int c, FILE * stream));

/* Saved information about the file that .include'd this one.  When we hit EOF,
   we automatically pop to that file. */

static struct input_save *next_saved_file;

/* Push the state of input reading and scrubbing so that we can #include.
   The return value is a 'void *' (fudged for old compilers) to a save
   area, which can be restored by passing it to input_scrub_pop(). */
static struct input_save *
input_scrub_push (saved_position)
     char *saved_position;
{
  register struct input_save *saved;

  saved = (struct input_save *) xmalloc (sizeof *saved);

  saved->saved_position = saved_position;
  saved->buffer_start = buffer_start;
  saved->partial_where = partial_where;
  saved->partial_size = partial_size;
  saved->buffer_length = buffer_length;
  saved->physical_input_file = physical_input_file;
  saved->logical_input_file = logical_input_file;
  saved->physical_input_line = physical_input_line;
  saved->logical_input_line = logical_input_line;
  saved->sb_index = sb_index;
  saved->from_sb = from_sb;
  saved->sb_lines = sb_lines;
  saved->sb_nlines = sb_nlines;
  saved->sb_line = sb_line;
  saved->sb_macro = sb_macro;
  saved->sb_call_file = sb_call_file;
  saved->sb_call_line = sb_call_line;
  saved->level_id = level_id;
  saved->sb_replay = sb_replay;
  saved->sb_substituted = sb_substituted;
  memcpy (saved->save_source, save_source, sizeof (save_source));
  saved->next_saved_file = next_saved_file;
  saved->input_file_save = input_file_push ();

  input_file_begin ();		/* Reinitialize! */
  logical_input_line = -1;
  logical_input_file = (char *) NULL;
  buffer_length = input_file_buffer_size ();
  sb_index = -1;
  sb_lines = NULL;
  sb_nlines = 0;
  sb_line = -1;
  sb_macro = NULL;
  level_id = ++last_level_id;
  sb_replay = 0;
  sb_substituted = 0;

  buffer_start = xmalloc ((BEFORE_SIZE + buffer_length + buffer_length + AFTER_SIZE));
  memcpy (buffer_start, BEFORE_STRING, (int) BEFORE_SIZE);

  return saved;
}				/* input_scrub_push() */

static char *
input_scrub_pop (saved)
     struct input_save *saved;
{
  char *saved_position;

  input_scrub_end ();		/* Finish off old buffer */

  input_file_pop (saved->input_file_save);
  saved_position = saved->saved_position;
  buffer_start = saved->buffer_start;
  buffer_length = saved->buffer_length;
  physical_input_file = saved->physical_input_file;
  logical_input_file = saved->logical_input_file;
  physical_input_line = saved->physical_input_line;
  logical_input_line = saved->logical_input_line;
  sb_index = saved->sb_index;
  from_sb = saved->from_sb;
  if (sb_lines != NULL)
    {
      int i;

      for (i = 0; i < sb_nlines; i++)
	if (sb_lines[i].text != NULL)
	  free (sb_lines[i].text);
      free (sb_lines);
    }
  sb_lines = saved->sb_lines;
  sb_nlines = saved->sb_nlines;
  sb_line = saved->sb_line;
  sb_macro = saved->sb_macro;
  sb_call_file = saved->sb_call_file;
  sb_call_line = saved->sb_call_line;
  level_id = saved->level_id;
  sb_replay = saved->sb_replay;
  sb_substituted = saved->sb_substituted;
  partial_where = saved->partial_where;
  partial_size = saved->partial_size;
  next_saved_file = saved->next_saved_file;
  memcpy (save_source, saved->save_source, sizeof (save_source));

  free (saved);
  return saved_position;
}


void
input_scrub_begin ()
{
  know (strlen (BEFORE_STRING) == BEFORE_SIZE);
  know (strlen (AFTER_STRING) == AFTER_SIZE || (AFTER_STRING[0] == '\0' && AFTER_SIZE == 1));

  input_file_begin ();

  buffer_length = input_file_buffer_size ();

  buffer_start = xmalloc ((BEFORE_SIZE + buffer_length + buffer_length + AFTER_SIZE));
  memcpy (buffer_start, BEFORE_STRING, (int) BEFORE_SIZE);

  /* Line number things. */
  logical_input_line = -1;
  logical_input_file = (char *) NULL;
  physical_input_file = NULL;	/* No file read yet. */
  next_saved_file = NULL;	/* At EOF, don't pop to any other file */
  do_scrub_begin (flag_m68k_mri);
}

void
input_scrub_end ()
{
  if (buffer_start)
    {
      free (buffer_start);
      buffer_start = 0;
      input_file_end ();
    }
}

/* Start reading input from a new file. */

char *				/* Return start of caller's part of buffer. */
input_scrub_new_file (filename)
     char *filename;
{
  input_file_open (filename, !flag_no_comments);
  physical_input_file = filename[0] ? filename : _("{standard input}");
  physical_input_line = 0;

  partial_size = 0;
  return (buffer_start + BEFORE_SIZE);
}


/* Include a file from the current file.  Save our state, cause it to
   be restored on EOF, and begin handling a new file.  Same result as
   input_scrub_new_file. */

char *
input_scrub_include_file (filename, position)
     char *filename;
     char *position;
{
  next_saved_file = input_scrub_push (position);
  return input_scrub_new_file (filename);
}

/* Start getting input from an sb structure.  This is used when
   expanding a macro.  */

void
input_scrub_include_sb (from, position)
     sb *from;
     char *position;
{
  sn_include_sb (from, position, (struct sn_src *) NULL, 0, (PTR) NULL);
}

/* For ps2eeas: start getting input from the sb FROM, whose NLINES
   lines come from where LINES (malloced, taken over) says; if MACRO is
   not null, it is the expansion of that macro (see read.c), called
   from the current line.  */

void
sn_include_sb (from, position, lines, nlines, macro)
     sb *from;
     char *position;
     struct sn_src *lines;
     int nlines;
     PTR macro;
{
  char *call_file;
  unsigned int call_line;

  if (macro_nest > max_macro_nest)
    as_fatal (_("macros nested too deeply"));
  ++macro_nest;

  as_where (&call_file, &call_line);
  next_saved_file = input_scrub_push (position);
  sb_lines = lines;
  sb_nlines = nlines;
  sb_line = -1;
  sb_macro = macro;
  sb_call_file = call_file;
  sb_call_line = call_line;

  sb_new (&from_sb);
  if (lines != NULL || (from->len >= 1 && from->ptr[0] != '\n'))
    {
      /* Add the sentinel required by read.c.  */
      sb_add_char (&from_sb, '\n');
    }
  sb_add_sb (&from_sb, from);
  sb_index = 1;

  /* These variables are reset by input_scrub_push.  Restore them
     since we are, after all, still at the same point in the file.  */
  logical_input_line = next_saved_file->logical_input_line;
  logical_input_file = next_saved_file->logical_input_file;
}

/* For ps2eeas: start getting input from the sb FROM, the lines a repeat
   goes over again, whose NLINES lines come from where LINES says (the
   first is where the repeat starts: it is the current line until the
   first of FROM is read).  */

void
sn_include_replay (from, position, lines, nlines)
     sb *from;
     char *position;
     struct sn_src *lines;
     int nlines;
{
  sn_include_sb (from, position, lines, nlines, (PTR) NULL);
  sb_replay = 1;
  sb_line = 0;
}

/* For ps2eeas: start getting input from the sb FROM, the current
   statement with its "\NAME" replaced, at the current line; TEXT
   (malloced, taken over) is the statement as written with them
   replaced, or NULL.  */

void
sn_include_substituted (from, position, text)
     sb *from;
     char *position;
     char *text;
{
  struct sn_src *line = (struct sn_src *) xmalloc (sizeof *line);

  as_where (&line->file, &line->line);
  line->ctx = NULL;
  line->text = text;
  sn_include_sb (from, position, line, 1, (PTR) NULL);
  sb_substituted = 1;
}

/* For ps2eeas: the line of the sb being read as written, with its
   "\NAME" replaced, and its length in *LEN, if known; NULL if not,
   or if the input is not such a line.  */

const char *
sn_sb_written (len)
     int *len;
{
  const char *text;

  if (sb_index < 0 || sb_lines == NULL || sb_line < 0
      || sb_line >= sb_nlines || (text = sb_lines[sb_line].text) == NULL)
    return NULL;
  *len = strlen (text);
  return text;
}

void
input_scrub_close ()
{
  input_file_close ();
}

char *
input_scrub_next_buffer (bufp)
     char **bufp;
{
  register char *limit;		/*->just after last char of buffer. */

  if (sb_index >= 0)
    {
      if (sb_index >= from_sb.len)
	{
	  PTR macro = sb_macro;

	  sb_kill (&from_sb);
	  /* ps2eeas leaves a conditional open at the end of a macro.  */
	  --macro_nest;
	  partial_where = NULL;
	  if (next_saved_file != NULL)
	    *bufp = input_scrub_pop (next_saved_file);
	  if (macro != NULL)
	    sn_macro_ended (macro);
	  return partial_where;
	}

      partial_where = from_sb.ptr + from_sb.len;
      partial_size = 0;
      *bufp = from_sb.ptr + sb_index;
      sb_index = from_sb.len;
      return partial_where;
    }

  *bufp = buffer_start + BEFORE_SIZE;

  if (partial_size)
    {
      memcpy (buffer_start + BEFORE_SIZE, partial_where,
	      (unsigned int) partial_size);
      memcpy (buffer_start + BEFORE_SIZE, save_source, AFTER_SIZE);
    }
  limit = input_file_give_next_buffer (buffer_start
				       + BEFORE_SIZE
				       + partial_size);
  if (limit)
    {
      register char *p;		/* Find last newline. */

      for (p = limit - 1; *p != '\n'; --p)
	;
      ++p;

      while (p <= buffer_start + BEFORE_SIZE)
	{
	  int limoff;

	  limoff = limit - buffer_start;
	  buffer_length += input_file_buffer_size ();
	  buffer_start = xrealloc (buffer_start,
				   (BEFORE_SIZE
				    + 2 * buffer_length
				    + AFTER_SIZE));
	  *bufp = buffer_start + BEFORE_SIZE;
	  limit = input_file_give_next_buffer (buffer_start + limoff);

	  if (limit == NULL)
	    {
	      as_warn (_("partial line at end of file ignored"));
	      partial_where = NULL;
	      if (next_saved_file)
		*bufp = input_scrub_pop (next_saved_file);
	      return NULL;
	    }

	  for (p = limit - 1; *p != '\n'; --p)
	    ;
	  ++p;
	}

      partial_where = p;
      partial_size = limit - p;
      memcpy (save_source, partial_where, (int) AFTER_SIZE);
      memcpy (partial_where, AFTER_STRING, (int) AFTER_SIZE);
    }
  else
    {
      partial_where = 0;
      if (partial_size > 0)
	{
	  as_warn (_("Partial line at end of file ignored"));
	}

      /* Tell the listing we've finished the file.  */
      LISTING_EOF ();

      /* If we should pop to another file at EOF, do it. */
      if (next_saved_file)
	{
	  *bufp = input_scrub_pop (next_saved_file);	/* Pop state */
	  /* partial_where is now correct to return, since we popped it. */
	}
    }
  return (partial_where);
}				/* input_scrub_next_buffer() */

/*
 * The remaining part of this file deals with line numbers, error
 * messages and so on.
 */


int
seen_at_least_1_file ()		/* TRUE if we opened any file. */
{
  return (physical_input_file != NULL);
}

void
bump_line_counters ()
{
  if (sb_index < 0)
    {
      ++physical_input_line;
      if (logical_input_line >= 0)
	++logical_input_line;
    }
  else if (sb_line + 1 < sb_nlines)
    ++sb_line;
}

/* For ps2eeas: the number of the source of lines being read, and of
   the sources it was read from, into *IDS (malloced); how many.  */

int
sn_level_ids (ids)
     int **ids;
{
  struct input_save *s;
  int n = 1;

  for (s = next_saved_file; s != NULL; s = s->next_saved_file)
    n++;
  *ids = (int *) xmalloc (n * sizeof (int));
  (*ids)[0] = level_id;
  n = 1;
  for (s = next_saved_file; s != NULL; s = s->next_saved_file)
    (*ids)[n++] = s->level_id;
  return n;
}

int
sn_level_id ()
{
  return level_id;
}

/* Whether the current statement comes from sn_include_substituted.  */

int
sn_reading_substituted ()
{
  return sb_index >= 0 && sb_substituted;
}

/* Stop reading the current source of lines (the file or the sb) now:
   the input goes back to the one it was read from, at *BUFP; returns
   the end of the buffer there.  */

char *
sn_pop_level (bufp)
     char **bufp;
{
  if (sb_index >= 0)
    {
      sb_kill (&from_sb);
      --macro_nest;
    }
  else
    input_file_close ();
  partial_where = NULL;
  *bufp = input_scrub_pop (next_saved_file);
  return partial_where;
}

/* In the lines of a repeat being gone over again (sn_include_replay),
   how many of those after the current one were read in the same
   expansion of a macro (see s_mexit); -1 if the current line was not
   read in a macro.  */

int
sn_replay_macro_lines ()
{
  int i;
  struct sn_ctx *ctx;

  if (sb_index < 0 || ! sb_replay || sb_line < 1)
    return -1;
  ctx = sb_lines[sb_line].ctx;
  if (ctx == NULL || ctx->macro == NULL)
    return -1;
  for (i = sb_line + 1; i < sb_nlines && sb_lines[i].ctx == ctx; i++)
    ;
  return i - 1 - sb_line;
}

/* N lines of a repeat being gone over again are skipped.  */

void
sn_replay_skip (n)
     int n;
{
  sb_line += n;
}

/* For ps2eeas: stop reading the current sb (see s_mexit); 0 if not
   reading one.  */

int
sn_end_sb ()
{
  if (sb_index < 0)
    return 0;
  sb_index = from_sb.len;
  return 1;
}

/* Whether the current sb holds the lines of a repeat or a macro.  */

int
sn_reading_body ()
{
  return sb_index >= 0 && sb_lines != NULL;
}

/* The macro whose expansion is the current sb, or null.  */

PTR
sn_sb_macro ()
{
  return sb_index >= 0 ? sb_macro : NULL;
}

/* The innermost macro being expanded, or null.  */

PTR
sn_expanding_macro ()
{
  struct input_save *s;

  if (sb_index >= 0 && sb_replay)
    return sb_lines[sb_line].ctx != NULL ? sb_lines[sb_line].ctx->macro : NULL;
  if (sb_index >= 0 && sb_macro != NULL)
    return sb_macro;
  for (s = next_saved_file; s != NULL; s = s->next_saved_file)
    {
      if (s->sb_index >= 0 && s->sb_replay)
	{
	  struct sn_ctx *ctx = s->sb_lines[s->sb_line].ctx;

	  return ctx != NULL ? ctx->macro : NULL;
	}
      if (s->sb_index >= 0 && s->sb_macro != NULL)
	return s->sb_macro;
    }
  return NULL;
}

/* Call FN with where each of the macros of CTX was called.  */

static void
ctx_calls (ctx, fn)
     struct sn_ctx *ctx;
     void (*fn) PARAMS ((char *, unsigned int));
{
  int i;

  if (ctx != NULL)
    for (i = 0; i < ctx->ncalls; i++)
      (*fn) (ctx->call_files[i], ctx->call_lines[i]);
}

/* Call FN with where each macro being expanded was called, innermost
   first.  */

void
sn_macro_calls (fn)
     void (*fn) PARAMS ((char *, unsigned int));
{
  struct input_save *s;

  if (sb_index >= 0 && sb_replay)
    {
      ctx_calls (sb_lines[sb_line].ctx, fn);
      return;
    }
  if (sb_index >= 0 && sb_macro != NULL)
    (*fn) (sb_call_file, sb_call_line);
  for (s = next_saved_file; s != NULL; s = s->next_saved_file)
    {
      if (s->sb_index >= 0 && s->sb_replay)
	{
	  ctx_calls (s->sb_lines[s->sb_line].ctx, fn);
	  return;
	}
      if (s->sb_index >= 0 && s->sb_macro != NULL)
	(*fn) (s->sb_call_file, s->sb_call_line);
    }
}

/*
 *			new_logical_line()
 *
 * Tells us what the new logical line number and file are.
 * If the line_number is -1, we don't change the current logical line
 * number.  If it is -2, we decrement the logical line number (this is
 * to support the .appfile pseudo-op inserted into the stream by
 * do_scrub_chars).
 * If the fname is NULL, we don't change the current logical file name.
 * Returns nonzero if the filename actually changes.
 */
int
new_logical_line (fname, line_number)
     char *fname;		/* DON'T destroy it! We point to it! */
     int line_number;
{
  if (line_number >= 0)
    logical_input_line = line_number;
  else if (line_number == -2 && logical_input_line > 0)
    --logical_input_line;

  if (fname
      && (logical_input_file == NULL
	  || strcmp (logical_input_file, fname)))
    {
      logical_input_file = fname;
      return 1;
    }
  else
    return 0;
}				/* new_logical_line() */

/*
 *			a s _ w h e r e ()
 *
 * Return the current file name and line number.
 * namep should be char * const *, but there are compilers which screw
 * up declarations like that, and it's easier to avoid it.
 */
void 
as_where (namep, linep)
     char **namep;
     unsigned int *linep;
{
  if (sb_index >= 0 && sb_lines != NULL && sb_line >= 0)
    {
      *namep = sb_lines[sb_line].file;
      if (linep != NULL)
	*linep = sb_lines[sb_line].line;
      return;
    }
  if (logical_input_file != NULL
      && (linep == NULL || logical_input_line >= 0))
    {
      *namep = logical_input_file;
      if (linep != NULL)
	*linep = logical_input_line;
    }
  else if (physical_input_file != NULL)
    {
      *namep = physical_input_file;
      if (linep != NULL)
	*linep = physical_input_line;
    }
  else
    {
      *namep = 0;
      if (linep != NULL)
	*linep = 0;
    }
}				/* as_where() */




/*
 *			a s _ h o w m u c h ()
 *
 * Output to given stream how much of line we have scanned so far.
 * Assumes we have scanned up to and including input_line_pointer.
 * No free '\n' at end of line.
 */
void
as_howmuch (stream)
     FILE *stream;		/* Opened for write please. */
{
  register char *p;		/* Scan input line. */
  /* register char c; JF unused */

  for (p = input_line_pointer - 1; *p != '\n'; --p)
    {
    }
  ++p;				/* p->1st char of line. */
  for (; p <= input_line_pointer; p++)
    {
      /* Assume ASCII. EBCDIC & other micro-computer char sets ignored. */
      as_1_char ((unsigned char) *p, stream);
    }
}

static void 
as_1_char (c, stream)
     unsigned int c;
     FILE *stream;
{
  if (c > 127)
    {
      (void) putc ('%', stream);
      c -= 128;
    }
  if (c < 32)
    {
      (void) putc ('^', stream);
      c += '@';
    }
  (void) putc (c, stream);
}

/* end of input_scrub.c */
