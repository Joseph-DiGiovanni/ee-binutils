/* ps2eeas.h -- the interfaces of the ps2eeas code of GAS.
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

#ifndef PS2EEAS_H
#define PS2EEAS_H

/* In as.c: the command line.  */

extern char *sn_input_file;
extern int sn_stdout;
extern int sn_keep_constants;

/* In sn-msg.c: the messages, and the source line they quote.  */

extern int sn_second_pass;
extern void sn_note_line PARAMS ((const char *));
extern int sn_expr_error;
extern int sn_stmt_dead;
extern int sn_statements;
extern void sn_note_statement PARAMS ((const char *));
extern void sn_end_statement PARAMS ((void));
extern void sn_end_line PARAMS ((void));
extern int sn_joins_ahead PARAMS ((void));
extern void sn_line_lower PARAMS ((const char *, const char *));
extern void sn_cut_line PARAMS ((const char *));
extern void sn_abort PARAMS ((void));
extern int sn_after_comma PARAMS ((const char *));
extern int sn_blank_after PARAMS ((const char *));
extern char *sn_written_text PARAMS ((const char *, const char *));
extern const char *sn_source_text PARAMS ((const char *, unsigned int,
					   size_t *));
extern void sn_line_copy PARAMS ((const char *, const char *,
				  const size_t *));
extern int sn_put_in PARAMS ((const char *, size_t));
extern void sn_hold_messages PARAMS ((void));
extern int sn_release_messages PARAMS ((int));
extern void sn_progress PARAMS ((const char *));
extern const char *sn_banner PARAMS ((void));
extern char *sn_full_path PARAMS ((const char *));
extern void sn_message PARAMS ((const char *, unsigned int, const char *,
				const char *));

/* In sn-late.c: the second pass.  */

/* A section of this many bytes or more is not allocated: writing it
   is a write error.  */
#define SN_SPACE_LIMIT 0x80000000UL
/* The bytes of a fill in a bss section above which the second pass
   goes through it (see sn_note_fill).  */
#define SN_BIG_FILL 256
/* The parts of ps2eeas's second pass a message belongs to (see
   sn_defer_messages).  */
#define SN_PATCH 0
#define SN_EVAL 1
#define SN_WRITE 2
struct sn_section;
extern void sn_note_big_space PARAMS ((char *, unsigned int, segT, fragS *,
				       long));
extern void sn_put_float PARAMS ((char *, int, double));
extern int sn_fits_bytes PARAMS ((const expressionS *, int));
extern void sn_note_late_value PARAMS ((fragS *, long, int, expressionS *));
extern void sn_fill_later PARAMS ((fragS *, long, long, int, expressionS *,
				   int));
extern void sn_note_space PARAMS ((int));
extern void sn_note_fill PARAMS ((int));
extern void sn_finish_late_values PARAMS ((void));
extern void sn_late_value_errors PARAMS ((void));
extern void sn_fixup_values PARAMS ((void));
extern int sn_check_symbols PARAMS ((void));
extern void sn_last_fixup_line PARAMS ((char **, unsigned int *));
extern int *sn_finish_second_pass PARAMS ((struct sn_section *, int));
extern int sn_write_failed PARAMS ((asection *));
extern fixS *sn_resolving_fix;
extern void sn_bad_expression PARAMS ((char *, unsigned int));
extern void sn_bad_fixup PARAMS ((fixS *));
extern int sn_deferring;
extern void sn_defer PARAMS ((const char *, unsigned int, const char *,
			      const char *));
extern void sn_defer_messages PARAMS ((void));
extern void sn_at PARAMS ((int, asection *, valueT));
extern void sn_at_fix PARAMS ((int, fixS *, asection *));
extern void sn_at_none PARAMS ((void));
extern int sn_print_messages PARAMS ((void));

/* In sn-elf.c: the object file.  */

/* A section as the object has it.  */
struct sn_section
{
  asection *sec;
  unsigned long type;
  unsigned long flags;
  unsigned long align;
  unsigned long size;
  unsigned long offset;
  unsigned long name;
  arelent **relocs;
  unsigned long nrelocs;
  unsigned long rel_name;
  unsigned long rel_offset;
};

/* The contents of a section left out of an sn_buf (see sn_put_section):
   SIZE bytes at AT in the buffer.  */
struct sn_hole
{
  unsigned long at;
  asection *sec;
  unsigned long size;
};

/* A buffer of LEN bytes, but for the SKIP bytes of the holes in it
   (sections, up to 2 GB, written from their frags by sn_output).  */
struct sn_buf
{
  unsigned char *p;
  unsigned long len;
  unsigned long max;
  unsigned long skip;
  struct sn_hole *holes;
  int nholes;
};

extern void sn_put PARAMS ((struct sn_buf *, const PTR, unsigned long));
extern void sn_put32 PARAMS ((struct sn_buf *, unsigned long));
extern void sn_put16 PARAMS ((struct sn_buf *, unsigned long));
extern void sn_align PARAMS ((struct sn_buf *, unsigned long));
extern unsigned long sn_string PARAMS ((struct sn_buf *, const char *));
extern int sn_rank PARAMS ((const char *));
extern unsigned long sn_shndx PARAMS ((asection *, struct sn_section *,
				       int));
extern int sn_usual_section PARAMS ((const char *));
extern int sn_kept_section_name PARAMS ((const char *));
extern void sn_keep_section PARAMS ((segT));
extern int sn_kept_constant PARAMS ((symbolS *));
extern void sn_note_table_values PARAMS ((void));
extern int sn_partial_object;
extern void sn_write_object PARAMS ((void));

