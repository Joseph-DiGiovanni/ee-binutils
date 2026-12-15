/* sn-mdebug.c -- the .mdebug section and stabs of ps2eeas.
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

/* The .mdebug section of ps2eeas's objects.  Its tables are
   those GNU's ecoff.c writes for stabs, laid out and filled in as
   follows:

   - it is written when -g (but not -g0) was given or a .stabs or
     .stabn was seen;
   - a file descriptor for each .file directive (a second .file with
     the same name too), or, without any, one for the input file made
     at the first .stabs, .stabn or .ent, or at the end; its address is
     the location counter of the current section when it was made;
   - the local symbols of a file are stFile, then in the order of the
     directives: "@stabs" before the first stab of the assembly, one
     symbol for each stab, stProc for .ent and stEnd for .end; when the
     file ends (at the next .file or at the end of the input), one for
     each symbol made while it was current that is then defined, local
     and not a function (none for an input-file descriptor, but the file
     symbol of the ELF symbol table); then stEnd;
   - strings are not shared, but stEnd takes the string of the symbol
     it ends;
   - the external symbols are the ELF symbol table's (the file symbol
     included), locals with type and class 0;
   - the reserved bits of an external symbol (those above weakext
     and the reserved bit of the symbol) are 0.  */

#include "as.h"
#include "ps2eeas.h"

#include "coff/symconst.h"
#include "aout/stab_gnu.h"

#define SN_MARK_STAB(type) (0x8f300 + (type))
#define SN_INDEX_NIL 0xfffff

/* Set by the .file directive.  */
int sn_file_seen;

static void sn_dgrow PARAMS ((PTR *, int *, int, size_t));

enum sn_dkind
{
  SD_FILE, SD_FILE_END, SD_MARK, SD_STAB, SD_SLINE, SD_BRAC, SD_PROC,
  SD_PROC_END, SD_LABEL, SD_FILESYM
};

/* What is known of the value of a stab when it is read.  */
enum sn_dvalue
{
  SV_CONST,			/* a constant of a stab with no address */
  SV_ABS,			/* a constant address */
  SV_EXPR,			/* a symbol or a difference of two */
  SV_BAD			/* anything else: an error at the end */
};

struct sn_dsym
{
  enum sn_dkind kind;
  char *name;			/* SD_FILE, SD_STAB */
  int type;			/* SD_STAB, SD_BRAC */
  long desc;			/* SD_SLINE */
  enum sn_dvalue vclass;	/* SD_STAB */
  expressionS exp;		/* SD_STAB */
  symbolS *sym;			/* SD_SLINE, SD_BRAC, SD_LABEL */
  int proc;			/* SD_PROC, SD_PROC_END */
  char *file;			/* where the stab is, for messages */
  unsigned int line;
  /* The value, type and class of a stab, once known.  */
  long value;
  int st, sc;
};

struct sn_dproc
{
  symbolS *sym;
  symbolS *ent;			/* the location of .ent */
  symbolS *end;			/* the location of .end */
  int global;			/* stProc rather than stStaticProc */
  int defined;			/* SYM was defined at .end */
  int end_file;			/* the file current at .end */
  int aux;			/* its aux entry for the end's index */
  long regmask, regoffset, fregmask, fregoffset, frameoffset;
  int framereg, pcreg;
  /* The lines that emitted something while the procedure was open,
     and the line of .end.  */
  struct sn_dline *lines;
  int nlines, maxlines;
  unsigned int end_line;
  /* Set when the section is built.  */
  long value;
  unsigned long isym, abs_isym, iss;
};

/* A source line that emitted code or data in a procedure: where its
   first byte went.  */

struct sn_dline
{
  unsigned int line;
  fragS *frag;
  long off;
  segT seg;
};

struct sn_dfile
{
  char *name;
  symbolS *adr;
  int implicit;
  struct sn_dsym *syms;
  int nsyms, maxsyms;
  int *procs;
  int nprocs, maxprocs;
  unsigned long *aux;
  int naux, maxaux;
};

/* -g was given (with a level other than 0).  */
int sn_debug;

/* The current file descriptor (-1 before the first).  */
int sn_dcur = -1;

static struct sn_dfile *sn_dfiles;
static int sn_ndfiles, sn_maxdfiles;
static struct sn_dproc *sn_dprocs;
static int sn_ndprocs, sn_maxdprocs;
static int sn_dcur_proc = -1;
static int sn_stabs_seen;

/* Whether to write .mdebug.  */

int
sn_mdebug_wanted ()
{
  return sn_debug || sn_stabs_seen;
}

/* The source line being assembled while a procedure is open (PROC >=
   0): where it started, and SN_BYTES then.  */

static struct
{
  int proc;
  struct sn_dline at;
  unsigned long bytes, fills;
} sn_dstmt = { -1 };

/* A new source line starts: the one before becomes a line of its
   procedure if it emitted anything.  */

