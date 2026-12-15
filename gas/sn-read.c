/* sn-read.c -- the macros, repeats and text substitution of ps2eeas.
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

/* ps2eeas's repeats (.rept and .rep; .irp, .irep, .irpc and .irepc)
   and macros.  A repeat is assembled as its lines are read: the .endr
   that ends it is the next one assembled (from a macro or an included
   file too, not one in lines being skipped), and makes the input go
   back to where the repeat started (see s_rept); a repeat not ended
   at the end of the input is assembled once, one done no times is
   skipped as a false conditional is.  The variable of .irp and .irpc
   is a symbol that stands for a string: from then on, "\NAME" is
   replaced by its value in every statement read (not in the body of a
   macro being defined).  The body of a macro is read up to its .endm,
   past nested macro definitions.  Messages about a line of a body give
   where the line is and, in a macro, where the macro was called.  */

#include "as.h"
#include "ps2eeas.h"
#include "sb.h"

/* ps2eeas's macros (see s_irp), and the last line read for a body.  */
static struct hash_control *sn_macro_hash;
static sb sn_last_line;
/* The values of the symbols that stand for strings (see s_irp).  */
static struct hash_control *sn_string_hash;
static void sn_record_line PARAMS ((const char *, int, char *,
				    unsigned int));

/* A body: its lines, each ended by a newline, and where each comes
   from.  */

struct sn_body
{
  sb text;
  struct sn_src *lines;
  int nlines;
  int max;
  /* The line of the end directive, if text follows it.  */
  char *end_junk;
};

struct sn_macro
{
  /* Lowercased.  */
  char *name;
  /* The parameters (a name may be empty) and their default values.  */
  int nparams;
  char **params;
  char **defaults;
  struct sn_body body;
};

/* The number of macro expansions so far, for "\@".  */
static long sn_macro_count;

/* What a body's "\NAME" stand for: NAMES and VALUES; in a macro, ARGS
   for "\1" to "\9", and "\@".  */

struct sn_subst
{
  int n;
  char **names;
  char **values;
  int macro;
  int nargs;
  char **args;
};

static int sn_read_line PARAMS ((sb *, struct sn_src *));
static void sn_line_directive PARAMS ((const char *, int, char *, size_t,
				       int *));
static int sn_read_body PARAMS ((struct sn_body *));
static void sn_body_add PARAMS ((struct sn_body *, const char *, int,
				 struct sn_src *));
static void sn_body_kill PARAMS ((struct sn_body *));
static void sn_substitute PARAMS ((sb *, sb *, struct sn_subst *));
static void sn_include_body PARAMS ((sb *, struct sn_macro *,
				     struct sn_subst *));
static void sn_expand_macro PARAMS ((struct sn_macro *, const char *));
static int sn_name_length PARAMS ((const char *));

/* Read the next line of the input into LINE, up to its end (a newline,
   or a ';' outside quotes), which is skipped, and note where it is in
   WHERE; 0 at the end of the input.  */

static int
sn_read_line (line, where)
     sb *line;
     struct sn_src *where;
{
  char inquote = 0;

  while (input_line_pointer >= buffer_limit)
    {
      buffer_limit = input_scrub_next_buffer (&input_line_pointer);
      if (buffer_limit == 0)
	return 0;
    }
  if (input_line_pointer[-1] == '\n')
    bump_line_counters ();
  as_where (&where->file, &where->line);
  where->ctx = NULL;
  where->text = NULL;
  while (! is_end_of_line[(unsigned char) *input_line_pointer]
	 || (inquote && *input_line_pointer != '\n'))
    {
      char ch = *input_line_pointer++;

      sb_add_char (line, ch);
      if (inquote == '"' && ch == '\\' && *input_line_pointer != '\n')
	sb_add_char (line, *input_line_pointer++);
      else if (ch == inquote)
	inquote = 0;
      else if (! inquote && (ch == '"' || ch == '\''))
	inquote = ch;
    }
  input_line_pointer++;
  /* (A repeat goes over the lines of a macro defined in it again.)  */
  sn_record_line (line->ptr, line->len, where->file, where->line);
  sb_reset (&sn_last_line);
  sb_add_sb (&sn_last_line, line);
  return 1;
}

/* The directive of the LEN characters at P, a line, after a label:
   its name lowercased into WORD (SIZE bytes), empty if there is none;
   where its '.' is into *AT.  */

static void
sn_line_directive (p, len, word, size, at)
     const char *p;
     int len;
     char *word;
     size_t size;
     int *at;
{
  int i = 0, j;
  size_t n = 0;

  word[0] = 0;
  while (i < len && (p[i] == ' ' || p[i] == '\t'))
    i++;
  if (i < len && is_name_beginner ((unsigned char) p[i]) && p[i] != '.')
    {
      for (j = i; j < len && is_part_of_name (p[j]); j++)
	;
      if (j < len && p[j] == ':')
	for (i = j + 1; i < len && (p[i] == ' ' || p[i] == '\t'); i++)
	  ;
    }
  if (i >= len || p[i] != '.')
    return;
  *at = i;
  for (j = i + 1; j < len && is_part_of_name (p[j]) && p[j] != '.'; j++)
    {
      if (n + 1 >= size)
	{
	  word[0] = 0;
	  return;
	}
      word[n++] = tolower ((unsigned char) p[j]);
    }
  word[n] = 0;
}

