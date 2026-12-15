/* sn-elf.c -- the ELF objects of ps2eeas.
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

/* The objects of ps2eeas are 32-bit little-endian MIPS ELF files laid
   out as follows:

   - the ELF header; then .symtab, .strtab; then each section with
     contents followed by its relocations; then .reginfo and .shstrtab;
     then the section headers.  Each part starts at a multiple of its
     alignment (a section without file contents takes no room and is
     not aligned).
   - section headers: the null section; the sections that hold
     something (.text, .rodata, .data, .sdata, .sbss, .bss in that
     order, then the others in the order they were created); .symtab,
     .strtab, .shstrtab, .reginfo; a .rel section for each section with
     relocations.  A section's size is a multiple of its alignment.
   - the symbol table: a section symbol for each section, a file
     symbol (the input file's name) when there was no .file directive,
     then every other symbol in the order it was first seen, local and
     global mixed; sh_info counts only the section and file symbols.
   - .reginfo holds the same bytes whatever the input.  */

#include "as.h"
#include "ps2eeas.h"
#include "subsegs.h"
#include "output-file.h"
#include "elf/mips.h"

/* The offset of what comes next in B.  */

static unsigned long
sn_pos (b)
     const struct sn_buf *b;
{
  return b->len + b->skip;
}

/* The contents of SEC, SIZE bytes, next in B.  */

static void
sn_put_section (b, sec, size)
     struct sn_buf *b;
     asection *sec;
     unsigned long size;
{
  b->holes = (struct sn_hole *)
    xrealloc (b->holes, (b->nholes + 1) * sizeof *b->holes);
  b->holes[b->nholes].at = b->len;
  b->holes[b->nholes].sec = sec;
  b->holes[b->nholes].size = size;
  b->nholes++;
  b->skip += size;
}

static void
sn_grow (b, n)
     struct sn_buf *b;
     unsigned long n;
{
  if (b->len + n > b->max)
    {
      b->max = (b->len + n) * 2 + 256;
      b->p = (unsigned char *) xrealloc (b->p, b->max);
    }
}

void
sn_put (b, data, n)
     struct sn_buf *b;
     const void *data;
     unsigned long n;
{
  sn_grow (b, n);
  if (data)
    memcpy (b->p + b->len, data, n);
  else
    memset (b->p + b->len, 0, n);
  b->len += n;
}

void
sn_put32 (b, v)
     struct sn_buf *b;
     unsigned long v;
{
  unsigned char c[4];

  c[0] = v & 0xff;
  c[1] = (v >> 8) & 0xff;
  c[2] = (v >> 16) & 0xff;
  c[3] = (v >> 24) & 0xff;
  sn_put (b, c, 4);
}

void
sn_put16 (b, v)
     struct sn_buf *b;
     unsigned long v;
{
  unsigned char c[2];

  c[0] = v & 0xff;
  c[1] = (v >> 8) & 0xff;
  sn_put (b, c, 2);
}

void
sn_align (b, align)
     struct sn_buf *b;
     unsigned long align;
{
  if (align > 1 && sn_pos (b) % align != 0)
    sn_put (b, NULL, align - sn_pos (b) % align);
}

static void
sn_sym (b, name, value, size, info, shndx)
     struct sn_buf *b;
     unsigned long name, value, size;
     int info;
     unsigned long shndx;
{
  unsigned char c[2];

  sn_put32 (b, name);
  sn_put32 (b, value);
  sn_put32 (b, size);
  c[0] = info;
  c[1] = 0;
  sn_put (b, c, 2);
  sn_put16 (b, shndx);
}

unsigned long
sn_string (b, s)
     struct sn_buf *b;
     const char *s;
{
  unsigned long off = b->len;

  sn_put (b, s, strlen (s) + 1);
  return off;
}

/* The rank of a section in the section header table: the usual
   sections first, in a fixed order.  */

int
sn_rank (name)
     const char *name;
{
  static const char *const order[] =
    { ".text", ".rodata", ".data", ".lit8", ".lit4", ".sdata", ".sbss", ".bss",
      NULL };
  int i;

  for (i = 0; order[i] != NULL; i++)
    if (strcmp (name, order[i]) == 0)
      return i;
  return i;
}