void
sn_dline_statement ()
{
  char *file;

  if (sn_dstmt.proc >= 0
      && (sn_bytes != sn_dstmt.bytes || sn_fill_frags != sn_dstmt.fills))
    {
      struct sn_dproc *p = &sn_dprocs[sn_dstmt.proc];

      sn_dgrow ((PTR *) &p->lines, &p->maxlines, p->nlines,
		sizeof *p->lines);
      p->lines[p->nlines++] = sn_dstmt.at;
    }
  sn_dstmt.proc = sn_dcur_proc;
  if (sn_dcur_proc < 0)
    return;
  /* The line's last line.  */
  as_where (&file, &sn_dstmt.at.line);
  sn_dstmt.at.line += sn_joins_ahead ();
  sn_dstmt.at.frag = frag_now;
  sn_dstmt.at.off = frag_now_fix ();
  sn_dstmt.at.seg = now_seg;
  sn_dstmt.bytes = sn_bytes;
  sn_dstmt.fills = sn_fill_frags;
}

/* Make room for one more element in the array *P of *MAX elements of
   SIZE bytes, N of them used.  */

static void
sn_dgrow (p, max, n, size)
     PTR *p;
     int *max;
     int n;
     size_t size;
{
  if (n >= *max)
    {
      *max = *max * 2 + 16;
      *p = xrealloc (*p, *max * size);
    }
}

/* A symbol for the current location.  */

static symbolS *
sn_here ()
{
  return symbol_new (FAKE_LABEL_NAME, now_seg, (valueT) frag_now_fix (),
		     frag_now);
}

/* Add a local symbol of KIND to the current file.  */

static struct sn_dsym *
sn_dadd (kind)
     enum sn_dkind kind;
{
  struct sn_dfile *f = &sn_dfiles[sn_dcur];
  struct sn_dsym *s;

  sn_dgrow ((PTR *) &f->syms, &f->maxsyms, f->nsyms, sizeof *f->syms);
  s = &f->syms[f->nsyms++];
  memset (s, 0, sizeof *s);
  s->kind = kind;
  s->proc = -1;
  return s;
}

static int
sn_dadd_aux (fi, word)
     int fi;
     unsigned long word;
{
  struct sn_dfile *f = &sn_dfiles[fi];

  sn_dgrow ((PTR *) &f->aux, &f->maxaux, f->naux, sizeof *f->aux);
  f->aux[f->naux] = word;
  return f->naux++;
}

static void
sn_dnew_file (name, implicit)
     const char *name;
     int implicit;
{
  struct sn_dfile *f;

  sn_dgrow ((PTR *) &sn_dfiles, &sn_maxdfiles, sn_ndfiles,
	    sizeof *sn_dfiles);
  f = &sn_dfiles[sn_ndfiles];
  memset (f, 0, sizeof *f);
  f->name = xstrdup (name);
  f->implicit = implicit;
  sn_dcur = sn_ndfiles++;
  f->adr = sn_here ();
  /* The void type.  */
  sn_dadd_aux (sn_dcur, 0);
  sn_dadd (SD_FILE)->name = f->name;
}

/* Whether SYMP gets a local symbol when the file it was made in
   ends.  */

static int
sn_dlabel_wanted (symp)
     symbolS *symp;
{
  const char *name = S_GET_NAME (symp);
  segT seg = S_GET_SEGMENT (symp);

  if (symp->bsym->flags & (BSF_SECTION_SYM | BSF_FILE | BSF_FUNCTION))
    return 0;
  if (! S_IS_DEFINED (symp) || S_IS_COMMON (symp) || S_IS_EXTERNAL (symp)
      || S_IS_WEAK (symp) || symp->sn_alias != NULL)
    return 0;
  if (seg == absolute_section || seg == expr_section || seg == reg_section)
    return 0;
  /* Nor gas's own names (of "1:" and the like).  */
  return name[0] != '$' && strchr (name, '\001') == NULL
	 && strchr (name, '\002') == NULL;
}

/* End the current file: AT_END at the end of the input.  */

static void
sn_dclose (at_end)
     int at_end;
{
  struct sn_dfile *f = &sn_dfiles[sn_dcur];
  symbolS *symp;

  if (! f->implicit)
    {
      for (symp = symbol_rootP; symp != NULL; symp = symbol_next (symp))
	if (symp->sn_dfile == sn_dcur && sn_dlabel_wanted (symp))
	  sn_dadd (SD_LABEL)->sym = symp;
    }
  else if (at_end && ! sn_file_seen)
    sn_dadd (SD_FILESYM);
  sn_dadd (SD_FILE_END);
}

/* Make the input-file descriptor if there is no file yet.  */

static void
sn_dneed_file ()
{
  if (sn_dcur < 0)
    sn_dnew_file (sn_input_file ? sn_input_file : "", 1);
}

/* The .file directive, naming NAME.  */

void
sn_mdebug_file (name)
     const char *name;
{
  if (sn_dcur >= 0)
    sn_dclose (0);
  sn_dnew_file (name, 0);
}

