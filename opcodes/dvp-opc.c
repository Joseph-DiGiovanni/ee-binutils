/* Opcode table for the DVP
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

#include <ctype.h>
#include "ansidecl.h"
#include "sysdep.h"
#include "dis-asm.h"
#include "opcode/dvp.h"
#include "opintl.h"
#include "libiberty.h"

#ifndef NULL
#define NULL 0
#endif

#if defined (__STDC__) || defined (ALMOST_STDC)
#define XCONCAT2(a,b)	a##b
#else
#define XCONCAT2(a,b)	a/**/b
#endif
#define CONCAT2(a,b)	XCONCAT2(a,b)

typedef struct {
  int value;
  const char *name;
} keyword;

/* Return non-zero if CH is a character that may appear in a symbol.  */
#define issymchar(ch) (isalnum ((unsigned char) (ch)) || (ch) == '_')

#define SKIP_BLANKS(var) while (isspace ((unsigned char) *(var))) ++(var)

/* The heads of the parse, insert, extract and print functions of the
   operands.  */

#define PARSE_FN(fn) \
static long \
CONCAT2 (parse_,fn) (opcode, operand, mods, pstr, errmsg) \
     const dvp_opcode *opcode; \
     const dvp_operand *operand; \
     int mods; \
     char **pstr; \
     const char **errmsg;
#define INSERT_FN(fn) \
static void \
CONCAT2 (insert_,fn) (opcode, operand, mods, insn, value, errmsg) \
     const dvp_opcode *opcode; \
     const dvp_operand *operand; \
     int mods; \
     DVP_INSN *insn; \
     long value; \
     const char **errmsg;
#define EXTRACT_FN(fn) \
static long \
CONCAT2 (extract_,fn) (opcode, operand, mods, insn, pinvalid) \
     const dvp_opcode *opcode; \
     const dvp_operand *operand; \
     int mods; \
     DVP_INSN *insn; \
     int *pinvalid;
#define PRINT_FN(fn) \
static void \
CONCAT2 (print_,fn) (opcode, operand, mods, insn, info, value) \
     const dvp_opcode *opcode; \
     const dvp_operand *operand; \
     int mods; \
     DVP_INSN *insn; \
     disassemble_info *info; \
     long value;

/* The word of INSN that OPERAND goes into.  */
#define OPERAND_WORD(insn, operand, mods) \
  ((insn)[((mods) & DVP_MOD_THIS_WORD) ? 0 : (operand)->word])

/* Misc. utilities.  */

/* Scan a symbol and return a pointer to one past the end.  */

static char *
scan_symbol (sym)
     char *sym;
{
  while (*sym && issymchar (*sym))
    ++sym;
  return sym;
}

/* Scan a symbol at *PSTR and look it up in TABLE, whatever its case.
   Return its value and skip it, or return -1 if not found.  */

static int
parse_keyword (table, pstr)
     const keyword *table;
     char **pstr;
{
  const keyword *p;
  char *end = scan_symbol (*pstr);
  size_t len = end - *pstr;

  for (p = table; p->name; ++p)
    if (strlen (p->name) == len && strncasecmp (*pstr, p->name, len) == 0)
      {
	*pstr = end;
	return p->value;
      }
  return -1;
}

/* Print the name of VALUE in TABLE.  */

static void
print_keyword (info, table, value)
     disassemble_info *info;
     const keyword *table;
     int value;
{
  const keyword *p;

  for (p = table; p->name; ++p)
    if (value == p->value)
      break;
  (*info->fprintf_func) (info->stream, "%s", p->name ? p->name : "???");
}

/* Flags are letters in square brackets after the mnemonic.  Bit N of the
   value stands for letter N of LETTERS.  */

static long
parse_flags (letters, pstr, errmsg)
     const char *letters;
     char **pstr;
     const char **errmsg;
{
  char *str = *pstr;
  long flags = 0;

  if (*str != '[')
    return 0;

  for (++str; *str != ']'; ++str)
    {
      const char *p = *str ? strchr (letters, tolower (*str)) : NULL;

      if (p == NULL)
	{
	  *errmsg = _("unknown flag");
	  return 0;
	}
      flags |= 1 << (p - letters);
    }

  *pstr = str + 1;
  return flags;
}

static void
print_flags (info, letters, value)
     disassemble_info *info;
     const char *letters;
     long value;
{
  if (value == 0)
    return;
  (*info->fprintf_func) (info->stream, "[");
  for (; *letters; ++letters, value >>= 1)
    if (value & 1)
      (*info->fprintf_func) (info->stream, "%c", *letters);
  (*info->fprintf_func) (info->stream, "]");
}

/* Macros to put a field's value into the right place.  */

/* value X, B bits, shift S */
#define V(x,b,s) (((x) & ((1 << (b)) - 1)) << (s))

/* VU support.  */

/* Field value macros for both upper and lower instructions.
   These shift a value into the right place in the instruction.  */

/* [FI] T reg field (remember it's V for value, not vector, here).  */
#define VT(x) V ((x), 5, VU_SHIFT_TREG)
/* [FI] S reg field.  */
#define VS(x) V ((x), 5, VU_SHIFT_SREG)
/* [FI] D reg field.  */
#define VD(x) V ((x), 5, VU_SHIFT_DREG)
/* DEST field.  */
#define VDEST(x) V ((x), 4, VU_SHIFT_DEST)

/* Masks for fields in both upper and lower instructions.
   These mask out all bits but the ones for the field in the instruction.  */

#define MT VT (~0)
#define MS VS (~0)
#define MD VD (~0)
#define MDEST VDEST (~0)

/* Upper instruction Value macros.  */

/* Upper REServed two bits next to flag bits.  */
#define VURES(x) V ((x), 2, 25)
/* 4 bit opcode field.  */
#define VUOP4(x) V ((x), 4, 2)
/* 6 bit opcode field.  */
#define VUOP6(x) V ((x), 6, 0)
/* 9 bit opcode field.  */
#define VUOP9(x) V ((x), 9, 2)
/* 11 bit opcode field.  */
#define VUOP11(x) V ((x), 11, 0)

/* Upper instruction field masks.  */
#define MURES VURES (~0)
#define MUOP4 VUOP4 (~0)
#define MUOP6 VUOP6 (~0)
#define MUOP9 VUOP9 (~0)
#define MUOP11 VUOP11 (~0)

/* Lower instruction Value macros.  */

/* 6 bit opcode.  */
#define VLOP6(x) V ((x), 6, 0)
/* 7 bit opcode.  */
#define VLOP7(x) V ((x), 7, 25)
/* 11 bit opcode.  */
#define VLOP11(x) V ((x), 11, 0)
/* 11 bit immediate.  */
#define VLIMM11(x) V ((x), 11, 0)
/* FTF field.  */
#define VLFTF(x) V ((x), 2, 23)
/* FSF field.  */
#define VLFSF(x) V ((x), 2, 21)
/* Upper bit of 12 bit unsigned immediate.  */
#define VLUIMM12TOP(x) V ((x), 1, 21)

/* Lower instruction field masks.  */
#define MLOP6 VLOP6 (~0)
#define MLOP7 VLOP7 (~0)
#define MLOP11 VLOP11 (~0)
#define MLIMM11 VLIMM11 (~0)
#define MLFTF VLFTF (~0)
#define MLFSF VLFSF (~0)
#define MLB24 V (1, 1, 24)
/* 12 bit unsigned immediates are split into two parts, 1 bit and 11 bits.
   The upper 1 bit is part of the `dest' field.  This mask is for the
   other 3 bits of the dest field.  */
#define MLUIMM12UNUSED V (7, 3, 22)

/* Value of DEST in use.
   Each of the registers must specify the same value as the opcode.  */
static int state_vu_mnemonic_dest;

/* Value of BC to use.
   The register specified for the ftreg must match the broadcast register
   specified in the opcode.  */
static int state_vu_mnemonic_bc;

/* The flags of the upper instruction, in bit order.  */
static const char vu_flag_letters[] = "tdmei";

PARSE_FN (uflags)
{
  return parse_flags (vu_flag_letters, pstr, errmsg);
}

PRINT_FN (uflags)
{
  int i;

  if (value == 0)
    return;
  (*info->fprintf_func) (info->stream, "[");
  for (i = 4; i >= 0; --i)
    if ((value >> i) & 1)
      (*info->fprintf_func) (info->stream, "%c", vu_flag_letters[i]);
  (*info->fprintf_func) (info->stream, "]");
}

/* Multiple destination choice support.
   The "dest" string selects any combination of x,y,z,w.
   [The letters are ordered that way to follow the manual's style.]  */

/* Utility to parse a `dest' spec.
   Return the found value.
   *PSTR is set to the character that terminated the parsing.
   It is up to the caller to do any error checking.  */

static long
u_parse_dest (pstr)
     char **pstr;
{
  long dest = 0;

  for (;; ++*pstr)
    switch (**pstr)
      {
      case 'x' : case 'X' : dest |= VU_DEST_X; break;
      case 'y' : case 'Y' : dest |= VU_DEST_Y; break;
      case 'z' : case 'Z' : dest |= VU_DEST_Z; break;
      case 'w' : case 'W' : dest |= VU_DEST_W; break;
      default : return dest;
      }
}

/* A missing `dest' means xyzw.  */

PARSE_FN (dotdest)
{
  long dest;

  if (**pstr != '.' && **pstr != '/')
    return VU_DEST_X | VU_DEST_Y | VU_DEST_Z | VU_DEST_W;

  ++*pstr;
  dest = u_parse_dest (pstr);
  if (dest == 0 || isalnum ((unsigned char) **pstr))
    {
      *errmsg = _("invalid `dest'");
      return 0;
    }

  return dest;
}

/* Parse a `dest' spec where only a single letter is allowed,
   but the encoding handles all four.  */

PARSE_FN (dotdest1)
{
  char *start;
  long dest;

  if (**pstr != '.' && **pstr != '/')
    {
      *errmsg = _("missing `.'");
      return 0;
    }

  start = ++*pstr;
  dest = u_parse_dest (pstr);
  if (*pstr != start + 1 || isalnum ((unsigned char) **pstr))
    *errmsg = _("only one of x,y,z,w can be specified");
  return dest;
}

/* Parse a `dest' spec with no leading '.' after the operands.  It may be
   missing, otherwise it must be a single letter and match that of the
   mnemonic.  */