static void
sn_body_add (b, text, len, where)
     struct sn_body *b;
     const char *text;
     int len;
     struct sn_src *where;
{
  sb_add_buffer (&b->text, text, len);
  sb_add_char (&b->text, '\n');
  if (b->nlines == b->max)
    {
      b->max = b->max * 2 + 8;
      b->lines = (struct sn_src *) xrealloc (b->lines,
					     b->max * sizeof *b->lines);
    }
  b->lines[b->nlines++] = *where;
}

static void
sn_body_kill (b)
     struct sn_body *b;
{
  sb_kill (&b->text);
  if (b->lines != NULL)
    free (b->lines);
  if (b->end_junk != NULL)
    free (b->end_junk);
}

/* The expansion of the macro M has ended: text after its .endm is
   reported where it was called.  */

void
sn_macro_ended (m)
     PTR m;
{
  struct sn_macro *mac = (struct sn_macro *) m;

  if (mac->body.end_junk != NULL)
    {
      sn_note_line (mac->body.end_junk);
      as_bad (_("Unexpected text at end of line"));
    }
}

/* Read into B the body of the macro whose definition was just
   assembled, up to its .endm; 1 if it ends, 0 at the end of the input.
   The text before the .endm (a label) is the body's last line.  */

static int
sn_read_body (b)
     struct sn_body *b;
{
  int depth = 1, ended = 0;
  sb line;
  struct sn_src where;
  char word[16];
  int at = 0;

  sb_new (&b->text);
  b->lines = NULL;
  b->nlines = b->max = 0;
  b->end_junk = NULL;
  sb_new (&line);
  sb_reset (&sn_last_line);
  while (! ended)
    {
      sb_reset (&line);
      if (! sn_read_line (&line, &where))
	break;
      sn_line_directive (line.ptr, line.len, word, sizeof word, &at);
      if (strcmp (word, "macro") == 0)
	depth++;
      else if (strcmp (word, "endm") == 0 && --depth == 0)
	ended = 1;
      if (ended)
	{
	  int i;

	  for (i = 0; i < at && (line.ptr[i] == ' ' || line.ptr[i] == '\t');
	       i++)
	    ;
	  if (i < at)
	    sn_body_add (b, line.ptr, at, &where);
	  /* Text after the end directive.  */
	  for (i = at + 1; i < line.len && is_part_of_name (line.ptr[i])
		 && line.ptr[i] != '.'; i++)
	    ;
	  while (i < line.len && (line.ptr[i] == ' ' || line.ptr[i] == '\t'))
	    i++;
	  if (i < line.len)
	    {
	      b->end_junk = xmalloc (line.len + 2);
	      memcpy (b->end_junk, line.ptr, line.len);
	      b->end_junk[line.len] = '\n';
	      b->end_junk[line.len + 1] = 0;
	      sn_note_line (b->end_junk);
	      as_bad_where (where.file, where.line,
			    _("Unexpected text at end of line"));
	    }
	}
      else
	sn_body_add (b, line.ptr, line.len, &where);
    }
  sb_kill (&line);
  return ended;
}

/* Append to OUT the text IN with each "\NAME" of S replaced by its
   value; in a macro, "\D" by the Dth argument (none for "\0") and
   "\@" by the number of the expansion.  Others are left, and so is
   all in '...' (up to the next quote or the end of the line); in
   "...", a backslash and the character after it which are not one of
   those stay together.  */

static void
sn_substitute (out, in, s)
     sb *out;
     sb *in;
     struct sn_subst *s;
{
  int i = 0;
  char quote = 0;

  while (i < in->len)
    {
      char ch = in->ptr[i];

      if (ch == '\n' || ch == quote)
	quote = 0;
      else if (! quote && (ch == '"' || ch == '\''))
	quote = ch;
      if (ch != '\\' || quote == '\'' || i + 1 >= in->len)
	{
	  sb_add_char (out, ch);
	  i++;
	  continue;
	}
      ch = in->ptr[i + 1];
      if (s->macro && isdigit ((unsigned char) ch))
	{
	  int d = ch - '0';

	  if (d >= 1 && d <= s->nargs)
	    sb_add_string (out, s->args[d - 1]);
	  i += 2;
	}
      else if (s->macro && ch == '@')
	{
	  char buf[32];

	  sprintf (buf, "%ld", sn_macro_count);
	  sb_add_string (out, buf);
	  i += 2;
	}
      else if (is_name_beginner ((unsigned char) ch))
	{
	  int j, k;

	  for (j = i + 1; j < in->len && is_part_of_name (in->ptr[j]); j++)
	    ;
	  for (k = 0; k < s->n; k++)
	    if ((int) strlen (s->names[k]) == j - i - 1
		&& strncmp (s->names[k], in->ptr + i + 1, j - i - 1) == 0)
	      break;
	  if (k < s->n)
	    sb_add_string (out, s->values[k]);
	  else
	    sb_add_buffer (out, in->ptr + i, j - i);
	  i = j;
	}
      else
	{
	  sb_add_char (out, '\\');
	  i++;
	  if (quote == '"' && in->ptr[i] != '\n')
	    sb_add_char (out, in->ptr[i++]);
	}
    }
}