/* .ent SYM.  */

void
sn_mdebug_ent (sym)
     symbolS *sym;
{
  struct sn_dproc *p;
  struct sn_dfile *f;

  sn_dneed_file ();
  sn_dgrow ((PTR *) &sn_dprocs, &sn_maxdprocs, sn_ndprocs,
	    sizeof *sn_dprocs);
  p = &sn_dprocs[sn_ndprocs];
  memset (p, 0, sizeof *p);
  p->sym = sym;
  p->ent = sn_here ();
  p->global = S_IS_EXTERNAL (sym) || S_IS_WEAK (sym);
  p->aux = -1;
  f = &sn_dfiles[sn_dcur];
  sn_dgrow ((PTR *) &f->procs, &f->maxprocs, f->nprocs, sizeof *f->procs);
  f->procs[f->nprocs++] = sn_ndprocs;
  sn_dadd (SD_PROC)->proc = sn_ndprocs;
  sn_dcur_proc = sn_ndprocs++;
}

/* The symbol of the procedure .ent opened, or NULL.  */

symbolS *
sn_mdebug_proc ()
{
  return sn_dcur_proc >= 0 ? sn_dprocs[sn_dcur_proc].sym : NULL;
}

/* .end: the function's ELF size runs from its .ent.  */

void
sn_mdebug_end ()
{
  struct sn_dproc *p = &sn_dprocs[sn_dcur_proc];
  symbolS *sym = p->sym;

  p->end = sn_here ();
  p->defined = S_IS_DEFINED (sym);
  p->end_file = sn_dcur;
  {
    char *file;

    as_where (&file, &p->end_line);
  }
  p->aux = sn_dadd_aux (sn_dcur, 0);
  /* The procedure's type.  */
  sn_dadd_aux (sn_dcur, 0);
  sn_dadd (SD_PROC_END)->proc = sn_dcur_proc;
  sn_dcur_proc = -1;

  sym->sy_obj.size = (expressionS *) xmalloc (sizeof (expressionS));
  sym->sy_obj.size->X_op = O_subtract;
  sym->sy_obj.size->X_add_symbol = p->end;
  sym->sy_obj.size->X_op_symbol = p->ent;
  sym->sy_obj.size->X_add_number = 0;
}

/* .frame REG,OFFSET,PCREG.  */

void
sn_mdebug_frame (reg, offset, pcreg)
     int reg;
     long offset;
     int pcreg;
{
  struct sn_dproc *p = &sn_dprocs[sn_dcur_proc];

  p->framereg = reg;
  p->frameoffset = offset;
  p->pcreg = pcreg;
}

/* .mask (KIND 'R') or .fmask ('F') MASK,OFFSET.  */

void
sn_mdebug_mask (kind, mask, offset)
     int kind;
     long mask;
     long offset;
{
  struct sn_dproc *p = &sn_dprocs[sn_dcur_proc];

  if (kind == 'F')
    {
      p->fregmask = mask;
      p->fregoffset = offset;
    }
  else
    {
      p->regmask = mask;
      p->regoffset = offset;
    }
}

/* At the end of the input: a procedure still open is an error.  */

void
sn_mdebug_finish ()
{
  /* (Not part of the last statement.)  */
  sn_stmt_dead = 0;
  if (sn_dcur_proc >= 0)
    {
      char *file;
      unsigned int line;

      as_where (&file, &line);
      as_bad_where (file, line + 1,
		    _("Missing .end directive at end of file"));
    }
  sn_dneed_file ();
  sn_dclose (1);
}

/* A stab takes the address a label has when it is read (an alignment
   may move the label later): SYM itself, or a copy of a label already
   defined.  */

static symbolS *
sn_dsnap (sym)
     symbolS *sym;
{
  if (! S_IS_DEFINED (sym) || S_IS_COMMON (sym)
      || sym->sy_value.X_op != O_constant
      || S_GET_SEGMENT (sym) == absolute_section)
    return sym;
  return symbol_new (FAKE_LABEL_NAME, S_GET_SEGMENT (sym),
		     (valueT) sym->sy_value.X_add_number, sym->sy_frag);
}

/* Skip the rest of the line after an error.  */

static void
sn_dskip_line ()
{
  while (! is_end_of_line[(unsigned char) *input_line_pointer])
    input_line_pointer++;
  input_line_pointer++;
}

/* Read a constant field of a stab into *V, then the comma after it
   unless LAST.  Returns 0 after an error.  */

static int
sn_stab_number (v, last)
     long *v;
     int last;
{
  expressionS e;

  SKIP_WHITESPACE ();
  if (is_end_of_line[(unsigned char) *input_line_pointer])
    {
      as_bad (_("Unexpected end of line in expression"));
      return 0;
    }
  expression (&e);
  if (e.X_op != O_constant || sn_float_seen)
    {
      as_bad (_("Constant integer expression required"));
      return 0;
    }
  *v = e.X_add_number;
  SKIP_WHITESPACE ();
  if (! last)
    {
      if (*input_line_pointer != ',')
	{
	  as_bad (_("Missing / misplaced comma"));
	  return 0;
	}
      input_line_pointer++;
    }
  return 1;
}