PARSE_FN (dest1)
{
  long dest = u_parse_dest (pstr);

  if ((dest & (dest - 1)) != 0)
    *errmsg = _("only one of x,y,z,w can be specified");
  else if (dest != 0 && dest != state_vu_mnemonic_dest)
    *errmsg = _("`dest' suffix does not match instruction `dest'");
  return dest;
}

INSERT_FN (dotdest)
{
  /* Record the DEST value in use so the register parser can use it.  */
  state_vu_mnemonic_dest = value;
  *insn |= value << operand->shift;
}

EXTRACT_FN (dotdest)
{
  /* Record the DEST value in use so the register printer can use it.  */
  state_vu_mnemonic_dest = (*insn >> operand->shift) & ((1 << operand->bits) - 1);
  return state_vu_mnemonic_dest;
}

/* Utility to print a multiple dest spec.  */

static void
u_print_dest (info, value)
     disassemble_info *info;
     long value;
{
  if (value & VU_DEST_X)
    (*info->fprintf_func) (info->stream, "x");
  if (value & VU_DEST_Y)
    (*info->fprintf_func) (info->stream, "y");
  if (value & VU_DEST_Z)
    (*info->fprintf_func) (info->stream, "z");
  if (value & VU_DEST_W)
    (*info->fprintf_func) (info->stream, "w");
}

PRINT_FN (dotdest)
{
  (*info->fprintf_func) (info->stream, ".");
  u_print_dest (info, value);
}

PRINT_FN (dest1)
{
  u_print_dest (info, state_vu_mnemonic_dest);
}

/* Utilities for single destination choice handling.  */

/* Return -1 if there is none.  */

static long
u_parse_sdest (pstr, errmsg)
     char **pstr;
     const char **errmsg;
{
  long dest;

  switch (**pstr)
    {
    case 'x' : case 'X' : dest = VU_SDEST_X; break;
    case 'y' : case 'Y' : dest = VU_SDEST_Y; break;
    case 'z' : case 'Z' : dest = VU_SDEST_Z; break;
    case 'w' : case 'W' : dest = VU_SDEST_W; break;
    default : return -1;
    }
  ++*pstr;
  if (isalnum ((unsigned char) **pstr))
    {
      *errmsg = _("only one of x,y,z,w can be specified");
      return -1;
    }

  return dest;
}

PRINT_FN (sdest)
{
  (*info->fprintf_func) (info->stream, "%c", "xyzw"[value & 3]);
}

/* Broadcast field.  */

PARSE_FN (bc)
{
  long value = u_parse_sdest (pstr, errmsg);

  if (value == -1)
    {
      *errmsg = _("missing `bc'");
      return 0;
    }
  /* Save value for later verification in register parsing.  */
  state_vu_mnemonic_bc = value;
  return value;
}

/* During the extraction process, save the bc field for use in
   printing the bc register.  */

EXTRACT_FN (bc)
{
  state_vu_mnemonic_bc = *insn & 3;
  return state_vu_mnemonic_bc;
}

/* Utility to parse a register: "v", KIND, and a number from 0 to 31, as
   strtol reads it.  No number is register 0.  */

static long
u_parse_reg (kind, pstr, errmsg)
     int kind;
     char **pstr;
     const char **errmsg;
{
  char *str = *pstr;
  char *end;
  long reg;

  if (tolower (str[0]) != 'v' || tolower (str[1]) != kind)
    {
      *errmsg = _("unknown register");
      return 0;
    }

  reg = strtol (str + 2, &end, 10);
  if (reg < 0 || reg > VU_MASK_REG)
    {
      *errmsg = _("invalid register number");
      return 0;
    }

  *pstr = end;
  return reg;
}

/* A VF register, with an optional `dest' that must be that of the
   mnemonic.  */

PARSE_FN (vfreg)
{
  long reg = u_parse_reg ('f', pstr, errmsg);
  long dest;

  if (*errmsg)
    return 0;
  dest = u_parse_dest (pstr);
  if (isalnum ((unsigned char) **pstr))
    *errmsg = _("invalid `dest'");
  else if (dest != 0 && dest != state_vu_mnemonic_dest)
    *errmsg = _("register `dest' does not match instruction `dest'");
  return reg;
}

PRINT_FN (vfreg)
{
  (*info->fprintf_func) (info->stream, "vf%02ld", value);
  u_print_dest (info, state_vu_mnemonic_dest);
}

/* FT register in broadcast case.  */

PARSE_FN (bcftreg)
{
  long reg = u_parse_reg ('f', pstr, errmsg);
  long bc;

  if (*errmsg)
    return 0;
  bc = u_parse_sdest (pstr, errmsg);
  if (bc == -1)
    return reg;
  if (isalnum ((unsigned char) **pstr))
    *errmsg = _("invalid `bc'");
  else if (bc != state_vu_mnemonic_bc)
    *errmsg = _("register `bc' does not match instruction `bc'");
  return reg;
}

PRINT_FN (bcftreg)
{
  (*info->fprintf_func) (info->stream, "vf%02ld", value);
  print_sdest (opcode, operand, mods, insn, info, state_vu_mnemonic_bc);
}

/* ACC handling.  */

PARSE_FN (accdest)
{
  long dest;

  if (strncasecmp (*pstr, "acc", 3) != 0)
    {
      *errmsg = _("expecting `acc'");
      return 0;
    }
  *pstr += 3;
  dest = u_parse_dest (pstr);
  if (isalnum ((unsigned char) **pstr))
    *errmsg = _("invalid `dest'");
  else if (dest != 0 && dest != state_vu_mnemonic_dest)
    *errmsg = _("acc `dest' does not match instruction `dest'");
  /* Value isn't used, but we must return something.  */
  return 0;
}

PRINT_FN (accdest)
{
  (*info->fprintf_func) (info->stream, "acc");
  u_print_dest (info, state_vu_mnemonic_dest);
}

/* XYZ operand handling.
   This simplifies the opmula,opmsub entries by keeping them equivalent to
   the others.  */

INSERT_FN (xyz)
{
  if (state_vu_mnemonic_dest != (VU_DEST_X | VU_DEST_Y | VU_DEST_Z))
    *errmsg = _("expecting `xyz' for `dest' value");
}

/* The broadcast field of clip must be w.  */

INSERT_FN (w)
{
  if (state_vu_mnemonic_bc != VU_SDEST_W)
    *errmsg = _("expecting `w' for `bc' value");
}

/* F[ST] register using selector in F[ST]F field.
   Internally, the value is encoded in 7 bits: the 2 bit xyzw indicator
   followed by the 5 bit register number.  */

PARSE_FN (ffstreg)
{
  long reg = u_parse_reg ('f', pstr, errmsg);
  long xyzw;

  if (*errmsg)
    return 0;
  xyzw = u_parse_sdest (pstr, errmsg);
  if (xyzw == -1)
    {
      *errmsg = _("expecting one of x,y,z,w");
      return 0;
    }
  return reg | (xyzw << 5);
}

PRINT_FN (ffstreg)
{
  (*info->fprintf_func) (info->stream, "vf%02ld", value & VU_MASK_REG);
  print_sdest (opcode, operand, mods, insn, info, value >> 5);
}

INSERT_FN (ffstreg)
{
  if (operand->shift == VU_SHIFT_SREG)
    *insn |= VLFSF (value >> 5) | VS (value);
  else
    *insn |= VLFTF (value >> 5) | VT (value);
}

EXTRACT_FN (ffstreg)
{
  /* Only the fs register and its field are extracted; the ft register
     is printed as vf00x.  */
  if (operand->shift != VU_SHIFT_SREG)
    return 0;
  return (((*insn >> 21) & 3) << 5) | ((*insn >> VU_SHIFT_SREG) & VU_MASK_REG);
}

/* F register.  */

PARSE_FN (freg)
{
  return u_parse_reg ('f', pstr, errmsg);
}

PRINT_FN (freg)
{
  (*info->fprintf_func) (info->stream, "vf%02ld", value);
}

/* I register.  */

PARSE_FN (ireg)
{
  return u_parse_reg ('i', pstr, errmsg);
}

PRINT_FN (ireg)
{
  (*info->fprintf_func) (info->stream, "vi%02ld", value);
}

/* VI01 register.  */

PARSE_FN (vi01)
{
  long reg = u_parse_reg ('i', pstr, errmsg);

  if (*errmsg == NULL && reg != 1)
    *errmsg = _("vi01 required here");
  return reg;
}

PRINT_FN (vi01)
{
  (*info->fprintf_func) (info->stream, "vi01");
}

/* Lower instruction 12 bit unsigned immediate.  */

INSERT_FN (luimm12)
{
  *insn |= VLUIMM12TOP (value >> 11) | VLIMM11 (value);
}

EXTRACT_FN (luimm12)
{
  return (((*insn >> 21) & 1) << 11) | VLIMM11 (*insn);
}

/* Lower instruction 12 bit unsigned immediate, upper 6 bits.  */

INSERT_FN (luimm12up6)
{
  *insn |= VLUIMM12TOP (value >> 11) | (value & 0x7c0);
}

/* Lower instruction 15 bit unsigned immediate.  */

INSERT_FN (luimm15)
{
  *insn |= VDEST (value >> 11) | VLIMM11 (value);
}

EXTRACT_FN (luimm15)
{
  return (((*insn & MDEST) >> VU_SHIFT_DEST) << 11) | VLIMM11 (*insn);
}

/* 32 bit floating point immediate.  */

PRINT_FN (float)
{
  /* The bits of a single; hosts have IEEE floats.  */
  union { int i; float f; } u;

  u.i = value;
  (*info->fprintf_func) (info->stream, "%g", u.f);
}

/* Various types of VU operands, including insn suffixes.

   Fields are:

   BITS SHIFT WORD FLAGS PARSE_FN INSERT_FN EXTRACT_FN PRINT_FN

   Operand values are 128 + table index.  This allows ASCII chars to be
   included in the syntax spec.  */