/* Make each run of blanks out of strings ("..." with escapes, '...' up
   to the next quote) in the LEN characters at P one space, as ps2eeas
   does to a line before it puts in the values of "\NAME"; the new
   length.  */

static int
sn_one_blank (p, len)
     char *p;
     int len;
{
  int i, j = 0, blank = 0;
  char quote = 0;

  for (i = 0; i < len; i++)
    {
      char ch = p[i];

      if (quote == 0 && (ch == ' ' || ch == '\t'))
	{
	  if (! blank)
	    p[j++] = ' ';
	  blank = 1;
	  continue;
	}
      blank = 0;
      if (quote == '"' && ch == '\\' && i + 1 < len)
	{
	  p[j++] = ch;
	  p[j++] = p[++i];
	  continue;
	}
      if (ch == quote)
	quote = 0;
      else if (quote == 0 && (ch == '"' || ch == '\''))
	quote = ch;
      p[j++] = ch;
    }
  return j;
}

/* Assemble OUT, the lines of the body of the macro M with its
   arguments put in by S, next.  Each line as written in the source,
   with its blanks made one and the arguments put in the same way, is
   kept for messages and .ifc.  */

static void
sn_include_body (out, m, s)
     sb *out;
     struct sn_macro *m;
     struct sn_subst *s;
{
  struct sn_body *b = &m->body;
  struct sn_src *lines;
  int i;

  if (b->nlines == 0)
    return;
  lines = (struct sn_src *) xmalloc (b->nlines * sizeof *lines);
  memcpy (lines, b->lines, b->nlines * sizeof *lines);
  for (i = 0; i < b->nlines; i++)
    {
      sb raw, text;
      size_t n;
      const char *src = sn_source_text (lines[i].file, lines[i].line, &n);

      if (src == NULL)
	continue;
      sb_new (&raw);
      sb_new (&text);
      sb_add_buffer (&raw, src, n);
      raw.len = sn_one_blank (raw.ptr, raw.len);
      sn_substitute (&text, &raw, s);
      /* Of the blanks it ends in, one goes (see
	 sn_substitute_strings).  */
      if (text.len > 0
	  && (text.ptr[text.len - 1] == ' ' || text.ptr[text.len - 1] == '\t'))
	text.len--;
      lines[i].text = xmalloc (text.len + 1);
      memcpy (lines[i].text, text.ptr, text.len);
      lines[i].text[text.len] = 0;
      sb_kill (&raw);
      sb_kill (&text);
    }
  sn_include_sb (out, input_line_pointer, lines, b->nlines, (PTR) m);
  buffer_limit = input_scrub_next_buffer (&input_line_pointer);
}

/* The length of the name at P for .irp and .macro ('$' may start
   it).  */

static int
sn_name_length (p)
     const char *p;
{
  int n = 0;

  if (! is_name_beginner ((unsigned char) *p) && *p != '$')
    return 0;
  while (is_part_of_name (p[n]) || p[n] == '$')
    n++;
  return n;
}

/* A value of the symbol of .irp or .irpc: LEN characters at TEXT; a
   NUL among them ends the statement it is put in.  */

struct sn_value
{
  char *text;
  int len;
};

/* A repeat being assembled.  Its statements read from the inputs that
   were being read where it started (not from a file included in it or
   a macro expanded in it) are kept, as written, with where each was
   read; at its .endr the input goes back to the input it started in
   (the files and macros included and expanded since are left), the
   conditionals open then are open again, and the statements kept are
   read again, after the .endr has been reported where the repeat
   started.  */

struct sn_loop
{
  struct sn_loop *prev;
  /* The times it is still to be assembled, the current one
     included.  */
  long count;
  /* For .irp and .irpc: the symbol, its values, the next one.  */
  symbolS *sym;
  struct sn_value *values;
  int next;
  /* The inputs being read where it started, and the conditionals open
     there.  */
  int *ids;
  int nids;
  PTR cond;
  /* Where it started, then where each statement kept was read.  */
  struct sn_src *lines;
  int nlines;
  int max;
  /* The statements kept, each ended by a newline.  */
  sb text;
};

/* The repeats being assembled, innermost first.  */
static struct sn_loop *sn_loops;

/* How many times a symbol has been given a string value.  */
static int sn_nstrings;

/* Where the macros being expanded were called (see sn_current_ctx).  */
static struct sn_ctx *sn_last_ctx;
static int sn_ctx_n, sn_ctx_max;
static char **sn_ctx_files;
static unsigned int *sn_ctx_lines;