/* Whether the rest of the line (up to the end) ends with an operator,
   that is an expression missing its last operand.  */

static int
sn_ends_with_operator ()
{
  const char *p = input_line_pointer;
  int last = 0;

  while (! is_end_of_line[(unsigned char) *p])
    {
      if (*p != ' ' && *p != '\t')
	last = *p;
      p++;
    }
  return last == 0 || strchr ("+-*/%&|^<>(~!", last) != NULL;
}

/* .stabs "STRING",TYPE,OTHER,DESC,VALUE, .stabn TYPE,OTHER,DESC,LABEL
   (WHAT 's' or 'n'), and .stabd.  Only the stabs gcc makes are
   supported: those with a constant (N_GSYM, N_RSYM, N_LSYM, N_PSYM),
   those with an address (N_FUN, N_STSYM, N_LCSYM, N_SO, N_SOL: a
   constant, a symbol or the difference of two, evaluated at the end)
   and the .stabn of N_SLINE, N_LBRAC and N_RBRAC with a label already
   defined.  ps2eeas keeps a backslash in a string but drops the
   character after it.  */

void
s_sn_stab (what)
     int what;
{
  char *string = NULL;
  int blank;
  long type, other, desc;
  enum sn_dvalue vclass = SV_CONST;
  expressionS exp;
  symbolS *sym = NULL;
  struct sn_dsym *s;

  if (what == 'd')
    {
      as_bad (_(".stabd not supported"));
      sn_dskip_line ();
      return;
    }
  SKIP_WHITESPACE ();
  if (what == 's')
    {
      char *p, *q;

      if (*input_line_pointer != '"')
	{
	  as_bad (_("String expected"));
	  sn_dskip_line ();
	  return;
	}
      p = input_line_pointer + 1;
      string = q = xmalloc (strlen (p) + 1);
      while (*p != '"')
	{
	  if (*p == '\n' || *p == 0)
	    {
	      as_bad (_("Unterminated string"));
	      free (string);
	      input_line_pointer = p;
	      sn_dskip_line ();
	      return;
	    }
	  if (*p == '\\')
	    {
	      *q++ = *p++;
	      if (*p != '\n' && *p != 0)
		p++;
	    }
	  else
	    *q++ = *p++;
	}
      *q = 0;
      /* ps2eeas wants the comma right after the string.  */
      blank = sn_blank_after (p);
      sn_cut_line (p);
      input_line_pointer = p + 1;
      if (*input_line_pointer != ',' || blank)
	{
	  as_bad (_("Missing / misplaced comma"));
	  free (string);
	  sn_dskip_line ();
	  return;
	}
      input_line_pointer++;
    }
  if (! sn_stab_number (&type, 0)
      || ! sn_stab_number (&other, 0)
      || ! sn_stab_number (&desc, 0))
    {
      free (string);
      sn_dskip_line ();
      return;
    }
  if (what == 'n')
    {
      char *name;
      int c;

      if (type != N_SLINE && type != N_LBRAC && type != N_RBRAC)
	{
	  as_bad (_("Unsupported stabn type %lx"), (unsigned long) type);
	  sn_dskip_line ();
	  return;
	}
      SKIP_WHITESPACE ();
      if (! is_name_beginner ((unsigned char) *input_line_pointer))
	{
	  as_bad (_("Illegal name specified"));
	  sn_dskip_line ();
	  return;
	}
      name = input_line_pointer;
      c = get_symbol_end ();
      sym = symbol_find (name);
      *input_line_pointer = c;
      if (sym == NULL || ! S_IS_DEFINED (sym))
	{
	  as_bad (_("Name is not a label"));
	  sn_dskip_line ();
	  return;
	}
    }
  else
    {
      switch (type)
	{
	case N_GSYM: case N_RSYM: case N_LSYM: case N_PSYM:
	  if (sn_ends_with_operator ())
	    {
	      as_bad (_("Unexpected end of line in expression"));
	      free (string);
	      sn_dskip_line ();
	      return;
	    }
	  expression (&exp);
	  if (exp.X_op != O_constant || sn_float_seen)
	    {
	      as_bad (_("Constant integer expression required"));
	      free (string);
	      sn_dskip_line ();
	      return;
	    }
	  vclass = SV_CONST;
	  break;

	case N_FUN: case N_STSYM: case N_LCSYM: case N_SO: case N_SOL:
	  {
	    char *start;

	    SKIP_WHITESPACE ();
	    if (sn_ends_with_operator ())
	      {
		as_bad (_("Unexpected end of line in expression"));
		free (string);
		sn_dskip_line ();
		return;
	      }
	    /* NAME or NAME-NAME.  */
	    start = input_line_pointer;
	    vclass = SV_BAD;
	    if (is_name_beginner ((unsigned char) *input_line_pointer))
	      {
		char *name = input_line_pointer;
		int c = get_symbol_end ();

		memset (&exp, 0, sizeof exp);
		exp.X_op = O_symbol;
		exp.X_add_symbol = sn_dsnap (symbol_find_or_make (name));
		*input_line_pointer = c;
		SKIP_WHITESPACE ();
		if (*input_line_pointer == '-')
		  {
		    input_line_pointer++;
		    SKIP_WHITESPACE ();
		    if (is_name_beginner ((unsigned char) *input_line_pointer))
		      {
			name = input_line_pointer;
			c = get_symbol_end ();
			exp.X_op = O_subtract;
			exp.X_op_symbol
			  = sn_dsnap (symbol_find_or_make (name));
			*input_line_pointer = c;
			SKIP_WHITESPACE ();
			if (is_end_of_line[(unsigned char) *input_line_pointer])
			  vclass = SV_EXPR;
		      }
		  }
		else if (is_end_of_line[(unsigned char) *input_line_pointer])
		  vclass = SV_EXPR;
	      }
	    if (vclass == SV_BAD)
	      {
		input_line_pointer = start;
		expression (&exp);
		if (exp.X_op == O_constant)
		  vclass = SV_ABS;
	      }
	  }
	  break;
	default:
	  as_bad (_("Unsupported stabs type %lx"), (unsigned long) type);
	  free (string);
	  sn_dskip_line ();
	  return;
	}
    }
  SKIP_WHITESPACE ();
  if (! is_end_of_line[(unsigned char) *input_line_pointer])
    {
      as_bad (_("Unexpected text at end of line"));
      free (string);
      sn_dskip_line ();
      return;
    }
  input_line_pointer++;

  sn_dneed_file ();
  if (! sn_stabs_seen)
    {
      sn_stabs_seen = 1;
      sn_dadd (SD_MARK);
    }
  if (what == 'n')
    {
      s = sn_dadd (type == N_SLINE ? SD_SLINE : SD_BRAC);
      s->sym = sym;
      s->exp.X_add_symbol = sn_dsnap (sym);
      s->type = type;
      s->desc = desc;
    }
  else
    {
      s = sn_dadd (SD_STAB);
      s->name = string;
      s->type = type;
      s->vclass = vclass;
      s->exp = exp;
      if (vclass == SV_CONST || vclass == SV_ABS)
	s->value = exp.X_add_number;
      as_where (&s->file, &s->line);
    }
}