/* In sn-mdebug.c: .mdebug and the stabs.  */

/* The tables of .mdebug, made by sn_mdebug_locals and sn_mdebug_ext,
   placed in the object by sn_write_object.  */
struct sn_mdebug
{
  struct sn_buf line, pdr, sym, aux, fdr, ss, ext, ssext;
  unsigned long npdr, nsym, naux, nfdr, next;
};

extern int sn_debug;
extern int sn_dcur;
extern int sn_file_seen;
extern void sn_dline_statement PARAMS ((void));
extern void sn_mdebug_file PARAMS ((const char *));
extern void sn_mdebug_ent PARAMS ((symbolS *));
extern symbolS *sn_mdebug_proc PARAMS ((void));
extern void sn_mdebug_end PARAMS ((void));
extern void sn_mdebug_frame PARAMS ((int, long, int));
extern void sn_mdebug_mask PARAMS ((int, long, long));
extern void sn_mdebug_finish PARAMS ((void));
extern void s_sn_stab PARAMS ((int));
extern void sn_mdebug_check PARAMS ((void));
extern int sn_mdebug_wanted PARAMS ((void));
extern void sn_mdebug_locals PARAMS ((struct sn_mdebug *));
extern void sn_mdebug_ext PARAMS ((struct sn_mdebug *, symbolS *,
				   const char *));
extern void sn_mdebug_write PARAMS ((struct sn_mdebug *, struct sn_buf *,
				     unsigned long));

/* In frags.c.  */

extern unsigned long sn_bytes;
extern unsigned long sn_fill_frags;
struct frchain;
extern long sn_frag_offset_in PARAMS ((struct frchain *, fragS *));
extern long sn_frag_offset_from PARAMS ((fragS *, long, fragS *));
extern long sn_label_offset PARAMS ((symbolS *));

/* In messages.c.  */

extern void sn_set_errors PARAMS ((int));

/* In input-scrub.c.  */

extern const char *sn_sb_written PARAMS ((int *));

/* In read.c.  */

extern char *buffer_limit;
extern int sn_joined_lines;
extern size_t *sn_join_at;
extern char *sn_join_backslash;
extern int sn_cons_reloc;

/* In sn-read.c: macros, repeats and text substitution.  */

extern void sn_read_begin PARAMS ((void));
extern void sn_record_statement PARAMS ((void));
extern int sn_substitute_statement PARAMS ((void));
extern int sn_try_macro PARAMS ((char *, char *, int));
extern int sn_macro_param_p PARAMS ((const char *));
extern int sn_is_macro PARAMS ((const char *));
extern void s_sn_endr PARAMS ((int));
extern void s_sn_endm PARAMS ((int));

/* In expr.c.  */

extern int sn_float_wanted;
extern int sn_equating;
extern int sn_float_seen;
extern double sn_float_last;
extern void sn_expr_missing PARAMS ((expressionS *));
extern symbolS *sn_new_expr_symbol PARAMS ((expressionS *));

/* In sn-expr.c: the values of expressions.  */

extern int sn_fold_silent;
extern int sn_eval_early;
extern void sn_fold PARAMS ((operatorT, expressionS *, const expressionS *));
extern void sn_zero_divisor PARAMS ((operatorT));
extern int sn_const_is PARAMS ((const expressionS *, int));
extern int sn_add_bad PARAMS ((const expressionS *, int, int));
extern void sn_add_node PARAMS ((expressionS *, operatorT,
				 const expressionS *));
extern void sn_add_const PARAMS ((expressionS *, operatorT,
				  const expressionS *));
extern int sn_eval_symbol PARAMS ((symbolS *, expressionS *));
extern int sn_equate_target PARAMS ((symbolS *, expressionS *));
extern symbolS *sn_def_node PARAMS ((symbolS *));
extern symbolS *sn_register_symbol PARAMS ((const char *, int, valueT));
extern double sn_float_value PARAMS ((const expressionS *));
extern void sn_make_float PARAMS ((expressionS *, double));
extern void sn_to_integer PARAMS ((expressionS *));
extern int sn_float_words PARAMS ((double, unsigned int *));
extern int sn_type PARAMS ((const expressionS *));
extern int sn_big_in PARAMS ((const expressionS *, offsetT, valueT));
extern void sn_unary_big PARAMS ((int, expressionS *));
extern int sn_eval PARAMS ((const expressionS *, expressionS *));
extern void sn_reloc_value PARAMS ((int, expressionS *));
extern valueT sn_reloc_apply PARAMS ((int, valueT));
extern void sn_wrap_reloc PARAMS ((expressionS *));
extern int sn_add_kind PARAMS ((const expressionS *));
extern int sn_symbol_add_bad PARAMS ((symbolS *, int));
extern void sn_note_units PARAMS ((symbolS *, int));
extern int sn_late_big_addend PARAMS ((symbolS *, int));
extern int sn_reloc_nodes PARAMS ((symbolS *, int));
extern int sn_late_bare PARAMS ((symbolS *));
extern double sn_addend PARAMS ((const expressionS *));
extern const char *sn_eval_error PARAMS ((const expressionS *));
extern int sn_fixup_value PARAMS ((const expressionS *, expressionS *,
				   int *));
extern int sn_div_zero_expr PARAMS ((const expressionS *, int));
extern int sn_div_zero PARAMS ((symbolS *, int));
extern int sn_self_referencing PARAMS ((symbolS *, int));
extern symbolS *sn_register_alias PARAMS ((symbolS *));

#endif /* PS2EEAS_H */
