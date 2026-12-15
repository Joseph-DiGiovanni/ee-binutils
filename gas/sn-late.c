/* sn-late.c -- the second pass of ps2eeas.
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
#include "subsegs.h"

#define SN_LATE_ADDR(it) ((valueT) ((it)->frag->fr_address + (it)->where))

/* The floating point values of .float and .double whose expressions
   have symbols not known in the first pass, and the fills of .space and
   .fill (COUNT values of UNIT bytes, SIZE 0) which ps2eeas patches in
   its second pass.  */

struct sn_space;

static void sn_last_patch_line PARAMS ((char **, unsigned int *));
static int sn_patched PARAMS ((fixS *, asection *));
static unsigned long sn_first_data PARAMS ((asection *, unsigned long));
static struct sn_space *sn_note_space_at PARAMS ((int, int, fragS *,
						  valueT));
static void sn_fill_nonzero PARAMS ((struct sn_space *, int));

struct sn_late_value
{
  fragS *frag;
  long where;
  int size;
  long count;
  int unit;
  /* For a fill: of SN_SPACE_LIMIT bytes or more in a section with
     contents (see sn_note_big_space); in a bss section, its note (see
     sn_note_fill).  */
  int big;
  struct sn_space *bss;
  expressionS exp;
  segT seg;
  char *file;
  unsigned int line;
  const char *error;		/* found by sn_finish_late_values */
  int zero_op;			/* a division by zero (see sn_div_zero) */
  const char *op_error;		/* an error of an operation in it */
};

static struct sn_late_value *sn_late_values;
static int sn_late_count, sn_late_max;

/* Each .space or fill of SN_SPACE_LIMIT bytes or more in a section
   with contents: such a section is not allocated, and is reported as
   a write error when it comes to be written (see
   sn_print_messages).  The space itself takes no room here.  */
static struct sn_big_space
{
  char *file;
  unsigned int line;
  segT seg;
  fragS *frag;
  long where;
} *sn_big_spaces;
static int sn_nbig_spaces;

void
sn_note_big_space (file, line, seg, frag, where)
     char *file;
     unsigned int line;
     segT seg;
     fragS *frag;
     long where;
{
  struct sn_big_space *s;

  sn_big_spaces = (struct sn_big_space *)
    xrealloc (sn_big_spaces, (sn_nbig_spaces + 1) * sizeof *sn_big_spaces);
  s = &sn_big_spaces[sn_nbig_spaces++];
  s->file = file;
  s->line = line;
  s->seg = seg;
  s->frag = frag;
  s->where = where;
}

/* Set while the messages of the second pass are kept for
   sn_print_messages.  */
int sn_deferring;

void sn_defer PARAMS ((const char *, unsigned int, const char *,
			      const char *));
/* What the messages being kept come from (see sn_at): set by SN_AT,
   the part of the second pass in SN_AT_PART, the place in the order
   the sections are written in SN_AT_ORDER and SN_AT_ADDR; SN_AT_SPACE
   1 for the write error of a big space, 2 for an error after which
   ps2eeas writes nothing more, 3 for one after which it leaves the
   file as written so far (a bss section it cannot write).  */
static int sn_at_set, sn_at_part, sn_at_space;
static unsigned long sn_at_order;
static valueT sn_at_addr;

/* The messages of the second pass, which has three parts: patching
   the values, section by section in the order they are written, by
   address (SN_PATCH); without an error there, evaluating the symbols
   (SN_EVAL); without an error there, writing the sections in that
   order, with their relocations (SN_WRITE), up to a section that
   cannot be allocated.  The errors are found in another order: from
   sn_defer_messages on, the messages are kept, each with the part and
   the place it belongs to (see sn_at), and sn_print_messages prints
   them in the order of the parts.  */

static struct sn_deferred
{
  int part;
  unsigned long order;		/* of the section */
  valueT addr;
  int space;			/* as SN_AT_SPACE */
  const char *file;
  unsigned int line;
  const char *kind;
  char *text;
} *sn_deferred;
static int sn_ndeferred, sn_deferred_size;

void
sn_defer_messages ()
{
  sn_deferring = 1;
  sn_ndeferred = 0;
  sn_at_set = 0;
}

/* The place of section SEC in the order the sections are written, or
   after all of them for NULL.  */

static unsigned long
sn_section_order (sec)
     asection *sec;
{
  if (sec == NULL)
    return ~ (unsigned long) 0;
  return (unsigned long) sn_rank (sec->name) * 0x10000 + sec->index;
}

/* The messages from now on belong to PART, at ADDR in SEC (NULL: after
   all the sections).  */

void
sn_at (part, sec, addr)
     int part;
     asection *sec;
     valueT addr;
{
  sn_at_set = 1;
  sn_at_part = part;
  sn_at_order = sn_section_order (sec);
  sn_at_addr = addr;
  sn_at_space = 0;
}

void
sn_at_fix (part, f, sec)
     int part;
     fixS *f;
     asection *sec;
{
  sn_at (part, sec, f->fx_frag->fr_address + f->fx_where);
}

/* The messages from now on belong where the first fixup or value of
   their line is.  */

void
sn_at_none ()
{
  sn_at_set = 0;
}