/* Whether NAME is that of one of the usual sections.  */

int
sn_usual_section (name)
     const char *name;
{
  return sn_rank (name) < sn_rank ("");
}

/* Whether a section of the name NAME is written even if it stays
   empty: the usual sections, and .rdata.  */

int
sn_kept_section_name (name)
     const char *name;
{
  return sn_usual_section (name) || strcmp (name, ".rdata") == 0;
}

/* Write the repeated fill of the frag FR to F, a block at a time; 0 if
   that fails.  */

static int
sn_write_fill (f, fr)
     FILE *f;
     fragS *fr;
{
  static char *block;
  static unsigned long block_max;
  unsigned long left, n, k;

  left = (unsigned long) fr->fr_var * (unsigned long) fr->fr_offset;
  /* As many copies as fit in 64 KB, at least one.  */
  n = 0x10000 / fr->fr_var;
  if (n == 0)
    n = 1;
  if (n > (unsigned long) fr->fr_offset)
    n = fr->fr_offset;
  n *= fr->fr_var;
  if (n > block_max)
    {
      block_max = n;
      block = xrealloc (block, block_max);
    }
  for (k = 0; k < n; k += fr->fr_var)
    memcpy (block + k, fr->fr_literal + fr->fr_fix, fr->fr_var);
  for (; left > 0; left -= k)
    {
      k = left < n ? left : n;
      if (fwrite (block, 1, k, f) != k)
	return 0;
    }
  return 1;
}

/* Write the contents of SEC, SIZE bytes, from its frags to F; 0 if
   that fails.  */

static int
sn_write_contents (f, sec, size)
     FILE *f;
     asection *sec;
     unsigned long size;
{
  unsigned long offset = 0;
  fragS *fr;

  for (fr = seg_info (sec)->frchainP->frch_root; fr != NULL;
       fr = fr->fr_next)
    {
      unsigned long k;

      assert (fr->fr_type == rs_fill);
      assert (offset + fr->fr_fix <= size);
      if (fwrite (fr->fr_literal, 1, fr->fr_fix, f) != (size_t) fr->fr_fix)
	return 0;
      offset += fr->fr_fix;
      if (fr->fr_var <= 0 || fr->fr_offset <= 0)
	{
	  if (fr->fr_sn_tail == 0)
	    continue;
	}
      else if (! sn_write_fill (f, fr))
	return 0;
      else
	offset += (unsigned long) fr->fr_var * (unsigned long) fr->fr_offset;
      /* An alignment's fill pattern that does not fit once more pads
	 with its first byte, after the copies that do.  */
      for (k = 0; k < (unsigned long) fr->fr_sn_tail; k++)
	if (putc (fr->fr_literal[fr->fr_fix], f) == EOF)
	  return 0;
      offset += fr->fr_sn_tail;
      assert (offset <= size);
    }
  /* The padding to the section's alignment.  */
  for (; offset < size; offset++)
    if (putc (0, f) == EOF)
      return 0;
  return 1;
}

/* The section header index of the section a symbol belongs to.  */

unsigned long
sn_shndx (sec, secs, nsecs)
     asection *sec;
     struct sn_section *secs;
     int nsecs;
{
  int i;

  if (sec == NULL || bfd_is_und_section (sec))
    return SHN_UNDEF;
  if (bfd_is_abs_section (sec))
    return SHN_ABS;
  if (bfd_is_com_section (sec))
    return strcmp (sec->name, ".scommon") == 0 ? SHN_MIPS_SCOMMON : SHN_COMMON;
  for (i = 0; i < nsecs; i++)
    if (secs[i].sec == sec)
      return i + 1;
  return SHN_UNDEF;
}

/* Before the symbols are resolved: the value the symbol table gives a
   symbol set to a floating point value (the low 32 bits of the
   double) or to a big constant (its most significant 32 bits),
   directly or through other symbols.  */