const dvp_operand vu_operands[] =
{
  /* place holder: a syntax string ends with 0 */
#define UNUSED 128
  { 0 },

  /* Operands that exist in the same place for essentially the same purpose
     in both upper and lower instructions.  These don't have a U or L prefix.
     Operands specific to the upper or lower instruction are so prefixed.  */

  /* Destination indicator attached to mnemonic, with leading '.' or '/'.
     After parsing this, the value is stored in global `dest' so that the
     register parser can verify the same choice of xyzw is used.  */
#define DOTDEST (UNUSED + 1)
  { 4, VU_SHIFT_DEST, 0, DVP_OPERAND_SUFFIX,
      parse_dotdest, insert_dotdest, extract_dotdest, print_dotdest },

  /* ft reg, with vector specification same as DOTDEST */
#define VFTREG (DOTDEST + 1)
  { 5, VU_SHIFT_TREG, 0, 0, parse_vfreg, 0, 0, print_vfreg },

  /* fs reg, with vector specification same as DOTDEST */
#define VFSREG (VFTREG + 1)
  { 5, VU_SHIFT_SREG, 0, 0, parse_vfreg, 0, 0, print_vfreg },

  /* fd reg, with vector specification same as DOTDEST */
#define VFDREG (VFSREG + 1)
  { 5, VU_SHIFT_DREG, 0, 0, parse_vfreg, 0, 0, print_vfreg },

  /* Upper word operands.  */

  /* flag bits */
#define UFLAGS (VFDREG + 1)
  { 5, 27, 0, DVP_OPERAND_SUFFIX, parse_uflags, 0, 0, print_uflags },

  /* broadcast */
#define UBC (UFLAGS + 1)
  { 2, 0, 0, DVP_OPERAND_SUFFIX, parse_bc, 0, extract_bc, print_sdest },

  /* ftreg in broadcast case */
#define UBCFTREG (UBC + 1)
  { 5, VU_SHIFT_TREG, 0, 0, parse_bcftreg, 0, 0, print_bcftreg },

  /* accumulator dest */
#define UACCDEST (UBCFTREG + 1)
  { 0, 0, 0, 0, parse_accdest, 0, 0, print_accdest },

  /* The XYZ operand is a fake one that is used to ensure only "xyz" is
     specified.  It simplifies the opmula and opmsub entries.  */
#define UXYZ (UACCDEST + 1)
  { 0, 0, 0, DVP_OPERAND_FAKE, 0, insert_xyz, 0, 0 },

  /* The same to ensure that the broadcast field is "w", for clip.  */
#define UW (UXYZ + 1)
  { 0, 0, 0, DVP_OPERAND_FAKE, 0, insert_w, 0, 0 },

  /* Lower word operands.  */

  /* 5 bit signed immediate.  */
#define LIMM5 (UW + 1)
  { 5, 6, 0, DVP_OPERAND_SIGNED, 0, 0, 0, 0 },

  /* 11 bit signed immediate.  */
#define LIMM11 (LIMM5 + 1)
  { 11, 0, 0, DVP_OPERAND_SIGNED, 0, 0, 0, 0 },

  /* 15 bit unsigned immediate.  */
#define LUIMM15 (LIMM11 + 1)
  { 15, 0, 0, DVP_OPERAND_RELOC_U15_S3, 0, insert_luimm15, extract_luimm15, 0 },

  /* ID register.  */
#define LIDREG (LUIMM15 + 1)
  { 5, 6, 0, 0, parse_ireg, 0, 0, print_ireg },

  /* IS register.  */
#define LISREG (LIDREG + 1)
  { 5, 11, 0, 0, parse_ireg, 0, 0, print_ireg },

  /* IT register.  */
#define LITREG (LISREG + 1)
  { 5, 16, 0, 0, parse_ireg, 0, 0, print_ireg },

  /* FS reg, with FSF field selector.  */
#define LFSFFSREG (LITREG + 1)
  { 5, 11, 0, 0, parse_ffstreg, insert_ffstreg, extract_ffstreg, print_ffstreg },

  /* FS reg, no selector (choice of x,y,z,w is provided by opcode).  */
#define LFSREG (LFSFFSREG + 1)
  { 5, 11, 0, 0, parse_freg, 0, 0, print_freg },

  /* FT reg, with FTF field selector.  */
#define LFTFFTREG (LFSREG + 1)
  { 5, 16, 0, 0, parse_ffstreg, insert_ffstreg, extract_ffstreg, print_ffstreg },

  /* VI01 register.  */
#define LVI01 (LFTFFTREG + 1)
  { 0, 0, 0, 0, parse_vi01, 0, 0, print_vi01 },

  /* 24 bit unsigned immediate.  */
#define LUIMM24 (LVI01 + 1)
  { 24, 0, 0, 0, 0, 0, 0, 0 },

  /* 12 bit unsigned immediate, split into 1 and 11 bit pieces.  */
#define LUIMM12 (LUIMM24 + 1)
  { 12, 0, 0, 0, 0, insert_luimm12, extract_luimm12, 0 },

  /* upper 6 bits of 12 bit unsigned immediate */
#define LUIMM12UP6 (LUIMM12 + 1)
  { 12, 0, 0, 0, 0, insert_luimm12up6, extract_luimm12, 0 },

  /* 11 bit pc-relative signed immediate.  */
#define LPCREL11 (LUIMM12UP6 + 1)
  { 11, 0, 0, DVP_OPERAND_SIGNED + DVP_OPERAND_RELATIVE_BRANCH, 0, 0, 0, 0 },

  /* Destination indicator, single letter only, with leading '.' or '/'.  */
#define LDOTDEST1 (LPCREL11 + 1)
  { 4, VU_SHIFT_DEST, 0, DVP_OPERAND_SUFFIX,
      /* Note that we borrow the insert/extract/print functions from the
	 vector case.  */
      parse_dotdest1, insert_dotdest, extract_dotdest, print_dotdest },

  /* Optional destination indicator after the operands, no leading '.'.  */
#define LDEST1 (LDOTDEST1 + 1)
  { 0, 0, 0, DVP_OPERAND_FAKE, parse_dest1, 0, 0, print_dest1 },

  /* 32 bit floating point immediate.  */
#define LFIMM32 (LDEST1 + 1)
  { 32, 0, 0, DVP_OPERAND_FLOAT, 0, 0, 0, print_float },

/* end of list place holder */
  { 0 }
};

/* A space, separates instruction name (mnemonic + mnemonic operands) from
   operands.  */
#define SP ' '
/* Commas separate operands.  */
#define C ','
/* Special I,P,Q,R operands.  */
#define I 'i'
#define P 'p'
#define Q 'q'
#define R 'r'

/* VU instructions.

   Longer versions of insns must appear before shorter ones, or the rest of
   the longer one is taken for junk.

   This table is best viewed on a wide screen (161 columns).  I'd prefer to
   keep it this way.  The rest of the file, however, should be viewable on an
   80 column terminal.  */

/* These tables can't be `const' because members `next_asm' and `next_dis' are
   computed at run-time.  */

static dvp_opcode vu_upper_opcodes[] =
{
  { "abs", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x1fd) },
  { "add", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG }, MURES + MUOP6, VUOP6 (0x28) },
  { "addi", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, I }, MURES + MT + MUOP6, VUOP6 (0x22) },
  { "addq", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, Q }, MURES + MT + MUOP6, VUOP6 (0x20) },
  { "add", { UBC, UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, UBCFTREG }, MURES + MUOP4, VUOP4 (0) },
  { "adda", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, VFTREG }, MURES + MUOP11, VUOP11 (0x2bc) },
  { "addai", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, I }, MURES + MT + MUOP11, VUOP11 (0x23e) },
  { "addaq", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, Q }, MURES + MT + MUOP11, VUOP11 (0x23c) },
  { "adda", { UBC, UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, UBCFTREG }, MURES + MUOP9, VUOP9 (0xf) },
  /* This always sets the dest bits of xyz, and only they, with bc w, are
     disassembled.  */
  { "clip", { UBC, UFLAGS, DOTDEST, SP, VFSREG, C, UBCFTREG, UW }, MURES + MDEST + MUOP11, VDEST (0xe) + VUOP11 (0x1ff) },
  { "ftoi0", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x17c) },
  { "ftoi4", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x17d) },
  { "ftoi12", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x17e) },
  { "ftoi15", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x17f) },
  { "itof0", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x13c) },
  { "itof4", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x13d) },
  { "itof12", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x13e) },
  { "itof15", { UFLAGS, DOTDEST, SP, VFTREG, C, VFSREG }, MURES + MUOP11, VUOP11 (0x13f) },
  { "madd", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG }, MURES + MUOP6, VUOP6 (0x29) },
  { "maddi", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, I }, MURES + MT + MUOP6, VUOP6 (0x23) },
  { "maddq", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, Q }, MURES + MT + MUOP6, VUOP6 (0x21) },
  { "madd", { UBC, UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, UBCFTREG }, MURES + MUOP4, VUOP4 (0x2) },
  { "madda", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, VFTREG }, MURES + MUOP11, VUOP11 (0x2bd) },
  { "maddai", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, I }, MURES + MT + MUOP11, VUOP11 (0x23f) },
  { "maddaq", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, Q }, MURES + MT + MUOP11, VUOP11 (0x23d) },
  { "madda", { UBC, UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, UBCFTREG }, MURES + MUOP9, VUOP9 (0x2f) },
  { "max", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG }, MURES + MUOP6, VUOP6 (0x2b) },
  { "maxi", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, I }, MURES + MT + MUOP6, VUOP6 (0x1d) },
  { "max", { UBC, UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, UBCFTREG }, MURES + MUOP4, VUOP4 (0x4) },
  { "mini", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG }, MURES + MUOP6, VUOP6 (0x2f) },
  { "minii", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, I }, MURES + MT + MUOP6, VUOP6 (0x1f) },
  { "mini", { UBC, UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, UBCFTREG }, MURES + MUOP4, VUOP4 (0x5) },
  { "msub", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG }, MURES + MUOP6, VUOP6 (0x2d) },
  { "msubi", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, I }, MURES + MT + MUOP6, VUOP6 (0x27) },
  { "msubq", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, Q }, MURES + MT + MUOP6, VUOP6 (0x25) },
  { "msub", { UBC, UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, UBCFTREG }, MURES + MUOP4, VUOP4 (0x3) },
  { "msuba", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, VFTREG }, MURES + MUOP11, VUOP11 (0x2fd) },
  { "msubai", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, I }, MURES + MT + MUOP11, VUOP11 (0x27f) },
  { "msubaq", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, Q }, MURES + MT + MUOP11, VUOP11 (0x27d) },
  { "msuba", { UBC, UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, UBCFTREG }, MURES + MUOP9, VUOP9 (0x3f) },
  { "mul", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG }, MURES + MUOP6, VUOP6 (0x2a) },
  { "muli", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, I }, MURES + MT + MUOP6, VUOP6 (0x1e) },
  { "mulq", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, Q }, MURES + MT + MUOP6, VUOP6 (0x1c) },
  { "mul", { UBC, UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, UBCFTREG }, MURES + MUOP4, VUOP4 (6) },
  { "mula", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, VFTREG }, MURES + MUOP11, VUOP11 (0x2be) },
  { "mulai", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, I }, MURES + MT + MUOP11, VUOP11 (0x1fe) },
  { "mulaq", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, Q }, MURES + MT + MUOP11, VUOP11 (0x1fc) },
  { "mula", { UBC, UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, UBCFTREG }, MURES + MUOP9, VUOP9 (0x6f) },
  { "nop", { UFLAGS }, MURES + MDEST + MT + MS + MUOP11, VUOP11 (0x2ff) },
  { "opmula", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, VFTREG, UXYZ }, MURES + MUOP11, VUOP11 (0x2fe) },
  { "opmsub", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG, UXYZ }, MURES + MUOP6, VUOP6 (0x2e) },
  { "sub", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, VFTREG }, MURES + MUOP6, VUOP6 (0x2c) },
  { "subi", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, I }, MURES + MT + MUOP6, VUOP6 (0x26) },
  { "subq", { UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, Q }, MURES + MT + MUOP6, VUOP6 (0x24) },
  { "sub", { UBC, UFLAGS, DOTDEST, SP, VFDREG, C, VFSREG, C, UBCFTREG }, MURES + MUOP4, VUOP4 (1) },
  { "suba", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, VFTREG }, MURES + MUOP11, VUOP11 (0x2fc) },
  { "subai", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, I }, MURES + MT + MUOP11, VUOP11 (0x27e) },
  { "subaq", { UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, Q }, MURES + MT + MUOP11, VUOP11 (0x27c) },
  { "suba", { UBC, UFLAGS, DOTDEST, SP, UACCDEST, C, VFSREG, C, UBCFTREG }, MURES + MUOP9, VUOP9 (0x1f) },
};
#define VU_UPPER_OPCODES_COUNT (sizeof (vu_upper_opcodes) / sizeof (vu_upper_opcodes[0]))

