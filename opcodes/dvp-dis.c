/* Instruction printing code for the DVP
   Copyright 1998, 1999 Free Software Foundation, Inc.

   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2, or (at your option)
   any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License along
   with this program; if not, write to the Free Software Foundation, Inc.,
   59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.  */

#include "ansidecl.h"
#include "sysdep.h"
#include "dis-asm.h"
#include "opcode/dvp.h"
#include "elf-bfd.h"
#include "elf/mips.h"
#include "opintl.h"

/* Longest insn that is printed, in words.  */
#define MAX_INSN_WORDS 5

static int read_insn PARAMS ((bfd_vma, disassemble_info *, DVP_INSN *, int));
static void print_operands PARAMS ((dvp_cpu, const dvp_opcode *,
				    const dvp_operand *, DVP_INSN *, bfd_vma,
				    disassemble_info *));
static void print_insn PARAMS ((dvp_cpu, const dvp_opcode *,
				const dvp_operand *, DVP_INSN *, bfd_vma,
				disassemble_info *));
static int print_vu PARAMS ((bfd_vma, disassemble_info *));
static int print_dma PARAMS ((bfd_vma, disassemble_info *));
static int print_vif PARAMS ((bfd_vma, disassemble_info *));
static int print_gif PARAMS ((bfd_vma, disassemble_info *));

/* Return the kind of dvp code (bfd_mach_dvp_*) the symbols INFO is at mark,
   or -1.  Gas puts the mark at the address of the label before the code.
   The symbols are told apart by their value only, so one of another
   section at the same address counts too.  */

int
dvp_info_mach_type (info)
     disassemble_info *info;
{
  int i;

  if (info->flavour != bfd_target_elf_flavour
      || info->symbols == NULL)
    return -1;

  for (i = 0; i < info->num_symbols; ++i)
    {
      asymbol *sym = info->symbols[i];

      if (bfd_asymbol_value (sym) != bfd_asymbol_value (info->symbols[0]))
	break;
      switch (((elf_symbol_type *) sym)->internal_elf_sym.st_other)
	{
	case STO_DVP_DMA : return bfd_mach_dvp_dma;
	case STO_DVP_VIF : return bfd_mach_dvp_vif;
	case STO_DVP_GIF : return bfd_mach_dvp_gif;
	case STO_DVP_VU : return bfd_mach_dvp_vu;
	}
    }
  return -1;
}

/* Print one instruction from PC on INFO->STREAM.
   Return the size of the instruction.  */

int
print_insn_dvp (pc, info)
     bfd_vma pc;
     disassemble_info *info;
{
  int mach = info->mach;
  int sym_mach;

  dvp_opcode_init_tables (0);

  /* A symbol knows better than the user.  */
  sym_mach = dvp_info_mach_type (info);
  if (sym_mach != -1)
    mach = sym_mach;

  switch (mach)
    {
    case bfd_mach_dvp_dma : return print_dma (pc, info);
    case bfd_mach_dvp_vif : return print_vif (pc, info);
    case bfd_mach_dvp_gif : return print_gif (pc, info);
    default : return print_vu (pc, info);
    }
}

/* Read N words at PC into INSN.  Return zero if they can't be read.  */

static int
read_insn (pc, info, insn, n)
     bfd_vma pc;
     disassemble_info *info;
     DVP_INSN *insn;
     int n;
{
  bfd_byte buffer[MAX_INSN_WORDS * 4];
  int i;
  int status = (*info->read_memory_func) (pc, buffer, n * 4, info);

  if (status != 0)
    {
      (*info->memory_error_func) (status, pc, info);
      return 0;
    }
  for (i = 0; i < n; ++i)
    insn[i] = bfd_getl32 (buffer + i * 4);
  return 1;
}

static int
print_vu (pc, info)
     bfd_vma pc;
     disassemble_info *info;
{
  /* The lower instruction has the lower address.  */
  DVP_INSN insn[2];

  if (! read_insn (pc, info, insn, 2))
    return -1;

  print_insn (DVP_VUUP, vu_upper_opcode_lookup_dis (insn[1]), vu_operands,
	      &insn[1], pc, info);
  (*info->fprintf_func) (info->stream, " \t");
  /* With the I bit the lower word is an immediate.  */
  if (insn[1] & 0x80000000)
    {
      const dvp_opcode *loi = vu_lower_opcode_lookup_asm ("loi");

      while (strcmp (loi->mnemonic, "loi") != 0)
	loi = DVP_OPCODE_NEXT_ASM (loi);
      print_operands (DVP_VULO, loi, vu_operands, insn, pc, info);
    }
  else
    print_insn (DVP_VULO, vu_lower_opcode_lookup_dis (insn[0]), vu_operands,
		insn, pc, info);

  return 8;
}

/* The other half of the quadword of a DMA tag holds vif insns.  */

static int
print_dma (pc, info)
     bfd_vma pc;
     disassemble_info *info;
{
  DVP_INSN insn[2];

  if (! read_insn (pc, info, insn, 2))
    return -1;

  print_insn (DVP_DMA, dma_opcode_lookup_dis (insn[0]), dma_operands,
	      insn, pc, info);
  return 8;
}