static void
sn_ctx_call (file, line)
     char *file;
     unsigned int line;
{
  if (sn_ctx_n == sn_ctx_max)
    {
      sn_ctx_max = sn_ctx_max * 2 + 4;
      sn_ctx_files = (char **) xrealloc (sn_ctx_files,
					 sn_ctx_max * sizeof (char *));
      sn_ctx_lines = (unsigned int *)
	xrealloc (sn_ctx_lines, sn_ctx_max * sizeof (unsigned int));
    }
  sn_ctx_files[sn_ctx_n] = file;
  sn_ctx_lines[sn_ctx_n++] = line;
}

/* The macros being expanded now, for a statement a repeat keeps; the
   same as for the last one kept if they are the same.  */

static struct sn_ctx *
sn_current_ctx ()
{
  PTR macro = sn_expanding_macro ();
  struct sn_ctx *c = sn_last_ctx;
  int i;

  sn_ctx_n = 0;
  sn_macro_calls (sn_ctx_call);
  if (macro == NULL && sn_ctx_n == 0)
    return NULL;
  if (c != NULL && c->macro == macro && c->ncalls == sn_ctx_n)
    {
      for (i = 0; i < sn_ctx_n; i++)
	if (c->call_files[i] != sn_ctx_files[i]
	    || c->call_lines[i] != sn_ctx_lines[i])
	  break;
      if (i == sn_ctx_n)
	return c;
    }
  c = (struct sn_ctx *) xmalloc (sizeof *c);
  c->macro = macro;
  c->ncalls = sn_ctx_n;
  c->call_files = (char **) xmalloc ((sn_ctx_n + 1) * sizeof (char *));
  c->call_lines = (unsigned int *)
    xmalloc ((sn_ctx_n + 1) * sizeof (unsigned int));
  memcpy (c->call_files, sn_ctx_files, sn_ctx_n * sizeof (char *));
  memcpy (c->call_lines, sn_ctx_lines, sn_ctx_n * sizeof (unsigned int));
  sn_last_ctx = c;
  return c;
}

/* Whether the current input is one of those the repeat L started
   in.  */

static int
sn_loop_input (l)
     struct sn_loop *l;
{
  int id = sn_level_id (), i;

  for (i = 0; i < l->nids; i++)
    if (l->ids[i] == id)
      return 1;
  return 0;
}

/* The repeats which started in the current input keep the statement
   TEXT (LEN characters), read at FILE:LINE.  */

static void
sn_record_line (text, len, file, line)
     const char *text;
     int len;
     char *file;
     unsigned int line;
{
  struct sn_loop *l;

  for (l = sn_loops; l != NULL; l = l->prev)
    if (sn_loop_input (l))
      {
	sb_add_buffer (&l->text, text, len);
	sb_add_char (&l->text, '\n');
	if (l->nlines == l->max)
	  {
	    l->max = l->max * 2 + 8;
	    l->lines = (struct sn_src *) xrealloc (l->lines,
						   l->max * sizeof *l->lines);
	  }
	l->lines[l->nlines].file = file;
	l->lines[l->nlines].line = line;
	l->lines[l->nlines].ctx = sn_current_ctx ();
	l->lines[l->nlines].text = NULL;
	l->nlines++;
      }
}

/* The end of the statement at P: the next ';' or end of line not in a
   string ("..." with escapes, '...' ending at the end of the line).  */

static char *
sn_statement_end (p)
     char *p;
{
  char quote = 0;

  for (; *p != '\n' && (quote || *p != ';'); p++)
    if (quote == '"' && *p == '\\' && p[1] != '\n')
      p++;
    else if (*p == quote)
      quote = 0;
    else if (! quote && (*p == '"' || *p == '\''))
      quote = *p;
  return p;
}

/* The statement at input_line_pointer is kept by the repeats being
   assembled.  */

void
sn_record_statement ()
{
  char *file;
  unsigned int line;

  if (sn_loops == NULL)
    return;
  as_where (&file, &line);
  sn_record_line (input_line_pointer,
		  sn_statement_end (input_line_pointer) - input_line_pointer,
		  file, line);
}

/* The symbol SYM stands for the string V from now on.  */

static void
sn_set_string (sym, v)
     symbolS *sym;
     struct sn_value *v;
{
  sym->sn_string = 1;
  hash_jam (sn_string_hash, S_GET_NAME (sym), (PTR) v);
  sn_nstrings++;
}

/* Append to OUT the text from P to END with each "\NAME" of a symbol
   that stands for a string replaced by its value, but in '...' (up to
   the next quote); in "...", a backslash and the character after it
   which are not one of those stay together.  Return 1 if any was
   replaced.  Of the blanks the result then ends in, one goes; a NUL
   from a value ends it.  */