void
sn_defer (file, line, kind, text)
     const char *file;
     unsigned int line;
     const char *kind;
     const char *text;
{
  struct sn_deferred *d;

  if (sn_ndeferred == sn_deferred_size)
    {
      sn_deferred_size = sn_deferred_size * 2 + 16;
      sn_deferred = (struct sn_deferred *)
	xrealloc (sn_deferred, sn_deferred_size * sizeof *sn_deferred);
    }
  d = &sn_deferred[sn_ndeferred++];
  d->file = file;
  d->line = line;
  d->kind = kind;
  d->text = xstrdup (text);
  d->space = 0;
  if (sn_at_set)
    {
      d->part = sn_at_part;
      d->order = sn_at_order;
      d->addr = sn_at_addr;
      d->space = sn_at_space;
      return;
    }
  /* Where the first fixup or value of the line is, else with the
     message before.  */
  d->part = SN_WRITE;
  d->order = sn_ndeferred > 1 ? d[-1].order : 0;
  d->addr = sn_ndeferred > 1 ? d[-1].addr : 0;
  if (file != NULL)
    {
      asection *sec;
      int found = 0, i;

      for (sec = stdoutput->sections; sec != NULL; sec = sec->next)
	{
	  segment_info_type *seginfo = seg_info (sec);
	  fixS *f;

	  if (seginfo == NULL)
	    continue;
	  for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
	    if (f->fx_line == line && f->fx_file != NULL
		&& strcmp (f->fx_file, file) == 0)
	      {
		unsigned long order = sn_section_order (sec);
		valueT addr = f->fx_frag->fr_address + f->fx_where;

		if (! found || order < d->order
		    || (order == d->order && addr < d->addr))
		  {
		    d->order = order;
		    d->addr = addr;
		  }
		found = 1;
	      }
	}
      for (i = 0; i < sn_late_count; i++)
	{
	  struct sn_late_value *it = &sn_late_values[i];

	  if (it->line == line && strcmp (it->file, file) == 0)
	    {
	      unsigned long order = sn_section_order (it->seg);
	      valueT addr = it->frag->fr_address + it->where;

	      if (! found || order < d->order
		  || (order == d->order && addr < d->addr))
		{
		  d->order = order;
		  d->addr = addr;
		}
	      found = 1;
	    }
	}
    }
}

/* Whether deferred message A comes before B in a part.  The write error
   of a big space comes before what is at its address (which follows
   it).  */

static int
sn_deferred_before (a, b)
     const struct sn_deferred *a;
     const struct sn_deferred *b;
{
  if (a->part != b->part)
    return a->part < b->part;
  if (a->part == SN_EVAL)
    return 0;
  if (a->order != b->order)
    return a->order < b->order;
  if (a->addr != b->addr)
    return a->addr < b->addr;
  return a->space == 1 && b->space != 1;
}

/* The place, in the order the sections are written, of the first error
   in writing them (or after all of them): ps2eeas writes the contents
   of the sections before it only.  */
static unsigned long sn_write_error_order;

/* Print the messages kept since sn_defer_messages, part by part: those
   of patching the values; without an error there, those of evaluating
   the symbols; without an error there, those of writing the sections,
   up to the write error of the first big space with no error before it
   or an error that ends writing.  Return nonzero if the object is to be
   written: no error but in writing the sections, which got past every
   big space.  */

int
sn_print_messages ()
{
  struct sn_deferred t;
  int i, j, n = sn_ndeferred, errors = 0, write = 1;
  int part;

  sn_deferring = 0;
  sn_at_set = 0;
  sn_write_error_order = ~ (unsigned long) 0;
  /* A stable sort.  */
  for (i = 1; i < n; i++)
    for (j = i; j > 0 && sn_deferred_before (&sn_deferred[j],
					     &sn_deferred[j - 1]); j--)
      {
	t = sn_deferred[j];
	sn_deferred[j] = sn_deferred[j - 1];
	sn_deferred[j - 1] = t;
      }
  for (i = 0, part = SN_PATCH; i < n; i++)
    {
      struct sn_deferred *d = &sn_deferred[i];
      int error = strcmp (d->kind, "error") == 0;

      if (d->part != part)
	{
	  if (errors > 0)
	    {
	      write = 0;
	      break;
	    }
	  part = d->part;
	}
      if (d->space == 1 && errors > 0)
	continue;
      sn_message (d->file, d->line, d->kind, d->text);
      if (error && part == SN_WRITE && errors == 0)
	sn_write_error_order = d->order;
      errors += error;
      if (d->space != 0)
	{
	  if (d->space != 3)
	    write = 0;
	  break;
	}
    }
  if (part != SN_WRITE && errors > 0)
    write = 0;
  for (i = 0; i < n; i++)
    free (sn_deferred[i].text);
  sn_ndeferred = 0;
  return write;
}

/* The floating point value D in SIZE bytes (4, a float; 8, a double)
   at P.  */

void
sn_put_float (p, size, d)
     char *p;
     int size;
     double d;
{
  if (size == 4)
    {
      volatile float f = (float) d;
      unsigned int bits;

      memcpy (&bits, (const void *) &f, 4);
      md_number_to_chars (p, (valueT) bits, 4);
    }
  else
    {
      valueT bits;

      memcpy (&bits, &d, 8);
      md_number_to_chars (p, bits, 8);
    }
}

/* Whether the integer constant V fits N bytes (1, 2, 4 or 8) as ps2eeas
   checks a value put in them: in -2**(8N-1) .. 2**(8N)-1, a big
   constant compared as such (see sn_big_in).  */

int
sn_fits_bytes (v, n)
     const expressionS *v;
     int n;
{
  valueT hibit = (valueT) 1 << (8 * n - 1);
  valueT max = n >= 8 ? ~ (valueT) 0 : (hibit << 1) - 1;
  offsetT min = - (offsetT) (hibit - 1) - 1;

  /* (A floating point value out of the range of 64 bits: see
     sn_to_integer.)  */
  if (v->X_sn_type == SN_BIG && v->X_sn_f128 && v->X_sn_wide)
    return n >= 16;
  if (v->X_sn_type == SN_BIG)
    return sn_big_in (v, min, max);
  return n >= 8 || (v->X_add_number >= min
		    && v->X_add_number <= (offsetT) max);
}