/* The type and class of a local symbol in SEG.  */

static void
sn_dclass (seg, st, sc)
     segT seg;
     int *st, *sc;
{
  const char *name = segment_name (seg);

  *st = stStatic;
  if (seg == absolute_section)
    *sc = scAbs;
  else if (strcmp (name, ".text") == 0)
    {
      *st = stLabel;
      *sc = scText;
    }
  else if (strcmp (name, ".data") == 0)
    *sc = scData;
  else if (strcmp (name, ".bss") == 0)
    *sc = scBss;
  else if (strcmp (name, ".sdata") == 0)
    *sc = scSData;
  else if (strcmp (name, ".sbss") == 0)
    *sc = scSBss;
  else if (strcmp (name, ".rodata") == 0)
    *sc = scRData;
  else
    *sc = scNil;
}

/* In the second pass: the values of the stabs with an address.  Only
   the last that cannot be evaluated is reported.  With .mdebug, a
   symbol set to another ("f = _f") is an error: ps2eeas cannot write
   it there.  */

void
sn_mdebug_check ()
{
  int i, j;
  struct sn_dsym *bad = NULL;
  symbolS *symp;

  if (! sn_mdebug_wanted ())
    return;
  for (symp = symbol_rootP; symp != NULL; symp = symbol_next (symp))
    if (symp->sn_alias != NULL
	&& S_GET_SEGMENT (symp) != absolute_section
	&& S_GET_SEGMENT (symp) != reg_section)
      {
	char *file;
	unsigned int line;

	sn_last_fixup_line (&file, &line);
	as_bad_where (file, line,
		      _("Symbol %s, set to another symbol, cannot be \
written to .mdebug"),
		      S_GET_NAME (symp));
	return;
      }

  for (i = 0; i < sn_ndfiles; i++)
    for (j = 0; j < sn_dfiles[i].nsyms; j++)
      {
	struct sn_dsym *s = &sn_dfiles[i].syms[j];
	symbolS *a, *b;

	if (s->kind != SD_STAB)
	  continue;
	if (s->vclass == SV_CONST)
	  {
	    s->st = stNil;
	    s->sc = scNil;
	  }
	else if (s->vclass == SV_ABS)
	  {
	    s->st = stStatic;
	    s->sc = scAbs;
	  }
	else
	  {
	    a = s->exp.X_add_symbol;
	    b = s->exp.X_op == O_subtract ? s->exp.X_op_symbol : NULL;
	    if (s->vclass == SV_BAD
		|| ! S_IS_DEFINED (a) || S_IS_COMMON (a)
		|| (b != NULL
		    && (! S_IS_DEFINED (b) || S_IS_COMMON (b)
			|| S_GET_SEGMENT (a) != S_GET_SEGMENT (b))))
	      {
		bad = s;
		continue;
	      }
	    if (b != NULL)
	      {
		s->value = S_GET_VALUE (a) - S_GET_VALUE (b);
		s->st = stStatic;
		s->sc = scAbs;
	      }
	    else
	      {
		s->value = S_GET_VALUE (a);
		sn_dclass (S_GET_SEGMENT (a), &s->st, &s->sc);
	      }
	  }
	/* The end of a function or of a source file.  */
	if (s->name[0] == 0
	    && (s->type == N_FUN || s->type == N_SO || s->type == N_SOL))
	  s->st = s->sc = 0;
      }
  if (bad != NULL)
    as_bad_where (bad->file, bad->line,
		  _("Could not calculate value for stab record"));
}

