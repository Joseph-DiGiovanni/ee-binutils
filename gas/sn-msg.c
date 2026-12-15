/* sn-msg.c -- the messages of ps2eeas.
   Copyright (C) 2026 Free Software Foundation, Inc.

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
   along with GAS; see the file COPYING.  If not, write to
   the Free Software Foundation, 59 Temple Place - Suite 330, Boston, MA
   02111-1307, USA.  */

#include "as.h"
#include "ps2eeas.h"
#include "output-file.h"

#ifdef _WIN32
extern unsigned long __stdcall GetFullPathNameA (const char *, unsigned long,
						char *, char **);
extern unsigned long __stdcall GetModuleFileNameA (void *, char *,
						   unsigned long);
#else
#include <unistd.h>
#endif

/* The progress lines (the banner, "First pass...") are printed just
   before the first message, if there is one.  */
#define SN_MAX_PROGRESS 4

/* A copy of the source line being assembled, for messages, and where
   that line is in the input buffer.  */
static char *sn_line_start;
static size_t sn_line_max;
static const char *sn_line_src;

/* The statement being assembled: where it starts and ends in the line
   (a message quotes only the statement, and gives the number of the
   line where it ends), and how many of the lines joined into the line
   (see sn_join_lines in read.c) the line counters have moved over.  */
static size_t sn_stmt_from, sn_stmt_to;
static int sn_joins_counted;

static void sn_print_call PARAMS ((char *, unsigned int));

/* Set once an expression of the statement has an error after which its
   other operands are not checked (see expr.c): their reporters test
   it.  */
int sn_expr_error;

/* Set once an error has ended the current statement (see
   sn_end_statement): nothing more of it is reported.  */
int sn_stmt_dead;

/* The number of statements begun.  */
int sn_statements;

/* A line starts at P, a pointer into the input buffer: keep a copy of
   it for messages.  */

void
sn_note_line (p)
     const char *p;
{
  size_t n = 0;

  sn_joins_counted = 0;
  sn_dline_statement ();

  while (p[n] && p[n] != '\n')
    n++;
  if (n + 1 > sn_line_max)
    {
      sn_line_max = n + 64;
      sn_line_start = xrealloc (sn_line_start, sn_line_max);
    }
  memcpy (sn_line_start, p, n);
  sn_line_start[n] = 0;
  sn_line_src = p;
}

/* The number of the lines joined into the current line (see
   sn_join_lines in read.c) that the line counters have not moved over
   yet.  */

int
sn_joins_ahead ()
{
  return sn_joined_lines - sn_joins_counted;
}

/* A statement starts at P, a pointer into the input buffer in the
   current line: it ends at the next ';' or the end of the line, but
   for one in a string ("..." with escapes, '...' without, which ends
   at the end of the line).  Move the line counters on to the line
   where it ends: a line joined at its ';' is where it ends.  */

void
sn_note_statement (p)
     const char *p;
{
  const char *q = p;
  char quote = 0;

  sn_stmt_dead = 0;
  if (sn_line_src == NULL || p < sn_line_src
      || (size_t) (p - sn_line_src) > strlen (sn_line_start))
    return;
  for (; *q != '\n' && (quote || *q != ';'); q++)
    if (quote == '"' && *q == '\\' && q[1] != '\n')
      q++;
    else if (*q == quote)
      quote = 0;
    else if (! quote && (*q == '"' || *q == '\''))
      quote = *q;
  sn_expr_error = 0;
  sn_statements++;
  sn_stmt_from = p - sn_line_src;
  sn_stmt_to = q - sn_line_src;
  while (sn_joins_counted < sn_joined_lines
	 && sn_join_at[sn_joins_counted] <= sn_stmt_to)
    {
      bump_line_counters ();
      sn_joins_counted++;
    }
}

/* The end of the current line: the line counters move on to its last
   line.  */

void
sn_end_line ()
{
  for (; sn_joins_counted < sn_joined_lines; sn_joins_counted++)
    bump_line_counters ();
}