void
sn_note_late_value (frag, where, size, exp)
     fragS *frag;
     long where;
     int size;
     expressionS *exp;
{
  struct sn_late_value *it;

  if (sn_late_count == sn_late_max)
    {
      sn_late_max = sn_late_max * 2 + 16;
      sn_late_values = (struct sn_late_value *)
	xrealloc (sn_late_values, sn_late_max * sizeof *sn_late_values);
    }
  it = &sn_late_values[sn_late_count++];
  it->frag = frag;
  it->where = where;
  it->size = size;
  it->count = 0;
  it->big = 0;
  it->bss = NULL;
  it->exp = *exp;
  it->seg = now_seg;
  it->error = NULL;
  it->zero_op = 0;
  as_where (&it->file, &it->line);
}

/* A fill of COUNT values of UNIT bytes at WHERE in FRAG (the value of
   a fill frag, COUNT 1), its value EXP known only in the second pass;
   BIG if it makes SN_SPACE_LIMIT bytes or more.  In a bss section it
   is gone through as a fill sn_note_fill notes, of zeros unless its
   value is not 0.  */

void
sn_fill_later (frag, where, count, unit, exp, big)
     fragS *frag;
     long where;
     long count;
     int unit;
     expressionS *exp;
     int big;
{
  struct sn_late_value *it;

  sn_note_late_value (frag, where, 0, exp);
  it = &sn_late_values[sn_late_count - 1];
  it->count = count;
  it->unit = unit;
  it->big = big;
  if (count > 0 && seg_info (now_seg)->bss)
    it->bss = sn_note_space_at (0, 1, frag, (valueT) where);
}

/* In the second pass: the values, or for an expression which is not a
   constant, the error ps2eeas gives for a relocation.  */

void
sn_finish_late_values ()
{
  int i;

  for (i = 0; i < sn_late_count; i++)
    {
      struct sn_late_value *it = &sn_late_values[i];
      expressionS v;

      /* An error before the values are patched (see
	 sn_check_symbols).  */
      it->op_error = NULL;
      it->zero_op = sn_div_zero_expr (&it->exp, 0);
      if (it->zero_op != 0)
	continue;
      it->op_error = sn_eval_error (&it->exp);
      if (it->op_error != NULL)
	continue;
      sn_at (SN_PATCH, it->seg, it->frag->fr_address + it->where);
      if (it->size == 0)
	{
	  /* Once for the fill, whatever its length.  */
	  if (! sn_eval (&it->exp, &v))
	    it->error = _("Relocation patch cannot be represented in ELF \
file format");
	  else
	    {
	      long k;
	      /* The high 64 bits of a value of 16 bytes.  */
	      valueT high;

	      if (v.X_op == O_sn_float)
		sn_to_integer (&v);
	      high = (sn_type (&v) == SN_BIG ? (valueT) v.X_sn_high
		      : v.X_add_number < 0 ? ~ (valueT) 0 : 0);
	      if (it->unit != 16 && ! sn_fits_bytes (&v, it->unit))
		it->error = _("Value out of range");
	      else
		for (k = 0; k < it->count; k++)
		  {
		    char *p = it->frag->fr_literal + it->where + k * it->unit;

		    if (it->unit == 16)
		      {
			md_number_to_chars (p, (valueT) v.X_add_number, 8);
			md_number_to_chars (p + 8, high, 8);
		      }
		    else
		      md_number_to_chars (p, (valueT) v.X_add_number,
					  it->unit);
		  }
	      if (it->bss != NULL)
		sn_fill_nonzero (it->bss,
				 v.X_add_number != 0
				 || (it->unit == 16 && high != 0));
	      if (it->big)
		sn_note_big_space (it->file, it->line, it->seg, it->frag,
				   it->where);
	    }
	}
      else if (sn_eval (&it->exp, &v))
	sn_put_float (it->frag->fr_literal + it->where, it->size,
		      sn_float_value (&v));
      else
	it->error = _("Required relocation can't be represented in ELF \
format");
    }
  sn_at_none ();
}

/* In the second pass, before the symbols are resolved: the value of
   each fixup against a symbol that is a constant then, with the types
   of ps2eeas's constants (".dword x; x = 0x80000000" is not sign
   extended, ".word %lo(x); x = 0x80008000" is), for fixup_segment;
   and whether one ps2eeas cannot represent, of the difference of two
   symbols, is not a constant (".word %hi(x) - %hi(x); x:").  */

