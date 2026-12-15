/* cond.c - conditional assembly pseudo-ops, and .include
   Copyright (C) 1990, 91, 92, 93, 95, 96, 97, 1998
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
   02111-1307, USA.  */

/* The conditionals of ps2eeas.  A conditional with an error in its
   operand opens nothing.  Once a branch has been assembled, the rest
   of the conditional is skipped, however many .else it has.  A
   conditional open at the end of a macro or of the input is left
   so, without a message.  While lines are skipped, only the directives
   that open and close blocks (conditionals, repeats and macro
   definitions) are looked at, to find where the skipping ends; a
   repeat done no times is skipped so too.  A repeat going over its
   lines again goes back to the conditionals open where it started, as
   they are then (a conditional ended is not freed).  */

#include "as.h"
#include "ps2eeas.h"

struct file_line
{
  char *file;
  unsigned int line;
};

/* We push one of these structures for each .if, and pop it at the
   .endif.  */

struct conditional_frame
{
  /* The source file & line number of the "if".  */
  struct file_line if_file_line;
  /* The previous conditional.  */
  struct conditional_frame *previous_cframe;
  /* Whether the lines are being assembled.  */
  int active;
  /* Whether a branch has been assembled.  */
  int taken;
  /* 'I' for a conditional, 'R' for a repeat done no times.  */
  int kind;
};

static struct conditional_frame *current_cframe = NULL;

/* The blocks opened in lines being skipped: 'I' a conditional, 'R' a
   repeat, 'M' a macro definition.  */

struct skip_block
{
  int kind;
  struct file_line where;
};

static struct skip_block *skip_blocks;
static int skip_nblocks, skip_max;

static void push_cframe PARAMS ((int));
static void push_skip_block PARAMS ((int));
static void skip_mismatch PARAMS ((const char *, struct file_line *,
				   const char *));
static int defined_p PARAMS ((symbolS *));

/* Open a conditional whose first branch is assembled if T.  */

static void
push_cframe (t)
     int t;
{
  struct conditional_frame *cframe;

  cframe = (struct conditional_frame *) xmalloc (sizeof *cframe);
  as_where (&cframe->if_file_line.file, &cframe->if_file_line.line);
  cframe->previous_cframe = current_cframe;
  cframe->active = t;
  cframe->taken = t;
  cframe->kind = 'I';
  current_cframe = cframe;
}

/* Skip the lines of a repeat done no times, up to its .endr.  */

void
sn_skip_repeat ()
{
  push_cframe (0);
  current_cframe->kind = 'R';
}

/* The conditionals open, for a repeat (see sn_cond_restore).  */

PTR
sn_cond_state ()
{
  return (PTR) current_cframe;
}

void
sn_cond_restore (state)
     PTR state;
{
  current_cframe = (struct conditional_frame *) state;
}

/* Whether ps2eeas takes the symbol S as defined.  */

static int
defined_p (s)
     symbolS *s;
{
  return s != NULL && (S_IS_DEFINED (s) || s->sn_equated
		       || s->sn_extern_seen || S_IS_COMMON (s));
}

void
s_ifdef (arg)
     int arg;
{
  char *name;
  symbolS *symbolP;
  char c;

  name = input_line_pointer;
  if (! is_name_beginner ((unsigned char) *name))
    {
      as_bad (_("Illegal name specified"));
      discard_rest_of_line ();
      return;
    }
  c = get_symbol_end ();
  symbolP = symbol_find (name);
  /* A macro's name is defined too.  */
  push_cframe ((defined_p (symbolP) || sn_is_macro (name)) ^ arg);
  *input_line_pointer = c;
  demand_empty_rest_of_line ();
}

void
s_if (arg)
     int arg;
{
  expressionS operand;
  int errors = had_errors ();
  long v;
  int t;

  expression (&operand);
  sn_expr_missing (&operand);
  if (had_errors () != errors)
    {
      discard_rest_of_line ();
      return;
    }
  if (operand.X_op != O_constant || sn_float_seen)
    {
      as_bad (_("Constant integer expression required"));
      discard_rest_of_line ();
      return;
    }

  /* ps2eeas compares a 32-bit value.  */
  v = (long) (int) operand.X_add_number;
  switch ((operatorT) arg)
    {
    case O_eq: t = v == 0; break;
    case O_ne: t = v != 0; break;
    case O_lt: t = v < 0; break;
    case O_le: t = v <= 0; break;
    case O_ge: t = v >= 0; break;
    case O_gt: t = v > 0; break;
    default:
      abort ();
      return;
    }
  push_cframe (t);
  demand_empty_rest_of_line ();
}

/* .ifc, .ifnc, .ifeqs and .ifnes: ps2eeas compares two strings, the
   text up to the first comma and the text after it (blanks after the
   comma skipped), double quotes and all, or a string in single quotes,
   as written: a blank before the comma or around an operator counts,
   each run of blanks out of quotes is one.  */