/* The characters from FROM to TO, pointers into the input buffer, are
   lowercased in the copy of the line too.  */

void
sn_line_lower (from, to)
     const char *from;
     const char *to;
{
  size_t n = sn_line_start != NULL ? strlen (sn_line_start) : 0;

  for (; from < to; from++)
    if (from >= sn_line_src && (size_t) (from - sn_line_src) < n)
      sn_line_start[from - sn_line_src]
	= tolower ((unsigned char) sn_line_start[from - sn_line_src]);
}

/* The copy of a statement md_assemble reads instead of the input
   buffer (see sn_line_copy), if any: its text, length, the statement
   in the buffer and, for each character of the copy, the offset of the
   one it stands for there.  */
static const char *sn_copy_text;
static size_t sn_copy_len;
static const char *sn_copy_orig;
static const size_t *sn_copy_map;

/* Until the next call, pointers into COPY, a copy of the statement at
   ORIG in the input buffer with some names replaced, stand for the
   characters MAP gives the offsets of from ORIG (one for each
   character of COPY and its NUL); a null COPY ends that.  */

void
sn_line_copy (copy, orig, map)
     const char *copy;
     const char *orig;
     const size_t *map;
{
  sn_copy_text = copy;
  sn_copy_len = copy != NULL ? strlen (copy) : 0;
  sn_copy_orig = orig;
  sn_copy_map = map;
}

/* The pointer into the input buffer P stands for (see
   sn_line_copy).  */

static const char *
sn_in_buffer (p)
     const char *p;
{
  if (sn_copy_text != NULL && p >= sn_copy_text
      && p <= sn_copy_text + sn_copy_len)
    return sn_copy_orig + sn_copy_map[p - sn_copy_text];
  return p;
}

/* Whether the N characters at P, in a copy of the statement (see
   sn_line_copy), were put in for a name.  */

int
sn_put_in (p, n)
     const char *p;
     size_t n;
{
  return (sn_copy_text != NULL && p >= sn_copy_text
	  && p <= sn_copy_text + sn_copy_len
	  && strncmp (sn_in_buffer (p), p, n) != 0);
}

/* Messages about the current line quote it only up to P, a pointer into
   the input buffer (the string of a .stabs ends the line).  */

void
sn_cut_line (p)
     const char *p;
{
  p = sn_in_buffer (p);
  if (sn_line_start != NULL && p >= sn_line_src
      && (size_t) (p - sn_line_src) < strlen (sn_line_start))
    sn_line_start[p - sn_line_src] = 0;
}

/* Whether, in the current line, a comma comes before P (a pointer into
   the input buffer at its end), but for blanks.  */

int
sn_after_comma (p)
     const char *p;
{
  p = sn_in_buffer (p);
  if (sn_line_src == NULL || p < sn_line_src
      || (size_t) (p - sn_line_src) > strlen (sn_line_start))
    return 0;
  while (p > sn_line_src && (p[-1] == ' ' || p[-1] == '\t'))
    p--;
  return p > sn_line_src && p[-1] == ',';
}

/* Nonzero once the first pass is over: messages then carry no source
   line.  */
int sn_second_pass;

/* Whether the last message printed was about a line of the source.  */
static int sn_located;

static const char *sn_progress_lines[SN_MAX_PROGRESS];
static int sn_progress_count;

void
sn_progress (line)
     const char *line;
{
  /* A stage line replaces the one of the stage before if no message
     came in that stage: only the banner stays.  */
  if (sn_progress_count >= 2)
    sn_progress_count = 1;
  if (sn_progress_count < SN_MAX_PROGRESS)
    sn_progress_lines[sn_progress_count++] = line;
}

static FILE *
sn_message_stream ()
{
  return sn_stdout ? stdout : stderr;
}

static void
sn_flush_progress ()
{
  FILE *f = sn_message_stream ();
  int i;

  for (i = 0; i < sn_progress_count; i++)
    fprintf (f, "%s\n", sn_progress_lines[i]);
  sn_progress_count = 0;
}