void
sn_fixup_values ()
{
  asection *sec;
  symbolS *s;

  /* (Of the symbols set to an expression, used or not: "t = bar * z;
     z = 1" is bar.)  */
  for (s = symbol_rootP; s != NULL; s = symbol_next (s))
    sn_note_units (s, 0);
  for (sec = stdoutput->sections; sec != NULL; sec = sec->next)
    {
      segment_info_type *seginfo = seg_info (sec);
      fixS *f;
      expressionS e, v;
      int fl;

      if (seginfo == NULL)
	continue;
      for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
	{
	  if (f->fx_addsy == NULL && f->fx_subsy == NULL)
	    continue;
	  sn_note_units (f->fx_addsy, 0);
	  sn_note_units (f->fx_subsy, 0);
	  if (sn_late_big_addend (f->fx_addsy, 0))
	    f->fx_sn_wide = 1;
	  if (f->fx_sn_orig != NULL)
	    f->fx_sn_bare = sn_late_bare (f->fx_sn_orig);
	  /* Data with %lo or %hi of an expression in its value is worked
	     out now, %lo or %hi of a constant being a constant (".word
	     bar + %lo(z); z = 1" is bar plus 1).  */
	  if (f->tc_fix_data == 4 && f->fx_size != 1
	      && (f->fx_r_type == BFD_RELOC_16 || f->fx_r_type == BFD_RELOC_32
		  || f->fx_r_type == BFD_RELOC_64))
	    {
	      int na = sn_reloc_nodes (f->fx_addsy, 0);
	      int ns = sn_reloc_nodes (f->fx_subsy, 0);

	      if (na >= 0 && ns >= 0 && na + ns > 0)
		f->tc_fix_data = 0;
	    }
	  memset (&e, 0, sizeof e);
	  if (f->fx_addsy == NULL)
	    {
	      e.X_op = O_uminus;
	      e.X_add_symbol = f->fx_subsy;
	    }
	  else
	    {
	      e.X_op = f->fx_subsy != NULL ? O_subtract : O_symbol;
	      e.X_add_symbol = f->fx_addsy;
	      e.X_op_symbol = f->fx_subsy;
	    }
	  e.X_add_number = (offsetT) f->fx_offset;
	  e.X_sn_fadd = f->fx_sn_fadd;
	  e.X_sn_high = f->fx_sn_high;
	  if (f->fx_sn_minus)
	    e.X_sn_add = SN_ADD_MINUS;
	  /* An error of an operation (".word 2 << x; x = 1.5") is
	     reported where the values are patched.  */
	  if (f->fx_addsy != NULL)
	    f->fx_sn_op_error = sn_eval_error (&e);
	  if (f->fx_pcrel)
	    continue;
	  switch (sn_fixup_value (&e, &v, &fl))
	    {
	    case 1:
	      /* A difference keeps its value unless it is a floating
		 point value (".word 1.5 - x; x = 2" is 0) or a big
		 constant (".octa -x; x = 0x123456789abcdef0123").  */
	      if (f->fx_subsy == NULL || fl || sn_type (&v) == SN_BIG)
		{
		  f->fx_sn_typed = f->fx_subsy == NULL ? 1 : 0;
		  f->fx_sn_value = v.X_add_number;
		  f->fx_sn_float = fl;
		  f->fx_sn_fval = v.X_sn_fval;
		  /* A big constant keeps its 128 bits (".octa x; x =
		     0x123456789abcdef0123").  */
		  if (sn_type (&v) == SN_BIG)
		    {
		      f->fx_sn_big = 1;
		      f->fx_sn_wide = v.X_sn_wide;
		      f->fx_sn_value_high = v.X_sn_high;
		    }
		}
	      break;
	    case 0:
	      if (f->fx_subsy == NULL
		  || (f->fx_addsy != NULL
		      && f->tc_fix_data >= 4 && f->tc_fix_data <= 6))
		f->fx_sn_typed = 2;
	      break;
	    }
	}
    }
}

/* The errors sn_finish_late_values found, once the symbols are
   checked (see sn_check_symbols).  */

void
sn_late_value_errors ()
{
  int i;

  for (i = 0; i < sn_late_count; i++)
    if (sn_late_values[i].error != NULL)
      {
	struct sn_late_value *it = &sn_late_values[i];

	/* A fill in a bss section after initialised data is that error
	   instead (see sn_second_pass_section).  */
	if (it->bss != NULL
	    && sn_first_data (it->seg, bfd_section_size (stdoutput, it->seg))
	       < SN_LATE_ADDR (it))
	  continue;
	sn_at (SN_WRITE, it->seg, it->frag->fr_address + it->where);
	as_bad_where (it->file, it->line, "%s", it->error);
      }
  sn_at_none ();
}

/* Whether the value of S has a symbol in it whose value has the symbol
   in it again (marked when it was resolved).  */

static int
sn_refers_self_ref (s, depth)
     symbolS *s;
     int depth;
{
  expressionS *e = &s->sy_value;

  if (s->sn_self_ref_seen)
    return 1;
  if (s->sy_resolved || depth > 64
      || e->X_op == O_constant || e->X_op == O_register
      || e->X_op == O_sn_float || e->X_op == O_illegal
      || e->X_op == O_absent || e->X_op == O_big)
    return 0;
  return ((e->X_add_symbol != NULL
	   && sn_refers_self_ref (e->X_add_symbol, depth + 1))
	  || (e->X_op_symbol != NULL
	      && sn_refers_self_ref (e->X_op_symbol, depth + 1)));
}

/* The sections that have contents info, in the order of the second
   pass: by sn_rank, those of the same rank in the order they were
   made.  The array ends with NULL; the caller frees it.  */

static asection **
sn_sections_in_order ()
{
  asection *sec, **order;
  int rank, maxrank = 0, n = 0;

  for (sec = stdoutput->sections; sec != NULL; sec = sec->next)
    if (sn_rank (sec->name) > maxrank)
      maxrank = sn_rank (sec->name);
  order = (asection **) xmalloc ((stdoutput->section_count + 1)
				 * sizeof *order);
  for (rank = 0; rank <= maxrank; rank++)
    for (sec = stdoutput->sections; sec != NULL; sec = sec->next)
      if (seg_info (sec) != NULL && sn_rank (sec->name) == rank)
	order[n++] = sec;
  order[n] = NULL;
  return order;
}

/* A patch of the second pass: a fixup or a floating point value.  */

struct sn_patch
{
  valueT addr;
  int self_ref;
  int out_of_range;		/* a branch to a label too far after it */
  int zero_op;			/* a division by zero in its value */
  const char *op_error;		/* another error of an operation in it */
  fixS *fix;			/* the fixup, or NULL */
  char *file;
  unsigned int line;
};

/* Whether S is the name of a macro.  */

static int
sn_macro_symbol (s)
     symbolS *s;
{
  return s != NULL && sn_is_macro (S_GET_NAME (s));
}

/* In the second pass, before the values are patched in, the patches of
   each section in the order the sections are written, by address: a
   patch with a symbol set to an expression with itself in it is an
   error at its line, and so is every patch after it; a branch to a
   label of its section after it out of its reach, "Value out of range"
   (one before it is an error of the first pass); a value with a
   division or remainder by zero in it, "Division by zero" or
   "Remainder by zero".  Such a patch is not patched.  Without one, the
   values of the symbols, in the order they were made: the first that
   cannot be evaluated (one of those, one set to a symbol plus an
   offset that is not a constant, one set to another expression of
   symbols which is not a constant, or one with a division by zero in
   it) is an error at the line of the last patch.  Either ends the
   assembly once the values are patched: return nonzero then.  */

