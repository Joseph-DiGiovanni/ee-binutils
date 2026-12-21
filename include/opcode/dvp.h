/* Opcode table for the DVP: the vector units (VU) of the Emotion Engine,
   and the packets of its DMA controller (DMA), VU interfaces (VIF) and GS
   interface (GIF).
   Copyright 1998, 1999 Free Software Foundation, Inc.

This file is part of GAS, the GNU Assembler, GDB, the GNU debugger, and
the GNU Binutils.

GAS/GDB is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 2, or (at your option)
any later version.

GAS/GDB is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.	See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with GAS or GDB; see the file COPYING.	If not, write to
the Free Software Foundation, 59 Temple Place - Suite 330,
Boston, MA 02111-1307, USA.  */

/* The kinds of code.  The upper and lower VU instructions have separate
   opcode tables.  */
typedef enum {
  DVP_UNKNOWN, DVP_DMA, DVP_VIF, DVP_GIF, DVP_VUUP, DVP_VULO
} dvp_cpu;

/* Type to denote a DVP instruction (at least a 32 bit unsigned int).  */
typedef unsigned int DVP_INSN;

/* Maximum number of operands and syntax chars an instruction can have.  */
#define DVP_MAX_OPERANDS 16

typedef struct dvp_opcode {
  char *mnemonic;
  /* The value stored is 128 + operand number.
     This allows ASCII chars to go here as well.  */
  unsigned char syntax[DVP_MAX_OPERANDS];
  DVP_INSN mask, value;		/* recognize insn if (op&mask)==value */
  int opcode_word;		/* the word MASK and VALUE apply to */
  int flags;			/* various flag bits */

/* Values for `flags'.  */

/* This insn is a conditional branch.  */
#define DVP_OPCODE_COND_BRANCH 1
/* The disassembler does not use this entry, another one has the same
   encoding.  */
#define DVP_OPCODE_IGNORE_DIS 2

/* VIF instructions.  */
/* 2 word instruction */
#define VIF_OPCODE_LEN2 0x10
/* 5 word instruction */
#define VIF_OPCODE_LEN5 0x20
/* variable length instruction */
#define VIF_OPCODE_LENVAR 0x40
/* the mpg instruction */
#define VIF_OPCODE_MPG 0x80
/* the direct instruction */
#define VIF_OPCODE_DIRECT 0x100
/* the directhl instruction */
#define VIF_OPCODE_DIRECTHL 0x200
/* the unpack instruction */
#define VIF_OPCODE_UNPACK 0x400

  /* These values are used to optimize assembly and disassembly.  Each insn is
     on a list of related insns (same first letter for assembly, same insn code
     for disassembly).  */
  struct dvp_opcode *next_asm;	/* Next instruction to try during assembly.  */
  struct dvp_opcode *next_dis;	/* Next instruction to try during disassembly.  */

/* Macros to access `next_asm', `next_dis' so users needn't care about the
   underlying mechanism.  */
#define DVP_OPCODE_NEXT_ASM(op) ((op)->next_asm)
#define DVP_OPCODE_NEXT_DIS(op) ((op)->next_dis)
} dvp_opcode;

/* The operand table.  */