static dvp_opcode vu_lower_opcodes[] =
{
  { "nop", { 0 }, 0xffffffff, VLOP7 (0x40) + VLIMM11 (0x33c) },
  { "b", { SP, LPCREL11 }, MLOP7 + MDEST + MT + MS, VLOP7 (0x20) },
  { "bal", { SP, LITREG, C, LPCREL11 }, MLOP7 + MDEST + MS, VLOP7 (0x21) },
  { "div", { SP, Q, C, LFSFFSREG, C, LFTFFTREG }, MLOP7 + MLOP11, VLOP7 (0x40) + VLOP11 (0x3bc) },
  { "eatan", { SP, P, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLOP11, VLOP7 (0x40) + VLOP11 (0x7fd) },
  { "eatanxy", { SP, P, C, LFSREG }, MLOP7 + MDEST + MT + MLOP11, VLOP7 (0x40) + VDEST (0xc) + VLOP11 (0x77c) },
  { "eatanxz", { SP, P, C, LFSREG }, MLOP7 + MDEST + MT + MLOP11, VLOP7 (0x40) + VDEST (0xa) + VLOP11 (0x77d) },
  { "eexp", { SP, P, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLOP11, VLOP7 (0x40) + VLOP11 (0x7fe) },
  { "eleng", { SP, P, C, LFSREG }, MLOP7 + MDEST + MT + MLOP11, VLOP7 (0x40) + VDEST (0xe) + VLOP11 (0x73e) },
  { "ercpr", { SP, P, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLOP11, VLOP7 (0x40) + VLOP11 (0x7be) },
  { "erleng", { SP, P, C, LFSREG }, MLOP7 + MDEST + MT + MLOP11, VLOP7 (0x40) + VDEST (0xe) + VLOP11 (0x73f) },
  { "ersadd", { SP, P, C, LFSREG }, MLOP7 + MDEST + MT + MLOP11, VLOP7 (0x40) + VDEST (0xe) + VLOP11 (0x73d) },
  { "ersqrt", { SP, P, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLOP11, VLOP7 (0x40) + VLOP11 (0x7bd) },
  { "esadd", { SP, P, C, LFSREG }, MLOP7 + MDEST + MT + MLOP11, VLOP7 (0x40) + VDEST (0xe) + VLOP11 (0x73c) },
  { "esin", { SP, P, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLOP11, VLOP7 (0x40) + VLOP11 (0x7fc) },
  { "esqrt", { SP, P, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLOP11, VLOP7 (0x40) + VLOP11 (0x7bc) },
  { "esum", { SP, P, C, LFSREG }, MLOP7 + MDEST + MT + MLOP11, VLOP7 (0x40) + VDEST (0xf) + VLOP11 (0x77e) },
  { "fcand", { SP, LVI01, C, LUIMM24 }, MLOP7 + MLB24, VLOP7 (0x12) },
  { "fceq", { SP, LVI01, C, LUIMM24 }, MLOP7 + MLB24, VLOP7 (0x10) },
  { "fcget", { SP, LITREG }, MLOP7 + MDEST + MS + MLIMM11, VLOP7 (0x1c) },
  { "fcor", { SP, LVI01, C, LUIMM24 }, MLOP7 + MLB24, VLOP7 (0x13) },
  { "fcset", { SP, LUIMM24 }, MLOP7 + MLB24, VLOP7 (0x11) },
  { "fmand", { SP, LITREG, C, LISREG }, MLOP7 + MDEST + MLIMM11, VLOP7 (0x1a) },
  { "fmeq", { SP, LITREG, C, LISREG }, MLOP7 + MDEST + MLIMM11, VLOP7 (0x18) },
  { "fmor", { SP, LITREG, C, LISREG }, MLOP7 + MDEST + MLIMM11, VLOP7 (0x1b) },
  { "fsand", { SP, LITREG, C, LUIMM12 }, MLOP7 + MLUIMM12UNUSED + MS, VLOP7 (0x16) },
  { "fseq", { SP, LITREG, C, LUIMM12 }, MLOP7 + MLUIMM12UNUSED + MS, VLOP7 (0x14) },
  { "fsor", { SP, LITREG, C, LUIMM12 }, MLOP7 + MLUIMM12UNUSED + MS, VLOP7 (0x17) },
  { "fsset", { SP, LUIMM12UP6 }, MLOP7 + MLUIMM12UNUSED + V (~0, 6, 0) + MS + MT, VLOP7 (0x15) },
  { "iadd", { SP, LIDREG, C, LISREG, C, LITREG }, MLOP7 + MDEST + MLOP6, VLOP7 (0x40) + VLOP6 (0x30) },
  { "iaddi", { SP, LITREG, C, LISREG, C, LIMM5 }, MLOP7 + MDEST + MLOP6, VLOP7 (0x40) + VLOP6 (0x32) },
  { "iaddiu", { SP, LITREG, C, LISREG, C, LUIMM15 }, MLOP7, VLOP7 (0x08) },
  { "iand", { SP, LIDREG, C, LISREG, C, LITREG }, MLOP7 + MDEST + MLOP6, VLOP7 (0x40) + VLOP6 (0x34) },
  { "ibeq", { SP, LITREG, C, LISREG, C, LPCREL11 }, MLOP7 + MDEST, VLOP7 (0x28) },
  { "ibgez", { SP, LISREG, C, LPCREL11 }, MLOP7 + MDEST + MT, VLOP7 (0x2f) },
  { "ibgtz", { SP, LISREG, C, LPCREL11 }, MLOP7 + MDEST + MT, VLOP7 (0x2d) },
  { "iblez", { SP, LISREG, C, LPCREL11 }, MLOP7 + MDEST + MT, VLOP7 (0x2e) },
  { "ibltz", { SP, LISREG, C, LPCREL11 }, MLOP7 + MDEST + MT, VLOP7 (0x2c) },
  { "ibne", { SP, LITREG, C, LISREG, C, LPCREL11 }, MLOP7 + MDEST, VLOP7 (0x29) },
  { "ilw", { LDOTDEST1, SP, LITREG, C, LIMM11, '(', LISREG, ')', LDEST1 }, MLOP7, VLOP7 (0x04) },
  { "ilwr", { LDOTDEST1, SP, LITREG, C, '(', LISREG, ')', LDEST1 }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x3fe) },
  { "ior", { SP, LIDREG, C, LISREG, C, LITREG }, MLOP7 + MDEST + MLOP6, VLOP7 (0x40) + VLOP6 (0x35) },
  { "isub", { SP, LIDREG, C, LISREG, C, LITREG }, MLOP7 + MDEST + MLOP6, VLOP7 (0x40) + VLOP6 (0x31) },
  { "isubiu", { SP, LITREG, C, LISREG, C, LUIMM15 }, MLOP7, VLOP7 (0x09) },
  { "isw", { DOTDEST, SP, LITREG, C, LIMM11, '(', LISREG, ')', LDEST1 }, MLOP7, VLOP7 (0x05) },
  { "iswr", { DOTDEST, SP, LITREG, C, '(', LISREG, ')', LDEST1 }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x3ff) },
  { "jalr", { SP, LITREG, C, LISREG }, MLOP7 + MDEST + MLIMM11, VLOP7 (0x25) },
  { "jr", { SP, LISREG }, MLOP7 + MDEST + MT + MLIMM11, VLOP7 (0x24) },
  /* The 32 bit immediate of an upper instruction with the I bit set, which
     gas sets.  It has no encoding of its own.  */
  { "loi", { SP, LFIMM32 }, 0, 0, 0, DVP_OPCODE_IGNORE_DIS },
  { "lq", { DOTDEST, SP, VFTREG, C, LIMM11, '(', LISREG, ')' }, MLOP7, VLOP7 (0x00) },
  { "lqd", { DOTDEST, SP, VFTREG, C, '(', '-', '-', LISREG, ')' }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x37e) },
  { "lqi", { DOTDEST, SP, VFTREG, C, '(', LISREG, '+', '+', ')' }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x37c) },
  { "mfir", { DOTDEST, SP, VFTREG, C, LISREG }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x3fd) },
  { "mfp", { DOTDEST, SP, VFTREG, C, P }, MLOP7 + MS + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x67c) },
  { "move", { DOTDEST, SP, VFTREG, C, VFSREG }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x33c) },
  { "mr32", { DOTDEST, SP, VFTREG, C, VFSREG }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x33d) },
  { "mtir", { SP, LITREG, C, LFSFFSREG }, MLOP7 + MLFTF + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x3fc) },
  { "rget", { DOTDEST, SP, VFTREG, C, R }, MLOP7 + MS + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x43d) },
  { "rinit", { SP, R, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x43e) },
  { "rnext", { DOTDEST, SP, VFTREG, C, R }, MLOP7 + MS + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x43c) },
  { "rsqrt", { SP, Q, C, LFSFFSREG, C, LFTFFTREG }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x3be) },
  { "rxor", { SP, R, C, LFSFFSREG }, MLOP7 + MLFTF + MT + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x43f) },
  { "sq", { DOTDEST, SP, VFSREG, C, LIMM11, '(', LITREG, ')' }, MLOP7, VLOP7 (0x01) },
  { "sqd", { DOTDEST, SP, VFSREG, C, '(', '-', '-', LITREG, ')' }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x37f) },
  { "sqi", { DOTDEST, SP, VFSREG, C, '(', LITREG, '+', '+', ')' }, MLOP7 + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x37d) },
  { "sqrt", { SP, Q, C, LFTFFTREG }, MLOP7 + MLFSF + MS + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x3bd) },
  { "waitp", { 0 }, 0xffffffff, VLOP7 (0x40) + VLIMM11 (0x7bf) },
  { "waitq", { 0 }, 0xffffffff, VLOP7 (0x40) + VLIMM11 (0x3bf) },
  { "xgkick", { SP, LISREG }, MLOP7 + MDEST + MT + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x6fc) },
  { "xitop", { SP, LITREG }, MLOP7 + MDEST + MS + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x6bd) },
  { "xtop", { SP, LITREG }, MLOP7 + MDEST + MS + MLIMM11, VLOP7 (0x40) + VLIMM11 (0x6bc) },
};
#define VU_LOWER_OPCODES_COUNT (sizeof (vu_lower_opcodes) / sizeof (vu_lower_opcodes[0]))