static int
sn_substitute_strings (out, p, end)
     sb *out;
     char *p;
     char *end;
{
  char *q, quote = 0;
  int changed = 0;

  for (q = p; q < end; )
    {
      char *n, *e, c;
      symbolS *sym;
      struct sn_value *v;

      if (*q == quote)
	quote = 0;
      else if (! quote && (*q == '"' || *q == '\''))
	quote = *q;
      if (*q != '\\' || quote == '\'' || q + 1 >= end)
	{
	  sb_add_char (out, *q++);
	  continue;
	}
      if (! is_name_beginner ((unsigned char) q[1]))
	{
	  sb_add_char (out, *q++);
	  if (quote == '"')
	    sb_add_char (out, *q++);
	  continue;
	}
      for (n = e = q + 1; e < end && is_part_of_name (*e); e++)
	;
      c = *e;
      *e = 0;
      sym = symbol_find (n);
      v = (sym != NULL && sym->sn_string
	   ? (struct sn_value *) hash_find (sn_string_hash, n) : NULL);
      *e = c;
      if (v != NULL)
	{
	  sb_add_buffer (out, v->text, v->len);
	  changed = 1;
	}
      else
	sb_add_buffer (out, q, e - q);
      q = e;
    }
  if (out->len > 0
      && (out->ptr[out->len - 1] == ' ' || out->ptr[out->len - 1] == '\t'))
    out->len--;
  q = memchr (out->ptr, 0, out->len);
  if (q != NULL)
    out->len = q - out->ptr;
  return changed;
}

/* If the statement at input_line_pointer has a "\NAME" of a symbol that
   stands for a string, replace each by its value (see
   sn_substitute_strings), assemble that instead and return 1.  The
   statement as written, with them replaced the same way, is kept for
   messages and .ifc.  */

int
sn_substitute_statement ()
{
  char *p = input_line_pointer, *end, *raw, *text = NULL;
  sb out;

  if (sn_nstrings == 0 || sn_reading_substituted ())
    return 0;
  end = sn_statement_end (p);
  if (memchr (p, '\\', end - p) == NULL)
    return 0;
  sb_new (&out);
  if (! sn_substitute_strings (&out, p, end))
    {
      sb_kill (&out);
      return 0;
    }
  sb_add_char (&out, '\n');
  raw = sn_written_text (p, end);
  if (raw != NULL)
    {
      sb w;

      sb_new (&w);
      /* (sn_written_text leaves out the blanks the statement starts
	 with.)  */
      if (*p == ' ' || *p == '\t')
	sb_add_char (&w, ' ');
      sn_substitute_strings (&w, raw, raw + sn_one_blank (raw, strlen (raw)));
      text = xmalloc (w.len + 1);
      memcpy (text, w.ptr, w.len);
      text[w.len] = 0;
      sb_kill (&w);
      free (raw);
    }
  input_line_pointer = end + 1;
  sn_include_substituted (&out, input_line_pointer, text);
  sb_kill (&out);
  buffer_limit = input_scrub_next_buffer (&input_line_pointer);
  return 1;
}

/* Start a repeat assembled COUNT times (skipped if none); for .irp and
   .irpc the symbol SYM stands for each of VALUES in turn.  */

static void
sn_start_loop (count, sym, values)
     long count;
     symbolS *sym;
     struct sn_value *values;
{
  struct sn_loop *l;

  if (count <= 0)
    {
      sn_skip_repeat ();
      return;
    }
  l = (struct sn_loop *) xmalloc (sizeof *l);
  memset (l, 0, sizeof *l);
  l->count = count;
  l->sym = sym;
  l->values = values;
  l->nids = sn_level_ids (&l->ids);
  l->cond = sn_cond_state ();
  l->max = 8;
  l->lines = (struct sn_src *) xmalloc (l->max * sizeof *l->lines);
  as_where (&l->lines[0].file, &l->lines[0].line);
  l->lines[0].ctx = sn_current_ctx ();
  l->lines[0].text = NULL;
  l->nlines = 1;
  sb_new (&l->text);
  l->prev = sn_loops;
  sn_loops = l;
  if (sym != NULL)
    {
      sn_set_string (sym, &values[0]);
      l->next = 1;
    }
}

/* Handle .irp and .irpc (IRPC nonzero): "NAME,VALUE,..." or
   "NAME,CHARACTERS".  */