/* The full path of the file NAME, as messages give it: on a Windows
   host as GetFullPathName makes it, elsewhere absolute, without "."
   and ".." components.  */

char *
sn_full_path (name)
     const char *name;
{
  char *buf;
  size_t n;

#ifdef _WIN32
  n = GetFullPathNameA (name, 0, NULL, NULL);
  buf = xmalloc (n + 1);
  GetFullPathNameA (name, n + 1, buf, NULL);
  return buf;
#else
  char cwd[4096];
  char *p;

  if (name[0] == '/')
    cwd[0] = 0;
  else if (getcwd (cwd, sizeof cwd) == NULL)
    strcpy (cwd, ".");
  n = strlen (cwd) + strlen (name) + 2;
  buf = xmalloc (n);
  if (name[0] == '/')
    strcpy (buf, name);
  else
    sprintf (buf, "%s/%s", cwd, name);
  /* Drop "." components and fold ".." ones.  */
  p = buf;
  while (*p)
    {
      char *next = strchr (p + 1, '/');
      size_t len = next ? (size_t) (next - p) : strlen (p);

      if (len == 2 && p[1] == '.')
	memmove (p, p + len, strlen (p + len) + 1);
      else if (len == 3 && p[1] == '.' && p[2] == '.')
	{
	  char *prev = p;

	  while (prev > buf && *--prev != '/')
	    ;
	  memmove (prev, p + len, strlen (p + len) + 1);
	  p = prev;
	}
      else
	p += len;
    }
  if (buf[0] == 0)
    strcpy (buf, "/");
  return buf;
#endif
}

/* The banner: the version and the program's own path.  */

const char *
sn_banner ()
{
  static char *banner;

  if (banner == NULL)
    {
      char *self;
#ifdef _WIN32
      char path[1024];

      GetModuleFileNameA (NULL, path, sizeof path);
      self = xstrdup (path);
#else
      char path[4096];
      ssize_t n = readlink ("/proc/self/exe", path, sizeof path - 1);

      if (n < 0)
	n = 0;
      path[n] = 0;
      self = sn_full_path (path);
#endif
      banner = xmalloc (strlen (self) + 64);
      sprintf (banner, "ps2eeas version  1.9.25.758 @ \"%s\"", self);
      free (self);
    }
  return banner;
}

/* The text of line LINE of the source file NAME, up to its end of line
   (a CR before the LF excluded), or NULL.  The last file asked for is
   kept in memory.  */

static const char *
sn_source_line (name, line, len)
     const char *name;
     unsigned int line;
     size_t *len;
{
  static char *cached_name;
  static char *text;
  static size_t size;
  const char *p, *end;

  if (cached_name == NULL || strcmp (cached_name, name) != 0)
    {
      FILE *f = fopen (name, "rb");
      size_t got;

      free (cached_name);
      free (text);
      cached_name = xstrdup (name);
      text = NULL;
      size = 0;
      if (f == NULL)
	return NULL;
      for (;;)
	{
	  text = xrealloc (text, size + 4096);
	  got = fread (text + size, 1, 4096, f);
	  size += got;
	  if (got == 0)
	    break;
	}
      fclose (f);
    }
  if (text == NULL)
    return NULL;
  p = text;
  end = text + size;
  while (--line > 0)
    {
      p = memchr (p, '\n', end - p);
      if (p == NULL)
	return NULL;
      p++;
    }
  *len = 0;
  while (p + *len < end && p[*len] != '\n')
    ++*len;
  if (*len > 0 && p[*len - 1] == '\r')
    --*len;
  return p;
}

/* The text of line LINE of the source file NAME (see sn_source_line),
   its length in *LEN; NULL if it cannot be read.  */

const char *
sn_source_text (name, line, len)
     const char *name;
     unsigned int line;
     size_t *len;
{
  return name != NULL ? sn_source_line (name, line, len) : NULL;
}

/* The current line as written: the lines of the source it was joined
   from (see sn_join_lines in read.c), without their ends of line, and
   its length in *LEN; for a line with its "\NAME" replaced, the line
   as written with them replaced; NULL if the source cannot be read or
   that line is not known.  */