/* VIF support.  */

/* Address and data of the last vif insn parsed or printed.
   The address of `mpg' is -1 if it was given as `*'.  */
static int state_vif_mpgloc;
static int state_vif_mpgloc_star_p;
/* The file, or NULL.  */
static const char *state_vif_data_file;
/* The length, or -1 if it was given as `*'.  */
static int state_vif_len;

/* The operands of the last `stcycl', needed for the length of `unpack'.  */
static int state_vif_wl = -1, state_vif_cl = -1;

static const char vif_flag_letters[] = "imru";

PARSE_FN (vif_ibit)
{
  return parse_flags ("i", pstr, errmsg);
}

PRINT_FN (vif_ibit)
{
  print_flags (info, "i", value);
}

PARSE_FN (vif_imrubits)
{
  return parse_flags (vif_flag_letters, pstr, errmsg);
}

INSERT_FN (vif_imrubits)
{
  if (value & VIF_FLAG_I)
    *insn |= 0x80000000;
  if (value & VIF_FLAG_M)
    *insn |= 0x10000000;
  if (value & VIF_FLAG_R)
    *insn |= 0x8000;
  if (value & VIF_FLAG_U)
    *insn |= 0x4000;
}

EXTRACT_FN (vif_imrubits)
{
  return (((*insn & 0x80000000) ? VIF_FLAG_I : 0)
	  | ((*insn & 0x10000000) ? VIF_FLAG_M : 0)
	  | ((*insn & 0x8000) ? VIF_FLAG_R : 0)
	  | ((*insn & 0x4000) ? VIF_FLAG_U : 0));
}

PRINT_FN (vif_imrubits)
{
  print_flags (info, vif_flag_letters, value);
}

/* The operands of stcycl: WL is the upper one.  */

INSERT_FN (vif_wlcl)
{
  if (operand->shift == 8)
    state_vif_wl = value;
  else
    state_vif_cl = value;
  *insn |= (value & 0xff) << operand->shift;
}

EXTRACT_FN (vif_wlcl)
{
  int value = (*insn >> operand->shift) & 0xff;

  if (operand->shift == 8)
    state_vif_wl = value;
  else
    state_vif_cl = value;
  return value;
}

static const keyword stmod_modes[] = {
  { VIF_MODE_DIRECT, "direct" },
  { VIF_MODE_ADD,    "add" },
  { VIF_MODE_ADDROW, "addrow" },
  { 0, 0 }
};

/* The mode is a name or a number.  */

PARSE_FN (vif_mode)
{
  long mode;

  if (isdigit ((unsigned char) **pstr))
    {
      mode = strtol (*pstr, pstr, 0);
      if (mode <= VIF_MODE_ADDROW)
	return mode;
    }
  else
    {
      mode = parse_keyword (stmod_modes, pstr);
      if (mode != -1)
	return mode;
    }
  *errmsg = _("invalid mode");
  return 0;
}

PRINT_FN (vif_mode)
{
  print_keyword (info, stmod_modes, value);
}

/* The bit of mskpath3 disables the path.  */

PARSE_FN (vif_ability)
{
  if (strncasecmp (*pstr, "disable", 7) == 0)
    {
      *pstr += 7;
      return 1;
    }
  if (strncasecmp (*pstr, "enable", 6) == 0)
    {
      *pstr += 6;
      return 0;
    }
  *errmsg = _("invalid ability");
  return 0;
}

PRINT_FN (vif_ability)
{
  (*info->fprintf_func) (info->stream, value ? "disable" : "enable");
}

/* The address of mpg.  A `*' is left to gas, which knows the current
   address; it is only recorded here.  */

PARSE_FN (vif_mpgloc)
{
  if (**pstr == '*')
    state_vif_mpgloc_star_p = 1;
  return 0;
}

INSERT_FN (vif_mpgloc)
{
  if (opcode != NULL && ! state_vif_mpgloc_star_p)
    state_vif_mpgloc = value;
  *insn |= value & 0xffff;
}

/* The data of a variable length insn: `*' for data that follows up to its
   end marker, the name of a file in double quotes, or the length.  */

PARSE_FN (vif_datalen)
{
  if (**pstr == '*')
    {
      ++*pstr;
      return -1;
    }

  if (**pstr == '"')
    {
      char *file, *end;
      size_t len;

      /* A name has at least one character.  */
      end = strchr (*pstr + 2, '"');
      if (end == NULL)
	return 0;
      len = end - (*pstr + 1);
      file = xmalloc (len + 1);
      memcpy (file, *pstr + 1, len);
      file[len] = '\0';
      state_vif_data_file = file;
      *pstr = end + 1;
    }

  return 0;
}

/* Gas writes the length into the insn, where it has it.  */

/* A data length that isn't a number.  */

PARSE_FN (vif_datalen_star)
{
  if (**pstr != '*' && **pstr != '"')
    {
      *errmsg = _("not `*' or a file name");
      return 0;
    }
  return parse_vif_datalen (opcode, operand, mods, pstr, errmsg);
}

INSERT_FN (vif_datalen)
{
  state_vif_len = value;
}

/* The length in units of the insn; 0 stands for the maximum plus 1.  */

EXTRACT_FN (vif_datalen)
{
  int len;

  if (opcode->flags & VIF_OPCODE_DIRECT)
    {
      len = *insn & 0xffff;
      return len == 0 ? 0x10000 : len;
    }
  len = (*insn >> 16) & 0xff;
  return len == 0 ? 0x100 : len;
}

static const keyword unpack_types[] = {
  { VIF_UNPACK_S_32, "s_32" },
  { VIF_UNPACK_S_16, "s_16" },
  { VIF_UNPACK_S_8, "s_8" },
  { VIF_UNPACK_V2_32, "v2_32" },
  { VIF_UNPACK_V2_16, "v2_16" },
  { VIF_UNPACK_V2_8, "v2_8" },
  { VIF_UNPACK_V3_32, "v3_32" },
  { VIF_UNPACK_V3_16, "v3_16" },
  { VIF_UNPACK_V3_8, "v3_8" },
  { VIF_UNPACK_V4_32, "v4_32" },
  { VIF_UNPACK_V4_16, "v4_16" },
  { VIF_UNPACK_V4_8, "v4_8" },
  { VIF_UNPACK_V4_5, "v4_5" },
  { 0, 0 }
};

PARSE_FN (vif_unpacktype)
{
  int type = parse_keyword (unpack_types, pstr);

  if (type == -1)
    {
      *errmsg = _("invalid unpack type");
      return 0;
    }
  return type;
}

PRINT_FN (vif_unpacktype)
{
  print_keyword (info, unpack_types, value);
}

const dvp_operand vif_operands[] =
{
  /* place holder: a syntax string ends with 0 */
#define VIF_UNUSED 128
  { 0 },

  /* The I bit.  */
#define VIF_IBIT (VIF_UNUSED + 1)
  { 1, 31, 0, DVP_OPERAND_SUFFIX, parse_vif_ibit, 0, 0, print_vif_ibit },

  /* The operands of stcycl.  */
#define VIF_WL (VIF_IBIT + 1)
  { 8, 8, 0, 0, 0, insert_vif_wlcl, extract_vif_wlcl, 0 },
#define VIF_CL (VIF_WL + 1)
  { 8, 0, 0, 0, 0, insert_vif_wlcl, extract_vif_wlcl, 0 },

  /* An 16 bit unsigned immediate.  */
#define VIF_UIMM16 (VIF_CL + 1)
  { 16, 0, 0, 0, 0, 0, 0, 0 },

  /* The mode operand of `stmod'.  */
#define VIF_MODE (VIF_UIMM16 + 1)
  { 2, 0, 0, 0, parse_vif_mode, 0, 0, print_vif_mode },

  /* The ability operand of `mskpath3'.  */
#define VIF_ABILITY (VIF_MODE + 1)
  { 1, 15, 0, 0, parse_vif_ability, 0, 0, print_vif_ability },

  /* A 32 bit immediate, appearing in 2nd,3rd,4th,5th words.  */
#define VIF_UIMM32_1 (VIF_ABILITY + 1)
  { 32, 0, 1, 0, 0, 0, 0, 0 },
#define VIF_UIMM32_2 (VIF_UIMM32_1 + 1)
  { 32, 0, 2, 0, 0, 0, 0, 0 },
#define VIF_UIMM32_3 (VIF_UIMM32_2 + 1)
  { 32, 0, 3, 0, 0, 0, 0, 0 },
#define VIF_UIMM32_4 (VIF_UIMM32_3 + 1)
  { 32, 0, 4, 0, 0, 0, 0, 0 },

  /* VU address used by mpg insn.  */
#define VIF_MPGLOC (VIF_UIMM32_4 + 1)
  { 16, 0, 0, DVP_OPERAND_VU_ADDRESS,
      parse_vif_mpgloc, insert_vif_mpgloc, 0, 0 },

  /* The data of a variable length insn.  */
#define VIF_DATALEN (VIF_MPGLOC + 1)
  { 0, 0, 0, 0, parse_vif_datalen, insert_vif_datalen, extract_vif_datalen, 0 },

  /* The end of the data, for the fixup that gas computes the length with.
     This is not in the syntax of any insn.  */
#define VIF_DATALEN_SPECIAL (VIF_DATALEN + 1)
  { 0, 0, 0, DVP_OPERAND_RELATIVE_BRANCH, 0, 0, 0, 0 },

  /* The IMRU bits of the unpack insn.  */
#define VIF_IMRUBITS (VIF_DATALEN_SPECIAL + 1)
  { 0, 0, 0, DVP_OPERAND_SUFFIX,
      parse_vif_imrubits, insert_vif_imrubits, extract_vif_imrubits, print_vif_imrubits },

  /* The type of the unpack insn.  */
#define VIF_UNPACKTYPE (VIF_IMRUBITS + 1)
  { 4, 24, 0, 0, parse_vif_unpacktype, 0, 0, print_vif_unpacktype },

  /* VU address used by unpack insn.  */
#define VIF_UNPACKLOC (VIF_UNPACKTYPE + 1)
  { 10, 0, 0, DVP_OPERAND_UNPACK_ADDRESS, 0, 0, 0, 0 },

  /* The data of a variable length insn whose length is `*'.  */
#define VIF_DATALEN_STAR (VIF_UNPACKLOC + 1)
  { 0, 0, 0, 0, parse_vif_datalen_star, insert_vif_datalen, extract_vif_datalen, 0 },

/* end of list place holder */
  { 0 }
};

