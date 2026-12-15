/* tc-mips-vu0.h -- the VU0 macro instructions of ps2eeas.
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

#ifndef TC_MIPS_VU0_H
#define TC_MIPS_VU0_H

#define SN_TOLOWER(c) tolower ((unsigned char) (c))
#define SN_TOUPPER(c) toupper ((unsigned char) (c))

/* In tc-mips-vu0.c: the operands of the VU0 macro instructions.  */

extern void sn_vu0_ip PARAMS ((struct mips_opcode *, char *, int,
			       struct mips_cl_insn *));
extern int sn_vu0_suffix PARAMS ((const char *, size_t));
extern int sn_vu0_keeps PARAMS ((const char *, size_t, int));
extern int sn_vu0_name PARAMS ((char *, const char *, unsigned int *,
				char **));
extern int sn_cop2_slot PARAMS ((const struct mips_opcode *,
				 const char **));

/* In tc-mips.c: the state of the instruction being read.  */

extern struct hash_control *op_hash;
extern const char *insn_error;
extern char *expr_end;
extern expressionS imm_expr;
extern bfd_reloc_code_real_type imm_reloc;
extern int sn_wide_seen;
extern int sn_two_operands;
extern void my_getExpression PARAMS ((expressionS *, char *));
extern int sn_regnum_ok PARAMS ((const char *, int, int));
extern int sn_gpr_name PARAMS ((char **));

#endif /* TC_MIPS_VU0_H */
