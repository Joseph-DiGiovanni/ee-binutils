/* struct_symbol.h - Internal symbol structure
   Copyright (C) 1987, 92, 93, 94, 95, 1998 Free Software Foundation, Inc.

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

#ifndef __struc_symbol_h__
#define __struc_symbol_h__

#ifdef BFD_ASSEMBLER
/* The BFD code wants to walk the list in both directions.  */
#undef  SYMBOLS_NEED_BACKPOINTERS
#define SYMBOLS_NEED_BACKPOINTERS
#endif

/* our version of an nlist node */
struct symbol
{
#ifndef BFD_ASSEMBLER
  /* The (4-origin) position of sy_name in the symbol table of the object
     file.  This will be 0 for (nameless) .stabd symbols.

     Not used until write_object_file() time. */
  unsigned long sy_name_offset;

  /* What we write in .o file (if permitted).  */
  obj_symbol_type sy_symbol;

  /* The 24 bit symbol number.  Symbol numbers start at 0 and are unsigned. */
  long sy_number;
#else
  /* BFD symbol */
  asymbol *bsym;
#endif

  /* The value of the symbol.  */
  expressionS sy_value;

  /* Forwards and (optionally) backwards chain pointers.  */
  struct symbol *sy_next;
#ifdef SYMBOLS_NEED_BACKPOINTERS
  struct symbol *sy_previous;
#endif /* SYMBOLS_NEED_BACKPOINTERS */

  /* Pointer to the frag this symbol is attached to, if any.
     Otherwise, NULL.  */
  struct frag *sy_frag;

  unsigned int written : 1;
  /* Whether symbol value has been completely resolved (used during
     final pass over symbol table).  */
  unsigned int sy_resolved : 1;
  /* Whether the symbol value is currently being resolved (used to
     detect loops in symbol dependencies).  */
  unsigned int sy_resolving : 1;
  /* Whether the symbol value is used in a reloc.  This is used to
     ensure that symbols used in relocs are written out, even if they
     are local and would otherwise not be.  */
  unsigned int sy_used_in_reloc : 1;

  /* Whether the symbol is used as an operand or in an expression.  
     NOTE:  Not all the backends keep this information accurate;
     backends which use this bit are responsible for setting it when
     a symbol is used in backend routines.  */
  unsigned int sy_used : 1;

  /* This is set if the symbol is defined in an MRI common section.
     We handle such sections as single common symbols, so symbols
     defined within them must be treated specially by the relocation
     routines.  */
  unsigned int sy_mri_common : 1;

  /* ps2eeas: an .extern named the symbol (its size, SN_EXTERN_SIZE, is
     the first .extern's, if SN_EXTERN_SIZED; .size does not change
     it).  */
  unsigned int sn_extern_seen : 1;
  unsigned int sn_extern_sized : 1;
  valueT sn_extern_size;

  /* ps2eeas: the symbol's value has the symbol in it ("x = x + 1"),
     and that has been reported.  */
  unsigned int sn_self_ref_seen : 1;

  /* ps2eeas: the symbol was set ("x = y") to the named symbol SN_ALIAS,
     with SN_ALIAS_ADD if a constant was added to it or subtracted from
     it ("x = y + N", even "x = y + 0").  It is written only if its
     value is a constant; without SN_ALIAS_ADD it stands for SN_ALIAS
     in relocations, with it, its value is a constant if SN_ALIAS's
     is, and cannot be evaluated otherwise.  */
  struct symbol *sn_alias;
  unsigned int sn_alias_add : 1;

  /* ps2eeas: the symbol was set to %lo or %hi (SN_RELOC_LO or
     SN_RELOC_HI) of SN_ALIAS ("x = %lo(y)"), which must be a
     constant.  */
  unsigned int sn_reloc_op : 2;

  /* ps2eeas: the symbol was set with "=" (or .set, .equ).  */
  unsigned int sn_equated : 1;

  /* ps2eeas: the .mdebug file descriptor that was current when the
     symbol was made (-1 if none), and the index of its local .mdebug
     symbol in that file (-1 if none) once the section is built.  */
  int sn_dfile;
  long sn_dindex;

  /* ps2eeas: a .globl named the symbol.  */
  unsigned int sn_globl_seen : 1;

  /* ps2eeas: .irp or .irpc named the symbol, which stands for a string:
     it cannot be used in an expression, nor be a label.  */
  unsigned int sn_string : 1;

  /* ps2eeas: the symbol was set to a floating point value.  */
  unsigned int sn_float : 1;

  /* ps2eeas: in reg_section, the symbol is a floating point register
     ("$f3", or a symbol set to it), not a general one.  */
  unsigned int sn_fpr : 1;

  /* ps2eeas: with SN_TABLE_SET, the value the symbol table gives the
     symbol, set to a floating point value or a big constant (see
     sn_note_table_values).  */
  unsigned int sn_table_set : 1;
  valueT sn_table_value;