int
sn_check_symbols ()
{
  asection *sec;
  asection **order, **s;
  int seen = 0, bad = 0;
  symbolS *symp;
  char *file;
  unsigned int line;

  order = sn_sections_in_order ();
  for (s = order; (sec = *s) != NULL; s++)
    {
      segment_info_type *seginfo = seg_info (sec);
      struct sn_patch *p, t;
      fixS *f;
      int n = 0, i, j;

      for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
	n++;
      p = (struct sn_patch *) xmalloc ((n + sn_late_count + 1) * sizeof *p);
      n = 0;
      for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
	if (sn_patched (f, sec))
	  {
	    p[n].addr = f->fx_frag->fr_address + f->fx_where;
	    p[n].self_ref = ((f->fx_addsy != NULL
			      && sn_refers_self_ref (f->fx_addsy, 0))
			     || (f->fx_subsy != NULL
				 && sn_refers_self_ref (f->fx_subsy, 0)));
	    p[n].out_of_range = 0;
	    if (f->fx_r_type == BFD_RELOC_16_PCREL_S2 && f->fx_addsy != NULL
		&& f->tc_fix_data == 0 && f->fx_subsy == NULL
		&& S_IS_DEFINED (f->fx_addsy)
		&& S_GET_SEGMENT (f->fx_addsy) == sec)
	      {
		offsetT d = ((offsetT) (S_GET_VALUE (f->fx_addsy)
					+ f->fx_offset)
			     - (offsetT) (p[n].addr + 4));

		p[n].out_of_range = d < -0x20000 || d > 0x1ffff;
	      }
	    p[n].zero_op = 0;
	    p[n].op_error = NULL;
	    /* A symbol used before it was named as a macro (".word x;
	       .macro x") has no value.  */
	    if (sn_macro_symbol (f->fx_addsy)
		|| sn_macro_symbol (f->fx_subsy))
	      p[n].op_error = _("Illegal use of macro in expression");
	    else if (! p[n].self_ref)
	      {
		p[n].zero_op = sn_div_zero (f->fx_addsy, 0);
		if (p[n].zero_op == 0)
		  p[n].zero_op = sn_div_zero (f->fx_subsy, 0);
		if (p[n].zero_op == 0)
		  p[n].op_error = f->fx_sn_op_error;
	      }
	    p[n].fix = f;
	    p[n].file = f->fx_file;
	    p[n++].line = f->fx_line;
	  }
      for (i = 0; i < sn_late_count; i++)
	if (sn_late_values[i].seg == sec)
	  {
	    expressionS *e = &sn_late_values[i].exp;

	    p[n].addr = (sn_late_values[i].frag->fr_address
			 + sn_late_values[i].where);
	    p[n].out_of_range = 0;
	    p[n].self_ref = ((e->X_add_symbol != NULL
			      && sn_refers_self_ref (e->X_add_symbol, 0))
			     || (e->X_op_symbol != NULL
				 && sn_refers_self_ref (e->X_op_symbol, 0)));
	    p[n].zero_op = sn_late_values[i].zero_op;
	    p[n].op_error = sn_late_values[i].op_error;
	    p[n].fix = NULL;
	    p[n].file = sn_late_values[i].file;
	    p[n++].line = sn_late_values[i].line;
	  }
      /* A stable sort by address.  */
      for (i = 1; i < n; i++)
	for (j = i; j > 0 && p[j - 1].addr > p[j].addr; j--)
	  {
	    t = p[j];
	    p[j] = p[j - 1];
	    p[j - 1] = t;
	  }
      for (i = 0; i < n; i++)
	{
	  sn_at (SN_PATCH, sec, p[i].addr);
	  if (seen || p[i].self_ref)
	    {
	      as_bad_where (p[i].file, p[i].line,
			    _("Expression is self-referencing. In infinite \
loop."));
	      seen = 1;
	    }
	  else if (p[i].out_of_range)
	    as_bad_where (p[i].file, p[i].line, _("Value out of range"));
	  else if (p[i].zero_op != 0)
	    as_bad_where (p[i].file, p[i].line,
			  p[i].zero_op == O_divide ? _("Division by zero")
			  : _("Remainder by zero"));
	  else if (p[i].op_error != NULL)
	    as_bad_where (p[i].file, p[i].line, "%s", p[i].op_error);
	  else
	    continue;
	  bad = 1;
	  if (p[i].fix != NULL)
	    p[i].fix->fx_sn_failed = 1;
	}
      free (p);
    }
  free (order);
  sn_at_none ();
  if (bad)
    return 1;

  sn_at (SN_EVAL, (asection *) NULL, (valueT) 0);
  for (symp = symbol_rootP; symp != NULL; symp = symbol_next (symp))
    if (symp->sn_self_ref_seen || symp->sn_bad != NULL
	|| symp->sn_div_zero != 0)
      {
	sn_last_patch_line (&file, &line);
	if (symp->sn_self_ref_seen)
	  as_bad_where (file, line,
			_("Expression is self-referencing. In infinite \
loop."));
	else if (symp->sn_bad == NULL)
	  as_bad_where (file, line,
			symp->sn_div_zero == O_divide ? _("Division by zero")
			: _("Remainder by zero"));
	else
	  {
	    char *m = xmalloc (strlen (S_GET_NAME (symp->sn_bad)) + 32);

	    sprintf (m, "Failed to evaluate \"%s\"",
		     S_GET_NAME (symp->sn_bad));
	    as_bad_where (file, line, "%s", m);
	    free (m);
	  }
	sn_at_none ();
	return 1;
      }
  sn_at_none ();
  return 0;
}