const int vif_operand_datalen = DVP_OPERAND_INDEX (VIF_DATALEN);
const int vif_operand_datalen_special = DVP_OPERAND_INDEX (VIF_DATALEN_SPECIAL);

/* Field mask values.  */
#define MVIFCMD 0x7f000000
#define MVIFUNPACK 0x60000000

/* Field values.  */
#define VVIFCMD(x) V ((x), 7, 24)

static dvp_opcode vif_opcodes[] =
{
  { "vifnop", { VIF_IBIT }, 0x7fffffff, VVIFCMD (0) },
  { "stcycl", { VIF_IBIT, SP, VIF_WL, C, VIF_CL }, MVIFCMD, VVIFCMD (1) },
  { "stcycle", { VIF_IBIT, SP, VIF_WL, C, VIF_CL }, MVIFCMD, VVIFCMD (1), 0, DVP_OPCODE_IGNORE_DIS },
  { "offset", { VIF_IBIT, SP, VIF_UIMM16 }, MVIFCMD, VVIFCMD (2) },
  { "base", { VIF_IBIT, SP, VIF_UIMM16 }, MVIFCMD, VVIFCMD (3) },
  { "itop", { VIF_IBIT, SP, VIF_UIMM16 }, MVIFCMD, VVIFCMD (4) },
  { "stmod", { VIF_IBIT, SP, VIF_MODE }, MVIFCMD + V (~0, 14, 2), VVIFCMD (5) },
  { "mskpath3", { VIF_IBIT, SP, VIF_ABILITY }, MVIFCMD + V (~0, 15, 0), VVIFCMD (6) },
  { "mark", { VIF_IBIT, SP, VIF_UIMM16 }, MVIFCMD, VVIFCMD (7) },
  { "flushe", { VIF_IBIT }, MVIFCMD, VVIFCMD (16) },
  { "flusha", { VIF_IBIT }, MVIFCMD, VVIFCMD (19) },
  { "flush", { VIF_IBIT }, MVIFCMD, VVIFCMD (17) },
  { "mscalf", { VIF_IBIT, SP, VIF_UIMM16 }, MVIFCMD, VVIFCMD (21) },
  { "mscal", { VIF_IBIT, SP, VIF_UIMM16 }, MVIFCMD, VVIFCMD (20) },
  { "mscnt", { VIF_IBIT }, MVIFCMD, VVIFCMD (23) },

  /* 2 word instructions */
  { "stmask", { VIF_IBIT, SP, VIF_UIMM32_1 }, MVIFCMD, VVIFCMD (32), 0, VIF_OPCODE_LEN2 },

  /* 5 word instructions */
  { "strow", { VIF_IBIT, SP, VIF_UIMM32_1, C, VIF_UIMM32_2, C, VIF_UIMM32_3, C, VIF_UIMM32_4 }, MVIFCMD, VVIFCMD (48), 0, VIF_OPCODE_LEN5 },
  { "stcol", { VIF_IBIT, SP, VIF_UIMM32_1, C, VIF_UIMM32_2, C, VIF_UIMM32_3, C, VIF_UIMM32_4 }, MVIFCMD, VVIFCMD (49), 0, VIF_OPCODE_LEN5 },

  /* variable length instructions */
  { "mpg", { VIF_IBIT, SP, VIF_MPGLOC, C, VIF_DATALEN_STAR }, MVIFCMD, VVIFCMD (0x4a), 0, VIF_OPCODE_LENVAR + VIF_OPCODE_MPG },
  { "mpg", { VIF_IBIT, SP, VIF_MPGLOC, C, VIF_DATALEN }, MVIFCMD, VVIFCMD (0x4a), 0, VIF_OPCODE_LENVAR + VIF_OPCODE_MPG },
  { "directhl", { VIF_IBIT, SP, VIF_DATALEN }, MVIFCMD, VVIFCMD (0x51), 0, VIF_OPCODE_LENVAR + VIF_OPCODE_DIRECT },
  { "direct", { VIF_IBIT, SP, VIF_DATALEN }, MVIFCMD, VVIFCMD (0x50), 0, VIF_OPCODE_LENVAR + VIF_OPCODE_DIRECT },
  { "unpack", { VIF_IMRUBITS, SP, VIF_UNPACKTYPE, C, VIF_UNPACKLOC, C, VIF_DATALEN_STAR }, MVIFUNPACK, 0x60000000, 0, VIF_OPCODE_LENVAR + VIF_OPCODE_UNPACK },
  { "unpack", { VIF_IMRUBITS, SP, VIF_UNPACKTYPE, C, VIF_UNPACKLOC, C, VIF_DATALEN }, MVIFUNPACK, 0x60000000, 0, VIF_OPCODE_LENVAR + VIF_OPCODE_UNPACK },
};
#define VIF_OPCODES_COUNT (sizeof (vif_opcodes) / sizeof (vif_opcodes[0]))

/* External VIF supporting routines.  */

/* The only macro is `unpack[flags] wl,cl,type,address,data', which sets
   wl and cl first.  No operand of it starts with a `$'.  */

char *
vif_expand_macro (str)
     const char *str;
{
  static const char expansion[] = "stcycl %.*s\nunpack%.*s %s";
  const char *flags, *operands, *rest, *p;
  int flags_len, commas;
  char *result;

  if (strncasecmp (str, "unpack", 6) != 0)
    return NULL;
  flags = p = str + 6;
  if (*p == '[')
    {
      p = strchr (p, ']');
      if (p == NULL)
	return NULL;
      ++p;
    }
  flags_len = p - flags;
  if (*p != ' ')
    return NULL;
  operands = p + 1;
  if (*operands == '$')
    return NULL;

  rest = NULL;
  for (commas = 0, p = operands; *p; ++p)
    if (*p == ',')
      {
	if (p[1] == '$')
	  return NULL;
	if (++commas == 2)
	  rest = p + 1;
      }
  if (commas != 4)
    return NULL;

  result = xmalloc (sizeof expansion + strlen (str));
  sprintf (result, expansion, (int) (rest - 1 - operands), operands,
	   flags_len, flags, rest);
  return result;
}

/* Return the size in bits of one element of an unpack type.  */

static int
unpack_bits (type)
     unpack_type type;
{
  int vn = (type >> 2) & 3;
  int vl = type & 3;

  return (vn + 1) * (32 >> vl);
}

/* Return the number of elements in the data of an unpack insn that writes
   NUM quadwords.  With WL > CL the insn writes CL quadwords from the data
   out of every WL.  */

static int
unpack_elements (num, wl, cl)
     int num, wl, cl;
{
  int part = num % wl;

  return num * cl / wl + (part < cl ? part : cl);
}

int
vif_unpack_len_value (type, wl, cl, len)
     unpack_type type;
     int wl, cl;
     int len;
{
  int n = len * 8 / unpack_bits (type);
  int num;

  /* Before the first stcycl, take the last one of the file.  */
  if (wl < 0)
    wl = state_vif_wl;
  if (cl < 0)
    cl = state_vif_cl;

  /* Without both operands of an stcycl all data is unpacked.  */
  if (wl <= cl || wl == -1 || cl == -1)
    return n;
  if (cl == 0)
    return 0;
  if (cl < 0)
    {
      num = n * wl / cl;
      return num < 0 ? num : -1;
    }

  /* unpack_elements isn't monotonic, take the largest value.  */
  for (num = (n + 1) * wl / cl; num > 0; --num)
    if (unpack_elements (num, wl, cl) == n)
      return num;
  return -1;
}

int
vif_insn_len (insn, pcpu)
     DVP_INSN insn;
     dvp_cpu *pcpu;
{
  int cmd = (insn >> 24) & 0x7f;

  *pcpu = DVP_VIF;
  if ((cmd & 0x70) == 0x20)
    return 2;
  if ((cmd & 0x70) == 0x30)
    return 5;
  switch (cmd)
    {
    case 0x4a :
      *pcpu = DVP_VUUP;
      return 1 + 2 * (((insn >> 16) & 0xff) == 0 ? 0x100 : (insn >> 16) & 0xff);
    case 0x50 :
    case 0x51 :
      *pcpu = DVP_GIF;
      return 1 + 4 * ((insn & 0xffff) == 0 ? 0x10000 : insn & 0xffff);
    }
  if ((cmd & 0x60) == 0x60)
    {
      int num = (insn >> 16) & 0xff;
      int wl = state_vif_wl == 0 ? 0x100 : state_vif_wl;

      if (num == 0)
	num = 0x100;
      if (wl > state_vif_cl)
	num = unpack_elements (num, wl, state_vif_cl);
      *pcpu = DVP_UNKNOWN;
      return 1 + (num * unpack_bits (cmd & 15) + 31) / 32;
    }
  return 1;
}

int
vif_get_mpgloc ()
{
  return state_vif_mpgloc;
}