void
s_irp (irpc)
     int irpc;
{
  int n = sn_name_length (input_line_pointer);
  char *name, *list, *end;
  symbolS *sym;
  int nvalues;
  struct sn_value *values;

  if (n == 0)
    {
      as_bad (_("Illegal name specified"));
      discard_rest_of_line ();
      return;
    }
  name = xmalloc (n + 1);
  memcpy (name, input_line_pointer, n);
  name[n] = 0;
  input_line_pointer += n;
  sym = symbol_find (name);
  if ((sym != NULL && ! sym->sn_string
       && (S_IS_DEFINED (sym) || sym->sn_equated))
      || sn_is_macro (name))
    {
      as_bad (_("Symbol %s is already defined"), name);
      free (name);
      discard_rest_of_line ();
      return;
    }
  SKIP_WHITESPACE ();
  if (*input_line_pointer != ','
      && ! is_end_of_line[(unsigned char) *input_line_pointer])
    {
      as_bad (_("Expected comma after name"));
      free (name);
      discard_rest_of_line ();
      return;
    }
  if (*input_line_pointer == ',')
    input_line_pointer++;
  list = input_line_pointer;
  for (end = list; ! is_end_of_line[(unsigned char) *end]; end++)
    ;
  input_line_pointer = end + 1;

  /* The values: the characters of the list (a NUL if there are none),
     or its parts between commas.  They are kept: the symbol stands for
     the last one after the repeat.  */
  values = (struct sn_value *) xmalloc ((end - list + 1) * sizeof *values);
  nvalues = 0;
  if (irpc)
    {
      for (; list < end; list++)
	{
	  values[nvalues].text = xmalloc (1);
	  values[nvalues].text[0] = *list;
	  values[nvalues++].len = 1;
	}
      if (nvalues == 0)
	{
	  values[nvalues].text = xmalloc (1);
	  values[nvalues].text[0] = 0;
	  values[nvalues++].len = 1;
	}
    }
  else
    for (;;)
      {
	char *comma = list;

	while (comma < end && *comma != ',')
	  comma++;
	values[nvalues].text = xmalloc (comma - list + 1);
	memcpy (values[nvalues].text, list, comma - list);
	values[nvalues++].len = comma - list;
	if (comma == end)
	  break;
	list = comma + 1;
      }

  sym = symbol_find_or_make (name);
  free (name);
  sn_start_loop ((long) nvalues, sym, values);
}

/* Define a macro.  This is an interface to macro.c, which is shared
   between gas and gasp.  */

void
s_macro (ignore)
     int ignore;
{
  char *file;
  unsigned int line;
  char *p = input_line_pointer, *q;
  struct sn_macro *m;
  int i, expect;

  as_where (&file, &line);

  /* The name, lowercased, up to a '.' after its first character (the
     rest begins the parameters).  */
  if (! is_name_beginner ((unsigned char) *p))
    {
      as_bad (_("Illegal name specified"));
      discard_rest_of_line ();
      return;
    }
  for (q = p + 1; is_part_of_name (*q) && *q != '.'; q++)
    ;
  sn_line_lower (p, q);
  m = (struct sn_macro *) xmalloc (sizeof *m);
  memset (m, 0, sizeof *m);
  m->name = xmalloc (q - p + 1);
  for (i = 0; i < q - p; i++)
    m->name[i] = tolower ((unsigned char) p[i]);
  m->name[i] = 0;
  /* ps2eeas's macros share the names of its symbols and sections.  */
  {
    symbolS *sym = symbol_find (m->name);

    if (hash_find (sn_macro_hash, m->name) != NULL
	|| sn_kept_section_name (m->name)
	|| (sym != NULL
	    && (S_IS_DEFINED (sym) || S_IS_COMMON (sym) || sym->sn_equated
		|| sym->sn_extern_seen || sym->sn_string)))
      {
	as_bad (_("Attempt to redefine %s as a macro"), m->name);
	goto fail;
      }
  }

  /* The parameters, separated by commas or blanks; a comma with none
     before it gives an empty one.  Each may have "=DEFAULT".  */
  m->params = (char **) xmalloc ((strlen (q) + 1) * sizeof (char *));
  m->defaults = (char **) xmalloc ((strlen (q) + 1) * sizeof (char *));
  p = q;
  expect = 1;
  for (;;)
    {
      char *name, *def;

      while (*p == ' ' || *p == '\t')
	p++;
      if (is_end_of_line[(unsigned char) *p])
	break;
      if (*p == ',')
	{
	  if (expect)
	    {
	      m->params[m->nparams] = xstrdup ("");
	      m->defaults[m->nparams++] = xstrdup ("");
	    }
	  expect = 1;
	  p++;
	  continue;
	}
      if (! is_name_beginner ((unsigned char) *p))
	{
	  as_bad (_("Illegal name specified"));
	  goto fail;
	}
      for (q = p; is_part_of_name (*q); q++)
	;
      name = xmalloc (q - p + 1);
      memcpy (name, p, q - p);
      name[q - p] = 0;
      p = q;
      def = p;
      if (*p == '=')
	{
	  for (def = ++p; *p != ',' && *p != ' ' && *p != '\t'
		 && ! is_end_of_line[(unsigned char) *p]; p++)
	    ;
	}
      else if (*p != ',' && *p != ' ' && *p != '\t'
	       && ! is_end_of_line[(unsigned char) *p])
	{
	  free (name);
	  as_bad (_("Illegal name specified"));
	  goto fail;
	}
      for (i = 0; i < m->nparams; i++)
	if (strcmp (m->params[i], name) == 0)
	  break;
      if (i < m->nparams)
	{
	  as_bad (_("Parameter name %s repeated"), name);
	  free (name);
	  goto fail;
	}
      m->params[m->nparams] = name;
      m->defaults[m->nparams] = xmalloc (p - def + 1);
      memcpy (m->defaults[m->nparams], def, p - def);
      m->defaults[m->nparams++][p - def] = 0;
      expect = 0;
    }
  input_line_pointer = p;
  demand_empty_rest_of_line ();

  if (! sn_read_body (&m->body))
    {
      /* Quoting the last line read.  */
      if (sn_last_line.len > 0)
	{
	  sb_add_char (&sn_last_line, '\n');
	  sn_note_line (sn_last_line.ptr);
	  sn_note_statement (sn_last_line.ptr);
	}
      as_bad_where (file, line,
		    _("Unexpected end of file search for end of macro \
definition"));
      sn_body_kill (&m->body);
      goto discard;
    }
  hash_jam (sn_macro_hash, m->name, (PTR) m);
  return;

 fail:
  discard_rest_of_line ();
 discard:
  for (i = 0; i < m->nparams; i++)
    {
      free (m->params[i]);
      free (m->defaults[i]);
    }
  if (m->params != NULL)
    {
      free (m->params);
      free (m->defaults);
    }
  free (m->name);
  free (m);
}