void
s_ifc (arg)
     int arg;
{
  char *s1, *s2, *p, *q, *end, *text;
  int len1, len2, junk = 0;
  char quote = 0;

  for (end = input_line_pointer; ! is_end_of_line[(unsigned char) *end];
       end++)
    ;
  text = sn_written_text (input_line_pointer, end);
  if (text == NULL)
    {
      text = xmalloc (end - input_line_pointer + 1);
      memcpy (text, input_line_pointer, end - input_line_pointer);
      text[end - input_line_pointer] = 0;
    }
  /* Runs of blanks out of quotes are one, none at the end.  */
  for (p = q = text; *p != 0; p++)
    {
      if (quote == 0 && (*p == ' ' || *p == '\t'))
	{
	  if (q > text && q[-1] == ' ')
	    continue;
	  *q++ = ' ';
	  continue;
	}
      if (*p == quote)
	quote = 0;
      else if (quote == 0 && (*p == '\'' || *p == '"'))
	quote = *p;
      *q++ = *p;
    }
  while (q > text && q[-1] == ' ')
    q--;
  *q = 0;

  s1 = text;
  if (*s1 == '\'')
    {
      s1++;
      for (s2 = s1; *s2 != 0 && *s2 != '\''; s2++)
	;
      if (*s2 == 0)
	{
	  free (text);
	  as_bad (_("First string not terminated"));
	  discard_rest_of_line ();
	  return;
	}
      len1 = s2 - s1;
      for (s2++; *s2 == ' '; s2++)
	;
      if (*s2 != ',')
	{
	  free (text);
	  as_bad (_("Missing / misplaced comma"));
	  discard_rest_of_line ();
	  return;
	}
    }
  else
    {
      for (s2 = s1; *s2 != ',' && *s2 != 0; s2++)
	;
      if (*s2 != ',')
	{
	  free (text);
	  as_bad (_("Second string missing"));
	  discard_rest_of_line ();
	  return;
	}
      len1 = s2 - s1;
    }
  for (s2++; *s2 == ' '; s2++)
    ;
  if (*s2 == '\'')
    {
      s2++;
      for (p = s2; *p != 0 && *p != '\''; p++)
	;
      if (*p == 0)
	{
	  free (text);
	  as_bad (_("Second string not terminated"));
	  discard_rest_of_line ();
	  return;
	}
      len2 = p - s2;
      for (p++; *p == ' '; p++)
	;
      junk = *p != 0;
    }
  else
    len2 = strlen (s2);
  push_cframe ((len1 == len2 && strncmp (s1, s2, len1) == 0) ^ arg);
  free (text);
  input_line_pointer = end;
  if (junk)
    as_bad (_("Unexpected text at end of line"));
  demand_empty_rest_of_line ();
}

void 
s_ifeqs (arg)
     int arg;
{
  s_ifc (arg);
}

void 
s_endif (arg)
     int arg;
{
  if (current_cframe == NULL)
    {
      as_bad (_("Unexpected .endif"));
      discard_rest_of_line ();
      return;
    }
  current_cframe = current_cframe->previous_cframe;
  demand_empty_rest_of_line ();
}

void 
s_else (arg)
     int arg;
{
  if (current_cframe == NULL)
    {
      as_bad (_("Unexpected .else"));
      discard_rest_of_line ();
      return;
    }
  /* A branch was assembled: the rest is skipped.  */
  current_cframe->active = 0;
  demand_empty_rest_of_line ();
}

/* Whether the lines are being skipped.  */

int
sn_cond_skipping ()
{
  return current_cframe != NULL && ! current_cframe->active;
}

static void
push_skip_block (kind)
     int kind;
{
  if (skip_nblocks == skip_max)
    {
      skip_max = skip_max * 2 + 8;
      skip_blocks = (struct skip_block *)
	xrealloc (skip_blocks, skip_max * sizeof *skip_blocks);
    }
  skip_blocks[skip_nblocks].kind = kind;
  as_where (&skip_blocks[skip_nblocks].where.file,
	    &skip_blocks[skip_nblocks].where.line);
  skip_nblocks++;
}

/* A directive FOUND that does not close the block opened at WHERE,
   which wants WANTED.  */

static void
skip_mismatch (wanted, where, found)
     const char *wanted;
     struct file_line *where;
     const char *found;
{
  char *file = where->file;

  if (sn_input_file == NULL || strcmp (file, sn_input_file) != 0)
    file = sn_full_path (file);
  as_bad (_("Expecting %s to match directive at %s(%u) but found .%s"),
	  wanted, file, where->line, found);
  if (file != where->file)
    free (file);
}

/* Skip the statement at input_line_pointer, a line being skipped,
   looking only at the directives that open or close blocks.  */