void
vif_get_var_data (file, len)
     const char **file;
     int *len;
{
  *file = state_vif_data_file;
  *len = state_vif_len;
}

void
vif_get_wl_cl (wl, cl)
     int *wl, *cl;
{
  *wl = state_vif_wl;
  *cl = state_vif_cl;
}

/* DMA support.  */

static const char dma_flag_letters[] = "01is";

PARSE_FN (dma_flags)
{
  return parse_flags (dma_flag_letters, pstr, errmsg);
}

/* The flags are in two words of the tag.  The PCE field is 2 to disable
   the priority control and 3 to enable it, but [1] doesn't set it.  */

INSERT_FN (dma_flags)
{
  if (value & DMA_FLAG_PCE0)
    insn[0] |= 0x08000000;
  if (value & DMA_FLAG_INT)
    insn[0] |= 0x80000000;
  if (value & DMA_FLAG_SPR)
    insn[1] |= 0x80000000;
}

EXTRACT_FN (dma_flags)
{
  return (((insn[0] & 0x08000000) ? DMA_FLAG_PCE0 : 0)
	  | ((insn[0] & 0x04000000) ? DMA_FLAG_PCE1 : 0)
	  | ((insn[0] & 0x80000000) ? DMA_FLAG_INT : 0)
	  | ((insn[1] & 0x80000000) ? DMA_FLAG_SPR : 0));
}

PRINT_FN (dma_flags)
{
  print_flags (info, dma_flag_letters, value);
}

/* The address of a quadword; its low 4 bits aren't stored.  */

INSERT_FN (dma_addr)
{
  OPERAND_WORD (insn, operand, mods) |= value & 0x7ffffff0;
}

EXTRACT_FN (dma_addr)
{
  return insn[operand->word] & 0x7ffffff0;
}

const dvp_operand dma_operands[] =
{
  /* place holder: a syntax string ends with 0 */
#define DMA_UNUSED 128
  { 0 },

  /* dma tag flag bits */
#define DMA_FLAGS (DMA_UNUSED + 1)
  { 0, 0, 0, DVP_OPERAND_SUFFIX,
      parse_dma_flags, insert_dma_flags, extract_dma_flags, print_dma_flags },

  /* number of quadwords of data */
#define DMA_COUNT (DMA_FLAGS + 1)
  { 16, 0, 0, 0, 0, 0, 0, 0 },

  /* the count is computed: a modifier of the following operand */
#define DMA_AUTOCOUNT (DMA_COUNT + 1)
  { 0, 0, 0, DVP_OPERAND_AUTOCOUNT, 0, 0, 0, 0 },

  /* the data follow the tag */
#define DMA_INLINE (DMA_AUTOCOUNT + 1)
  { 0, 0, 0, DVP_OPERAND_FAKE + DVP_OPERAND_DMA_INLINE, 0, 0, 0, 0 },

  /* address of the data */
#define DMA_ADDR (DMA_INLINE + 1)
  { 27, 4, 1, DVP_OPERAND_DMA_ADDR + DVP_OPERAND_MIPS_ADDRESS,
      0, insert_dma_addr, extract_dma_addr, 0 },

  /* address of the next tag */
#define DMA_NEXT (DMA_ADDR + 1)
  { 27, 4, 1, DVP_OPERAND_DMA_NEXT + DVP_OPERAND_MIPS_ADDRESS,
      0, insert_dma_addr, extract_dma_addr, 0 },

/* end of list place holder */
  { 0 }
};

const int dma_operand_count = DVP_OPERAND_INDEX (DMA_COUNT);
const int dma_operand_addr = DVP_OPERAND_INDEX (DMA_ADDR);

/* The tag's ID field.  */
#define VDMAID(x) V ((x), 3, 28)
#define MDMAID VDMAID (~0)