  /* ps2eeas: the symbol was set to an expression which cannot be
     evaluated ("y = x * 2"; see sn_check_symbols).  */
  unsigned int sn_no_value : 1;

  /* ps2eeas: the symbol was used in an expression, or named, before it
     was set (".word y; y = x", ".globl y; y = x"; see sn_bad_value).  */
  unsigned int sn_used_first : 1;

  /* ps2eeas: once the symbol is resolved, the symbol to report as
     "Failed to evaluate" for its value (itself, or the first symbol in
     its value whose value cannot be evaluated), or NULL.  */
  struct symbol *sn_bad;

  /* ps2eeas: once the symbol is resolved, O_divide or O_modulus if its
     value has a division or remainder by zero in it, or 0 (see
     sn_div_zero).  */
  int sn_div_zero;

  /* ps2eeas: the expression symbol standing for the value the symbol is
     set to, where it was used before that value could be evaluated:
     setting the symbol again does not change it ("x = y; .word x; x =
     3" is y), using it once it can be evaluated does ("x = y; .word x;
     y = 5; .word x; y = 6" is 5 twice).  SN_NODE marks such a symbol
     for a symbol set to a symbol, whose SN_ALIAS and SN_ALIAS_ADD are
     those of the symbol.  */
  struct symbol *sn_def;
  unsigned int sn_node : 1;

  /* ps2eeas: for an expression symbol, whether adding a constant to
     its value (bit 0) or subtracting one (bit 1) makes no symbol plus
     a constant (see sn_symbol_add_bad), as its value was made.  */
  unsigned int sn_add_bad : 2;

  /* ps2eeas: for an expression symbol of a product or a quotient, its
     operands that are 1 (bit 0 the left, bit 1 the right) or 0 (bits 2
     and 3) once their symbols are known, before they are resolved (see
     sn_note_units).  */
  unsigned int sn_unit : 4;

  /* ps2eeas: for an expression symbol resolved to a label plus an
     offset, the label, which a relocation is against (".word L + x;
     x = 1"; see adjust_reloc_syms).  */
  struct symbol *sn_late_sym;

  /* ps2eeas: resolving the value found a relocation ps2eeas cannot
     represent, in it or in the symbols of its value.  */
  unsigned int sn_late_bad : 1;

#ifdef OBJ_SYMFIELD_TYPE
  OBJ_SYMFIELD_TYPE sy_obj;
#endif

#ifdef TC_SYMFIELD_TYPE
  TC_SYMFIELD_TYPE sy_tc;
#endif

#ifdef TARGET_SYMBOL_FIELDS
  TARGET_SYMBOL_FIELDS
#endif
};

typedef struct symbol symbolS;

#ifndef WORKING_DOT_WORD
struct broken_word
  {
    /* Linked list -- one of these structures per ".word x-y+C"
       expression.  */
    struct broken_word *next_broken_word;
    /* Segment and subsegment for broken word.  */
    segT seg;
    subsegT subseg;
    /* Which frag is this broken word in?  */
    fragS *frag;
    /* Where in the frag is it?  */
    char *word_goes_here;
    /* Where to add the break.  */
    fragS *dispfrag;		/* where to add the break */
    /* Operands of expression.  */
    symbolS *add;
    symbolS *sub;
    offsetT addnum;

    int added;			/* nasty thing happend yet? */
    /* 1: added and has a long-jump */
    /* 2: added but uses someone elses long-jump */

    /* Pointer to broken_word with a similar long-jump.  */
    struct broken_word *use_jump;
  };
extern struct broken_word *broken_words;
#endif /* ndef WORKING_DOT_WORD */

/*
 * Current means for getting from symbols to segments and vice verse.
 * This will change for infinite-segments support (e.g. COFF).
 */
extern const segT N_TYPE_seg[];	/* subseg.c */

#define	SEGMENT_TO_SYMBOL_TYPE(seg)  ( seg_N_TYPE [(int) (seg)] )
extern const short seg_N_TYPE[];/* subseg.c */

#define	N_REGISTER	30	/* Fake N_TYPE value for SEG_REGISTER */

void symbol_clear_list_pointers PARAMS ((symbolS * symbolP));

#ifdef SYMBOLS_NEED_BACKPOINTERS

void symbol_insert PARAMS ((symbolS * addme, symbolS * target,
			    symbolS ** rootP, symbolS ** lastP));
void symbol_remove PARAMS ((symbolS * symbolP, symbolS ** rootP,
			    symbolS ** lastP));

#define symbol_previous(s) ((s)->sy_previous)

#endif /* SYMBOLS_NEED_BACKPOINTERS */

void verify_symbol_chain PARAMS ((symbolS * rootP, symbolS * lastP));
void verify_symbol_chain_2 PARAMS ((symbolS * symP));

void symbol_append PARAMS ((symbolS * addme, symbolS * target,
			    symbolS ** rootP, symbolS ** lastP));

#define symbol_next(s)	((s)->sy_next)

#endif /* __struc_symbol_h__ */

/* end of struc-symbol.h */