/* The line numbers of procedure P, encoded as GNU's ecoff.c does (one
   byte delta << 4 | count - 1 for a delta of -7 to 7, else 0x80 |
   count - 1 and a 16-bit big-endian delta; a count above 16 first
   takes entries of 16 with delta 0), at the end of M's line table.
   Sets *LOW and *HIGH to the first and last line (the line of .end
   without any).  A line in another section than the procedure is
   left out (ps2eeas writes a negative count there).  */

static void
sn_mdebug_lines (m, p, low, high)
     struct sn_mdebug *m;
     struct sn_dproc *p;
     long *low;
     long *high;
{
  segT seg = S_GET_SEGMENT (p->ent);
  long prev = -1;
  int i;

  *low = *high = p->end_line;
  for (i = 0; i < p->nlines; i++)
    {
      struct sn_dline *l = &p->lines[i];
      long addr = l->frag->fr_address + l->off;
      long next = S_GET_VALUE (p->end);
      long count, delta;
      int j;
      unsigned char b[3];

      if (l->seg != seg)
	continue;
      for (j = i + 1; j < p->nlines; j++)
	if (p->lines[j].seg == seg)
	  {
	    next = p->lines[j].frag->fr_address + p->lines[j].off;
	    break;
	  }
      count = (next - addr) / 4;
      if (count <= 0)
	continue;
      if (prev < 0)
	{
	  *low = l->line;
	  prev = l->line;
	}
      *high = l->line;
      delta = (long) l->line - prev;
      prev = l->line;
      for (; count > 16; count -= 16)
	{
	  b[0] = 0x0f;
	  sn_put (&m->line, b, 1);
	}
      if (delta >= -7 && delta <= 7)
	{
	  b[0] = ((delta << 4) | (count - 1)) & 0xff;
	  sn_put (&m->line, b, 1);
	}
      else
	{
	  b[0] = 0x80 | (count - 1);
	  b[1] = (delta >> 8) & 0xff;
	  b[2] = delta & 0xff;
	  sn_put (&m->line, b, 3);
	}
    }
}

static void
sn_dsymr (b, iss, value, st, sc, index)
     struct sn_buf *b;
     unsigned long iss;
     long value;
     int st, sc;
     unsigned long index;
{
  sn_put32 (b, iss);
  sn_put32 (b, value);
  sn_put32 (b, (st & 0x3f) | ((sc & 0x1f) << 6) | ((index & 0xfffff) << 12));
}

/* The local tables: symbols, strings, aux entries, procedures and file
   descriptors.  Sets the sn_dindex of the symbols that get a local
   symbol.  */

void
sn_mdebug_locals (m)
     struct sn_mdebug *m;
{
  int fi, i;