/* Whether ps2eeas patches the fixup F of SEC: a reference to a symbol,
   a symbol negated or subtracted from a constant (".word -a", ".word 0
   - a"), a difference of two symbols but of two of SEC neither of which
   comes after F, one it puts in place in its second pass (".word a + 4
   - a"), or a branch to a constant address ("b 0x100").  */

static int
sn_patched (f, sec)
     fixS *f;
     asection *sec;
{
  valueT here;

  if (f->fx_addsy == NULL)
    return f->fx_subsy != NULL || f->fx_pcrel;
  if (f->fx_subsy == NULL || f->tc_fix_data == 4
      || S_GET_SEGMENT (f->fx_addsy) == absolute_section)
    return 1;
  here = f->fx_frag->fr_address + f->fx_where;
  return (S_GET_SEGMENT (f->fx_addsy) != sec
	  || S_GET_SEGMENT (f->fx_subsy) != sec
	  || S_GET_VALUE (f->fx_addsy) > here
	  || S_GET_VALUE (f->fx_subsy) > here);
}

/* The line of the last fixup ps2eeas patches (in the order the sections
   are written), or the line after the last if there is none: the
   current line of its second pass when it writes .mdebug.  */

void
sn_last_fixup_line (file, line)
     char **file;
     unsigned int *line;
{
  asection *sec;
  asection **order, **s;
  fixS *last = NULL;

  order = sn_sections_in_order ();
  for (s = order; (sec = *s) != NULL; s++)
    {
      segment_info_type *seginfo = seg_info (sec);
      fixS *f;

      for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
	if (sn_patched (f, sec))
	  last = f;
    }
  free (order);
  if (last != NULL)
    {
      *file = last->fx_file;
      *line = last->fx_line;
    }
  else
    {
      as_where (file, line);
      ++*line;
    }
}

/* ps2eeas's second pass goes through the sections in header order, and
   through each section's fixups and its space reserved by .space with
   no fill value or by .lcomm, in address order.  Its current line, at
   which it reports the errors of the bss sections, is the line of the
   item it last went through: at first the last item of the input
   (past the end of the input if there is none).  */

struct sn_space
{
  struct sn_space *next;
  segT seg;
  fragS *frag;
  valueT where;
  int pad;
  /* A fill of more than SN_BIG_FILL bytes in a bss section, NONZERO if
     not of zeros (see sn_note_fill).  */
  int fill;
  int nonzero;
  char *file;
  unsigned int line;
};

static struct sn_space *sn_spaces;

/* Note space reserved at the current address; PAD if it is the padding
   before a .lcomm, which only counts if there is some.  */

void
sn_note_space (pad)
     int pad;
{
  sn_note_space_at (pad, 0, frag_now, (valueT) frag_now_fix ());
}

/* Note space reserved at WHERE in FRAG as sn_note_space does, a fill
   (see sn_note_fill) if FILL.  */

static struct sn_space *
sn_note_space_at (pad, fill, frag, where)
     int pad;
     int fill;
     fragS *frag;
     valueT where;
{
  struct sn_space *s = (struct sn_space *) xmalloc (sizeof *s);

  sn_keep_section (now_seg);
  s->next = sn_spaces;
  s->seg = now_seg;
  s->pad = pad;
  s->fill = fill;
  s->nonzero = 0;
  s->frag = frag;
  s->where = where;
  as_where (&s->file, &s->line);
  sn_spaces = s;
  return s;
}

/* Set whether the fill S notes, known in the second pass, is not of
   zeros (see sn_fill_later).  */

static void
sn_fill_nonzero (s, nonzero)
     struct sn_space *s;
     int nonzero;
{
  s->nonzero = nonzero;
}

/* Note a fill of more than SN_BIG_FILL bytes (.fill, .space with a
   value) at the current address of a bss section, NONZERO if not of
   zeros.  ps2eeas's second pass goes through it as through space
   reserved; one not of zeros is "Non zero data in bss section", its
   bytes not initialised data (see sn_second_pass_section).  */

void
sn_note_fill (nonzero)
     int nonzero;
{
  sn_note_space (0);
  sn_spaces->fill = 1;
  sn_spaces->nonzero = nonzero;
}

struct sn_item
{
  valueT addr;
  int space;
  int nonzero;			/* a fill not of zeros (see sn_note_fill) */
  fixS *fix;			/* the fixup, or NULL for space */
  char *file;
  unsigned int line;
};

/* The items of SEC in address order; their number in *N.  */

static struct sn_item *
sn_section_items (sec, n)
     asection *sec;
     int *n;
{
  segment_info_type *seginfo = seg_info (sec);
  struct sn_item *items, t;
  struct sn_space *s, *newer = NULL;
  fixS *f;
  int count = 0, i, j;

  for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
    count++;
  for (s = sn_spaces; s != NULL; s = s->next)
    if (s->seg == sec)
      count++;
  items = (struct sn_item *) xmalloc ((count + 1) * sizeof *items);
  count = 0;
  for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
    {
      items[count].addr = f->fx_frag->fr_address + f->fx_where;
      items[count].space = 0;
      items[count].nonzero = 0;
      items[count].fix = f;
      items[count].file = f->fx_file;
      items[count++].line = f->fx_line;
    }
  /* sn_spaces is newest first.  */
  i = count;
  for (s = sn_spaces; s != NULL; newer = s, s = s->next)
    if (s->seg == sec
	&& ! (s->pad && (newer->frag->fr_address + newer->where
			 == s->frag->fr_address + s->where)))
      {
	items[count].addr = s->frag->fr_address + s->where;
	items[count].space = 1;
	items[count].nonzero = s->nonzero;
	items[count].fix = NULL;
	items[count].file = s->file;
	items[count++].line = s->line;
      }
  for (j = count - 1; i < j; i++, j--)
    {
      t = items[i];
      items[i] = items[j];
      items[j] = t;
    }
  /* A stable sort by address; space reserved comes before a fixup at
     its address, which follows it (".space 0x80000000; .word x", the
     space taking no room here).  */
  for (i = 1; i < count; i++)
    for (j = i; j > 0 && (items[j - 1].addr > items[j].addr
			  || (items[j - 1].addr == items[j].addr
			      && items[j - 1].fix != NULL
			      && items[j].fix == NULL));
	 j--)
      {
	t = items[j];
	items[j] = items[j - 1];
	items[j - 1] = t;
      }
  *n = count;
  return items;
}