void
sn_skip_statement ()
{
  char *p = input_line_pointer, *q;
  char word[16];
  size_t n;
  struct skip_block *top;
  int in_macro;

  while (*p == ' ' || *p == '\t')
    p++;
  /* A label.  */
  if (is_name_beginner ((unsigned char) *p) && *p != '.')
    {
      for (q = p; is_part_of_name (*q); q++)
	;
      if (*q == ':')
	for (p = q + 1; *p == ' ' || *p == '\t'; p++)
	  ;
    }
  top = skip_nblocks > 0 ? &skip_blocks[skip_nblocks - 1] : NULL;
  in_macro = top != NULL && top->kind == 'M';

  if (*p == '"' && ! in_macro)
    {
      as_bad (_("Syntax Error"));
      discard_rest_of_line ();
      return;
    }
  if (*p != '.')
    {
      discard_rest_of_line ();
      return;
    }
  for (q = p + 1, n = 0;
       is_part_of_name (*q) && *q != '.' && n < sizeof word - 1; q++)
    word[n++] = tolower ((unsigned char) *q);
  word[n] = 0;
  if (is_part_of_name (*q) && *q != '.')
    word[0] = 0;
  input_line_pointer = q;

  if (strcmp (word, "macro") == 0)
    push_skip_block ('M');
  else if (strcmp (word, "endm") == 0 && in_macro)
    skip_nblocks--;
  else if (in_macro)
    ;
  else if (strcmp (word, "if") == 0 || strcmp (word, "ifeq") == 0
	   || strcmp (word, "ifne") == 0 || strcmp (word, "iflt") == 0
	   || strcmp (word, "ifle") == 0 || strcmp (word, "ifgt") == 0
	   || strcmp (word, "ifge") == 0 || strcmp (word, "ifdef") == 0
	   || strcmp (word, "ifndef") == 0 || strcmp (word, "ifnotdef") == 0
	   || strcmp (word, "ifc") == 0 || strcmp (word, "ifnc") == 0
	   || strcmp (word, "ifeqs") == 0 || strcmp (word, "ifnes") == 0)
    push_skip_block ('I');
  else if (strcmp (word, "rept") == 0 || strcmp (word, "rep") == 0
	   || strcmp (word, "irp") == 0 || strcmp (word, "irep") == 0
	   || strcmp (word, "irpc") == 0 || strcmp (word, "irepc") == 0)
    push_skip_block ('R');
  else if (strcmp (word, "else") == 0 || strcmp (word, "elsec") == 0
	   || strcmp (word, "endif") == 0 || strcmp (word, "endc") == 0)
    {
      int is_else = word[1] == 'l';

      if (top != NULL && top->kind == 'R')
	skip_mismatch (".endr", &top->where, word);
      else if (top != NULL)
	{
	  if (! is_else)
	    skip_nblocks--;
	}
      else if (current_cframe->kind == 'R')
	skip_mismatch (".endr", &current_cframe->if_file_line, word);
      else if (is_else)
	{
	  if (! current_cframe->taken)
	    current_cframe->active = current_cframe->taken = 1;
	  demand_empty_rest_of_line ();
	  return;
	}
      else
	{
	  current_cframe = current_cframe->previous_cframe;
	  demand_empty_rest_of_line ();
	  return;
	}
    }
  else if (strcmp (word, "endr") == 0)
    {
      if (top == NULL && current_cframe->kind == 'R')
	{
	  current_cframe = current_cframe->previous_cframe;
	  SKIP_WHITESPACE ();
	  demand_empty_rest_of_line ();
	  return;
	}
      else if (top == NULL)
	skip_mismatch (".else or .endif", &current_cframe->if_file_line,
		       word);
      else if (top->kind == 'I')
	skip_mismatch (".else or .endif", &top->where, word);
      else
	skip_nblocks--;
    }
  else if ((strcmp (word, "endm") == 0 || strcmp (word, "exitm") == 0
	    || strcmp (word, "mexit") == 0)
	   && sn_expanding_macro () == NULL)
    as_bad (_("Not legal outside macro expansion"));
  else if (strcmp (word, "exitm") == 0 || strcmp (word, "mexit") == 0)
    {
      /* Even in lines being skipped, the expansion of the macro ends
	 there (the lines after it are still skipped).  */
      s_mexit (0);
      return;
    }
  discard_rest_of_line ();
}

/* The end of the input (NEST negative): a macro definition being
   skipped is not ended.  */

void
cond_finish_check (nest)
     int nest;
{
  int i;

  if (nest >= 0)
    return;
  for (i = 0; i < skip_nblocks; i++)
    if (skip_blocks[i].kind == 'M')
      {
	as_bad_where (skip_blocks[i].where.file, skip_blocks[i].where.line,
		      _("Unexpected end of file search for end of macro \
definition"));
	break;
      }
  skip_nblocks = 0;
}

/* end of cond.c */