static const char *
sn_written_line (len)
     size_t *len;
{
  static char *joined;
  char *file;
  unsigned int line;
  const char *raw;
  size_t n, total = 0;
  int i, wlen;

  raw = sn_sb_written (&wlen);
  if (raw != NULL)
    {
      *len = wlen;
      return raw;
    }
  if (sn_reading_substituted ())
    return NULL;
  as_where (&file, &line);
  if (file == NULL)
    return NULL;
  if (sn_joined_lines == 0)
    return sn_source_line (file, line, len);
  line -= sn_joins_counted;
  for (i = 0; i <= sn_joined_lines; i++)
    {
      raw = sn_source_line (file, line + i, &n);
      if (raw == NULL)
	return NULL;
      /* The backslash which joined the next line.  */
      if (i < sn_joined_lines && sn_join_backslash[i]
	  && n > 0 && raw[n - 1] == '\\')
	n--;
      joined = xrealloc (joined, total + n + 1);
      memcpy (joined + total, raw, n);
      total += n;
    }
  *len = total;
  return joined;
}

/* Match the first N characters of the scrubbed copy SCRUBBED of the
   current line (cut short, lowercased in places), which drops blanks
   after a label and around operands ("f: nop" is "f:nop" there), with
   the line as written.  The line as a message quotes it from the
   character FROM of the copy on, the line as written with each run of
   blanks one space, goes to OUT if it is not NULL; the rest of the
   line as written is left in *RAW, its end in *END; a blank of the
   copy after the end of the line as written is left out.  A string
   ("..." with escapes, '...' up to the next quote) is as written, and
   so are the blanks of a line with "\NAME" replaced in it (see
   sn_sb_written: the blanks of the source were made one before).
   Returns 0 if the source line does not match the copy.  */

static int
sn_match_line (scrubbed, n, from, out, rawp, endp)
     const char *scrubbed;
     size_t n;
     size_t from;
     char *out;
     const char **rawp;
     const char **endp;
{
  const char *raw, *end, *stop = scrubbed + n, *start = scrubbed + from;
  size_t len;
  int verbatim, wlen;
  char quote = 0;

  if ((raw = sn_written_line (&len)) == NULL)
    return 0;
  end = raw + len;
  verbatim = sn_sb_written (&wlen) != NULL;
  while (scrubbed < stop)
    {
      if (quote != 0 && raw < end && (*raw == ' ' || *raw == '\t'))
	{
	  /* (The scrubber may have made blanks in '...' one.)  */
	  while (raw < end && (*raw == ' ' || *raw == '\t'))
	    {
	      if (out != NULL && scrubbed >= start)
		*out++ = *raw;
	      raw++;
	    }
	  while (scrubbed < stop && (*scrubbed == ' ' || *scrubbed == '\t'))
	    scrubbed++;
	}
      else if (quote != 0)
	{
	  if (raw >= end || *raw != *scrubbed)
	    return 0;
	  if (out != NULL && scrubbed >= start)
	    *out++ = *scrubbed;
	  if (quote == '"' && *raw == '\\' && raw + 1 < end
	      && scrubbed + 1 < stop && raw[1] == scrubbed[1])
	    {
	      if (out != NULL && scrubbed >= start)
		*out++ = scrubbed[1];
	      raw++;
	      scrubbed++;
	    }
	  else if (*raw == quote)
	    quote = 0;
	  raw++;
	  scrubbed++;
	}
      else if (raw < end && (*raw == ' ' || *raw == '\t'))
	{
	  const char *run = raw;

	  while (raw < end && (*raw == ' ' || *raw == '\t'))
	    raw++;
	  if (out != NULL && scrubbed >= start)
	    {
	      if (verbatim)
		while (run < raw)
		  *out++ = *run++;
	      else
		*out++ = ' ';
	    }
	  if (*scrubbed == ' ')
	    scrubbed++;
	}
      else if (raw >= end && *scrubbed == ' ')
	scrubbed++;
      else if (raw < end
	       && tolower ((unsigned char) *raw)
		  == tolower ((unsigned char) *scrubbed))
	{
	  if (*raw == '"' || *raw == '\'')
	    quote = *raw;
	  if (out != NULL && scrubbed >= start)
	    *out++ = *scrubbed;
	  scrubbed++;
	  raw++;
	}
      else
	return 0;
    }
  if (out != NULL)
    *out = 0;
  *rawp = raw;
  *endp = end;
  return 1;
}