/* The line of the last thing ps2eeas patches in its second pass, in
   the order the sections are written: a fixup (see sn_patched), space
   reserved, or a value of .float, .double or .space worked out then;
   or the line after the last if there is none.  */

static void
sn_last_patch_line (file, line)
     char **file;
     unsigned int *line;
{
  asection *sec;
  asection **order, **s;

  as_where (file, line);
  ++*line;
  order = sn_sections_in_order ();
  for (s = order; (sec = *s) != NULL; s++)
    {
      struct sn_item *items, *last = NULL;
      struct sn_late_value *item = NULL;
      int n, i;

      items = sn_section_items (sec, &n);
      for (i = 0; i < n; i++)
	if (items[i].fix == NULL || sn_patched (items[i].fix, sec))
	  last = &items[i];
      for (i = 0; i < sn_late_count; i++)
	if (sn_late_values[i].seg == sec
	    && (item == NULL
		|| (sn_late_values[i].frag->fr_address
		    + sn_late_values[i].where
		    > item->frag->fr_address + item->where)))
	  item = &sn_late_values[i];
      if (item != NULL
	  && (last == NULL
	      || item->frag->fr_address + item->where > last->addr))
	{
	  *file = item->file;
	  *line = item->line;
	}
      else if (last != NULL)
	{
	  *file = last->file;
	  *line = last->line;
	}
      free (items);
    }
  free (order);
}

/* The line of the last item of the input, in the order of the second
   pass.  */

static void
sn_last_item_line (file, line)
     char **file;
     unsigned int *line;
{
  asection *sec;
  asection **order, **s;

  as_where (file, line);
  ++*line;
  order = sn_sections_in_order ();
  for (s = order; (sec = *s) != NULL; s++)
    {
      struct sn_item *items;
      struct sn_late_value *last = NULL;
      int n, i;

      items = sn_section_items (sec, &n);
      if (n > 0)
	{
	  *file = items[n - 1].file;
	  *line = items[n - 1].line;
	}
      /* Or a value of .float or .double worked out then, after it.  */
      for (i = 0; i < sn_late_count; i++)
	if (sn_late_values[i].seg == sec
	    && (n == 0
		|| SN_LATE_ADDR (&sn_late_values[i]) > items[n - 1].addr)
	    && (last == NULL
		|| (SN_LATE_ADDR (&sn_late_values[i])
		    >= SN_LATE_ADDR (last))))
	  last = &sn_late_values[i];
      if (last != NULL)
	{
	  *file = last->file;
	  *line = last->line;
	}
      free (items);
    }
  free (order);
}

/* Whether the fill of frag F is one sn_note_fill noted.  */

static int
sn_big_fill (f)
     fragS *f;
{
  struct sn_space *s;

  for (s = sn_spaces; s != NULL; s = s->next)
    if (s->fill && s->frag == f)
      return 1;
  return 0;
}

/* The offset of the first byte but a zero in SEC, of SIZE bytes, or
   SIZE; a fill sn_note_fill noted does not count.  */

static unsigned long
sn_first_data (sec, size)
     asection *sec;
     unsigned long size;
{
  unsigned long offset = 0;
  fragS *f;
  long i;

  for (f = seg_info (sec)->frchainP->frch_root; f != NULL; f = f->fr_next)
    {
      for (i = 0; i < f->fr_fix; i++)
	if (f->fr_literal[i] != 0)
	  return offset + i;
      offset += f->fr_fix;
      if (f->fr_var > 0 && f->fr_offset != 0)
	{
	  if (! sn_big_fill (f))
	    for (i = 0; i < f->fr_var; i++)
	      if (f->fr_literal[f->fr_fix + i] != 0)
		return offset + i;
	  offset += (unsigned long) f->fr_var * (unsigned long) f->fr_offset;
	}
    }
  return size;
}

/* Go through the items of section S (BSS if it is a bss section).
   Space reserved after something but zeros in a bss section is an
   error, and so is such a section, which cannot be written: return 0
   then.  */

static int
sn_second_pass_section (s, bss, file, line)
     struct sn_section *s;
     int bss;
     char **file;
     unsigned int *line;
{
  struct sn_item *items;
  struct sn_late_value **floats;
  unsigned long size = bss ? s->size : 0;
  unsigned long first = bss ? sn_first_data (s->sec, size) : 0;
  int n, nfloats = 0, i, j, k;

  items = sn_section_items (s->sec, &n);
  /* The values of .float and .double worked out here are gone through
     too, by address (".sbss; .word 1; .double x" is at the .double).  */
  floats = (struct sn_late_value **) xmalloc ((sn_late_count + 1)
					      * sizeof *floats);
  for (i = 0; i < sn_late_count; i++)
    if (sn_late_values[i].seg == s->sec)
      {
	struct sn_late_value *it = &sn_late_values[i];

	for (j = nfloats++; j > 0 && SN_LATE_ADDR (floats[j - 1])
			      > SN_LATE_ADDR (it); j--)
	  floats[j] = floats[j - 1];
	floats[j] = it;
      }
  for (i = 0, k = 0; i < n; i++)
    {
      for (; k < nfloats && SN_LATE_ADDR (floats[k]) < items[i].addr; k++)
	{
	  *file = floats[k]->file;
	  *line = floats[k]->line;
	}
      *file = items[i].file;
      *line = items[i].line;
      sn_at (SN_WRITE, s->sec, items[i].addr);
      if (items[i].space && first < size && first < items[i].addr)
	as_bad_where (*file, *line, _("Initialised data in bss section"));
      else if (items[i].nonzero)
	as_bad_where (*file, *line, _("Non zero data in bss section"));
    }
  for (; k < nfloats; k++)
    {
      *file = floats[k]->file;
      *line = floats[k]->line;
    }
  free (floats);
  free (items);
  sn_at_none ();
  if (first == size)
    return 1;
  sn_at (SN_WRITE, s->sec, ~ (valueT) 0);
  sn_at_space = 3;
  as_bad_where (*file, *line, _("Initialised data in bss section"));
  sn_at_none ();
  return 0;
}