typedef struct dvp_operand {
  /* The number of bits in the operand (may be unused for a modifier).  */
  unsigned char bits;

  /* How far the operand is left shifted in its word.  */
  unsigned char shift;

  /* The word of the instruction the operand is in.  */
  unsigned char word;

  /* Various flag bits.  */
  int flags;

/* Values for `flags'.  */

/* This operand is a suffix to the opcode.  */
#define DVP_OPERAND_SUFFIX 1

/* This operand is a relative branch displacement.  The disassembler
   prints these symbolically if possible.  */
#define DVP_OPERAND_RELATIVE_BRANCH 2

/* This operand is a mips address.  The disassembler prints these
   symbolically if possible.  */
#define DVP_OPERAND_MIPS_ADDRESS 4

/* This operand is an address in VU space, in units of 8 bytes.  */
#define DVP_OPERAND_VU_ADDRESS 8

/* This operand is the address of the unpack insn, in units of 16 bytes.  */
#define DVP_OPERAND_UNPACK_ADDRESS 0x10

/* This operand takes signed values (default is unsigned).
   The default was chosen to be unsigned as most fields are unsigned
   (e.g. registers).  */
#define DVP_OPERAND_SIGNED 0x20

/* This operand doesn't really exist.  The program uses these operands
   in special ways by creating parse or insertion functions to have
   arbitrary processing performed during assembly.  Print routines are
   ignored for FAKE operands.  */
#define DVP_OPERAND_FAKE 0x40

/* This operand is a 32 bit floating point number.  */
#define DVP_OPERAND_FLOAT 0x80

/* This operand is the address of the data of a DMA tag.  */
#define DVP_OPERAND_DMA_ADDR 0x100

/* This operand is the address of the next DMA tag.  */
#define DVP_OPERAND_DMA_NEXT 0x200

/* The data of the DMA tag follows it (a FAKE operand).  */
#define DVP_OPERAND_DMA_INLINE 0x400

/* A label used in this operand is relocated by 8 byte units.  */
#define DVP_OPERAND_RELOC_U15_S3 0x800

/* Modifier values.  */

/* The count of the DMA tag was given as `*'.  */
#define DVP_OPERAND_AUTOCOUNT 0x10000

/* The operand is in the word passed, not in word `word'.  This is not in
   any table: gas passes it to insert a fixup.  */
#define DVP_MOD_THIS_WORD 0x20000

/* Sum of all modifier bits.  */
#define DVP_MOD_BITS 0x30000

/* Non-zero if the operand type is really a modifier.  */
#define DVP_MOD_P(X) ((X) & DVP_MOD_BITS)

  /* Parse function.  This is used by the assembler.
     MODS is a list of modifiers preceding the operand in the syntax string.
     If the operand cannot be parsed an error message is stored in ERRMSG,
     otherwise ERRMSG is unchanged.
     A function that leaves *STR alone and doesn't set ERRMSG asks for an
     expression to be parsed.  */
  long (*parse) PARAMS ((const struct dvp_opcode *opcode,
			 const struct dvp_operand *operand,
			 int mods, char **str, const char **errmsg));

  /* Insertion function.  This is used by the assembler.  To insert an
     operand value into an instruction, check this field.

     If it is NULL, execute
         i[o->word] |= (p & ((1 << o->bits) - 1)) << o->shift;
     (I is the instruction which we are filling in, O is a pointer to
     this structure, and OP is the opcode value; this assumes twos
     complement arithmetic).

     If this field is not NULL, then simply call it with the
     instruction and the operand value.  It will overwrite the appropriate
     bits of the instruction with the operand's value.
     MODS is a list of modifiers preceding the operand in the syntax string.
     If the operand value is illegal, *ERRMSG will be set to a warning
     string.  If the operand value is legal, *ERRMSG will be unchanged.
     OPCODE may be NULL, in which case the value isn't known.  This happens
     when applying fixups.  */
  void (*insert) PARAMS ((const struct dvp_opcode *opcode,
			  const struct dvp_operand *operand,
			  int mods, DVP_INSN *insn,
			  long value, const char **errmsg));

  /* Extraction function.  This is used by the disassembler.  To
     extract this operand type from an instruction, check this field.

     If it is NULL, compute
         op = ((i[o->word]) >> o->shift) & ((1 << o->bits) - 1);
	 if ((o->flags & DVP_OPERAND_SIGNED) != 0
	     && (op & (1 << (o->bits - 1))) != 0)
	   op -= 1 << o->bits;
     (I is the instruction, O is a pointer to this structure, and OP
     is the result; this assumes twos complement arithmetic).

     If this field is not NULL, then simply call it with the
     instruction value.  It will return the value of the operand.  *INVALID
     will be set to non-zero if this operand type can not actually be
     extracted from this operand (i.e., the instruction does not match).
     If the operand is valid, *INVALID will not be changed.  */
  long (*extract) PARAMS ((const struct dvp_opcode *opcode,
			   const struct dvp_operand *operand,
			   int mods, DVP_INSN *insn, int *pinvalid));

  /* Print function.  This is used by the disassembler.  */
  void (*print) PARAMS ((const struct dvp_opcode *opcode,
			 const struct dvp_operand *operand,
			 int mods, DVP_INSN *insn,
			 disassemble_info *info, long value));
} dvp_operand;

/* Given an operand entry, return the table index.  */
#define DVP_OPERAND_INDEX(op) ((op) - 128)

/* VU support.  */

/* Positions, masks, and values of various fields used in multiple places
   (the opcode table, the disassembler, GAS).  */
#define VU_SHIFT_DEST 21
#define VU_SHIFT_TREG 16
#define VU_SHIFT_SREG 11
#define VU_SHIFT_DREG 6
#define VU_MASK_REG 31
/* Bits for multiple dest choices.  */
#define VU_DEST_X 8
#define VU_DEST_Y 4
#define VU_DEST_Z 2
#define VU_DEST_W 1
/* Values for a single dest choice.  */
#define VU_SDEST_X 0
#define VU_SDEST_Y 1
#define VU_SDEST_Z 2
#define VU_SDEST_W 3