/* The current statement as a message quotes it, from the source line
   as far as the scrubbed copy SCRUBBED goes, without blanks at its end
   ("j " is quoted "j"), but for a line with "\NAME" replaced in it
   (see sn_sb_written); the copy itself if the source line does not
   match it.  */

static char *
sn_quoted_line (scrubbed)
     const char *scrubbed;
{
  size_t len = strlen (scrubbed), wlen = 0;
  char *out;
  const char *raw, *end;
  size_t n, from = sn_stmt_from, to = sn_stmt_to;
  int sblen;

  if (sn_written_line (&wlen) == NULL)
    wlen = 0;
  out = xmalloc (len + wlen + 2);
  if (to > len)
    to = len;
  if (from > to)
    from = to;
  if (! sn_match_line (scrubbed, to, from, out, &raw, &end))
    {
      memcpy (out, scrubbed + from, to - from);
      out[to - from] = '\0';
      return out;
    }
  n = strlen (out);
  if (sn_sb_written (&sblen) == NULL)
    while (n > 0 && out[n - 1] == ' ')
      out[--n] = '\0';
  else if (to == len)
    {
      /* The blanks the line ends in.  */
      memcpy (out + n, raw, end - raw);
      out[n + (end - raw)] = '\0';
    }
  return out;
}

/* The text of the current line from FROM to TO, pointers into the
   input buffer, as written (the scrubber drops blanks around operands
   and in runs), from its first character but blanks, with the blanks
   it ends in; malloced.  NULL if the source line does not match the
   line read.  */

char *
sn_written_text (from, to)
     const char *from;
     const char *to;
{
  const char *raw, *rawto, *end;
  size_t len;
  char *out;

  from = sn_in_buffer (from);
  to = sn_in_buffer (to);
  len = sn_line_start != NULL ? strlen (sn_line_start) : 0;
  if (len == 0 || from < sn_line_src
      || to < from || (size_t) (to - sn_line_src) > len
      || ! sn_match_line (sn_line_start, (size_t) (to - sn_line_src),
			  (size_t) 0, (char *) NULL, &rawto, &end)
      || ! sn_match_line (sn_line_start, (size_t) (from - sn_line_src),
			  (size_t) 0, (char *) NULL, &raw, &end))
    return NULL;
  while (raw < rawto && (*raw == ' ' || *raw == '\t'))
    raw++;
  while (rawto < end && (*rawto == ' ' || *rawto == '\t'))
    rawto++;
  out = xmalloc (rawto - raw + 1);
  memcpy (out, raw, rawto - raw);
  out[rawto - raw] = 0;
  return out;
}

/* Whether, in the current line as written, blanks follow the character
   at P, a pointer into the input buffer (the scrubber drops them after
   an operand).  */

int
sn_blank_after (p)
     const char *p;
{
  const char *raw, *end;

  p = sn_in_buffer (p);
  return (sn_line_start != NULL && p >= sn_line_src
	  && (size_t) (p - sn_line_src) < strlen (sn_line_start)
	  && sn_match_line (sn_line_start, (size_t) (p - sn_line_src) + 1,
			    (size_t) 0, (char *) NULL, &raw, &end)
	  && raw < end && (*raw == ' ' || *raw == '\t'));
}

/* While sn_hold_messages holds them, the messages of a statement, to
   be printed or dropped once known whether it may be assembled; ENDS
   is set for an error that ends the statement (see sn_end_statement).  */