  for (fi = 0; fi < sn_ndfiles; fi++)
    {
      struct sn_dfile *f = &sn_dfiles[fi];
      unsigned long isymbase = m->nsym;
      unsigned long issbase = m->ss.len;
      unsigned long ipdfirst = m->npdr;
      unsigned long sym_off = m->sym.len;
      unsigned long ilinebase = m->line.len;
      valueT adr = S_GET_VALUE (f->adr);

      sn_put (&m->ss, "", 1);
      for (i = 0; i < f->nsyms; i++)
	{
	  struct sn_dsym *s = &f->syms[i];
	  struct sn_dproc *p = s->proc >= 0 ? &sn_dprocs[s->proc] : NULL;
	  unsigned long rel = m->nsym - isymbase;
	  const char *name = NULL;
	  unsigned long iss = 1;
	  long value = 0;
	  int st = stNil, sc = scNil;
	  unsigned long index = SN_INDEX_NIL;

	  switch (s->kind)
	    {
	    case SD_FILE:
	      name = f->name;
	      st = stFile;
	      sc = scText;
	      index = 0;
	      break;
	    case SD_FILE_END:
	      st = stEnd;
	      sc = scText;
	      index = isymbase;
	      /* The file's stFile: the index after its end.  */
	      {
		unsigned char *w = m->sym.p + sym_off + 8;
		unsigned long v = w[0] | (w[1] << 8) | (w[2] << 16)
				  | ((unsigned long) w[3] << 24);

		v = (v & 0xfff) | ((rel + 1) << 12);
		w[0] = v & 0xff;
		w[1] = (v >> 8) & 0xff;
		w[2] = (v >> 16) & 0xff;
		w[3] = (v >> 24) & 0xff;
	      }
	      break;
	    case SD_MARK:
	      name = "@stabs";
	      sc = scInfo;
	      value = -1;
	      index = SN_MARK_STAB (0);
	      break;
	    case SD_STAB:
	      name = s->name;
	      st = s->st;
	      sc = s->sc;
	      value = s->value;
	      index = SN_MARK_STAB (s->type);
	      break;
	    case SD_SLINE:
	      name = S_GET_NAME (s->sym);
	      st = stLabel;
	      sc = scText;
	      value = S_GET_VALUE (s->exp.X_add_symbol);
	      index = s->desc & 0xfffff;
	      break;
	    case SD_BRAC:
	      name = S_GET_NAME (s->sym);
	      value = S_GET_VALUE (s->exp.X_add_symbol);
	      index = SN_MARK_STAB (s->type);
	      break;
	    case SD_PROC:
	      name = S_GET_NAME (p->sym);
	      st = p->global ? stProc : stStaticProc;
	      sc = scText;
	      p->value = p->defined ? (long) S_GET_VALUE (p->sym) : 0;
	      value = p->value;
	      index = p->aux;
	      p->isym = rel;
	      p->abs_isym = m->nsym;
	      p->iss = m->ss.len - issbase;
	      p->sym->sn_dindex = rel;
	      break;
	    case SD_PROC_END:
	      iss = p->iss;
	      st = stEnd;
	      sc = scText;
	      value = S_GET_VALUE (p->end) - p->value;
	      index = p->abs_isym;
	      sn_dfiles[p->end_file].aux[p->aux] = rel + 1;
	      break;
	    case SD_LABEL:
	      name = S_GET_NAME (s->sym);
	      sn_dclass (S_GET_SEGMENT (s->sym), &st, &sc);
	      value = S_GET_VALUE (s->sym);
	      s->sym->sn_dindex = rel;
	      break;
	    case SD_FILESYM:
	      st = stStatic;
	      sc = scAbs;
	      break;
	    }
	  if (name != NULL)
	    iss = sn_string (&m->ss, name) - issbase;
	  sn_dsymr (&m->sym, iss, value, st, sc, index);
	  m->nsym++;
	}

      for (i = 0; i < f->nprocs; i++)
	{
	  struct sn_dproc *p = &sn_dprocs[f->procs[i]];
	  /* Line numbers only for the input file's own descriptor (no
	     .file).  */
	  long iline = -1, low = -1, high = -1, lineoff = 0;

	  if (f->implicit)
	    {
	      iline = lineoff = m->line.len - ilinebase;
	      sn_mdebug_lines (m, p, &low, &high);
	    }
	  sn_put32 (&m->pdr, S_GET_VALUE (p->ent) - adr);
	  sn_put32 (&m->pdr, p->isym);
	  sn_put32 (&m->pdr, iline);
	  sn_put32 (&m->pdr, p->regmask);
	  sn_put32 (&m->pdr, p->regoffset);
	  sn_put32 (&m->pdr, 0);
	  sn_put32 (&m->pdr, p->fregmask);
	  sn_put32 (&m->pdr, p->fregoffset);
	  sn_put32 (&m->pdr, p->frameoffset);
	  sn_put16 (&m->pdr, p->framereg);
	  sn_put16 (&m->pdr, p->pcreg);
	  sn_put32 (&m->pdr, low);
	  sn_put32 (&m->pdr, high);
	  sn_put32 (&m->pdr, lineoff);
	  m->npdr++;
	}

      sn_put32 (&m->fdr, adr);
      sn_put32 (&m->fdr, 1);
      sn_put32 (&m->fdr, issbase);
      sn_put32 (&m->fdr, m->ss.len - issbase);
      sn_put32 (&m->fdr, isymbase);
      sn_put32 (&m->fdr, m->nsym - isymbase);
      sn_put32 (&m->fdr, ilinebase);
      sn_put32 (&m->fdr, m->line.len - ilinebase);
      sn_put32 (&m->fdr, 0);
      sn_put32 (&m->fdr, 0);
      sn_put16 (&m->fdr, ipdfirst);
      sn_put16 (&m->fdr, m->npdr - ipdfirst);
      sn_put32 (&m->fdr, m->naux);
      sn_put32 (&m->fdr, f->naux);
      sn_put32 (&m->fdr, 0);
      sn_put32 (&m->fdr, 0);
      sn_put32 (&m->fdr, 0);
      sn_put32 (&m->fdr, ilinebase);
      sn_put32 (&m->fdr, m->line.len - ilinebase);
      m->nfdr++;

      for (i = 0; i < f->naux; i++)
	sn_put32 (&m->aux, f->aux[i]);
      m->naux += f->naux;
    }
}