/* Expand the macro M, with the arguments ARGS (the text after its
   name): split at commas outside double quotes, blanks around each
   removed; "NAME=VALUE" for a parameter NAME gives it VALUE; others
   give the parameters in turn; a parameter with no value or an empty
   one has its default.  */

static void
sn_expand_macro (m, args)
     struct sn_macro *m;
     const char *args;
{
  struct sn_subst s;
  char **pieces, **values;
  int npieces = 0, next = 0, i;
  const char *p = args;
  sb out;

  pieces = (char **) xmalloc ((strlen (args) + 1) * sizeof *pieces);
  while (*p == ' ' || *p == '\t')
    p++;
  if (*p != 0)
    for (;;)
      {
	const char *start = p, *end;
	char quote = 0;

	for (; *p != 0 && (quote || *p != ','); p++)
	  if (*p == '"')
	    quote = ! quote;
	for (end = p; end > start && (end[-1] == ' ' || end[-1] == '\t');
	     end--)
	  ;
	while (start < end && (*start == ' ' || *start == '\t'))
	  start++;
	pieces[npieces] = xmalloc (end - start + 1);
	memcpy (pieces[npieces], start, end - start);
	pieces[npieces++][end - start] = 0;
	if (*p == 0)
	  break;
	p++;
      }

  values = (char **) xmalloc ((m->nparams + 1) * sizeof *values);
  for (i = 0; i < m->nparams; i++)
    values[i] = NULL;
  for (i = 0; i < npieces; i++)
    {
      char *piece = pieces[i];
      int n = 0, k = m->nparams;

      if (is_name_beginner ((unsigned char) *piece))
	{
	  const char *eq;

	  while (is_part_of_name (piece[n]))
	    n++;
	  for (eq = piece + n; *eq == ' ' || *eq == '\t'; eq++)
	    ;
	  if (*eq == '=')
	    {
	      for (k = 0; k < m->nparams; k++)
		if ((int) strlen (m->params[k]) == n
		    && strncmp (m->params[k], piece, n) == 0)
		  break;
	      if (k < m->nparams)
		{
		  for (eq++; *eq == ' ' || *eq == '\t'; eq++)
		    ;
		  values[k] = (char *) eq;
		  continue;
		}
	    }
	}
      if (next < m->nparams)
	values[next++] = piece;
    }
  for (i = 0; i < m->nparams; i++)
    if (values[i] == NULL || *values[i] == 0)
      values[i] = m->defaults[i];

  memset (&s, 0, sizeof s);
  s.n = m->nparams;
  s.names = m->params;
  s.values = values;
  s.macro = 1;
  s.nargs = npieces < 9 ? npieces : 9;
  s.args = pieces;
  sb_new (&out);
  sn_substitute (&out, &m->body.text, &s);
  sn_include_body (&out, m, &s);
  sn_macro_count++;
  sb_kill (&out);
  for (i = 0; i < npieces; i++)
    free (pieces[i]);
  free (pieces);
  free (values);
}

/* If the mnemonic of the statement at S (up to a '.' after its first
   character) names a macro, expand it with the text after that as its
   arguments, and return 1.  The statement ends at END, where ENDC was
   replaced by a NUL; assembling goes on after it.  */

int
sn_try_macro (s, end, endc)
     char *s;
     char *end;
     int endc;
{
  struct sn_macro *m;
  char *q, c, *args;

  for (q = s + 1; is_part_of_name (*q) && *q != '.'; q++)
    ;
  c = *q;
  *q = 0;
  m = (struct sn_macro *) hash_find (sn_macro_hash, s);
  *q = c;
  if (m == NULL)
    return 0;
  args = xstrdup (q);
  *end = endc;
  input_line_pointer = end + 1;
  sn_expand_macro (m, args);
  free (args);
  return 1;
}

/* Whether NAME is a parameter of the macro being expanded.  */

int
sn_macro_param_p (name)
     const char *name;
{
  struct sn_macro *m = (struct sn_macro *) sn_expanding_macro ();
  int i;

  if (m == NULL || *name == 0)
    return 0;
  for (i = 0; i < m->nparams; i++)
    if (strcmp (m->params[i], name) == 0)
      return 1;
  return 0;
}