static int sn_holding;
static struct sn_held
{
  const char *file;
  unsigned int line;
  const char *kind;
  char *text;
  int ends;
} *sn_held;
static int sn_held_count, sn_held_size;

void
sn_hold_messages ()
{
  sn_holding = 1;
  sn_held_count = 0;
}

/* Stop holding messages: print them if PRINT is 1, only the warnings if
   it is 2, else drop them.  Return how many there were.  */

int
sn_release_messages (print)
     int print;
{
  int i, n = sn_held_count;

  sn_holding = 0;
  for (i = 0; i < n; i++)
    {
      if (print == 1
	  || (print == 2 && strcmp (sn_held[i].kind, "warning") == 0))
	{
	  sn_message (sn_held[i].file, sn_held[i].line, sn_held[i].kind,
		      sn_held[i].text);
	  if (sn_held[i].ends)
	    sn_end_statement ();
	}
      free (sn_held[i].text);
    }
  sn_held_count = 0;
  return n;
}

/* Print a message: KIND is "error" or "warning".  FILE is NULL for the
   command line.  */

void
sn_message (file, line, kind, text)
     const char *file;
     unsigned int line;
     const char *kind;
     const char *text;
{
  FILE *f = sn_message_stream ();

  if (sn_deferring)
    {
      sn_defer (file, line, kind, text);
      return;
    }
  if (sn_holding)
    {
      if (sn_held_count == sn_held_size)
	{
	  sn_held_size = sn_held_size * 2 + 4;
	  sn_held = (struct sn_held *) xrealloc (sn_held,
						 sn_held_size
						 * sizeof *sn_held);
	}
      sn_held[sn_held_count].file = file;
      sn_held[sn_held_count].line = line;
      sn_held[sn_held_count].kind = kind;
      sn_held[sn_held_count].text = xstrdup (text);
      sn_held[sn_held_count].ends = 0;
      sn_held_count++;
      return;
    }
  if (file != NULL && sn_stmt_dead && ! sn_second_pass)
    return;
  sn_located = file != NULL;
  sn_flush_progress ();
  if (file == NULL)
    fprintf (f, "(COMMAND LINE) : %s: %s\n", kind, text);
  else
    {
      char *path = sn_full_path (file);

      fprintf (f, "%s(%u) : %s: %s", path, line, kind, text);
      free (path);
      if (! sn_second_pass && sn_line_start != NULL)
	{
	  char *quoted = sn_quoted_line (sn_line_start);

	  fprintf (f, ", \"%s\"", quoted);
	  free (quoted);
	}
      fputc ('\n', f);
      /* In the first pass, where each macro being expanded was
	 called.  */
      if (! sn_second_pass)
	sn_macro_calls (sn_print_call);
    }
  fflush (f);
}

/* Print where a macro was called, FILE:LINE, after a message about a
   line of it: the input file by the name it was given, others with
   their full paths.  */

static void
sn_print_call (file, line)
     char *file;
     unsigned int line;
{
  FILE *f = sn_message_stream ();

  fprintf (f, "  in macro called from...\n");
  if (sn_input_file != NULL && strcmp (file, sn_input_file) == 0)
    fprintf (f, "%s(%u):\n", file, line);
  else
    {
      char *path = sn_full_path (file);

      fprintf (f, "%s(%u):\n", path, line);
      free (path);
    }
}

/* Stop assembling (.abort): no object is left.  */

void
sn_abort ()
{
  output_file_close (out_file_name);
  remove (out_file_name);
  xexit (3);
}

/* The error just reported ends the current statement, if it is one of
   the first pass about a line of the source (division or remainder by
   zero, a syntax error in an expression, an operation on a value of
   the wrong type, a bad escape in a string): nothing else in the
   statement is reported.  */

void
sn_end_statement ()
{
  /* A held message ends it once it is printed.  */
  if (sn_holding)
    {
      if (sn_held_count > 0)
	sn_held[sn_held_count - 1].ends = 1;
      return;
    }
  if (! sn_second_pass && sn_located)
    sn_stmt_dead = 1;
}