static dvp_opcode dma_opcodes[] =
{
  { "dmarefe", { DMA_FLAGS, SP, '*', C, DMA_AUTOCOUNT, DMA_ADDR }, MDMAID, VDMAID (0), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmarefe", { DMA_FLAGS, SP, DMA_COUNT, C, DMA_ADDR }, MDMAID, VDMAID (0) },
  { "dmacnt", { DMA_FLAGS, SP, '*', DMA_AUTOCOUNT, DMA_INLINE }, MDMAID, VDMAID (1), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmacnt", { DMA_FLAGS, SP, DMA_COUNT, DMA_INLINE }, MDMAID, VDMAID (1) },
  { "dmanext", { DMA_FLAGS, SP, '*', C, DMA_AUTOCOUNT, DMA_INLINE, DMA_NEXT }, MDMAID, VDMAID (2), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmanext", { DMA_FLAGS, SP, DMA_COUNT, C, DMA_INLINE, DMA_NEXT }, MDMAID, VDMAID (2) },
  { "dmarefs", { DMA_FLAGS, SP, '*', C, DMA_AUTOCOUNT, DMA_ADDR }, MDMAID, VDMAID (4), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmarefs", { DMA_FLAGS, SP, DMA_COUNT, C, DMA_ADDR }, MDMAID, VDMAID (4) },
  { "dmaref", { DMA_FLAGS, SP, '*', C, DMA_AUTOCOUNT, DMA_ADDR }, MDMAID, VDMAID (3), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmaref", { DMA_FLAGS, SP, DMA_COUNT, C, DMA_ADDR }, MDMAID, VDMAID (3) },
  { "dmacall", { DMA_FLAGS, SP, '*', C, DMA_AUTOCOUNT, DMA_INLINE, DMA_NEXT }, MDMAID, VDMAID (5), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmacall", { DMA_FLAGS, SP, DMA_COUNT, C, DMA_INLINE, DMA_NEXT }, MDMAID, VDMAID (5) },
  { "dmaret", { DMA_FLAGS, SP, '*', DMA_AUTOCOUNT, DMA_INLINE }, MDMAID, VDMAID (6), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmaret", { DMA_FLAGS, SP, DMA_COUNT, DMA_INLINE }, MDMAID, VDMAID (6) },
  { "dmaend", { DMA_FLAGS, SP, '*', DMA_AUTOCOUNT, DMA_INLINE }, MDMAID, VDMAID (7), 0, DVP_OPCODE_IGNORE_DIS },
  { "dmaend", { DMA_FLAGS, SP, DMA_COUNT, DMA_INLINE }, MDMAID, VDMAID (7) },
  { "dmaend", { DMA_FLAGS }, MDMAID, VDMAID (7), 0, DVP_OPCODE_IGNORE_DIS },
};
#define DMA_OPCODES_COUNT (sizeof (dma_opcodes) / sizeof (dma_opcodes[0]))

/* GIF support.  */

/* The register descriptors of the last tag parsed.  */
#define GIF_MAX_REGS 16
static int state_gif_nregs;
/* The value of NLOOP, or -1 if not given.  */
static int state_gif_nloop;

/* Fields of the first two words of a tag.  */
#define VGIFEOP 0x8000
#define VGIFPRE 0x4000
#define VGIFPRIM(x) V ((x), 11, 15)
#define VGIFFLG(x) V ((x), 2, 26)
#define MGIFFLG VGIFFLG (~0)
#define VGIFNREGS(x) V ((x), 4, 28)

/* Skip NAME= with optional blanks.  */

static int
parse_gif_name (name, pstr)
     const char *name;
     char **pstr;
{
  size_t len = strlen (name);
  char *str = *pstr;

  if (strncasecmp (str, name, len) != 0)
    return 0;
  str += len;
  SKIP_BLANKS (str);
  *pstr = str;
  return 1;
}

PARSE_FN (gif_prim)
{
  char *start;
  long prim;

  if (! parse_gif_name ("prim=", pstr))
    {
      *errmsg = _("missing PRIM spec");
      return 0;
    }
  start = *pstr;
  prim = strtol (start, pstr, 0);
  if (*pstr == start)
    *errmsg = _("missing PRIM spec");
  return prim;
}

INSERT_FN (gif_prim)
{
  insn[1] |= VGIFPRIM (value) | VGIFPRE;
}

EXTRACT_FN (gif_prim)
{
  if ((insn[1] & VGIFPRE) == 0)
    *pinvalid = 1;
  return (insn[1] >> 15) & 0x7ff;
}

PRINT_FN (gif_prim)
{
  (*info->fprintf_func) (info->stream, "prim=0x%lx", value);
}

static const keyword gif_regs[] = {
  { 0,  "prim" },
  { 1,  "rgbaq" },
  { 2,  "st" },
  { 3,  "uv" },
  { 4,  "xyzf2" },
  { 5,  "xyz2" },
  { 6,  "tex0_1" },
  { 7,  "tex0_2" },
  { 8,  "clamp_1" },
  { 9,  "clamp_2" },
  { 10, "xyzf" },
  { 11, "unused11" },
  { 12, "xyzf3" },
  { 13, "xyz3" },
  { 14, "a_d" },
  { 15, "nop" },
  { 0, 0 }
};

/* The registers are inserted from here, the value is not used.  */
static unsigned char state_gif_regs[GIF_MAX_REGS];

/* Parse a REGS={reg,...} spec.  */

PARSE_FN (gif_regs)
{
  char *str;

  state_gif_nregs = 0;
  if (! parse_gif_name ("regs=", pstr) || **pstr != '{')
    {
      *errmsg = _("missing REGS spec");
      return 0;
    }

  str = *pstr + 1;
  SKIP_BLANKS (str);
  while (*str != '}')
    {
      int reg = parse_keyword (gif_regs, &str);

      if (reg == -1)
	{
	  *errmsg = _("invalid REG");
	  return 0;
	}
      if (state_gif_nregs == GIF_MAX_REGS)
	{
	  *errmsg = _("too many registers");
	  return 0;
	}
      state_gif_regs[state_gif_nregs++] = reg;

      SKIP_BLANKS (str);
      if (*str == ',')
	{
	  ++str;
	  SKIP_BLANKS (str);
	}
      else if (*str != '}')
	{
	  *errmsg = _("missing '}' in REGS spec");
	  return 0;
	}
    }

  *pstr = str + 1;
  return 0;
}

INSERT_FN (gif_regs)
{
  int i;

  insn[1] |= VGIFNREGS (state_gif_nregs);
  insn[2] = insn[3] = 0;
  for (i = 0; i < state_gif_nregs; ++i)
    insn[2 + i / 8] |= state_gif_regs[i] << (i % 8 * 4);
}

PRINT_FN (gif_regs)
{
  int nregs = (insn[1] >> 28) & 15;
  int i;

  /* There is no telling 16 registers from none.  */
  (*info->fprintf_func) (info->stream, "regs={");
  for (i = 0; i < nregs; ++i)
    {
      if (i != 0)
	(*info->fprintf_func) (info->stream, ",");
      print_keyword (info, gif_regs, (insn[2 + i / 8] >> (i % 8 * 4)) & 15);
    }
  (*info->fprintf_func) (info->stream, "}");
}

PARSE_FN (gif_nloop)
{
  char *start;
  long nloop;

  if (! parse_gif_name ("nloop=", pstr))
    {
      *errmsg = _("missing NLOOP spec");
      return 0;
    }
  start = *pstr;
  nloop = strtol (start, pstr, 10);
  if (*pstr == start)
    *errmsg = _("invalid NLOOP spec");
  return nloop;
}

INSERT_FN (gif_nloop)
{
  /* OPCODE is NULL for the value gas computes.  */
  if (opcode != NULL)
    state_gif_nloop = value;
  *insn |= value & GIF_MAX_NLOOP;
}

PRINT_FN (gif_nloop)
{
  (*info->fprintf_func) (info->stream, "nloop=%ld", value);
}

PARSE_FN (gif_eop)
{
  if (strncasecmp (*pstr, "eop", 3) == 0)
    {
      *pstr += 3;
      return 1;
    }
  *errmsg = _("missing `EOP'");
  return 0;
}

EXTRACT_FN (gif_eop)
{
  if ((*insn & VGIFEOP) == 0)
    *pinvalid = 1;
  return 1;
}

PRINT_FN (gif_eop)
{
  (*info->fprintf_func) (info->stream, "eop");
}

const dvp_operand gif_operands[] =
{
  /* place holder: a syntax string ends with 0 */
#define GIF_UNUSED 128
  { 0 },

  /* PRIM=foo operand */
#define GIF_PRIM (GIF_UNUSED + 1)
  { 11, 15, 1, 0, parse_gif_prim, insert_gif_prim, extract_gif_prim, print_gif_prim },

  /* REGS=foo operand */
#define GIF_REGS (GIF_PRIM + 1)
  { 0, 0, 2, 0, parse_gif_regs, insert_gif_regs, 0, print_gif_regs },

  /* NLOOP=foo operand */
#define GIF_NLOOP (GIF_REGS + 1)
  { 15, 0, 0, 0, parse_gif_nloop, insert_gif_nloop, 0, print_gif_nloop },

  /* EOP operand */
#define GIF_EOP (GIF_NLOOP + 1)
  { 1, 15, 0, 0, parse_gif_eop, 0, extract_gif_eop, print_gif_eop },

/* end of list place holder */
  { 0 }
};

const int gif_operand_nloop = DVP_OPERAND_INDEX (GIF_NLOOP);

static dvp_opcode gif_opcodes[] =
{
  /* Some of these may take optional arguments.
     The way this is handled is to have multiple table entries, those with and
     those without the optional arguments.
     !!! The order here is important.  The code that scans this table assumes
     that if it reaches the end of a syntax string there is nothing more to
     parse.  This means that longer versions of instructions must appear before
     shorter ones.  Otherwise the text at the "end" of a longer one may be
     interpreted as junk when the parser is using a shorter version of the
     syntax string.  */

  { "gifpacked", { SP, GIF_PRIM, C, GIF_REGS, C, GIF_NLOOP, C, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },
  { "gifpacked", { SP, GIF_PRIM, C, GIF_REGS, C, GIF_NLOOP }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },
  { "gifpacked", { SP, GIF_PRIM, C, GIF_REGS, C, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },
  { "gifpacked", { SP, GIF_PRIM, C, GIF_REGS }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },
  { "gifpacked", { SP, GIF_REGS, C, GIF_NLOOP, C, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },
  { "gifpacked", { SP, GIF_REGS, C, GIF_NLOOP }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },
  { "gifpacked", { SP, GIF_REGS, C, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },
  { "gifpacked", { SP, GIF_REGS }, MGIFFLG, VGIFFLG (GIF_PACKED), 1 },

  { "gifreglist", { SP, GIF_REGS, C, GIF_NLOOP, C, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_REGLIST), 1 },
  { "gifreglist", { SP, GIF_REGS, C, GIF_NLOOP }, MGIFFLG, VGIFFLG (GIF_REGLIST), 1 },
  { "gifreglist", { SP, GIF_REGS, C, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_REGLIST), 1 },
  { "gifreglist", { SP, GIF_REGS }, MGIFFLG, VGIFFLG (GIF_REGLIST), 1 },

  { "gifimage", { SP, GIF_NLOOP, C, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_IMAGE), 1 },
  { "gifimage", { SP, GIF_NLOOP }, MGIFFLG, VGIFFLG (GIF_IMAGE), 1 },
  { "gifimage", { SP, GIF_EOP }, MGIFFLG, VGIFFLG (GIF_IMAGE), 1 },
  { "gifimage", { 0 }, MGIFFLG, VGIFFLG (GIF_IMAGE), 1 },
};
#define GIF_OPCODES_COUNT (sizeof (gif_opcodes) / sizeof (gif_opcodes[0]))

int
gif_nloop ()
{
  return state_gif_nloop;
}

int
gif_nregs ()
{
  return state_gif_nregs;
}

/* Init fns.
   These are called before doing each of the respective activities.  */

/* Called by the assembler before parsing an instruction.  */

void
dvp_opcode_init_parse ()
{
  state_vu_mnemonic_dest = -1;
  state_vu_mnemonic_bc = -1;
  state_vif_mpgloc = -1;
  state_vif_mpgloc_star_p = 0;
  state_vif_data_file = NULL;
  state_vif_len = 0;
  state_gif_nregs = 0;
  state_gif_nloop = -1;
}

/* Called by the disassembler before printing an instruction.  */

void
dvp_opcode_init_print ()
{
  state_vu_mnemonic_dest = -1;
  state_vu_mnemonic_bc = -1;
}

/* Lists of opcodes with the same hash value, by first letter for assembly
   and by insn code for disassembly.  The VIF, DMA and GIF tables are short,
   each is one list.  */

#define HASH_OPCODE(string) \
  (tolower ((unsigned char) (string)[0]) >= 'a' \
   && tolower ((unsigned char) (string)[0]) <= 'z' \
   ? tolower ((unsigned char) (string)[0]) - 'a' : 26)
/* The lower two bits may be the bc field.  */
#define HASH_UPPER_ICODE(insn) (((insn) >> 2) & 15)
#define HASH_LOWER_ICODE(insn) (((insn) >> 26) & 63)

static dvp_opcode *upper_opcode_map[26 + 1];
static dvp_opcode *lower_opcode_map[26 + 1];
static dvp_opcode *upper_icode_map[16];
static dvp_opcode *lower_icode_map[64];

/* Chain the COUNT entries of TABLE in their order.  */

static void
chain_opcodes (table, count)
     dvp_opcode *table;
     int count;
{
  int i;

  for (i = 0; i < count - 1; ++i)
    table[i].next_asm = table[i].next_dis = &table[i + 1];
}

/* Initialize any tables that need it.
   Must be called once at start up (or when first needed).

   FLAGS is currently unused but is intended to control initialization.  */

void
dvp_opcode_init_tables (flags)
     int flags;
{
  static int init_p = 0;
  int i;

  /* We may be intentionally called more than once (for example gdb will call
     us each time the user switches cpu).  These tables only need to be init'd
     once though.  */
  if (init_p)
    return;

  /* Scan the tables backwards so earlier entries appear at the front.  */

  for (i = VU_UPPER_OPCODES_COUNT - 1; i >= 0; --i)
    {
      dvp_opcode *op = &vu_upper_opcodes[i];
      dvp_opcode **asm_map = &upper_opcode_map[HASH_OPCODE (op->mnemonic)];
      dvp_opcode **dis_map = &upper_icode_map[HASH_UPPER_ICODE (op->value)];

      op->next_asm = *asm_map;
      *asm_map = op;
      op->next_dis = *dis_map;
      *dis_map = op;
    }

  for (i = VU_LOWER_OPCODES_COUNT - 1; i >= 0; --i)
    {
      dvp_opcode *op = &vu_lower_opcodes[i];
      dvp_opcode **asm_map = &lower_opcode_map[HASH_OPCODE (op->mnemonic)];
      dvp_opcode **dis_map = &lower_icode_map[HASH_LOWER_ICODE (op->value)];

      op->next_asm = *asm_map;
      *asm_map = op;
      op->next_dis = *dis_map;
      *dis_map = op;
    }

  chain_opcodes (vif_opcodes, VIF_OPCODES_COUNT);
  chain_opcodes (dma_opcodes, DMA_OPCODES_COUNT);
  chain_opcodes (gif_opcodes, GIF_OPCODES_COUNT);

  init_p = 1;
}

/* Return the first insn in the chain for assembling or disassembling INSN,
   for each of the tables.  */

const dvp_opcode *
vu_upper_opcode_lookup_asm (insn)
     const char *insn;
{
  return upper_opcode_map[HASH_OPCODE (insn)];
}

const dvp_opcode *
vu_upper_opcode_lookup_dis (insn)
     DVP_INSN insn;
{
  return upper_icode_map[HASH_UPPER_ICODE (insn)];
}

const dvp_opcode *
vu_lower_opcode_lookup_asm (insn)
     const char *insn;
{
  return lower_opcode_map[HASH_OPCODE (insn)];
}

const dvp_opcode *
vu_lower_opcode_lookup_dis (insn)
     DVP_INSN insn;
{
  return lower_icode_map[HASH_LOWER_ICODE (insn)];
}

const dvp_opcode *
vif_opcode_lookup_asm (insn)
     const char *insn;
{
  return &vif_opcodes[0];
}

const dvp_opcode *
vif_opcode_lookup_dis (insn)
     DVP_INSN insn;
{
  return &vif_opcodes[0];
}

const dvp_opcode *
dma_opcode_lookup_asm (insn)
     const char *insn;
{
  return &dma_opcodes[0];
}

const dvp_opcode *
dma_opcode_lookup_dis (insn)
     DVP_INSN insn;
{
  return &dma_opcodes[0];
}

const dvp_opcode *
gif_opcode_lookup_asm (insn)
     const char *insn;
{
  return &gif_opcodes[0];
}

const dvp_opcode *
gif_opcode_lookup_dis (insn)
     DVP_INSN insn;
{
  return &gif_opcodes[0];
}