/* The flag bits of the upper instruction, at bit 27.  */
#define VU_FLAG_I 16
#define VU_FLAG_E 8
#define VU_FLAG_M 4
#define VU_FLAG_D 2
#define VU_FLAG_T 1

extern const dvp_operand vu_operands[];
const dvp_opcode *vu_upper_opcode_lookup_asm PARAMS ((const char *));
const dvp_opcode *vu_lower_opcode_lookup_asm PARAMS ((const char *));
const dvp_opcode *vu_upper_opcode_lookup_dis PARAMS ((DVP_INSN));
const dvp_opcode *vu_lower_opcode_lookup_dis PARAMS ((DVP_INSN));

/* VIF support.  */

/* Instruction flag bits.  M,R,U are only applicable to `unpack'.  */
#define VIF_FLAG_I 1
#define VIF_FLAG_M 2
#define VIF_FLAG_R 4
#define VIF_FLAG_U 8

/* The "mode" operand of the "stmod" insn.  */
#define VIF_MODE_DIRECT 0
#define VIF_MODE_ADD 1
#define VIF_MODE_ADDROW 2

/* Unpack types.  */
typedef enum {
  VIF_UNPACK_S_32 = 0,
  VIF_UNPACK_S_16 = 1,
  VIF_UNPACK_S_8 = 2,
  VIF_UNPACK_V2_32 = 4,
  VIF_UNPACK_V2_16 = 5,
  VIF_UNPACK_V2_8 = 6,
  VIF_UNPACK_V3_32 = 8,
  VIF_UNPACK_V3_16 = 9,
  VIF_UNPACK_V3_8 = 10,
  VIF_UNPACK_V4_32 = 12,
  VIF_UNPACK_V4_16 = 13,
  VIF_UNPACK_V4_8 = 14,
  VIF_UNPACK_V4_5 = 15
} unpack_type;

extern const dvp_operand vif_operands[];
const dvp_opcode *vif_opcode_lookup_asm PARAMS ((const char *));
const dvp_opcode *vif_opcode_lookup_dis PARAMS ((DVP_INSN));

/* Index of the operand gas uses for the length of a variable length insn
   it computes from the data.  */
extern const int vif_operand_datalen_special;
/* Index of the operand for the length given in the insn.  */
extern const int vif_operand_datalen;

/* Expand the vif macro in STR.  The result is a malloc'd string of insns
   separated by newlines, or NULL if STR is not a macro.  */
char *vif_expand_macro PARAMS ((const char *));

/* Return length, in 32 bit words, of the vif insn INSN, including its data,
   and the kind of the data in *PCPU.  */
int vif_insn_len PARAMS ((DVP_INSN, dvp_cpu *));

/* Return the num field, before the 256 -> 0 conversion, of an unpack insn
   of the given type for LEN bytes of data, or -1 if no num gives LEN.  */
int vif_unpack_len_value PARAMS ((unpack_type, int, int, int));

/* The parts of the last insn parsed.  */
/* The address of `mpg', or -1 if `*'.  */
int vif_get_mpgloc PARAMS ((void));
/* The file, or NULL, and the length, or -1 if `*'.  */
void vif_get_var_data PARAMS ((const char **, int *));
/* The operands of the last `stcycl'.  */
void vif_get_wl_cl PARAMS ((int *, int *));

/* DMA support.  */

/* DMA instruction flags.  */
#define DMA_FLAG_PCE0 1
#define DMA_FLAG_PCE1 2
#define DMA_FLAG_INT 4
#define DMA_FLAG_SPR 8

extern const dvp_operand dma_operands[];
extern const int dma_operand_count;
extern const int dma_operand_addr;
const dvp_opcode *dma_opcode_lookup_asm PARAMS ((const char *));
const dvp_opcode *dma_opcode_lookup_dis PARAMS ((DVP_INSN));

/* GIF support.  */

/* The value of the flag field.  */
typedef enum {
  GIF_PACKED, GIF_REGLIST, GIF_IMAGE
} gif_type;

#define GIF_MAX_NLOOP 0x7fff

extern const dvp_operand gif_operands[];
extern const int gif_operand_nloop;
const dvp_opcode *gif_opcode_lookup_asm PARAMS ((const char *));
const dvp_opcode *gif_opcode_lookup_dis PARAMS ((DVP_INSN));

/* The parts of the last gif tag parsed.  */
/* The value of NLOOP, or -1 if not given.  */
int gif_nloop PARAMS ((void));
int gif_nregs PARAMS ((void));

/* Utility fns in dvp-opc.c.  */
void dvp_opcode_init_tables PARAMS ((int));
void dvp_opcode_init_parse PARAMS ((void));
void dvp_opcode_init_print PARAMS ((void));