static int
print_vif (pc, info)
     bfd_vma pc;
     disassemble_info *info;
{
  DVP_INSN insn[MAX_INSN_WORDS];
  dvp_cpu data_cpu;
  int len;

  if (! read_insn (pc, info, insn, 1))
    return -1;

  /* The words of stmask, strow and stcol.  */
  len = vif_insn_len (insn[0], &data_cpu);
  if ((len == 2 || len == 5)
      && ! read_insn (pc, info, insn, len))
    return -1;

  print_insn (DVP_VIF, vif_opcode_lookup_dis (insn[0]), vif_operands,
	      insn, pc, info);

  /* The data of mpg and direct are insns, printed next; those of unpack
     are not.  The operands of stcycl may have changed LEN.  */
  len = vif_insn_len (insn[0], &data_cpu);
  if (data_cpu == DVP_VUUP || data_cpu == DVP_GIF)
    return 4;
  return len * 4;
}

static int
print_gif (pc, info)
     bfd_vma pc;
     disassemble_info *info;
{
  DVP_INSN insn[4];
  int nloop, nregs, type;

  if (! read_insn (pc, info, insn, 4))
    return -1;

  print_insn (DVP_GIF, gif_opcode_lookup_dis (insn[0]), gif_operands,
	      insn, pc, info);

  /* The data are not insns.  */
  nloop = insn[0] & GIF_MAX_NLOOP;
  nregs = (insn[1] >> 28) & 15;
  type = (insn[1] >> 26) & 3;
  switch (type)
    {
    case GIF_PACKED :
      return 16 + nloop * nregs * 16;
    case GIF_REGLIST :
      return 16 + (nloop * nregs * 8 + 15) / 16 * 16;
    case GIF_IMAGE :
      return 16 + nloop * 16;
    }
  return 16;
}

/* Print the insn at INSN, trying the entries of the list OPCODE.  */

static void
print_insn (cpu, opcode, operand_table, insn, pc, info)
     dvp_cpu cpu;
     const dvp_opcode *opcode;
     const dvp_operand *operand_table;
     DVP_INSN *insn;
     bfd_vma pc;
     disassemble_info *info;
{
  for ( ; opcode != NULL; opcode = DVP_OPCODE_NEXT_DIS (opcode))
    {
      const unsigned char *syn;
      int invalid;

      if ((opcode->flags & DVP_OPCODE_IGNORE_DIS) != 0
	  || (insn[opcode->opcode_word] & opcode->mask) != opcode->value)
	continue;

      /* See if any of the operands have extraction functions, and, if they
	 do, make sure the instruction is valid.  */

      dvp_opcode_init_print ();
      invalid = 0;

      for (syn = opcode->syntax; *syn; ++syn)
	{
	  const dvp_operand *operand;

	  if (*syn < 128)
	    continue;
	  operand = operand_table + DVP_OPERAND_INDEX (*syn);
	  if (operand->extract)
	    (*operand->extract) (opcode, operand, 0, insn, &invalid);
	}
      if (invalid)
	continue;

      print_operands (cpu, opcode, operand_table, insn, pc, info);
      return;
    }

  (*info->fprintf_func) (info->stream, _("*unknown*"));
}

/* Print the insn at INSN as OPCODE.  */

static void
print_operands (cpu, opcode, operand_table, insn, pc, info)
     dvp_cpu cpu;
     const dvp_opcode *opcode;
     const dvp_operand *operand_table;
     DVP_INSN *insn;
     bfd_vma pc;
     disassemble_info *info;
{
  void *stream = info->stream;
  fprintf_ftype func = info->fprintf_func;
  const unsigned char *syn;

  (*func) (stream, "%s", opcode->mnemonic);
  for (syn = opcode->syntax; *syn; ++syn)
    {
      const dvp_operand *operand;
      int invalid;
      long value;

      if (*syn < 128)
	{
	  (*func) (stream, "%c", *syn);
	  continue;
	}

      operand = operand_table + DVP_OPERAND_INDEX (*syn);
      if ((operand->flags & DVP_OPERAND_FAKE) != 0 && ! operand->print)
	continue;

      /* Extract the value from the instruction.  */
      if (operand->extract)
	value = (*operand->extract) (opcode, operand, 0, insn, &invalid);
      else if (operand->bits == 32)
	value = insn[operand->word];
      else
	{
	  value = (insn[operand->word] >> operand->shift)
	    & ((1 << operand->bits) - 1);
	  if ((operand->flags & DVP_OPERAND_SIGNED) != 0
	      && (value & (1 << (operand->bits - 1))))
	    value -= 1 << operand->bits;
	}

      /* Print the operand as directed by the flags.  */
      if (operand->print)
	(*operand->print) (opcode, operand, 0, insn, info, value);
      else if (operand->flags & DVP_OPERAND_RELATIVE_BRANCH)
	(*info->print_address_func) (pc + 8 + (value << 3), info);
      else if (operand->flags & DVP_OPERAND_MIPS_ADDRESS)
	(*info->print_address_func) ((bfd_vma) value & 0xffffffff, info);
      else if (operand->flags & (DVP_OPERAND_VU_ADDRESS
				 | DVP_OPERAND_UNPACK_ADDRESS))
	(*func) (stream, "0x%lx", value);
      else if (operand->bits == 32 && (value & 0xffffffff) == 0xffffffff)
	(*func) (stream, "-1");
      else if ((operand->flags & DVP_OPERAND_SIGNED) != 0
	       || (value >= 0 && value < 16))
	(*func) (stream, "%ld", value);
      else
	(*func) (stream, "0x%lx", value);
    }
}