void
sn_note_table_values ()
{
  symbolS *symp;

  for (symp = symbol_rootP; symp != NULL; symp = symbol_next (symp))
    {
      segT seg = S_GET_SEGMENT (symp);
      expressionS v;

      if ((seg != absolute_section && seg != undefined_section)
	  || symp->sn_reloc_op != 0
	  || ! sn_eval (&symp->sy_value, &v))
	continue;
      if (v.X_op == O_sn_float)
	symp->sn_table_value = (unsigned int) v.X_add_number;
      else if (sn_type (&v) == SN_BIG)
	symp->sn_table_value = (unsigned int) ((valueT) v.X_sn_high >> 32);
      else
	continue;
      symp->sn_table_set = 1;
    }
}

/* Whether SYMP, a local constant, goes into the symbol table all the
   same: one made weak, or given a size or a type (by .lcomm, .size or
   .type before or after it was set with "=").  */

int
sn_kept_constant (symp)
     symbolS *symp;
{
  asymbol *bsym = symp->bsym;

  if (S_GET_SEGMENT (symp) != absolute_section)
    return 0;
  return ((bsym->flags & (BSF_WEAK | BSF_OBJECT | BSF_FUNCTION)) != 0
	  || elf_symbol (bsym)->internal_elf_sym.st_size != 0);
}

/* Whether SYMP goes into the symbol table (beside the section and file
   symbols).  */

static int
sn_symbol_wanted (symp)
     symbolS *symp;
{
  asymbol *bsym = symp->bsym;

  if (bsym->flags & (BSF_SECTION_SYM | BSF_FILE))
    return 0;
  /* Nor do the names of macros and of the variables of .irp.  */
  if (symp->sn_string || sn_is_macro (S_GET_NAME (symp)))
    return 0;
  if (S_GET_SEGMENT (symp) == expr_section
      || S_GET_SEGMENT (symp) == reg_section)
    return 0;
  /* Nor does a symbol set to another, unless it is a constant.  */
  if (symp->sn_alias != NULL && S_GET_SEGMENT (symp) != absolute_section)
    return 0;
  /* A defined name starting with '$' never goes out, even if global.  */
  if (S_IS_DEFINED (symp) && ! S_IS_COMMON (symp)
      && S_GET_NAME (symp)[0] == '$')
    return 0;
  return 1;
}

/* The ELF header, at the start of OUT.  */

static void
sn_header (out, sh_off, shnum, shstrndx)
     struct sn_buf *out;
     unsigned long sh_off;
     int shnum, shstrndx;
{
  struct sn_buf h;

  memset (&h, 0, sizeof h);
  sn_put (&h, "\177ELF\1\1\1", 7);
  sn_put (&h, NULL, 9);
  sn_put16 (&h, ET_REL);
  sn_put16 (&h, EM_MIPS);
  sn_put32 (&h, EV_CURRENT);
  sn_put32 (&h, 0);
  sn_put32 (&h, 0);
  sn_put32 (&h, sh_off);
  sn_put32 (&h, mips_sn_elf_flags ());
  sn_put16 (&h, 52);
  sn_put16 (&h, 0);
  sn_put16 (&h, 0);
  sn_put16 (&h, 40);
  sn_put16 (&h, shnum);
  sn_put16 (&h, shstrndx);
  memcpy (out->p, h.p, 52);
  free (h.p);
}

static void
sn_output (out)
     struct sn_buf *out;
{
#ifdef __GLIBC__
  /* An object of 2 GB or more (".space 0x7fffffff").  */
  FILE *f = fopen64 (out_file_name, FOPEN_WB);
#else
  FILE *f = fopen (out_file_name, FOPEN_WB);
#endif
  unsigned long at = 0;
  int ok = f != NULL;
  int i;

  for (i = 0; ok && i < out->nholes; i++)
    {
      struct sn_hole *h = &out->holes[i];

      ok = (fwrite (out->p + at, 1, h->at - at, f) == h->at - at
	    && sn_write_contents (f, h->sec, h->size));
      at = h->at;
    }
  if (! ok || fwrite (out->p + at, 1, out->len - at, f) != out->len - at
      || fclose (f) != 0)
    as_fatal (_("Can't write %s"), out_file_name);
}

/* The sections written even if empty (space reserved in them, ".space
   0", or named by .section; see obj_elf_section).  */

static segT *sn_kept;
static int sn_nkept, sn_kept_max;