/* The external symbol of SYMP, or of the file symbol NAME if SYMP is
   NULL.  */

void
sn_mdebug_ext (m, symp, name)
     struct sn_mdebug *m;
     symbolS *symp;
     const char *name;
{
  unsigned long iss = sn_string (&m->ssext, name);
  long value = 0;
  int st = stNil, sc = scNil, bits = 0;
  unsigned long index = SN_INDEX_NIL;

  if (symp != NULL
      && (S_IS_EXTERNAL (symp) || S_IS_WEAK (symp)
	  || ! S_IS_DEFINED (symp)))
    {
      st = stGlobal;
      if (S_IS_COMMON (symp))
	{
	  value = S_GET_VALUE (symp);
	  sc = ((long) (int) value <= (long) mips_sn_gp_size ()
		? scSCommon : scCommon);
	}
      else if (! S_IS_DEFINED (symp))
	{
	  if (mips_sn_extern_small (symp))
	    {
	      sc = scSUndefined;
	      value = symp->sn_extern_size;
	    }
	  else
	    sc = scUndefined;
	}
      else
	{
	  int dummy;

	  if (symp->bsym->flags & BSF_FUNCTION)
	    st = stProc;
	  sn_dclass (S_GET_SEGMENT (symp), &dummy, &sc);
	  value = S_GET_VALUE (symp);
	}
      if (symp->sn_dindex >= 0)
	index = symp->sn_dindex;
      if (S_IS_WEAK (symp) && S_IS_DEFINED (symp))
	bits = 4;
    }
  else if (symp != NULL)
    value = S_GET_VALUE (symp);
  sn_put16 (&m->ext, bits);
  sn_put16 (&m->ext, symp != NULL && symp->sn_dfile >= 0 ? symp->sn_dfile : 0);
  sn_dsymr (&m->ext, iss, value, st, sc, index);
  m->next++;
}

/* Write .mdebug at file offset BASE of OUT.  */

void
sn_mdebug_write (m, out, base)
     struct sn_mdebug *m;
     struct sn_buf *out;
     unsigned long base;
{
  unsigned long line_off = base + 0x60;
  unsigned long ilinemax = m->line.len;
  unsigned long pdr_off, sym_off, aux_off, fdr_off, ext_off, ss_off;
  unsigned long ssext_off;

  sn_align (&m->line, 4);
  pdr_off = line_off + m->line.len;
  sym_off = pdr_off + m->pdr.len;
  aux_off = sym_off + m->sym.len;
  fdr_off = aux_off + m->aux.len;
  ext_off = fdr_off + m->fdr.len;
  ss_off = ext_off + m->ext.len;
  sn_align (&m->ss, 4);
  sn_align (&m->ssext, 4);
  ssext_off = ss_off + m->ss.len;

  sn_put16 (out, 0x7009);
  sn_put16 (out, 0x020b);
  sn_put32 (out, ilinemax);
  sn_put32 (out, m->line.len);
  sn_put32 (out, m->line.len ? line_off : 0);
  sn_put32 (out, 0);			/* idnMax */
  sn_put32 (out, 0);			/* cbDnOffset */
  sn_put32 (out, m->npdr);
  sn_put32 (out, m->npdr ? pdr_off : 0);
  sn_put32 (out, m->nsym);
  sn_put32 (out, m->nsym ? sym_off : 0);
  sn_put32 (out, 0);			/* ioptMax */
  sn_put32 (out, 0);			/* cbOptOffset */
  sn_put32 (out, m->naux);
  sn_put32 (out, m->naux ? aux_off : 0);
  sn_put32 (out, m->ss.len);
  sn_put32 (out, m->ss.len ? ss_off : 0);
  sn_put32 (out, m->ssext.len);
  sn_put32 (out, m->ssext.len ? ssext_off : 0);
  sn_put32 (out, m->nfdr);
  sn_put32 (out, m->nfdr ? fdr_off : 0);
  sn_put32 (out, 0);			/* crfd */
  sn_put32 (out, 0);			/* cbRfdOffset */
  sn_put32 (out, m->next);
  sn_put32 (out, m->next ? ext_off : 0);
  sn_put (out, m->line.p, m->line.len);
  sn_put (out, m->pdr.p, m->pdr.len);
  sn_put (out, m->sym.p, m->sym.len);
  sn_put (out, m->aux.p, m->aux.len);
  sn_put (out, m->fdr.p, m->fdr.len);
  sn_put (out, m->ext.p, m->ext.len);
  sn_put (out, m->ss.p, m->ss.len);
  sn_put (out, m->ssext.p, m->ssext.len);
}