/* ps2eeas cannot write a relocation against a section it does not
   write (an empty one), nor a $gp relative one against a common symbol
   a .globl named: an error at the line of the first such relocation.  */

static void
sn_check_relocs (secs, nsecs)
     struct sn_section *secs;
     int nsecs;
{
  int i;

  for (i = 0; i < nsecs; i++)
    {
      fixS *f;

      for (f = seg_info (secs[i].sec)->fix_root; f != NULL; f = f->fx_next)
	{
	  symbolS *sym = f->fx_addsy;
	  segT seg;

	  if (f->fx_done || sym == NULL)
	    continue;
	  sn_at_fix (SN_WRITE, f, secs[i].sec);
	  seg = S_GET_SEGMENT (sym);
	  if ((sym->bsym->flags & BSF_SECTION_SYM) != 0
	      && sn_shndx (seg, secs, nsecs) == SHN_UNDEF)
	    {
	      /* (An internal error of ps2eeas, after which it writes
		 nothing more.)  */
	      sn_at_space = 2;
	      as_bad_where (f->fx_file, f->fx_line,
			    _("Relocation against the empty section %s"),
			    segment_name (seg));
	      sn_at_none ();
	      return;
	    }
	  if (f->fx_r_type == BFD_RELOC_MIPS_GPREL && S_IS_COMMON (sym)
	      && sym->sn_globl_seen)
	    {
	      as_bad_where (f->fx_file, f->fx_line,
			    _("$gp relative relocation against the common \
symbol %s"),
			    S_GET_NAME (sym));
	      sn_at_none ();
	      return;
	    }
	}
    }
  sn_at_none ();
}

/* "Required relocation can't be represented in ELF format", in the
   second pass, at FILE:LINE: once for a fixup, whether found in it or in
   an expression of its value (sn_resolving_fix, the fixup whose symbols
   are being resolved).  */

fixS *sn_resolving_fix;

static void
sn_bad_relocation (file, line, f)
     char *file;
     unsigned int line;
     fixS *f;
{
  int part = sn_at_part, set = sn_at_set;
  asection *sec;

  if (f != NULL)
    {
      if (f->fx_sn_bad)
	return;
      f->fx_sn_bad = 1;
    }
  /* Found when it comes to write the relocation, at its address (also
     when found in working out its symbols, ".word bar + 0x123456789,
     %hi(x) * 2" gives "Value out of range" first).  */
  if (f != NULL && ! set)
    for (sec = stdoutput->sections; sec != NULL; sec = sec->next)
      {
	segment_info_type *seginfo = seg_info (sec);
	fixS *g;

	if (seginfo == NULL)
	  continue;
	for (g = seginfo->fix_root; g != NULL && g != f; g = g->fx_next)
	  ;
	if (g != NULL)
	  {
	    sn_at_fix (SN_WRITE, f, sec);
	    break;
	  }
      }
  sn_at_part = SN_WRITE;
  as_bad_where (file, line,
		_("Required relocation can't be represented in ELF format"));
  sn_at_part = part;
  if (! set)
    sn_at_none ();
}

void
sn_bad_expression (file, line)
     char *file;
     unsigned int line;
{
  sn_bad_relocation (file, line, sn_resolving_fix);
}

void
sn_bad_fixup (f)
     fixS *f;
{
  sn_bad_relocation (f->fx_file, f->fx_line, f);
}

/* The end of the second pass, once the symbol table is made: the
   checks of the relocations, the write errors of the big spaces, and
   the items of each of the NSECS sections SECS in header order; then
   the messages kept are printed (see sn_print_messages).  Returns,
   for each section, whether it can be written as far as the second
   pass goes, or NULL if no object is to be written.  */

int *
sn_finish_second_pass (secs, nsecs)
     struct sn_section *secs;
     int nsecs;
{
  char *pass_file;
  unsigned int pass_line;
  int *ok;
  int i;

  sn_check_relocs (secs, nsecs);
  /* A section with contents of SN_SPACE_LIMIT bytes or more, which
     is not allocated (see sn_note_big_space).  */
  for (i = 0; i < sn_nbig_spaces; i++)
    {
      struct sn_big_space *b = &sn_big_spaces[i];

      sn_at (SN_WRITE, b->seg, b->frag->fr_address + b->where);
      sn_at_space = 1;
      as_bad_where (b->file, b->line,
		    _("Error writing output file. Disk full?"));
    }
  sn_at_none ();
  sn_last_item_line (&pass_file, &pass_line);
  ok = (int *) xmalloc ((nsecs + 1) * sizeof (int));
  for (i = 0; i < nsecs; i++)
    ok[i] = sn_second_pass_section (&secs[i], secs[i].type == SHT_NOBITS,
				    &pass_file, &pass_line);
  if (! sn_print_messages ())
    {
      free (ok);
      return NULL;
    }
  return ok;
}

/* Whether the contents of SEC are left out of the object: it comes
   at or after the first section that is not written.  */

int
sn_write_failed (sec)
     asection *sec;
{
  return sn_section_order (sec) >= sn_write_error_order;
}