/* Whether NAME is the name of a macro.  */

int
sn_is_macro (name)
     const char *name;
{
  return hash_find (sn_macro_hash, name) != NULL;
}

/* Handle .exitm and .mexit, which end the expansion of a macro (and
   of the repeats in it); text after them is reported where the macro
   was called.  */

void
s_mexit (ignore)
     int ignore;
{
  int junk;
  PTR m;

  if (sn_expanding_macro () == NULL)
    {
      as_bad (_("Not legal outside macro expansion"));
      discard_rest_of_line ();
      return;
    }
  SKIP_WHITESPACE ();
  junk = ! is_end_of_line[(unsigned char) *input_line_pointer];
  do
    {
      int n = sn_replay_macro_lines ();

      /* In the statements a repeat reads again, those of the macro
	 are left.  */
      if (n >= 0)
	{
	  while (*input_line_pointer++ != '\n')
	    ;
	  sn_replay_skip (n);
	  while (n-- > 0)
	    while (*input_line_pointer++ != '\n')
	      ;
	  break;
	}
      m = sn_sb_macro ();
      if (! sn_end_sb ())
	break;
      buffer_limit = input_scrub_next_buffer (&input_line_pointer);
    }
  while (m == NULL);
  if (junk)
    as_bad (_("Unexpected text at end of line"));
}

/* .endr: the end of the innermost repeat being assembled, or of the
   current time it is (see sn_loop).  */

void
s_sn_endr (ignore)
     int ignore;
{
  struct sn_loop *l = sn_loops;
  struct sn_src *lines;
  int junk;
  sb out;

  if (l == NULL)
    {
      as_bad (_("Unexpected .endr"));
      discard_rest_of_line ();
      return;
    }
  SKIP_WHITESPACE ();
  junk = ! is_end_of_line[(unsigned char) *input_line_pointer];
  while (! is_end_of_line[(unsigned char) *input_line_pointer])
    input_line_pointer++;
  input_line_pointer++;
  if (--l->count <= 0)
    {
      sn_loops = l->prev;
      free (l->ids);
      free (l->lines);
      sb_kill (&l->text);
      free (l);
      if (junk)
	as_bad (_("Unexpected text at end of line"));
      return;
    }
  if (l->sym != NULL)
    sn_set_string (l->sym, &l->values[l->next++]);
  while (! sn_loop_input (l))
    buffer_limit = sn_pop_level (&input_line_pointer);
  sn_cond_restore (l->cond);
  lines = (struct sn_src *) xmalloc (l->nlines * sizeof *lines);
  memcpy (lines, l->lines, l->nlines * sizeof *lines);
  sb_new (&out);
  sb_add_sb (&out, &l->text);
  sn_include_replay (&out, input_line_pointer, lines, l->nlines);
  sb_kill (&out);
  buffer_limit = input_scrub_next_buffer (&input_line_pointer);
  if (junk)
    as_bad (_("Unexpected text at end of line"));
}

void
s_sn_endm (ignore)
     int ignore;
{
  if (sn_expanding_macro () == NULL)
    as_bad (_("Not legal outside macro expansion"));
  discard_rest_of_line ();
}

/* Handle the .purgem pseudo-op.  */

void
s_purgem (ignore)
     int ignore;
{
  char *name;
  char c;
  struct sn_macro *m;

  /* ps2eeas takes one name, as it is (macros are named in lower
     case).  */
  name = input_line_pointer;
  if (! is_name_beginner ((unsigned char) *name))
    {
      as_bad (_("Illegal name specified"));
      discard_rest_of_line ();
      return;
    }
  c = get_symbol_end ();
  m = (struct sn_macro *) hash_find (sn_macro_hash, name);
  if (m == NULL)
    {
      as_bad (_("%s is not a macro"), name);
      *input_line_pointer = c;
      discard_rest_of_line ();
      return;
    }
  /* (The macro is kept: a repeat may know it, see sn_current_ctx.)  */
  hash_delete (sn_macro_hash, name);
  *input_line_pointer = c;
  demand_empty_rest_of_line ();
}

/* Handle the .rept pseudo-op.  */

void
s_rept (ignore)
     int ignore;
{
  expressionS e;
  int errors = had_errors ();
  long count;

  /* ps2eeas wants a 32-bit integer known now.  */
  expression (&e);
  sn_expr_missing (&e);
  if (had_errors () != errors)
    {
      discard_rest_of_line ();
      return;
    }
  if (e.X_op != O_constant || sn_float_seen)
    {
      as_bad (_("Constant integer expression required"));
      discard_rest_of_line ();
      return;
    }
  count = (long) (int) e.X_add_number;
  demand_empty_rest_of_line ();
  sn_start_loop (count, (symbolS *) NULL, (struct sn_value *) NULL);
}

/* Set up the tables of the macros and of the symbols that stand for
   strings (from read_begin).  */

void
sn_read_begin ()
{
  sn_macro_hash = hash_new ();
  sn_string_hash = hash_new ();
  sb_new (&sn_last_line);
}