void
sn_keep_section (sec)
     segT sec;
{
  int i;

  for (i = 0; i < sn_nkept; i++)
    if (sn_kept[i] == sec)
      return;
  if (sn_nkept == sn_kept_max)
    {
      sn_kept_max = sn_kept_max * 2 + 8;
      sn_kept = (segT *) xrealloc (sn_kept, sn_kept_max * sizeof (segT));
    }
  sn_kept[sn_nkept++] = sec;
}

/* Set once sn_write_object has left a partial object.  */
int sn_partial_object;

void
sn_write_object ()
{
  struct sn_section *secs;
  int nsecs;
  asection *sec;
  struct sn_buf out, symtab, strtab, shstrtab;
  symbolS *symp;
  unsigned long nlocal, nsyms;
  unsigned long symtab_off, strtab_off, reginfo_off, shstrtab_off, sh_off;
  unsigned long name_symtab, name_strtab, name_shstrtab, name_reginfo;
  unsigned long name_mdebug = 0, mdebug_off = 0, mdebug_size = 0;
  int nrelsecs;
  int failed;
  int *ok;
  int i, j;
  struct sn_mdebug md;
  int mdebug = sn_mdebug_wanted ();

  memset (&md, 0, sizeof md);
  if (mdebug)
    sn_mdebug_locals (&md);

  /* The sections that hold something, in header order.  */
  nsecs = 0;
  secs = (struct sn_section *) xmalloc ((stdoutput->section_count + 1)
					* sizeof (struct sn_section));
  for (sec = stdoutput->sections; sec != NULL; sec = sec->next)
    {
      segment_info_type *seginfo = seg_info (sec);
      flagword fl = bfd_get_section_flags (stdoutput, sec);
      struct sn_section *s;

      if (seginfo == NULL)
	continue;
      if (bfd_section_size (stdoutput, sec) == 0)
	{
	  for (i = 0; i < sn_nkept && sn_kept[i] != sec; i++)
	    ;
	  if (i == sn_nkept)
	    continue;
	}
      s = &secs[nsecs++];
      memset (s, 0, sizeof *s);
      s->sec = sec;
      s->align = 1 << bfd_get_section_alignment (stdoutput, sec);
      s->size = bfd_section_size (stdoutput, sec);
      s->size = (s->size + s->align - 1) & ~(s->align - 1);
      s->type = (fl & SEC_HAS_CONTENTS) || ! (fl & SEC_ALLOC)
		|| (s->size == 0 && (fl & SEC_LOAD))
		? SHT_PROGBITS : SHT_NOBITS;
      if (seginfo->bss)
	s->type = SHT_NOBITS;
      s->flags = 0;
      if (fl & SEC_ALLOC)
	s->flags |= SHF_ALLOC;
      if (! (fl & SEC_READONLY))
	s->flags |= SHF_WRITE;
      if (fl & SEC_CODE)
	s->flags |= SHF_EXECINSTR;
      if (strcmp (sec->name, ".sdata") == 0
	  || strcmp (sec->name, ".sbss") == 0
	  || strcmp (sec->name, ".lit4") == 0
	  || strcmp (sec->name, ".lit8") == 0)
	s->flags |= SHF_MIPS_GPREL;
      s->relocs = sec->orelocation;
      s->nrelocs = sec->reloc_count;
    }
  /* A stable sort by rank.  */
  for (i = 1; i < nsecs; i++)
    for (j = i; j > 0 && sn_rank (secs[j - 1].sec->name)
		 > sn_rank (secs[j].sec->name); j--)
      {
	struct sn_section t = secs[j];
	secs[j] = secs[j - 1];
	secs[j - 1] = t;
      }

  /* The section name table.  */
  memset (&shstrtab, 0, sizeof shstrtab);
  sn_put (&shstrtab, "", 1);
  for (i = 0; i < nsecs; i++)
    secs[i].name = sn_string (&shstrtab, secs[i].sec->name);
  name_symtab = sn_string (&shstrtab, ".symtab");
  name_strtab = sn_string (&shstrtab, ".strtab");
  name_shstrtab = sn_string (&shstrtab, ".shstrtab");
  name_reginfo = sn_string (&shstrtab, ".reginfo");
  if (mdebug)
    name_mdebug = sn_string (&shstrtab, ".mdebug");
  nrelsecs = 0;
  for (i = 0; i < nsecs; i++)
    if (secs[i].nrelocs)
      {
	char *n = xmalloc (strlen (secs[i].sec->name) + 5);

	sprintf (n, ".rel%s", secs[i].sec->name);
	secs[i].rel_name = sn_string (&shstrtab, n);
	free (n);
	nrelsecs++;
      }

  /* The symbol table.  */
  memset (&symtab, 0, sizeof symtab);
  memset (&strtab, 0, sizeof strtab);
  sn_put (&strtab, "", 1);
  sn_put (&symtab, NULL, 16);
  nsyms = 1;
  for (i = 0; i < nsecs; i++)
    {
      sn_sym (&symtab, 0, 0, 0, ELF_ST_INFO (STB_LOCAL, STT_SECTION), i + 1);
      secs[i].sec->symbol->udata.i = nsyms++;
    }
  if (! sn_file_seen)
    {
      sn_sym (&symtab, sn_string (&strtab, sn_input_file ? sn_input_file : ""),
	      0, 0, ELF_ST_INFO (STB_LOCAL, STT_FILE), SHN_ABS);
      nsyms++;
      if (mdebug)
	sn_mdebug_ext (&md, (symbolS *) NULL,
		       sn_input_file ? sn_input_file : "");
    }
  nlocal = nsyms;
  for (symp = symbol_rootP; symp != NULL; symp = symbol_next (symp))
    {
      asymbol *bsym = symp->bsym;
      elf_symbol_type *esym = elf_symbol (bsym);
      unsigned long shndx, value, size;
      int bind, type;

      if (! sn_symbol_wanted (symp))
	continue;
      shndx = sn_shndx (S_GET_SEGMENT (symp), secs, nsecs);
      value = symp->sn_table_set ? symp->sn_table_value : S_GET_VALUE (symp);
      size = esym->internal_elf_sym.st_size;
      if (S_IS_COMMON (symp))
	{
	  size = value;
	  value = esym->internal_elf_sym.st_value;
	  /* Small commons (-G) are SHN_MIPS_SCOMMON: ps2eeas compares
	     the size as a signed number (".comm x,-1" is one).  */
	  if ((long) (int) size <= (long) mips_sn_gp_size ())
	    shndx = SHN_MIPS_SCOMMON;
	}
      if (S_IS_WEAK (symp) && S_IS_DEFINED (symp))
	bind = STB_WEAK;
      else if (S_IS_EXTERNAL (symp) || S_IS_WEAK (symp)
	       || ! S_IS_DEFINED (symp))
	bind = STB_GLOBAL;
      else
	bind = STB_LOCAL;
      /* A common is an object, whatever its .type (".comm x,8; .type
	 x,@function").  */
      if (S_IS_COMMON (symp))
	type = STT_OBJECT;
      else if (bsym->flags & BSF_FUNCTION)
	type = STT_FUNC;
      else if (bsym->flags & BSF_OBJECT)
	type = STT_OBJECT;
      else
	type = STT_NOTYPE;
      /* An undefined symbol has the size of its .extern only.  One in
	 a section left out for being empty keeps its value, size and
	 type (".ent f; f:; .end f").  */
      if (shndx == SHN_UNDEF && ! S_IS_DEFINED (symp))
	{
	  value = 0;
	  size = symp->sn_extern_seen ? symp->sn_extern_size : 0;
	  type = STT_NOTYPE;
	}
      sn_sym (&symtab, sn_string (&strtab, S_GET_NAME (symp)), value, size,
	      ELF_ST_INFO (bind, type), shndx);
      bsym->udata.i = nsyms++;
      if (mdebug)
	sn_mdebug_ext (&md, symp, S_GET_NAME (symp));
    }

  /* After an error in writing a section (the object is not kept), the
     contents of that section and the sections after it are not
     written; an error of a bss section leaves the file as written up
     to it (see below).  */
  ok = sn_finish_second_pass (secs, nsecs);
  if (ok == NULL)
    return;

  /* The file: header, symbols, strings, then the sections.  */
  memset (&out, 0, sizeof out);
  sn_put (&out, NULL, 52);
  sn_align (&out, 4);
  symtab_off = sn_pos (&out);
  sn_put (&out, symtab.p, symtab.len);
  strtab_off = sn_pos (&out);
  sn_put (&out, strtab.p, strtab.len);
  for (i = 0; i < nsecs; i++)
    {
      struct sn_section *s = &secs[i];
      unsigned long k;

      failed = sn_write_failed (s->sec);
      if (s->type == SHT_NOBITS)
	{
	  /* The file as written up to the section, without section
	     headers, is left.  */
	  if (! ok[i])
	    {
	      sn_header (&out, 0, 0, 0);
	      sn_output (&out);
	      sn_partial_object = 1;
	      free (ok);
	      return;
	    }
	  s->offset = sn_pos (&out);
	}
      else
	{
	  sn_align (&out, s->align);
	  if (failed)
	    continue;
	  s->offset = sn_pos (&out);
	  sn_put_section (&out, s->sec, s->size);
	}
      if (failed || s->nrelocs == 0)
	continue;
      sn_align (&out, 4);
      s->rel_offset = sn_pos (&out);
      for (k = 0; k < s->nrelocs; k++)
	{
	  arelent *r = s->relocs[k];
	  asymbol *sym = *r->sym_ptr_ptr;
	  unsigned long index;

	  if (sym->flags & BSF_SECTION_SYM)
	    index = sym->section->symbol->udata.i;
	  else
	    index = sym->udata.i;
	  sn_put32 (&out, r->address);
	  sn_put32 (&out, ELF32_R_INFO (index, r->howto->type));
	}
    }
  sn_align (&out, 4);
  reginfo_off = sn_pos (&out);
  {
    static const unsigned char reginfo[24] =
      { 0xfe, 0xff, 0xff, 0xf3, 0, 0, 0, 0, 0xff, 0xff, 0xff, 0xff,
	0, 0, 0, 0, 0, 0, 0, 0, 0, 0x40, 0, 0 };
    sn_put (&out, reginfo, sizeof reginfo);
  }
  if (mdebug)
    {
      mdebug_off = sn_pos (&out);
      sn_mdebug_write (&md, &out, mdebug_off);
      mdebug_size = sn_pos (&out) - mdebug_off;
    }
  shstrtab_off = sn_pos (&out);
  sn_put (&out, shstrtab.p, shstrtab.len);
  sn_align (&out, 4);
  sh_off = sn_pos (&out);

  /* The section headers.  */
#define SH(name, type, flags, off, size, link, info, align, es)	\
  do {								\
    sn_put32 (&out, name); sn_put32 (&out, type);		\
    sn_put32 (&out, flags); sn_put32 (&out, 0);			\
    sn_put32 (&out, off); sn_put32 (&out, size);		\
    sn_put32 (&out, link); sn_put32 (&out, info);		\
    sn_put32 (&out, align); sn_put32 (&out, es);		\
  } while (0)
  SH (0, 0, 0, 0, 0, 0, 0, 0, 0);
  for (i = 0; i < nsecs; i++)
    SH (secs[i].name, secs[i].type, secs[i].flags, secs[i].offset,
	secs[i].size, 0, 0, secs[i].align, 0);
  SH (name_symtab, SHT_SYMTAB, 0, symtab_off, symtab.len, nsecs + 2,
      nlocal, 4, 16);
  SH (name_strtab, SHT_STRTAB, 0, strtab_off, strtab.len, 0, 0, 1, 0);
  SH (name_shstrtab, SHT_STRTAB, 0, shstrtab_off, shstrtab.len, 0, 0, 1, 0);
  SH (name_reginfo, SHT_MIPS_REGINFO, 0, reginfo_off, 24, 0, 0, 4, 1);
  if (mdebug)
    SH (name_mdebug, SHT_MIPS_DEBUG, 0, mdebug_off, mdebug_size, 0, 0, 4, 1);
  for (i = 0; i < nsecs; i++)
    if (secs[i].nrelocs)
      SH (secs[i].rel_name, SHT_REL, 0, secs[i].rel_offset,
	  secs[i].nrelocs * 8, nsecs + 1, i + 1, 4, 8);
#undef SH

  sn_header (&out, sh_off, nsecs + 5 + (mdebug != 0) + nrelsecs, nsecs + 3);
  sn_output (&out);
  free (ok);
}
