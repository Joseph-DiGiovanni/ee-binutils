/* tc-mips.c -- assemble code for a MIPS chip.
   Copyright (C) 1993, 94, 95, 96, 97, 1998 Free Software Foundation, Inc.
   Contributed by the OSF and Ralph Campbell.
   Written by Keith Knowles and Ralph Campbell, working independently.
   Modified for ECOFF and R4000 support by Ian Lance Taylor of Cygnus
   Support.

   This file is part of GAS.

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

#include "as.h"
#include "ps2eeas.h"
#include "config.h"
#include "subsegs.h"

#include <ctype.h>

#ifdef USE_STDARG
#include <stdarg.h>
#endif
#ifdef USE_VARARGS
#include <varargs.h>
#endif

#include "opcode/mips.h"
#include "tc-mips-vu0.h"
#include "itbl-ops.h"

#ifdef DEBUG
#define DBG(x) printf x
#else
#define DBG(x)
#endif

#ifdef OBJ_MAYBE_ELF
/* Clean up namespace so we can include obj-elf.h too.  */
static int mips_output_flavor PARAMS ((void));
static int mips_output_flavor () { return OUTPUT_FLAVOR; }
#undef OBJ_PROCESS_STAB
#undef OUTPUT_FLAVOR
#undef S_GET_ALIGN
#undef S_GET_SIZE
#undef S_SET_ALIGN
#undef S_SET_SIZE
#undef TARGET_SYMBOL_FIELDS
#undef obj_frob_file
#undef obj_frob_file_after_relocs
#undef obj_frob_symbol
#undef obj_pop_insert
#undef obj_sec_sym_ok_for_reloc
#undef OBJ_COPY_SYMBOL_ATTRIBUTES

#include "obj-elf.h"
/* Fix any of them that we actually care about.  */
#undef OUTPUT_FLAVOR
#define OUTPUT_FLAVOR mips_output_flavor()
#endif

#if defined (OBJ_ELF)
#include "elf/mips.h"
#endif


#if defined (OBJ_ELF) || defined (OBJ_MAYBE_ELF)
static char *mips_regmask_frag;
#endif

#define AT  1
#define TREG 24
#define KT0 26
#define KT1 27
#define GP  28
#define SP  29
#define FP  30
#define RA  31

#define ILLEGAL_REG (32)

/* Allow override of standard little-endian ECOFF format.  */

#ifndef ECOFF_LITTLE_FORMAT
#define ECOFF_LITTLE_FORMAT "ecoff-littlemips"
#endif

extern int target_big_endian;

/* 1 is we should use the 64 bit MIPS ELF ABI, 0 if we should use the
   32 bit ABI.  This has no meaning for ECOFF.
   Note that the default is always 32 bit, even if "configured" for
   64 bit [e.g. --target=mips64-elf].  */
static int mips_64;

/* The default target format to use.  */
const char *
mips_target_format ()
{
  switch (OUTPUT_FLAVOR)
    {
    case bfd_target_aout_flavour:
      return target_big_endian ? "a.out-mips-big" : "a.out-mips-little";
    case bfd_target_ecoff_flavour:
      return target_big_endian ? "ecoff-bigmips" : ECOFF_LITTLE_FORMAT;
    case bfd_target_elf_flavour:
      return (target_big_endian
	      ? (mips_64 ? "elf64-bigmips" : "elf32-bigmips")
	      : (mips_64 ? "elf64-littlemips" : "elf32-littlemips"));
    default:
      abort ();
      return NULL;
    }
}

/* The name of the readonly data section.  */
#define RDATA_SECTION_NAME (OUTPUT_FLAVOR == bfd_target_aout_flavour \
			    ? ".data" \
			    : OUTPUT_FLAVOR == bfd_target_ecoff_flavour \
			    ? ".rdata" \
			    : OUTPUT_FLAVOR == bfd_target_elf_flavour \
			    ? ".rodata" \
			    : (abort (), ""))

/* This is the set of options which may be modified by the .set
   pseudo-op.  We use a struct so that .set push and .set pop are more
   reliable.  */

struct mips_set_options
{
  /* MIPS ISA (Instruction Set Architecture) level.  This is set to -1
     if it has not been initialized.  Changed by `.set mipsN', and the
     -mipsN command line option, and the default CPU.  */
  int isa;
  /* Non-zero if we should not reorder instructions.  Changed by `.set
     reorder' and `.set noreorder'.  */
  int noreorder;
  /* Non-zero if we should not permit the $at ($1) register to be used
     in instructions.  Changed by `.set at' and `.set noat'.  */
  int noat;
  /* Non-zero if we should warn when a macro instruction expands into
     more than one machine instruction.  Changed by `.set nomacro' and
     `.set macro'.  */
  int warn_about_macros;
  /* Non-zero if we should not move instructions.  Changed by `.set
     move', `.set volatile', `.set nomove', and `.set novolatile'.  */
  int nomove;
  /* Non-zero if we should not optimize branches by moving the target
     of the branch into the delay slot.  Actually, we don't perform
     this optimization anyhow.  Changed by `.set bopt' and `.set
     nobopt'.  */
  int nobopt;
};

/* This is the struct we use to hold the current set of options.  Note
   that we must set the isa field to -1 to indicate that it has not
   been initialized.  */

static struct mips_set_options mips_opts = { -1 };

/* These variables are filled in with the masks of registers used.
   The object format code reads them and puts them in the appropriate
   place.  */
unsigned long mips_gprmask;
unsigned long mips_cprmask[4];

/* MIPS ISA we are using for this output file.  */
static int file_mips_isa;

/* The CPU type as a number: 2000, 3000, 4000, 4400, etc.  */
static int mips_cpu = -1;

/* Whether the processor uses hardware interlocks to protect 
   reads from the HI and LO registers, and thus does not
   require nops to be inserted.

   FIXME: GCC makes a distinction between -mcpu=FOO and -mFOO:
   -mcpu=FOO schedules for FOO, but still produces code that meets the
   requirements of MIPS ISA I.  For example, it won't generate any
   FOO-specific instructions, and it will still assume that any
   scheduling hazards described in MIPS ISA I are there, even if FOO
   has interlocks.  -mFOO gives GCC permission to generate code that
   will only run on a FOO; it will generate FOO-specific instructions,
   and assume interlocks provided by a FOO.

   However, GAS currently doesn't make this distinction; before Jan 28
   1999, GAS's -mcpu=FOO implied -mFOO, which violates GCC's
   assumptions.  The GCC driver passes these flags through to GAS, so
   if GAS actually does anything that doesn't meet MIPS ISA I with
   -mFOO, then GCC's -mcpu=FOO flag isn't going to work.

   And furthermore, it did not assume that -mFOO implied -mcpu=FOO,
   which seems senseless --- why generate code which will only run on
   a FOO, but schedule for something else?

   So now, at least, -mcpu=FOO and -mFOO are exactly equivalent.

   -- Jim Blandy <jimb@cygnus.com> */

#define hilo_interlocks (mips_cpu == 4010                           \
			 || mips_cpu == 5900                        \
                         )

/* Whether the processor uses hardware interlocks to protect reads
   from the GPRs, and thus does not require nops to be inserted.  */
#define gpr_interlocks \
  (mips_opts.isa >= 2  \
   || mips_cpu == 3900)

/* As with other "interlocks" this is used by hardware that has FP
   (co-processor) interlocks.  */
/* Itbl support may require additional care here. */
#define cop_interlocks (mips_cpu == 4300                            \
			|| (mips_cpu == 5900 && ! mips_opts.noreorder)  \
			)

/* mips_emit_delays, which pads the end of a sequence of instructions
   for whatever may follow it, and its check of the nops before a .set
   noreorder block take no account of the R5900's coprocessor
   interlocks.  */
#define cop_interlocks_at_end (mips_cpu == 4300)

/* The interlocks append_insn relies on between two instructions.  In
   reorder mode these are the R5900's whatever CPU -mcpu selects, for
   compatibility with the 2.9-ee-991111 assemblers; in noreorder code
   they are those of the selected CPU.  The padding mips_emit_delays
   adds at the end of a sequence follows the selected CPU too.  */
#define gpr_interlocks_seq (gpr_interlocks || ! mips_opts.noreorder)
#define hilo_interlocks_seq (hilo_interlocks || ! mips_opts.noreorder)
#define cop_interlocks_seq (mips_cpu == 4300 || ! mips_opts.noreorder)
/* Whether the last instruction, which writes HI or LO, followed a read
   of that register in reorder mode, where the nops the CPU needs
   between them were left out (the tx39's multiplies need none anyway):
   the padding at the end of the sequence then has no nop for the
   read.  */
#define HILO_WRITE_INTERLOCKED \
  (! prev_insn_unreordered \
   && ! (mips_cpu == 3900 && (prev_insn.insn_mo->pinfo & INSN_MULT)))

/* 1 if trap instructions should used for overflow rather than break
   instructions.  */
static int mips_trap;

/* Non-zero if any .set noreorder directives were used.  */

static int mips_any_noreorder;

/* Whether a .set noreorder was seen: ps2eeas then sets
   EF_MIPS_NOREORDER.  */
static int sn_noreorder_seen;

/* Mnemonics of the opcode table that ps2eeas rejects whatever the
   operands, by message.  */

static const char *const sn_not_available[] =
{
  "cfc0", "cfc3", "cop3", "ctc0", "ctc3", "ddiv", "ddivu", "dmfc0",
  "dmfc1", "dmfc2", "dmtc0", "dmtc1", "dmtc2", "dmul", "dmulo",
  "dmulou", "dmult", "dmultu", "drem", "dremu", "ldc1", "ldc2", "ldc3",
  "ldxc1", "ll", "lld", "lwc2", "lwc3", "lwxc1", "mad", "madu", "mfc2",
  "mfc3", "movf", "movt", "mtc2", "mtc3", "prefx",
  "rfe", "sc", "scd", "sdc1", "sdc2", "sdc3", "sdxc1", "swc2", "swc3",
  "swxc1", NULL
};

static const char *const sn_not_recognised[] =
{
  "c", "max", "min", "msub", NULL
};

/* The FPU mnemonics of ps2eeas, BASE.FORMAT: those with the single
   format "s" (in either case), those not available whatever the
   format, and the conditions of c.COND.s.  A message about one quotes
   the line up to the mnemonic, as for li, l, s, sync, pmfhl, pmthl
   and the COP2 moves with a suffix.  */

static const char *const sn_fpu_single[] =
{
  "abs", "add", "adda", "div", "madd", "madda", "max", "min", "mov",
  "msub", "msuba", "mul", "mula", "neg", "rsqrt", "sqrt", "sub",
  "suba", NULL
};

static const char *const sn_fpu_unavailable[] =
{
  "ceil", "floor", "movf", "movn", "movt", "movz", "nmadd", "nmsub",
  "recip", "round", "trunc", NULL
};

static const char *const sn_fpu_conditions[] =
{
  "f", "eq", "olt", "ole", "lt", "le", NULL
};

static const char *const sn_hl_formats[] =
{
  "pmfhl.lw", "pmfhl.uw", "pmfhl.slw", "pmfhl.lh", "pmfhl.sh",
  "pmthl.lw", NULL
};

static const char *const sn_dotted_bases[] =
{
  "c", "cvt", "li", "l", "s", "sync", "pmfhl", "pmthl", "cfc2", "ctc2",
  "qmfc2", "qmtc2", NULL
};

/* Older names of MMI instructions in the opcode table, and other
   mnemonics of it, which ps2eeas does not know.  */

static const char *const sn_unknown[] =
{
  "pexoh", "pexow", "phmaddh", "phmsubh", "pintoh", "dror", "flush",
  "invalidate", "lcache", "scache", "bc3f", "bc3fl", "bc3t", "bc3tl",
  "c0", "c1", "c2", "c3", "dctr", "dctw", "jalx", "lwc0", "swc0", "wait",
  NULL
};

static int sn_mnemonic_in PARAMS ((const char *, size_t,
				   const char *const *));

/* Whether the instruction INSN, of the ISA INSN_ISA, can be assembled
   for the processor.  */

static boolean
sn_insn_ok (insn, insn_isa)
     const struct mips_opcode *insn;
     int insn_isa;
{
  boolean ok;

  if (insn_isa <= mips_opts.isa)
    ok = true;
  else if (insn->pinfo == INSN_MACRO
	   && ! (mips_cpu == 5900 && (insn->membership & INSN_5900) != 0))
    ok = false;
  else if ((mips_cpu == 4650 && (insn->membership & INSN_4650) != 0)
	   || (mips_cpu == 4010 && (insn->membership & INSN_4010) != 0)
	   || ((mips_cpu == 4100
		|| mips_cpu == 4111
		)
	       && (insn->membership & INSN_4100) != 0)
	   || (mips_cpu == 3900 && (insn->membership & INSN_3900) != 0)
	   || (mips_cpu == 5900 && (insn->membership & INSN_5900) != 0)
	   || (mips_cpu == 5400 && (insn->membership & INSN_5400) != 0))
    ok = true;
  else
    ok = false;

  if (insn->pinfo != INSN_MACRO)
    {
      if ((mips_cpu == 4650 || mips_cpu == 5900)
	  && (insn->pinfo & FP_D) != 0)
	ok = false;
    }
  return ok;
}

/* Whether ps2eeas has the mnemonic of INSN, the first entry of it in
   the opcode table: one of its entries can be assembled, and it is not
   one ps2eeas does not know (see sn_unknown).  The others it takes for
   unknown ("alni.ob", "xor.ob" as xor of the format ob).  */

static int
sn_has_mnemonic (insn)
     const struct mips_opcode *insn;
{
  const struct mips_opcode *o;

  if (sn_mnemonic_in (insn->name, strlen (insn->name), sn_unknown))
    return 0;
  for (o = insn;
       o < &mips_opcodes[NUMOPCODES] && strcmp (o->name, insn->name) == 0;
       o++)
    {
      int isa;

      if ((o->membership & INSN_ISA) == INSN_ISA1)
	isa = 1;
      else if ((o->membership & INSN_ISA) == INSN_ISA2)
	isa = 2;
      else if ((o->membership & INSN_ISA) == INSN_ISA3)
	isa = 3;
      else if ((o->membership & INSN_ISA) == INSN_ISA4)
	isa = 4;
      else
	isa = 15;
      if (sn_insn_ok (o, isa))
	return 1;
    }
  return 0;
}

/* Whether the statement at S begins with the mnemonic of an instruction
   ps2eeas has (in full, or up to a '.'): a macro of that name does not
   replace it.  */

int
mips_sn_is_mnemonic (s)
     const char *s;
{
  char buf[32];
  size_t n = strcspn (s, " \t");
  const struct mips_opcode *insn;

  if (n >= sizeof buf)
    return 0;
  memcpy (buf, s, n);
  buf[n] = 0;
  if (strcmp (buf, "cvt.s.s") == 0 || strcmp (buf, "cvt.s.d") == 0)
    return 1;
  insn = (struct mips_opcode *) hash_find (op_hash, buf);
  if (insn != NULL && sn_has_mnemonic (insn))
    return 1;
  n = strcspn (buf, ".");
  if (buf[n] != '.')
    return 0;
  buf[n] = 0;
  insn = (struct mips_opcode *) hash_find (op_hash, buf);
  return insn != NULL && sn_has_mnemonic (insn);
}

/* Whether the mnemonic at STR (LEN characters) is in LIST, in either
   case.  */

static int
sn_mnemonic_in (str, len, list)
     const char *str;
     size_t len;
     const char *const *list;
{
  for (; *list != NULL; list++)
    if (strlen (*list) == len && strncasecmp (str, *list, len) == 0)
      return 1;
  return 0;
}

/* The error ps2eeas gives for the mnemonic of STR whatever its
   operands, or NULL.  */

static const char *
sn_mnemonic_error (str)
     const char *str;
{
  size_t n = strcspn (str, " \t");
  const char *dot = memchr (str, '.', n);

  if (sn_mnemonic_in (str, n, sn_not_available))
    return _("Opcode not available for this processor");
  if (sn_mnemonic_in (str, n, sn_not_recognised))
    return _("Opcode not recognised");
  if (dot != NULL)
    {
      size_t base = dot - str;
      const char *fmt = dot + 1;
      size_t len = n - base - 1;
      const char *dot2 = memchr (fmt, '.', len);

      /* "ddiv.g", "ddiv.x".  */
      if (sn_mnemonic_in (str, base, sn_not_available)
	  || sn_mnemonic_in (str, base, sn_fpu_unavailable))
	return _("Opcode not available for this processor");
      if (sn_mnemonic_in (str, base, sn_fpu_single))
	return (len == 1 && tolower ((unsigned char) *fmt) == 's'
		? NULL : _("Illegal format specified"));
      if (base == 1 && tolower ((unsigned char) str[0]) == 'c')
	{
	  if (dot2 == NULL
	      || ! sn_mnemonic_in (fmt, dot2 - fmt, sn_fpu_conditions))
	    return _("Illegal condition code");
	  len -= dot2 + 1 - fmt;
	  fmt = dot2 + 1;
	  return (len == 1 && tolower ((unsigned char) *fmt) == 's'
		  ? NULL : _("Illegal format specified"));
	}
      if (base == 3 && strncasecmp (str, "cvt", 3) == 0)
	{
	  /* cvt.s of s, d or w (all cvt.s.w), cvt.w of s.  */
	  int to = dot2 == fmt + 1 ? tolower ((unsigned char) *fmt) : 0;
	  int from = (dot2 != NULL && dot2 + 2 == str + n
		      ? tolower ((unsigned char) dot2[1]) : 0);

	  if (to == 'd' || to == 'l')
	    return _("Opcode not available for this processor");
	  if (to == 's')
	    return (from == 's' || from == 'd' || from == 'w'
		    ? NULL : _("Illegal format specified"));
	  if (to == 'w')
	    return from == 's' ? NULL : _("Illegal format specified");
	  return _("Opcode not recognised");
	}
      if (base == 2 && strncasecmp (str, "li", 2) == 0
	  && ! (len == 1 && (tolower ((unsigned char) *fmt) == 's'
			     || tolower ((unsigned char) *fmt) == 'd')))
	return _("Unrecognised opcode");
      if (base == 1 && (tolower ((unsigned char) str[0]) == 'l'
			|| tolower ((unsigned char) str[0]) == 's')
	  && ! (len == 1 && (tolower ((unsigned char) *fmt) == 's'
			     || tolower ((unsigned char) *fmt) == 'd')))
	return _("Opcode not recognised");
      if (base == 5 && (strncasecmp (str, "pmfhl", 5) == 0
			|| strncasecmp (str, "pmthl", 5) == 0)
	  && ! sn_mnemonic_in (str, n, sn_hl_formats))
	return _("Unrecognised format specifier");
    }
  /* "sync.l" and "sync.p" only, up to the end of the mnemonic
     ("sync.l,").  */
  if (n > 4 && strncmp (str, "sync.", 5) == 0
      && ! (n == 6 && (str[5] == 'l' || str[5] == 'p')))
    return _("Sync type not recognised");
  return NULL;
}

/* Whether the address operand of the instruction being read is a
   symbol's name alone.  */
static int sn_bare_symbol;

/* The immediate operand of a trap macro, before any code.  */
static expressionS sn_trap_expr;

/* Set once an expression of the operands has %lo or %hi in it where
   ps2eeas cannot represent the relocation ("bltz $2,%lo(r)",
   "addiu $2,$3,%lo(r)+4").  */
static int sn_reloc_bad;

/* Set while a macro puts %hi(r) of imm_expr in an instruction, which a
   %lo must pair.  */
static int sn_macro_hi;

/* Whether the address operand of the instruction being read has a
   base register in parentheses ("r($0)" has one).  */
static int sn_base_given;

/* The tc_fix_data of the fixups append_insn makes (see tc-mips.h).  */
static int sn_nomacro_gprel;

/* Whether the instruction being read had its first register operand
   doubled ("div $2,$3").  */
int sn_two_operands;

/* Whether the branch being read is to a symbol with an addend.  */
static int sn_branch_addend;

/* Set while making fixups ps2eeas cannot represent (see sn_bad_expr),
   2 for those of li (see sn_bad_pair).  */
static int sn_bad_reloc;

/* 'h' or 'l' if the address operand of the instruction being read is
   "%hi(r)" or "%lo(r)": the macro's relocations cannot be represented
   (but "la $2,%lo(r)($3)", an addiu).  */
static int sn_reloc_operator;

/* The register of the third operand of the last instruction that had
   one (0 for an operand which is not a register), and the second of
   an instruction with its first operand doubled ("and $2,$3" is "and
   $2,$2,$3"), which counts as one.  A two-operand divide ("div $2,$3")
   compares this register, not the divisor, with -1.  */
static int sn_third_reg;
static int sn_doubled_reg;
#define SN_DOUBLED 100

static int sn_third_operand PARAMS ((char *, size_t));
static long sn_here PARAMS ((void));
static int sn_back_branch PARAMS ((struct mips_cl_insn *));
static int mips_r5900_loop_nops PARAMS ((expressionS *, int *));
static void sn_register_symbols PARAMS ((void));

static void sn_bad_pair PARAMS ((int *, int));
static int sn_imm_macro PARAMS ((int *, const char *, const char *,
				 const char *, int, int, int));
static void sn_bad_expr PARAMS ((expressionS *));
static int sn_absolute_fix PARAMS ((fixS *, offsetT));

/* Whether an operand of the instruction being read where a value goes
   is a register's name alone ("lui $2,$1"): the operands do not match
   (see my_getExpression).  */
static int sn_register_operand;
static int sn_index_register;

/* Where text after the operands of the instruction being read starts
   that is unexpected, though it starts with a comma (see
   sn_read_operands), and whether no form of the instruction has
   operands.  */
static char *sn_trailing_from;
static int sn_no_operands;

/* The error ps2eeas reports for an operand of the instruction being
   read once all have matched (see sn_code_operand).  */
static const char *sn_operand_error;

/* A base register $at seen by sn_read_operands, to be warned of once
   the instruction is read (sn_at_base_warn), at SN_AT_BASE_PAREN;
   whether text at the end of the line was found from before it.  */
static int sn_at_base_pending, sn_at_base_skipped;
static const char *sn_at_base_paren;
static void sn_at_base_warn PARAMS ((int));

/* Set for a constant offset out of range before a base register (see
   sn_offset_range).  */
static int sn_offset_bad;

static int sn_more_operands PARAMS ((const char *, const char *));
static int sn_too_many_operands PARAMS ((const char *, size_t));
static void sn_align_insn PARAMS ((void));

static int sn_read_operands PARAMS ((const struct mips_opcode *, char *));
static int sn_wide_counts PARAMS ((void));
static int sn_big_operand PARAMS ((expressionS *, offsetT, valueT, int));
static int sn_big_li PARAMS ((expressionS *, int));
/* The instruction and the operand mips_ip is reading, and whether a wide
   constant was read in it (see sn_wide_counts).  */
static const struct mips_opcode *sn_cur_insn;
static int sn_cur_arg;
int sn_wide_seen;
/* The big constant (see sn_big_operand) an 'I' operand was, and whether
   it was one: whether it fits an immediate instruction is decided by
   it (see sn_imm_fits).  */
static expressionS sn_imm_big;
static int sn_imm_big_p;
static int sn_imm_fits PARAMS ((int));
static int sn_sub_imm PARAMS ((void));
static int sn_register_name PARAMS ((char *));
static char *sn_operand_copy PARAMS ((char *, size_t, int));
static int sn_note_register_operand PARAMS ((char *));
static int sn_reloc_operand_bad PARAMS ((expressionS *));
static int sn_value_operand PARAMS ((expressionS *));
static int sn_register_redefined PARAMS ((const char *, size_t));
static const char *sn_code_message PARAMS ((offsetT));
static int sn_code_operand PARAMS ((offsetT));
static int sn_code_rank PARAMS ((const char *));
static int sn_bare_expr PARAMS ((const expressionS *));

/* With .set nomacro ps2eeas reports what it would expand, and the nops
   it would insert, as an error.  */
#define SN_NOMACRO_ERROR() \
  (sn_nomacro_reported = 1, as_bad (_("Macro expansion is disabled")))

/* Set by SN_NOMACRO_ERROR.  */
static int sn_nomacro_reported;

/* Whether .set nomacro has been in effect since the last instruction
   was assembled under it (.set macro clears it).  */
static int sn_nomacro_since_insn;

/* Set when the last instruction assembled was a branch or a jump under
   .set noreorder: ps2eeas allows neither another one nor a macro of
   more than one instruction in its delay slot.  */
static int sn_delay_slot;

/* While sn_delay_check assembles a macro: the instructions it made (but
   while sn_uncounted), and the pinfo of the last one.  */
static int sn_counting;
static int sn_count;
static unsigned long sn_count_pinfo;
static int sn_uncounted;

/* While sn_nomacro_trailing expands a macro only for its messages:
   nothing is emitted.  */
static int sn_dry;

/* Set when load_register loads a constant of more than 32 bits.  */
static int sn_wide_load;

/* The first form of an instruction in a delay slot that matched its
   operands with text after them: ps2eeas checks the delay slot before
   the end of the line (sn_delay_check); likewise, under .set nomacro,
   a macro that is the first such form (sn_nomacro_trailing).  SEEN is
   set once a form has matched so.  */
static struct
{
  int saved, seen;
  struct mips_cl_insn insn;
  expressionS imm, offset, trap;
  bfd_reloc_code_real_type imm_reloc, offset_reloc;
  boolean imm_unmatched_hi;
  int base_given, two_operands, reloc_operator, reloc_bad, bare_symbol;
  int nomacro_gprel, branch_addend, register_operand, imm_big_p;
} sn_trail;

/* Set when the first form of an instruction that matched its operands
   with text after them is a branch or a jump: under .set noreorder,
   ps2eeas checks the next instruction as one in its delay slot, after
   the error ("b x y; b z"); another instruction with text after it
   fills a delay slot.  */
static int sn_trail_branch;

#define SN_BRANCH_PINFO \
  (INSN_UNCOND_BRANCH_DELAY | INSN_COND_BRANCH_DELAY | INSN_COND_BRANCH_LIKELY)


/* The ELF header flags of ps2eeas's objects.  */

unsigned long
mips_sn_elf_flags ()
{
  return (E_MIPS_ARCH_3 | E_MIPS_MACH_5900 | E_MIPS_ABI_EABI64
	  | (sn_noreorder_seen ? EF_MIPS_NOREORDER : 0));
}

/* The size of the small data section.  */
static int g_switch_value = 8;
/* Whether the -G option was used.  */
static int g_switch_seen = 0;

/* The -G value, for the object writer.  */

int
mips_sn_gp_size ()
{
  return g_switch_value;
}

/* Whether ps2eeas takes a symbol to be in .sbss for the size of its
   first .extern: a size (a signed 32-bit number) of at most the -G
   value, even -G 0.  */

int
mips_sn_extern_small (sym)
     symbolS *sym;
{
  return (sym->sn_extern_seen && sym->sn_extern_sized
	  && (long) (int) sym->sn_extern_size <= (long) g_switch_value);
}

/* SYM, which an .extern may have given a size, is defined in section
   SEGNAME: warn if that is not the section the size made it assume,
   .sbss or .bss.  */

void
mips_sn_check_extern (sym, segname)
     symbolS *sym;
     const char *segname;
{
  const char *assumed;

  if (! sym->sn_extern_seen || ! sym->sn_extern_sized)
    return;
  assumed = mips_sn_extern_small (sym) ? ".sbss" : ".bss";
  if (strcmp (segname, assumed) != 0)
    as_warn (_("Symbol %s previously assumed to be in section %s"),
	     S_GET_NAME (sym), assumed);
}

#define N_RMASK 0xc4
#define N_VFP   0xd4

/* If we can determine in advance that GP optimization won't be
   possible, we can skip the relaxation stuff that tries to produce
   GP-relative references.  This makes delay slot optimization work
   better.

   This function can only provide a guess, but it seems to work for
   gcc output.  If it guesses wrong, the only loss should be in
   efficiency; it shouldn't introduce any bugs.  */
static int nopic_need_relax PARAMS ((symbolS *, int));

/* handle of the OPCODE hash table */
struct hash_control *op_hash = NULL;


/* This array holds the chars that always start a comment.  If the
    pre-processor is disabled, these aren't very useful */
const char comment_chars[] = "#";

/* This array holds the chars that only start a comment at the beginning of
   a line.  If the line seems to have the form '# 123 filename'
   .line and .file directives will appear in the pre-processed output */
/* Note that input_file.c hand checks for '#' at the beginning of the
   first line of the input file.  This is because the compiler outputs
   #NO_APP at the beginning of its output. */
/* Also note that C style comments are always supported.  */
const char line_comment_chars[] = "#";

/* This array holds machine specific line separator characters. */
const char line_separator_chars[] = "";

/* Chars that can be used to separate mant from exp in floating point nums */
const char EXP_CHARS[] = "eE";

/* Chars that mean this number is a floating point constant */
/* As in 0f12.456 */
/* or    0d1.2345e12 */
const char FLT_CHARS[] = "rRsSfFdDxXpP";

/* Also be aware that MAXIMUM_NUMBER_OF_CHARS_FOR_FLOAT may have to be
   changed in read.c .  Ideally it shouldn't have to know about it at all,
   but nothing is ideal around here.
 */

const char *insn_error;

static int auto_align = 1;

/* To output NOP instructions correctly, we need to keep information
   about the previous two instructions.  */

/* Whether we are optimizing.  The default value of 2 means to remove
   unneeded NOPs and swap branch instructions when possible.  A value
   of 1 means to not swap branches.  A value of 0 means to always
   insert NOPs.  */
static int mips_optimize = 2;

/* The previous instruction.  */
static struct mips_cl_insn prev_insn;

/* The instruction before prev_insn.  */
static struct mips_cl_insn prev_prev_insn;

/* If we don't want information for prev_insn or prev_prev_insn, we
   point the insn_mo field at this dummy integer.  */
static const struct mips_opcode dummy_opcode = { 0 };

/* Non-zero if prev_insn is valid.  */
static int prev_insn_valid;

/* The frag for the previous instruction.  */
static struct frag *prev_insn_frag;

/* The offset into prev_insn_frag for the previous instruction.  */
static long prev_insn_where;

/* The reloc type for the previous instruction, if any.  */
static bfd_reloc_code_real_type prev_insn_reloc_type;

/* The reloc for the previous instruction, if any.  */
static fixS *prev_insn_fixp;

/* Non-zero if the previous instruction was in a delay slot.  */
static int prev_insn_is_delay_slot;

/* Non-zero if the previous instruction was in a .set noreorder.  */
static int prev_insn_unreordered;


/* Non-zero if the previous previous instruction was in a .set
   noreorder.  */
static int prev_prev_insn_unreordered;

/* If this is set, it points to a frag holding nop instructions which
   were inserted before the start of a noreorder section.  If those
   nops turn out to be unnecessary, the size of the frag can be
   decreased.  */
static fragS *prev_nop_frag;

/* The number of nop instructions we created in prev_nop_frag.  */
static int prev_nop_frag_holds;

/* The number of nop instructions that we know we need in
   prev_nop_frag. */
static int prev_nop_frag_required;

/* The number of instructions we've seen since prev_nop_frag.  */
static int prev_nop_frag_since;

/* For ECOFF and ELF, relocations against symbols are done in two
   parts, with a HI relocation and a LO relocation.  Each relocation
   has only 16 bits of space to store an addend.  This means that in
   order for the linker to handle carries correctly, it must be able
   to locate both the HI and the LO relocation.  This means that the
   relocations must appear in order in the relocation table.

   In order to implement this, we keep track of each unmatched HI
   relocation.  We then sort them so that they immediately precede the
   corresponding LO relocation. */

struct mips_hi_fixup
{
  /* Next HI fixup.  */
  struct mips_hi_fixup *next;
  /* This fixup.  */
  fixS *fixp;
  /* The section this fixup is in.  */
  segT seg;
};

/* The list of unmatched HI relocs.  */

static struct mips_hi_fixup *mips_hi_fixup_list;


/* Since the MIPS does not have multiple forms of PC relative
   instructions, we do not have to do relaxing as is done on other
   platforms.  However, we do have to handle GP relative addressing
   correctly, which turns out to be a similar problem.

   Every macro that refers to a symbol can occur in (at least) two
   forms, one with GP relative addressing and one without.  For
   example, loading a global variable into a register generally uses
   a macro instruction like this:
     lw $4,i
   If i can be addressed off the GP register (this is true if it is in
   the .sbss or .sdata section, or if it is known to be smaller than
   the -G argument) this will generate the following instruction:
     lw $4,i($gp)
   This instruction will use a GPREL reloc.  If i can not be addressed
   off the GP register, the following instruction sequence will be used:
     lui $at,i
     lw $4,i($at)
   In this case the first instruction will have a HI16 reloc, and the
   second reloc will have a LO16 reloc.  Both relocs will be against
   the symbol i.

   The issue here is that we may not know whether i is GP addressable
   until after we see the instruction that uses it.  Therefore, we
   want to be able to choose the final instruction sequence only at
   the end of the assembly.  This is similar to the way other
   platforms choose the size of a PC relative instruction only at the
   end of assembly.

   When generating position independent code we do not use GP
   addressing in quite the same way, but the issue still arises as
   external symbols and local symbols must be handled differently.

   We handle these issues by actually generating both possible
   instruction sequences.  The longer one is put in a frag_var with
   type rs_machine_dependent.  We encode what to do with the frag in
   the subtype field.  We encode (1) the number of existing bytes to
   replace, (2) the number of new bytes to use, (3) the offset from
   the start of the existing bytes to the first reloc we must generate
   (that is, the offset is applied from the start of the existing
   bytes after they are replaced by the new bytes, if any), (4) the
   offset from the start of the existing bytes to the second reloc,
   (5) whether a third reloc is needed (the third reloc is always four
   bytes after the second reloc), and (6) whether to warn if this
   variant is used (this is sometimes needed if .set nomacro or .set
   noat is in effect).  All these numbers are reasonably small.

   Generating two instruction sequences must be handled carefully to
   ensure that delay slots are handled correctly.  Fortunately, there
   are a limited number of cases.  When the second instruction
   sequence is generated, append_insn is directed to maintain the
   existing delay slot information, so it continues to apply to any
   code after the second instruction sequence.  This means that the
   second instruction sequence must not impose any requirements not
   required by the first instruction sequence.

   These variant frags are then handled in functions called by the
   machine independent code.  md_estimate_size_before_relax returns
   the final size of the frag.  md_convert_frag sets up the final form
   of the frag.  tc_gen_reloc adjust the first reloc and adds a second
   one if needed.  */
#define RELAX_ENCODE(old, new, reloc1, reloc2, reloc3, warn) \
  ((relax_substateT) \
   (((old) << 23) \
    | ((new) << 16) \
    | (((reloc1) + 64) << 9) \
    | (((reloc2) + 64) << 2) \
    | ((reloc3) ? (1 << 1) : 0) \
    | ((warn) ? 1 : 0)))
#define RELAX_OLD(i) (((i) >> 23) & 0x7f)
#define RELAX_NEW(i) (((i) >> 16) & 0x7f)
#define RELAX_RELOC1(i) ((bfd_vma)(((i) >> 9) & 0x7f) - 64)
#define RELAX_RELOC2(i) ((bfd_vma)(((i) >> 2) & 0x7f) - 64)
#define RELAX_RELOC3(i) (((i) >> 1) & 1)
#define RELAX_WARN(i) ((i) & 1)


/* Prototypes for static functions.  */

#ifdef __STDC__
#define internalError() \
    as_fatal (_("internal Error, line %d, %s"), __LINE__, __FILE__)
#else
#define internalError() as_fatal (_("MIPS internal Error"));
#endif

/* The operand format of the break the divide and remainder macros emit:
   the R5900's break takes its code in bits 6..25 ("B"), the other CPUs'
   in bits 16..25 ("c").  */
#define BREAK_FMT (mips_cpu == 5900 ? "B" : "c")

/* Whether INSN is a macro of the R5900 that needs double precision
   instructions, which the R5900 does not have: ldc1 and sdc1 from MIPS
   II on, and trunc.w.d.  ps2eeas expands l.d and s.d to ldc1 and sdc1
   on the R5900 too, so these are not among them.  */
#define R5900_FP_D_MACRO(insn) \
  (mips_cpu == 5900 && (insn)->pinfo == INSN_MACRO \
   && ((insn)->mask == M_TRUNCWD \
       || (mips_opts.isa >= 2 \
	   && ((insn)->mask == M_LDC1_AB || (insn)->mask == M_SDC1_AB))))

enum mips_regclass { MIPS_GR_REG, MIPS_FP_REG };

static int insn_uses_reg PARAMS ((struct mips_cl_insn *ip,
				  unsigned int reg, enum mips_regclass class));
static void append_insn PARAMS ((char *place,
				 struct mips_cl_insn * ip,
				 expressionS * p,
				 bfd_reloc_code_real_type r,
				 boolean));
static void mips_no_prev_insn PARAMS ((int));
static void mips_emit_delays PARAMS ((boolean));
#ifdef USE_STDARG
static void macro_build PARAMS ((char *place, int *counter, expressionS * ep,
				 const char *name, const char *fmt,
				 ...));
#else
static void macro_build ();
#endif
static void macro_build_lui PARAMS ((char *place, int *counter,
				     expressionS * ep, int regnum));
static void set_at PARAMS ((int *counter, int reg, int unsignedp));
static void check_absolute_expr PARAMS ((struct mips_cl_insn * ip,
					 expressionS *));
static void load_register PARAMS ((int *, int, expressionS *, int));
static void sn_li_register PARAMS ((int *, int, expressionS *, int));
static int sn_trap_imm PARAMS ((int));
static int sn_div_warning PARAMS ((const char *));
static void load_address PARAMS ((int *counter, int reg, expressionS *ep));
static void macro PARAMS ((struct mips_cl_insn * ip));
#ifdef LOSING_COMPILER
static void macro2 PARAMS ((struct mips_cl_insn * ip));
#endif
static void mips_ip PARAMS ((char *str, struct mips_cl_insn * ip));
static int my_getSmallExpression PARAMS ((expressionS * ep, char *str));
static int sn_reloc_char PARAMS ((expressionS *));
static const char *sn_base_error PARAMS ((char *));
static const char *sn_base_text_error PARAMS ((char *));
static int sn_base_expr PARAMS ((char *, char **));
static int sn_offset_base_error PARAMS ((char *));
static int sn_operands_syntax PARAMS ((char *));
static void sn_offset_range PARAMS ((const struct mips_opcode *));
static void mips_align PARAMS ((int to, int fill, symbolS *label));
static void s_align PARAMS ((int));
static void s_change_sec PARAMS ((int));
static void s_cons PARAMS ((int));
static void s_float_cons PARAMS ((int));
static void s_mips_globl PARAMS ((int));
static void s_option PARAMS ((int));
static void s_mipsset PARAMS ((int));
static void s_sn_extern PARAMS ((int));
static void s_sn_ent PARAMS ((int));
static void s_sn_end PARAMS ((int));
static void s_sn_frame PARAMS ((int));
static void s_sn_mask PARAMS ((int));
static void s_sn_pic PARAMS ((int));
static void s_sn_xdef PARAMS ((int));
static void md_obj_begin PARAMS ((void));
static long get_number PARAMS ((void));
static void s_mips_weakext PARAMS ((int));
static void s_sn_extern PARAMS ((int));
static void s_sn_ent PARAMS ((int));
static void s_sn_end PARAMS ((int));
static void s_sn_frame PARAMS ((int));
static void s_sn_mask PARAMS ((int));
static void s_file PARAMS ((int));


static int validate_mips_insn PARAMS ((const struct mips_opcode *));

/* Pseudo-op table.

   The following pseudo-ops from the Kane and Heinrich MIPS book
   should be defined here, but are currently unsupported: .alias,
   .galive, .gjaldef, .gjrlive, .livereg, .noalias.

   The following pseudo-ops from the Kane and Heinrich MIPS book are
   specific to the type of debugging information being generated, and
   should be defined by the object format: .aent, .begin, .bend,
   .bgnb, .end, .endb, .ent, .fmask, .frame, .loc, .mask, .verstamp,
   .vreg.

   The following pseudo-ops from the Kane and Heinrich MIPS book are
   not MIPS CPU specific, but are also not specific to the object file
   format.  This file is probably the best place to define them, but
   they are not currently supported: .asm0, .endr, .lab, .repeat,
   .struct.  */

static const pseudo_typeS mips_pseudo_table[] =
{
 /* MIPS specific pseudo-ops.  */
  {"option", s_option, 0},
  {"set", s_mipsset, 0},
  {"rdata", s_change_sec, 'r'},
  {"sdata", s_change_sec, 's'},
  {"lit4", s_change_sec, '4'},
  {"lit8", s_change_sec, '8'},
  {"livereg", s_ignore, 0},
  {"abicalls", s_sn_pic, 4},
  {"cpload", s_sn_pic, 0},
  {"cprestore", s_sn_pic, 1},
  {"gpword", s_sn_pic, 2},
  {"cpadd", s_sn_pic, 3},
  {"insn", s_ignore, 0},

 /* Relatively generic pseudo-ops that happen to be used on MIPS
     chips.  */
  {"asciiz", stringer, 1},
  {"bss", s_change_sec, 'b'},
  {"err", s_err, 0},
  {"half", s_cons, 1},
  {"dword", s_cons, 3},
  {"weakext", s_mips_weakext, 0},
  {"extern", s_sn_extern, 0},
  {"xref", s_sn_extern, 0},
  {"xdef", s_sn_xdef, 0},
  {"rodata", s_change_sec, 'r'},
  {"sbss", s_change_sec, 'S'},
  {"stabs", s_sn_stab, 's'},
  {"stabd", s_sn_stab, 'd'},
  {"ent", s_sn_ent, 0},
  {"end", s_sn_end, 0},
  {"frame", s_sn_frame, 0},
  {"mask", s_sn_mask, 'R'},
  {"fmask", s_sn_mask, 'F'},

 /* These pseudo-ops are defined in read.c, but must be overridden
     here for one reason or another.  */
  {"align", s_align, 0},
  {"byte", s_cons, 0},
  {"data", s_change_sec, 'd'},
  {"double", s_float_cons, 'd'},
  {"float", s_float_cons, 'f'},
  {"globl", s_mips_globl, 0},
  {"global", s_mips_globl, 0},
  {"hword", s_cons, 1},
  {"int", s_cons, 2},
  {"long", s_cons, 2},
  {"octa", s_cons, 4},
  {"quad", s_cons, 3},
  {"short", s_cons, 1},
  {"single", s_float_cons, 'f'},
  {"stabn", s_sn_stab, 'n'},
  {"text", s_change_sec, 't'},
  {"word", s_cons, 2},
  { 0 },
};

static const pseudo_typeS mips_nonecoff_pseudo_table[] = {
 /* These pseudo-ops should be defined by the object file format.
    However, a.out doesn't support them, so we have versions here.  */
  {"file", s_file, 0},
  { 0 },
};

extern void pop_insert PARAMS ((const pseudo_typeS *));

void
mips_pop_insert ()
{
  pop_insert (mips_pseudo_table);
  pop_insert (mips_nonecoff_pseudo_table);
}

/* Symbols labelling the current insn.  */

struct insn_label_list
{
  struct insn_label_list *next;
  symbolS *label;
};

static struct insn_label_list *insn_labels;
static struct insn_label_list *free_insn_labels;

static void mips_clear_insn_labels PARAMS ((void));

static inline void
mips_clear_insn_labels ()
{
  register struct insn_label_list **pl;

  for (pl = &free_insn_labels; *pl != NULL; pl = &(*pl)->next)
    ;
  *pl = insn_labels;
  insn_labels = NULL;
}

char *expr_end;

/* Expressions which appear in instructions.  These are set by
   mips_ip.  */

expressionS imm_expr;
static expressionS offset_expr;

/* Relocs associated with imm_expr and offset_expr.  */

bfd_reloc_code_real_type imm_reloc;
static bfd_reloc_code_real_type offset_reloc;

/* This is set by mips_ip if imm_reloc is an unmatched HI16_S reloc.  */

static boolean imm_unmatched_hi;


#ifdef MIPS_STABS_ELF
/* The pdr segment for per procedure frame/regmask info */

static segT pdr_seg;
#endif

/*
 * This function is called once, at assembler startup time.  It should
 * set up all the tables, etc. that the MD part of the assembler will need.
 */
void
md_begin ()
{
  boolean ok = false;
  register const char *retval = NULL;
  register unsigned int i = 0;
  const char *cpu;
  char *a = NULL;
  int broken = 0;
  int mips_isa_from_cpu;

  cpu = TARGET_CPU;
  if (strcmp (cpu + (sizeof TARGET_CPU) - 3, "el") == 0)
    {
      a = xmalloc (sizeof TARGET_CPU);
      strcpy (a, TARGET_CPU);
      a[(sizeof TARGET_CPU) - 3] = '\0';
      cpu = a;
    }

  if (mips_cpu < 0)
    {
      /* Set mips_cpu based on TARGET_CPU, unless TARGET_CPU is
         just the generic 'mips', in which case set mips_cpu based
         on the given ISA, if any. */

      if (strcmp (cpu, "mips") == 0)
        {
          if (mips_opts.isa < 0)
            mips_cpu = 3000;   

          else if (mips_opts.isa == 2)
            mips_cpu = 6000;

          else if (mips_opts.isa == 3)
            mips_cpu = 4000;

          else if (mips_opts.isa == 4)
            mips_cpu = 8000;

          else 
            mips_cpu = 3000;
        }
      
      else if (strcmp (cpu, "r3900") == 0
               || strcmp (cpu, "mipstx39") == 0
               )
        mips_cpu = 3900;

      else if (strcmp (cpu, "r6000") == 0
	       || strcmp (cpu, "mips2") == 0)
        mips_cpu = 6000;

      else if (strcmp (cpu, "mips64") == 0
	       || strcmp (cpu, "r4000") == 0
	       || strcmp (cpu, "mips3") == 0)
        mips_cpu = 4000;

      else if (strcmp (cpu, "r4400") == 0)
        mips_cpu = 4400;

      else if (strcmp (cpu, "mips64orion") == 0
	       || strcmp (cpu, "r4600") == 0)
        mips_cpu = 4600;

      else if (strcmp (cpu, "r4650") == 0)
        mips_cpu = 4650;

      else if (strcmp (cpu, "mips64vr4300") == 0)
        mips_cpu = 4300;

      else if (strcmp (cpu, "mips64vr4111") == 0)
        mips_cpu = 4111;

      else if (strcmp (cpu, "mips64vr4100") == 0)
        mips_cpu = 4100;

      else if (strcmp (cpu, "r4010") == 0)
        mips_cpu = 4010;


      else if (strcmp (cpu, "r5000") == 0
	       || strcmp (cpu, "mips64vr5000") == 0)
        mips_cpu = 5000;

      else if (strcmp (cpu, "r5400") == 0
	       || strcmp (cpu, "mips64vr5400") == 0)
        mips_cpu = 5400;

      else if (strcmp (cpu, "r5900") == 0
	       || strcmp (cpu, "mips64r5900") == 0)
        mips_cpu = 5900;

      else if (strcmp (cpu, "r8000") == 0
	       || strcmp (cpu, "mips4") == 0)
        mips_cpu = 8000;
      
      else if (strcmp (cpu, "r10000") == 0)
        mips_cpu = 10000;

      else
        mips_cpu = 3000;
    }

  if (mips_cpu == 3000
      || mips_cpu == 3900)
    mips_isa_from_cpu = 1;

  else if (mips_cpu == 6000
	   || mips_cpu == 4010)
    mips_isa_from_cpu = 2;

  else if (mips_cpu == 4000
	   || mips_cpu == 4100
	   || mips_cpu == 4111
	   || mips_cpu == 4400
	   || mips_cpu == 4300
	   || mips_cpu == 4600
	   || mips_cpu == 4650
	   || mips_cpu == 5900)
    mips_isa_from_cpu = 3;

  else if (mips_cpu == 5000
	   || mips_cpu == 5400
	   || mips_cpu == 8000
               || mips_cpu == 10000)
    mips_isa_from_cpu = 4;

  else
    mips_isa_from_cpu = -1;

  if (mips_opts.isa == -1)
    {
      if (mips_isa_from_cpu != -1)
	mips_opts.isa = mips_isa_from_cpu;
      else
	mips_opts.isa = 1;
    }

  /* End of TARGET_CPU processing, get rid of malloced memory
     if necessary. */
  cpu = NULL;
  if (a != NULL)
    {
    free (a);
    a = NULL;
    }

  if (mips_opts.isa < 2 && mips_trap)
    as_bad (_("trap exception not supported at ISA 1"));

  if (mips_cpu != 0 && mips_cpu != -1)
    {
      ok = bfd_set_arch_mach (stdoutput, bfd_arch_mips, mips_cpu);
    }
  else
    {
      switch (mips_opts.isa)
	{
	case 1:
	  ok = bfd_set_arch_mach (stdoutput, bfd_arch_mips, 3000);
	  break;
	case 2:
	  ok = bfd_set_arch_mach (stdoutput, bfd_arch_mips, 6000);
	  break;
	case 3:
	  ok = bfd_set_arch_mach (stdoutput, bfd_arch_mips, 4000);
	  break;
	case 4:
	  ok = bfd_set_arch_mach (stdoutput, bfd_arch_mips, 8000);
	  break;
	}
    }

  if (! ok)
    as_warn (_("Could not set architecture and machine"));

  file_mips_isa = mips_opts.isa;

  op_hash = hash_new ();

  for (i = 0; i < NUMOPCODES;)
    {
      const char *name = mips_opcodes[i].name;

      retval = hash_insert (op_hash, name, (PTR) &mips_opcodes[i]);
      if (retval != NULL)
	{
	  fprintf (stderr, _("internal error: can't hash `%s': %s\n"),
		   mips_opcodes[i].name, retval);
	  /* Probably a memory allocation problem?  Give up now.  */
	  as_fatal (_("Broken assembler.  No assembly attempted."));
	}
      do
	{
	  if (mips_opcodes[i].pinfo != INSN_MACRO)
	    {
	      if (!validate_mips_insn (&mips_opcodes[i]))
		broken = 1;
	    }
	  ++i;
	}
      while ((i < NUMOPCODES) && !strcmp (mips_opcodes[i].name, name));
    }

  if (broken)
    as_fatal (_("Broken assembler.  No assembly attempted."));

  sn_register_symbols ();

  mips_no_prev_insn (false);

  mips_gprmask = 0;
  mips_cprmask[0] = 0;
  mips_cprmask[1] = 0;
  mips_cprmask[2] = 0;
  mips_cprmask[3] = 0;

  /* set the default alignment for the text section (2**2) */
  record_alignment (text_section, 2);

  if (USE_GLOBAL_POINTER_OPT)
    bfd_set_gp_size (stdoutput, g_switch_value);

  if (OUTPUT_FLAVOR == bfd_target_elf_flavour)
    {
      /* On a native system, sections must be aligned to 16 byte
	 boundaries.  When configured for an embedded ELF target, we
	 don't bother.  */
      if (strcmp (TARGET_OS, "elf") != 0)
	{
	  (void) bfd_set_section_alignment (stdoutput, text_section, 4);
	  (void) bfd_set_section_alignment (stdoutput, data_section, 4);
	  (void) bfd_set_section_alignment (stdoutput, bss_section, 4);
	}

      /* Create a .reginfo section for register masks and a .mdebug
	 section for debugging information.  */
      {
	segT seg;
	subsegT subseg;
	flagword flags;
	segT sec;

	seg = now_seg;
	subseg = now_subseg;

	/* The ABI says this section should be loaded so that the
	   running program can access it.  However, we don't load it
	   if we are configured for an embedded target */
	flags = SEC_READONLY | SEC_DATA;
	if (strcmp (TARGET_OS, "elf") != 0)
	  flags |= SEC_ALLOC | SEC_LOAD;

	/* The object gets a .reginfo of its own (see sn-elf.c); one in
	   the input is a section like any other.  */
	if (mips_64)
	  {
	    /* The 64-bit ABI uses a .MIPS.options section rather than
               .reginfo section.  */
	    sec = subseg_new (".MIPS.options", (subsegT) 0);
	    (void) bfd_set_section_flags (stdoutput, sec, flags);
	    (void) bfd_set_section_alignment (stdoutput, sec, 3);

#ifdef OBJ_ELF
	    /* Set up the option header.  */
	    {
	      Elf_Internal_Options opthdr;
	      char *f;

	      opthdr.kind = ODK_REGINFO;
	      opthdr.size = (sizeof (Elf_External_Options)
			     + sizeof (Elf64_External_RegInfo));
	      opthdr.section = 0;
	      opthdr.info = 0;
	      f = frag_more (sizeof (Elf_External_Options));
	      bfd_mips_elf_swap_options_out (stdoutput, &opthdr,
					     (Elf_External_Options *) f);

	      mips_regmask_frag = frag_more (sizeof (Elf64_External_RegInfo));
	    }
#endif
	  }

#ifdef MIPS_STABS_ELF
	pdr_seg = subseg_new (".pdr", (subsegT) 0);
	(void) bfd_set_section_flags (stdoutput, pdr_seg,
			     SEC_READONLY | SEC_RELOC | SEC_DEBUGGING);
	(void) bfd_set_section_alignment (stdoutput, pdr_seg, 2);
#endif

	subseg_set (seg, subseg);
      }
    }

  md_obj_begin ();
}

void
md_mips_end ()
{
  sn_mdebug_finish ();
}

/* Of the mnemonic at STR, as mips_ip finds it: 1 for one ps2eeas
   always takes for a macro, reported as one under .set nomacro or in a
   delay slot before its operands are read; 2 for one not allowed in a
   delay slot whatever its operands; else 0.  */

static int
sn_mnemonic_kind (str)
     char *str;
{
  static const char *const macros[] =
  {
    "abs", "dabs", "dla", "la", "mul", "mulo", "mulou", "rol", "ror",
    "uld", "ulw", "usd", "ush", "usw", NULL
  };
  static const char *const no_slot[] = { "eret", "sync.l", "sync.p", NULL };
  const struct mips_opcode *o;
  size_t n = strcspn (str, " \t");
  char save = str[n];

  str[n] = '\0';
  o = (const struct mips_opcode *) hash_find (op_hash, str);
  str[n] = save;
  if (o == NULL)
    {
      n = strcspn (str, " \t.");
      if (str[n] != '.')
	return 0;
      str[n] = '\0';
      o = (const struct mips_opcode *) hash_find (op_hash, str);
      str[n] = '.';
      if (o == NULL)
	return 0;
    }
  if (sn_mnemonic_in (o->name, strlen (o->name), macros))
    return 1;
  if (sn_mnemonic_in (o->name, strlen (o->name), no_slot))
    return 2;
  return 0;
}

/* Keep the form IP of an instruction in a delay slot that matched with
   text after its operands (sn_trail), if it is the first.  */

static void
sn_save_trail (ip)
     struct mips_cl_insn *ip;
{
  const struct mips_opcode *o = ip->insn_mo;

  if (! sn_trail.saved && ! sn_trail_branch)
    sn_trail_branch = (o->pinfo == INSN_MACRO
		       ? (o->name[0] == 'b' || strcmp (o->name, "j") == 0
			  || strcmp (o->name, "jal") == 0)
		       : (o->pinfo & SN_BRANCH_PINFO) != 0);
  if (sn_trail.seen)
    return;
  sn_trail.seen = 1;
  if (! sn_delay_slot
      && ! (mips_opts.warn_about_macros && o->pinfo == INSN_MACRO))
    return;
  sn_trail.saved = 1;
  sn_trail.insn = *ip;
  sn_trail.imm = imm_expr;
  sn_trail.offset = offset_expr;
  sn_trail.trap = sn_trap_expr;
  sn_trail.imm_reloc = imm_reloc;
  sn_trail.offset_reloc = offset_reloc;
  sn_trail.imm_unmatched_hi = imm_unmatched_hi;
  sn_trail.base_given = sn_base_given;
  sn_trail.two_operands = sn_two_operands;
  sn_trail.reloc_operator = sn_reloc_operator;
  sn_trail.reloc_bad = sn_reloc_bad;
  sn_trail.bare_symbol = sn_bare_symbol;
  sn_trail.nomacro_gprel = sn_nomacro_gprel;
  sn_trail.branch_addend = sn_branch_addend;
  sn_trail.register_operand = sn_register_operand;
  sn_trail.imm_big_p = sn_imm_big_p;
}

static void
sn_restore_trail ()
{
  imm_expr = sn_trail.imm;
  offset_expr = sn_trail.offset;
  sn_trap_expr = sn_trail.trap;
  imm_reloc = sn_trail.imm_reloc;
  offset_reloc = sn_trail.offset_reloc;
  imm_unmatched_hi = sn_trail.imm_unmatched_hi;
  sn_base_given = sn_trail.base_given;
  sn_two_operands = sn_trail.two_operands;
  sn_reloc_operator = sn_trail.reloc_operator;
  sn_reloc_bad = sn_trail.reloc_bad;
  sn_bare_symbol = sn_trail.bare_symbol;
  sn_nomacro_gprel = sn_trail.nomacro_gprel;
  sn_branch_addend = sn_trail.branch_addend;
  sn_register_operand = sn_trail.register_operand;
  sn_imm_big_p = sn_trail.imm_big_p;
}

/* Whether a macro MASK on a constant wider than 64 bits reports it out
   of range in a delay slot too: li and the like, the traps, the jumps
   and the divisions.  */

static int
sn_wide_macro_ok (mask)
     int mask;
{
  return (mask == M_LI || mask == M_DLI || mask == M_LI_S || mask == M_LI_SS
	  || mask == M_LI_D || mask == M_LI_DD || sn_trap_imm (mask)
	  || mask == M_J_A || mask == M_JAL_A
	  || mask == M_DIV_3I || mask == M_DIVU_3I || mask == M_REM_3I
	  || mask == M_REMU_3I || mask == M_DDIV_3I || mask == M_DDIVU_3I
	  || mask == M_DREM_3I || mask == M_DREMU_3I);
}

/* The shift amount just read into imm_expr for INSN: in a delay slot,
   one not a constant of a doubleword shift is reported as a macro
   (ps2eeas itself fails on it elsewhere).  Return nonzero if it was.  */

static int
sn_delay_shift (insn)
     const struct mips_opcode *insn;
{
  if (! sn_delay_slot || insn->name[0] != 'd' || sn_register_operand
      || imm_expr.X_op == O_constant || imm_expr.X_op == O_big)
    return 0;
  as_bad (_("Macro expansion not allowed in a delay slot"));
  sn_expr_error = 1;
  return 1;
}

/* For IP, a branch in a delay slot: 2 if it is to a label of the
   section defined by now, alone, or to "." less a constant, out of its
   reach (".-0x20000"); 3 if it closes a short loop under .set nomacro;
   1 if it closes a short loop, whose padding is a macro there ("1: b
   2f; b 1b"); 0 otherwise.  To a constant, a jump from -5 to -1 closes
   one, whatever the loop limit, a branch none.  */

static int
sn_back_branch (ip)
     struct mips_cl_insn *ip;
{
  symbolS *s;
  int n, six;

  if (offset_expr.X_op == O_constant)
    {
      if (strchr (ip->insn_mo->args, 'a') == NULL
	  || offset_expr.X_add_number < -5 || offset_expr.X_add_number > -1)
	return 0;
      return mips_opts.warn_about_macros && sn_nomacro_since_insn ? 3 : 1;
    }
  if (strchr (ip->insn_mo->args, 'p') == NULL)
    return 0;
  if (offset_expr.X_op == O_symbol
      && S_IS_DEFINED (s = offset_expr.X_add_symbol)
      && S_GET_SEGMENT (s) == now_seg
      && ((strcmp (S_GET_NAME (s), FAKE_LABEL_NAME) == 0
	   && s->sy_frag != &zero_address_frag)
	  ? offset_expr.X_add_number <= 0
	  : (offset_expr.X_add_number == 0 && offset_expr.X_sn_add == 0
	     && ! offset_expr.X_sn_fadd))
      && sn_label_offset (s) >= 0
      && (sn_label_offset (s) + (long) offset_expr.X_add_number
	  - (sn_here () + 4)) < -0x20000)
    return 2;
  n = mips_r5900_loop_nops (&offset_expr, &six);
  if (six > 0 && mips_opts.warn_about_macros && sn_nomacro_since_insn)
    return 3;
  return n > 0;
}

/* IP is in the delay slot of a branch.  ps2eeas does not allow a
   branch or a jump there, nor a macro of more than one instruction (but
   li of a constant of more than 32 bits, li.d to a general register,
   or the xori of sge): a macro is assembled with its messages held to
   see what it makes.  Return 1 if an error was reported, 2 if IP was
   assembled, 0 if it is to be assembled.  When TRAILING, IP had text
   after its operands: nothing is assembled and 0 means that is the
   error.  */

static int
sn_delay_check (ip, trailing)
     struct mips_cl_insn *ip;
     int trailing;
{
  int errors;

  /* (j and jal of a constant are macros here, "j -1".)  */
  if (ip->insn_mo->pinfo != INSN_MACRO
      || ((ip->insn_mo->mask == M_J_A || ip->insn_mo->mask == M_JAL_A)
	  && sn_back_branch (ip) != 0))
    {
      if (ip->insn_mo->pinfo != INSN_MACRO
	  && (ip->insn_mo->pinfo & SN_BRANCH_PINFO) == 0)
	return 0;
      switch (sn_back_branch (ip))
	{
	case 3:
	  SN_NOMACRO_ERROR ();
	  break;
	case 2:
	  as_bad (_("Value out of range"));
	  break;
	case 1:
	  as_bad (_("Macro expansion not allowed in a delay slot"));
	  break;
	default:
	  as_bad (_("Instruction is not allowed in a delay slot"));
	  break;
	}
      return 1;
    }

  errors = had_errors ();
  sn_nomacro_reported = 0;
  sn_hold_messages ();
  sn_counting = 1;
  sn_count = 0;
  sn_bad_reloc = sn_reloc_operator != 0 || sn_reloc_bad;
  macro (ip);
  sn_bad_reloc = 0;
  sn_counting = 0;
  errors = had_errors () > errors;

  /* .set nomacro comes first.  */
  if (mips_opts.warn_about_macros && (errors || sn_nomacro_reported))
    {
      sn_release_messages (1);
      sn_delay_slot = 1;
      return 1;
    }
  if (errors || sn_count > 1)
    {
      sn_release_messages (2);
      as_bad (_("Macro expansion not allowed in a delay slot"));
      sn_delay_slot = 1;
      return 1;
    }
  if (sn_count == 1 && (sn_count_pinfo & SN_BRANCH_PINFO) != 0)
    {
      sn_release_messages (0);
      as_bad (_("Instruction is not allowed in a delay slot"));
      sn_delay_slot = 1;
      return 1;
    }
  sn_release_messages (! trailing);
  if (trailing)
    {
      sn_delay_slot = 1;
      return 0;
    }
  return 2;
}

/* Under .set nomacro, IP, a macro, matched its operands with text after
   them, no instruction before it having done so: ps2eeas reports what
   the macro would make an error of first ("addiu $2,$3,0x10000 x" is
   out of range, "li $2,r x" a macro), else the text.  It is expanded
   with nothing emitted and its messages held; return 1 if they were
   errors, printed then.  Only a macro of constants is, or li, whose
   address alone is the error.  */

static int
sn_nomacro_trailing (ip)
     struct mips_cl_insn *ip;
{
  int errors, mask = ip->insn_mo->mask;

  if (mask != M_LI
      && ((imm_expr.X_op != O_absent && imm_expr.X_op != O_constant
	   && imm_expr.X_op != O_big)
	  || (offset_expr.X_op != O_absent
	      && offset_expr.X_op != O_constant
	      && offset_expr.X_op != O_big)
	  || mask == M_LI_S || mask == M_LI_D || mask == M_LI_SS
	  || mask == M_LI_DD))
    return 0;
  errors = had_errors ();
  sn_nomacro_reported = 0;
  sn_hold_messages ();
  sn_dry = 1;
  sn_bad_reloc = sn_reloc_operator != 0 || sn_reloc_bad;
  macro (ip);
  sn_bad_reloc = 0;
  sn_dry = 0;
  if (had_errors () > errors || sn_nomacro_reported)
    {
      sn_release_messages (1);
      return 1;
    }
  sn_release_messages (0);
  return 0;
}

/* ps2eeas takes a symbol set to a register ("x = $3", or "x = y" and
   "y = $f3") for that register in an instruction's operands, wherever
   the register's name would be ("addu $2,$3,x", "lw $2,0(x)"), but for
   the names of VU0 registers (see sn_vu0_keeps).  Return STR, the
   statement, its mnemonic N characters long, or a copy of it with the
   names of those registers put in for the symbols, and a blank after
   the mnemonic if SPACE (see md_assemble); sn_line_copy maps it back
   to the input buffer.  */

static char *
sn_operand_copy (str, n, space)
     char *str;
     size_t n;
     int space;
{
  static char *copy;
  static size_t *map;
  static size_t size;
  size_t len = strlen (str), i, o = 0;
  const struct mips_opcode *insn;
  const char *kinds;
  int vu0 = 0, slot = -1, arg = 0, depth = 0, changed = space;
  char save;

  sn_line_copy (NULL, NULL, NULL);
  if (3 * len + 2 > size)
    {
      size = 3 * len + 2;
      copy = xrealloc (copy, size);
      map = (size_t *) xrealloc (map, size * sizeof *map);
    }

  /* The instruction, for the VU0 registers' names.  */
  save = str[n];
  str[n] = '\0';
  insn = (struct mips_opcode *) hash_find (op_hash, str);
  if (insn == NULL && strchr (str, '.') != NULL)
    {
      char *dot = strchr (str, '.');

      *dot = '\0';
      insn = (struct mips_opcode *) hash_find (op_hash, str);
      *dot = '.';
    }
  str[n] = save;
  if (insn != NULL)
    {
      vu0 = (insn->match >> 26) == 0x12 && (insn->match & (1 << 25)) != 0;
      slot = sn_cop2_slot (insn, &kinds);
    }

  for (i = 0; i < n; i++)
    {
      map[o] = i;
      copy[o++] = str[i];
    }
  if (space)
    {
      map[o] = n;
      copy[o++] = ' ';
    }
  for (i = n; i < len;)
    {
      char c = str[i];

      if (c == '"' || c == '\'')
	{
	  /* A string, its escapes in "...".  */
	  do
	    {
	      if (c == '"' && str[i] == '\\' && str[i + 1] != '\0')
		{
		  map[o] = i;
		  copy[o++] = str[i++];
		}
	      map[o] = i;
	      copy[o++] = str[i++];
	    }
	  while (i < len && str[i] != c);
	  if (i < len)
	    {
	      map[o] = i;
	      copy[o++] = str[i++];
	    }
	  continue;
	}
      if (is_name_beginner (c) && ! isdigit ((unsigned char) c)
	  && ! is_part_of_name (str[i - 1]) && str[i - 1] != '%')
	{
	  size_t j = i + 1;
	  symbolS *sym, *reg = NULL;

	  while (j < len && is_part_of_name (str[j]))
	    j++;
	  save = str[j];
	  str[j] = '\0';
	  sym = symbol_find (str + i);
	  str[j] = save;
	  if (sym != NULL
	      && ! sn_vu0_keeps (str + i, j - i, vu0))
	    {
	      unsigned int r;
	      char *end;

	      if (! (slot >= 0 && arg == slot
		     && sn_vu0_name (str + i, kinds, &r, &end)
		     && end == str + j))
		reg = sn_register_alias (sym);
	    }
	  /* "$3" and "$f3" themselves stay.  */
	  if (reg != NULL && ! (reg == sym && sym->sn_alias == NULL))
	    {
	      char name[8];
	      size_t k;

	      sprintf (name, reg->sn_fpr ? "$f%d" : "$%d",
		       (int) S_GET_VALUE (reg));
	      for (k = 0; name[k] != '\0'; k++)
		{
		  map[o] = i;
		  copy[o++] = name[k];
		}
	      changed = 1;
	    }
	  else
	    for (; i < j; i++)
	      {
		map[o] = i;
		copy[o++] = str[i];
	      }
	  i = j;
	  continue;
	}
      if (c == '(')
	depth++;
      else if (c == ')')
	depth--;
      else if (c == ',' && depth == 0)
	arg++;
      map[o] = i;
      copy[o++] = str[i++];
    }
  map[o] = len;
  copy[o] = '\0';
  if (! changed)
    return str;
  sn_line_copy (copy, str, map);
  return copy;
}

void
md_assemble (str)
     char *str;
{
  struct mips_cl_insn insn;
  /* mips_ip ends the mnemonic in place.  */
  size_t mnemonic_len = strcspn (str, " \t");
  int third, space = 0, too_many;
  int errors;

  /* For ps2eeas a mnemonic without a '.' ends at any character that
     cannot be in a name too ("nop,x", "addu,$2,$3,$4", "syscall'a'"):
     mips_ip reads a copy of the line with a space after it.  */
  if (memchr (str, '.', mnemonic_len) == NULL)
    {
      size_t n = 0;

      while (n < mnemonic_len
	     && (isalnum ((unsigned char) str[n]) || str[n] == '_'))
	n++;
      if (n > 0 && n < mnemonic_len)
	{
	  space = 1;
	  mnemonic_len = n;
	}
    }
  str = sn_operand_copy (str, mnemonic_len, space);
  third = sn_third_operand (str, mnemonic_len);
  too_many = sn_too_many_operands (str, mnemonic_len);

  imm_expr.X_op = O_absent;
  imm_reloc = BFD_RELOC_UNUSED;
  imm_unmatched_hi = false;
  offset_expr.X_op = O_absent;
  offset_reloc = BFD_RELOC_UNUSED;

  /* Messages quote a line with a mnemonic of the FPU and the like
     ("add.s") only up to the mnemonic.  */
  {
    const char *msg = sn_mnemonic_error (str);
    size_t n = strcspn (str, " \t");
    const char *dot = memchr (str, '.', n);

    if (dot != NULL
	&& (str[0] == 'v'
	    ? msg != NULL || sn_vu0_suffix (str, n)
	    : (sn_mnemonic_in (str, dot - str, sn_fpu_single)
	       || sn_mnemonic_in (str, dot - str, sn_fpu_unavailable)
	       || sn_mnemonic_in (str, dot - str, sn_dotted_bases))))
      sn_cut_line (str + n);
    if (sn_div_warning (str))
      return;
    if (msg != NULL)
      {
	as_bad ("%s", msg);
	return;
      }
    if (sn_mnemonic_in (str, n, sn_unknown))
      {
	as_bad (_("Unrecognised opcode \"%.*s\""), (int) n, str);
	return;
      }
  }

  /* Some mnemonics ps2eeas checks for .set nomacro and the delay slot
     before it reads the operands.  */
  {
    int kind = sn_mnemonic_kind (str);

    if (kind == 1 && mips_opts.warn_about_macros)
      {
	SN_NOMACRO_ERROR ();
	return;
      }
    if (kind != 0 && sn_delay_slot)
      {
	as_bad (kind == 1
		? _("Macro expansion not allowed in a delay slot")
		: _("Instruction is not allowed in a delay slot"));
	return;
      }
  }
  sn_trail.saved = sn_trail.seen = 0;
  sn_trail_branch = 0;

  sn_wide_seen = 0;
  sn_imm_big_p = 0;
  errors = had_errors ();
  sn_align_insn ();
  sn_at_base_pending = sn_at_base_skipped = 0;
  sn_at_base_paren = NULL;
  mips_ip (str, &insn);
  sn_at_base_warn (errors);
  DBG((_("returned from mips_ip(%s) insn_opcode = 0x%x\n"), 
	str, insn.insn_opcode));
  /* A wide constant (see sn_wide_counts) is out of range, whatever
     else is wrong (but more operands than any form takes); but in a
     delay slot a macro on one (but li and the like, the traps and the
     divisions) is not allowed first.  */
  if (sn_wide_seen
      && ! (too_many && insn_error != NULL
	    && strcmp (insn_error, "illegal operands") == 0))
    {
      if (sn_expr_error)
	return;
      if (sn_delay_slot && insn_error == NULL
	  && insn.insn_mo->pinfo == INSN_MACRO
	  && ! sn_wide_macro_ok (insn.insn_mo->mask))
	as_bad (_("Macro expansion not allowed in a delay slot"));
      else
	as_bad (_("Value out of range"));
      return;
    }
  if (sn_expr_error)
    return;

  {
    /* The mnemonic ends at a colon too ("f: g: nop", one label per
       line).  */
    size_t n = strcspn (str, " \t:");

    if (insn_error != NULL
	&& strcmp (insn_error, "unrecognized opcode") == 0)
      {
	/* A known mnemonic followed by a colon ("f: nop: x").  */
	if (str[n] == ':')
	  {
	    char save = str[n];
	    int known;

	    str[n] = '\0';
	    known = hash_find (op_hash, str) != NULL;
	    str[n] = save;
	    if (known)
	      {
		as_bad (_("Unexpected text at end of line"));
		return;
	      }
	  }
	as_bad (_("Unrecognised opcode \"%.*s\""), (int) n, str);
	return;
      }
  }
  if (insn_error && sn_trail.saved
      && strcmp (insn_error, "Unexpected text at end of line") == 0)
    {
      sn_restore_trail ();
      if (sn_delay_slot
	  ? sn_delay_check (&sn_trail.insn, 1) != 0
	  : sn_nomacro_trailing (&sn_trail.insn))
	return;
    }
  if (insn_error)
    {
      /* ps2eeas's words.  A line with a dotted mnemonic is quoted only
	 up to the mnemonic (cut above), but for a VU0 instruction that
	 takes no xyzw suffix.  */
      static const char *const vu0_errors[][2] =
      {
	{ "illegal register", "Illegal register usage" },
	{ "Invalid dest specification", "Illegal field specified" },
	{ "only one field may be specified",
	  "Only one field may be specified" },
	{ "Invalid FSF/FTF specification", "Only one field may be specified" },
	{ "dest must be xyz", "Destination fields must be xyz" },
	{ "broadcast field must be w", "Broadcast field must be w" },
	{ "constant expression expected", "Constant operand required" },
	{ "5 bit expression not in range -16..15", "Value out of range" },
	{ "vcallms address not in range", "Value out of range" },
	{ "expected vi27", "Operand must be VI27" },
	{ "junk at end of line", "Unexpected text at end of line" },
	{ NULL, NULL }
      };
      int i;

      for (i = 0; vu0_errors[i][0] != NULL; i++)
	if (strcmp (insn_error, vu0_errors[i][0]) == 0)
	  {
	    as_bad ("%s", _(vu0_errors[i][1]));
	    return;
	  }
      if (strcmp (insn_error, "illegal operands") == 0)
	as_bad (_("Illegal addressing mode"));
      /* Where ps2eeas itself fails ("div $2,$3,r"), but in a delay
	 slot.  */
      else if (strcmp (insn_error, "absolute expression required") == 0)
	as_bad (sn_delay_slot && insn.insn_mo->pinfo == INSN_MACRO
		? _("Macro expansion not allowed in a delay slot")
		: _("Operand must be a constant"));
      else if (strcmp (insn_error, "Macro expansion is disabled") == 0
	       || strcmp (insn_error, "Operand must be a constant") == 0
	       || strcmp (insn_error, "Code must be a constant") == 0
	       || strcmp (insn_error, "Illegal index register specified") == 0
	       || strcmp (insn_error, "Illegal operand value") == 0
	       || strcmp (insn_error, "Illegal addressing mode") == 0
	       || strcmp (insn_error, "Value out of range") == 0
	       || strcmp (insn_error, "The source and return address \
registers are the same") == 0
	       || strcmp (insn_error, "Unexpected text at end of line") == 0
	       || strcmp (insn_error, "Missing / misplaced comma") == 0
	       || strcmp (insn_error, "Operand must be constant") == 0
	       || strcmp (insn_error, "Hint code must be a constant") == 0
	       || strcmp (insn_error, "Hint code out of range") == 0
	       || strcmp (insn_error, "Illegal base register specified") == 0
	       || strcmp (insn_error,
			  "Opcode not available for this processor") == 0)
	{
	  as_bad ("%s", insn_error);
	  /* (Another instruction there fills a delay slot: "b x; nop
	     y; b z".)  */
	  if (strcmp (insn_error, "Unexpected text at end of line") == 0)
	    sn_delay_slot = sn_trail_branch && mips_opts.noreorder;
	}
      else if (strncmp (insn_error, "DEST field", 10) == 0)
	as_bad (_("Field specifiers must match"));
      else
	as_bad ("%s `%s'", insn_error, str);
      return;
    }

  if (insn.insn_mo->pinfo == INSN_MACRO)
    {
      int done = sn_delay_slot ? sn_delay_check (&insn, 0) : 0;

      if (done == 1)
	return;
      if (done == 0)
	{
	  sn_bad_reloc = sn_reloc_operator != 0 || sn_reloc_bad;
	  macro (&insn);
	  sn_bad_reloc = 0;
	}
    }
  else
    {
      if (sn_delay_slot && sn_delay_check (&insn, 0))
	return;
      sn_bad_reloc = sn_reloc_operator != 0 || sn_reloc_bad;
      if (imm_expr.X_op != O_absent)
	append_insn ((char *) NULL, &insn, &imm_expr, imm_reloc,
		     imm_unmatched_hi);
      else if (offset_expr.X_op != O_absent)
	append_insn ((char *) NULL, &insn, &offset_expr, offset_reloc, false);
      else
	append_insn ((char *) NULL, &insn, NULL, BFD_RELOC_UNUSED, false);
      sn_bad_reloc = 0;
    }

  if (third == SN_DOUBLED)
    {
      if (sn_two_operands && insn.insn_mo->pinfo != INSN_MACRO)
	sn_third_reg = sn_doubled_reg;
    }
  else if (third >= 0)
    sn_third_reg = third;
}

/* ps2eeas: whether the source register of INSN may be left out, the
   destination doubled ("and $2,$3" is "and $2,$2,$3"): not for the
   comparisons and the conditional moves; for the variable shifts, the
   register shifted may ("sllv $2,$3" is "sllv $2,$2,$3").  */

static int
sn_source_omitted (insn, c)
     const struct mips_opcode *insn;
     int c;
{
  static const char *const no[] =
  {
    "seq", "sne", "sge", "sgeu", "sgt", "sgtu", "sle", "sleu", "slt",
    "sltu", "slti", "sltiu", "movn", "movz", NULL
  };
  static const char *const shifts[] =
  {
    "sllv", "srlv", "srav", "dsllv", "dsrlv", "dsrav", "psllvw", "psrlvw",
    NULL
  };
  int i;

  /* psravw has its source register first ("psravw $2,$3" is "psravw
     $2,$2,$3", rs 2 and rt 3).  */
  if (c == 's' && strcmp (insn->name, "psravw") == 0)
    return 1;
  if (c == 't')
    {
      for (i = 0; shifts[i] != NULL; i++)
	if (strcmp (insn->name, shifts[i]) == 0)
	  return 1;
      return 0;
    }
  if (c != 'r' && c != 'v' && c != 'w')
    return 0;
  for (i = 0; no[i] != NULL; i++)
    if (strcmp (insn->name, no[i]) == 0)
      return 0;
  return 1;
}

/* ps2eeas's register numbers: the N digits at P are one if there are
   at most two of them ("$01" but not "$001"), or for a floating point
   register ("$f3", FP nonzero), if there is no leading zero ("$f0" but
   not "$f01").  */

int
sn_regnum_ok (p, n, fp)
     const char *p;
     int n;
     int fp;
{
  return fp ? n == 1 || *p != '0' : n <= 2;
}

/* The register number of the operand at S, or 0 if it is not a
   register.  */

static int
sn_operand_reg (s)
     char *s;
{
  int regno = 0, fp = 0, vu0 = 0;
  char *d;

  while (*s == ' ' || *s == '\t')
    s++;
  /* VU0 registers with or without '$' ("$vf3xyz").  */
  if (s[0] == '$' && SN_TOLOWER (s[1]) == 'v')
    s++;
  if (s[0] == '$' && s[1] == 'f' && isdigit ((unsigned char) s[2]))
    s += 2, fp = 1;
  else if (SN_TOLOWER (s[0]) == 'v'
	   && (SN_TOLOWER (s[1]) == 'f' || SN_TOLOWER (s[1]) == 'i')
	   && isdigit ((unsigned char) s[2]))
    s += 2, vu0 = 1;
  else if (s[0] == '$' && isdigit ((unsigned char) s[1]))
    s++;
  else if (s[0] == '$')
    {
      regno = sn_gpr_name (&s);
      return regno < 0 ? 0 : regno;
    }
  else
    return 0;
  for (d = s; isdigit ((unsigned char) *s); s++)
    regno = regno * 10 + *s - '0';
  return vu0 || sn_regnum_ok (d, s - d, fp) ? regno : 0;
}

/* What the instruction STR (its mnemonic N characters long) leaves in
   sn_third_reg: the register of its third operand, 0 if that is not a
   register; with two operands, SN_DOUBLED if the first may be doubled
   ("and $2,$3"; see md_assemble), the register of the second for the
   multiplications with an optional destination; otherwise -1, for no
   change.  */

static int
sn_third_operand (str, n)
     char *str;
     size_t n;
{
  static const char *const mult[] =
  {
    "mult", "multu", "mult1", "multu1", "madd", "maddu", "madd1", "maddu1",
    NULL
  };
  char *ops[3], *s;
  int count = 0, depth = 0, i;

  for (s = str + n; *s == ' ' || *s == '\t'; s++)
    ;
  if (*s == '\0')
    return -1;
  ops[count++] = s;
  for (; *s != '\0'; s++)
    if (*s == '(')
      depth++;
    else if (*s == ')')
      depth--;
    else if (*s == ',' && depth == 0)
      {
	if (count == 3)
	  break;
	ops[count++] = s + 1;
      }
  if (count == 3)
    return sn_operand_reg (ops[2]);
  if (count != 2)
    return -1;
  for (i = 0; mult[i] != NULL; i++)
    if (strlen (mult[i]) == n && strncmp (mult[i], str, n) == 0)
      return sn_operand_reg (ops[1]);
  sn_doubled_reg = sn_operand_reg (ops[1]);
  return SN_DOUBLED;
}

/* See whether instruction IP reads register REG.  CLASS is the type
   of register.  */

static int
insn_uses_reg (ip, reg, class)
     struct mips_cl_insn *ip;
     unsigned int reg;
     enum mips_regclass class;
{
  /* Don't report on general register 0, since it never changes.  */
  if (class == MIPS_GR_REG && reg == 0)
    return 0;

  if (class == MIPS_FP_REG)
    {
      /* If we are called with either $f0 or $f1, we must check $f0.
	 This is not optimal, because it will introduce an unnecessary
	 NOP between "lwc1 $f0" and "swc1 $f1".  To fix this we would
	 need to distinguish reading both $f0 and $f1 or just one of
	 them.  Note that we don't have to check the other way,
	 because there is no instruction that sets both $f0 and $f1
	 and requires a delay.  */
      if ((ip->insn_mo->pinfo & INSN_READ_FPR_S)
	  && ((((ip->insn_opcode >> OP_SH_FS) & OP_MASK_FS) &~(unsigned)1)
	      == (reg &~ (unsigned) 1)))
	return 1;
      if ((ip->insn_mo->pinfo & INSN_READ_FPR_T)
	  && ((((ip->insn_opcode >> OP_SH_FT) & OP_MASK_FT) &~(unsigned)1)
	      == (reg &~ (unsigned) 1)))
	return 1;
    }
  else
    {
      if ((ip->insn_mo->pinfo & INSN_READ_GPR_S)
	  && ((ip->insn_opcode >> OP_SH_RS) & OP_MASK_RS) == reg)
	return 1;
      if ((ip->insn_mo->pinfo & INSN_READ_GPR_T)
	  && ((ip->insn_opcode >> OP_SH_RT) & OP_MASK_RT) == reg)
	return 1;
    }

  return 0;
}

/* ps2eeas's names of the general registers (after the '$').  */

static const char *const sn_gpr_names[32] =
{
  "zero", "at", "v0", "v1", "a0", "a1", "a2", "a3",
  "t0", "t1", "t2", "t3", "t4", "t5", "t6", "t7",
  "s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7",
  "t8", "t9", "k0", "k1", "gp", "sp", "fp", "ra"
};

/* If *SP points at "$NAME" for a general register, skip it and return
   the register's number; otherwise return -1.  */

int
sn_gpr_name (sp)
     char **sp;
{
  char *s = *sp + 1;
  size_t n = 0;
  int i;

  while (isalnum ((unsigned char) s[n]) || s[n] == '_')
    n++;
  if (n == 2 && s[0] == 's' && s[1] == '8')
    i = 30;
  else
    for (i = 0; i < 32; i++)
      if (strlen (sn_gpr_names[i]) == n
	  && strncmp (sn_gpr_names[i], s, n) == 0)
	break;
  if (i == 32)
    return -1;
  *sp = s + n;
  return i;
}

/* Whether the name of a register at S, N characters long, was set to
   something else than a register ("$3 = 4", ".equ $sp,x"): ps2eeas
   takes it for a symbol's name from then on; but not one put in for a
   symbol set to the register before (see sn_operand_copy).  */

static int
sn_register_redefined (s, n)
     const char *s;
     size_t n;
{
  char name[16];
  symbolS *sym;

  if (n == 0 || n >= sizeof name || sn_put_in (s, n))
    return 0;
  memcpy (name, s, n);
  name[n] = '\0';
  sym = symbol_find (name);
  return sym != NULL && S_GET_SEGMENT (sym) != reg_section;
}

/* The length of the name of a general or floating point register at S
   ("$2", "$sp", "$f3"), or 0.  */

static int
sn_register_name (s)
     char *s;
{
  char *p = s, *d;
  int n;

  if (*s != '$')
    return 0;
  if (sn_gpr_name (&p) >= 0)
    return sn_register_redefined (s, p - s) ? 0 : p - s;
  p = s + 1;
  if (*p == 'f')
    p++;
  if (! isdigit ((unsigned char) *p))
    return 0;
  for (d = p, n = 0; isdigit ((unsigned char) *p) && n <= 31; p++)
    n = n * 10 + *p - '0';
  if (n > 31 || is_part_of_name (*p)
      || ! sn_regnum_ok (d, p - d, s[1] == 'f')
      || sn_register_redefined (s, p - s))
    return 0;
  return p - s;
}

/* ps2eeas takes the names of these registers in an expression for
   registers, whose value it cannot represent (see fixup_segment in
   write.c), "$01" too; "$kt0", "$pc", "$001" and "$f01" are
   symbols.  */

static void
sn_register_symbols ()
{
  char buf[8];
  symbolS *sym;
  int i;

  for (i = 0; i < 32; i++)
    {
      sprintf (buf, "$%d", i);
      symbol_table_insert (symbol_new (buf, reg_section, i,
				       &zero_address_frag));
      sprintf (buf, "$f%d", i);
      sym = symbol_new (buf, reg_section, i, &zero_address_frag);
      sym->sn_fpr = 1;
      symbol_table_insert (sym);
      sprintf (buf, "$%s", sn_gpr_names[i]);
      symbol_table_insert (symbol_new (buf, reg_section, i,
				       &zero_address_frag));
      if (i < 10)
	{
	  sprintf (buf, "$0%d", i);
	  symbol_table_insert (symbol_new (buf, reg_section, i,
					   &zero_address_frag));
	}
    }
  symbol_table_insert (symbol_new ("$s8", reg_section, 30,
				   &zero_address_frag));
}

/* The R5900 may run a loop of six instructions or fewer that is closed
   by a branch only once or twice.  A branch that closes a loop of fewer
   than R5900_SHORT_LOOP instructions, the branch and its delay slot
   included, gets nops in front of it to make the loop that long.  For
   ps2eeas that is SHORT_LOOP_LENGTH instructions, the branch included
   and its delay slot not: six, unless configure --with-short-loop gave
   another length.  */
#define R5900_SHORT_LOOP (SHORT_LOOP_LENGTH + 1)

/* Major opcodes of the branches and of the coprocessors.  */
#define OP_REGIMM	0x01
#define OP_BEQ		0x04
#define OP_BGTZ		0x07
#define OP_COP0		0x10
#define OP_COP1		0x11
#define OP_COP2		0x12
#define OP_BEQL		0x14
#define OP_BGTZL	0x17

/* The rs field of a coprocessor word: ctc1, a branch on a condition,
   single precision; the functions of div.s, sqrt.s and rsqrt.s.  */
#define COP_CT		0x06
#define COP_BC		0x08
#define COP_FMT_S	0x10
#define FUNCT_DIV_S	0x03
#define FUNCT_SQRT_S	0x04
#define FUNCT_RSQRT_S	0x16

/* A VU0 macro instruction is a COP2 word with the CO bit set; the low
   11 bits of vdiv, vsqrt and vrsqrt.  */
#define COP2_CO		(1 << 25)
#define VU0_OPCODE_MASK	0x7ff
#define VU0_VDIV	0x3bc
#define VU0_VSQRT	0x3bd
#define VU0_VRSQRT	0x3be

/* ps2eeas wants this many instructions between a ctc1 and a bc1
   branch; sn_prev.since_ctc1 counts no further.  */
#define SN_CTC1_DISTANCE 2

/* The R5900's divider wants div.s and its kind this many bytes after
   a conditional branch and after a label; the delay slot of a branch is
   the word after it.  */
#define SN_DIV_AFTER_BRANCH 16
#define SN_DIV_AFTER_LABEL 8
#define SN_DELAY_SLOT 4

/* What ps2eeas remembers of the instructions it has emitted, whatever
   the section, for the nops it inserts:
   - after an mtc1 assembled in reorder mode, one nop before an
     instruction reading the register it writes;
   - after a floating point compare, one nop before a bc1 branch, and
     after a ctc1, nops so that two instructions separate it from a bc1
     branch (in noreorder mode too);
   - before div.s, sqrt.s, rsqrt.s, vdiv, vsqrt and vrsqrt, nops so
     that they come at least four words after a conditional branch and
     two words after a label (the R5900's division bug), from the
     offsets in their sections, whichever section each was in, the
     variable parts of the frags counted (".data; 1: .text; div.s"
     gets two nops).  In a branch delay slot this cannot be done: right
     after the branch, or after a label, that gets a warning, after
     data an error.  */

static struct
{
  /* The last instruction: its opcode and pinfo, and whether it was
     assembled in reorder mode.  */
  unsigned long opcode;
  unsigned long pinfo;
  int reorder;
  /* Instructions since the last ctc1, up to SN_CTC1_DISTANCE.  */
  int since_ctc1;
  /* The offset in its section (see sn_here) of the last conditional
     branch and of the last label, and whether there was one.  */
  long branch_at, label_at;
  int branch_seen, label_seen;
} sn_prev = { 0, 0, 0, SN_CTC1_DISTANCE, 0, 0, 0, 0 };

/* The offset in the current section of what is emitted next, as
   ps2eeas knows it (see sn_frag_offset_in); the offset of the current
   frag is kept from one call to the next.  */

static struct frchain *sn_here_fc;
static fragS *sn_here_frag;
static long sn_here_off;

static long
sn_here ()
{
  long off = -1;

  if (sn_here_fc == frchain_now && sn_here_frag != NULL)
    off = sn_frag_offset_from (sn_here_frag, sn_here_off, frag_now);
  if (off < 0)
    off = sn_frag_offset_in (frchain_now, frag_now);
  sn_here_fc = frchain_now;
  sn_here_frag = frag_now;
  sn_here_off = off;
  return off + (long) frag_now_fix ();
}

/* How far what is emitted next is from AT, an offset noted if SEEN; -1
   if not after it.  */

static long
sn_since (seen, at)
     int seen;
     long at;
{
  long d;

  if (! seen)
    return -1;
  d = sn_here () - at;
  return d >= 0 ? d : -1;
}

/* Under .set nomacro, nops that ps2eeas would put before an
   instruction are an error if .set nomacro held since the instruction
   before ("mtc1; add.s" is; "mtc1; .set nomacro; add.s", or
   ".set macro" between them before a short loop's padding, or "f:
   div.s" first in a section are not).  */
#define SN_NOMACRO_NOPS() \
  do \
    if (mips_opts.warn_about_macros && sn_nomacro_since_insn) \
      { \
	SN_NOMACRO_ERROR (); \
	sn_nomacro_dropped = 1; \
      } \
  while (0)

/* Set when SN_NOMACRO_NOPS reported an error: the instruction is then
   left out, its nops too.  */
static int sn_nomacro_dropped;

/* Whether the instruction word INSN is a conditional branch.  */

static int
sn_cond_branch_p (insn)
     unsigned long insn;
{
  int op = (insn >> OP_SH_OP) & OP_MASK_OP;

  return (op == OP_REGIMM
	  || (op >= OP_BEQ && op <= OP_BGTZ)
	  || (op >= OP_BEQL && op <= OP_BGTZL)
	  || ((op == OP_COP0 || op == OP_COP1 || op == OP_COP2)
	      && ((insn >> OP_SH_RS) & OP_MASK_RS) == COP_BC));
}

/* Whether the instruction word INSN uses the R5900's divider.  */

static int
sn_div_p (insn)
     unsigned long insn;
{
  int op = (insn >> OP_SH_OP) & OP_MASK_OP;

  if (op == OP_COP1 && ((insn >> OP_SH_RS) & OP_MASK_RS) == COP_FMT_S)
    {
      int funct = insn & OP_MASK_FUNCT;

      return (funct == FUNCT_DIV_S || funct == FUNCT_SQRT_S
	      || funct == FUNCT_RSQRT_S);
    }
  if (op == OP_COP2 && (insn & COP2_CO) != 0)
    {
      int low = insn & VU0_OPCODE_MASK;

      return low == VU0_VDIV || low == VU0_VSQRT || low == VU0_VRSQRT;
    }
  return 0;
}

/* Warn that a division instruction in a delay slot cannot be moved
   away from the branch.  */

static void
sn_div_delay_warning ()
{
  as_warn (_("DIV related opcode used in branch delay slot - \
Automatic padding cannot take place"));
}

/* Set once sn_div_warning warned of the statement, or found it in a
   delay slot.  */
static int sn_div_warned;

/* ps2eeas checks a divide or square root of the FPU or of VU0 (any
   format, whatever its operands), the mnemonic at STR, for the nops it
   puts first (see sn_hazard_nops) before anything else: right after a
   conditional branch it warns; in a delay slot after a label too, and
   after data it reports nops for the branch as a macro there
   (".word 0; div.s"), or under .set nomacro, as that.  Return 1 if it
   reported an error.  */

static int
sn_div_warning (str)
     const char *str;
{
  static const char *const vu0[] = { "vdiv", "vsqrt", "vrsqrt", NULL };
  size_t n = strcspn (str, " \t");
  long b, l;

  sn_div_warned = 0;
  if (! (sn_mnemonic_in (str, n, vu0)
	 || (n >= 4 && strncasecmp (str, "div.", 4) == 0)
	 || (n >= 5 && strncasecmp (str, "sqrt.", 5) == 0)
	 || (n >= 6 && strncasecmp (str, "rsqrt.", 6) == 0)))
    return 0;
  b = sn_since (sn_prev.branch_seen, sn_prev.branch_at);
  if (b == SN_DELAY_SLOT)
    {
      sn_div_delay_warning ();
      sn_div_warned = 1;
    }
  if (! sn_delay_slot)
    return 0;
  sn_div_warned = 1;
  l = sn_since (sn_prev.label_seen, sn_prev.label_at);
  if (l >= 0 && l < SN_DIV_AFTER_LABEL)
    sn_div_delay_warning ();
  if (b > SN_DELAY_SLOT && b < SN_DIV_AFTER_BRANCH)
    {
      if (mips_opts.warn_about_macros && sn_nomacro_since_insn)
	SN_NOMACRO_ERROR ();
      else
	as_bad (_("Macro expansion not allowed in a delay slot"));
      return 1;
    }
  return 0;
}

/* Note a label.  */

static void
sn_note_label ()
{
  sn_prev.label_at = sn_here ();
  sn_prev.label_seen = 1;
}

/* Note the instruction just emitted (word INSN, PINFO); its first byte
   was SN_BYTES - 4.  */

static void
sn_note_insn (insn, pinfo)
     unsigned long insn;
     unsigned long pinfo;
{
  sn_prev.opcode = insn;
  sn_prev.pinfo = pinfo;
  sn_prev.reorder = ! mips_opts.noreorder;
  sn_nomacro_since_insn = mips_opts.warn_about_macros;
  /* ctc1 only (not mtc0, ctc2 or mtpc, which write the condition
     codes too).  */
  if ((pinfo & INSN_COPROC_MOVE_DELAY) && (pinfo & INSN_WRITE_COND_CODE)
      && ((insn >> OP_SH_OP) & OP_MASK_OP) == OP_COP1
      && ((insn >> OP_SH_RS) & OP_MASK_RS) == COP_CT)
    sn_prev.since_ctc1 = 0;
  else if (sn_prev.since_ctc1 < SN_CTC1_DISTANCE)
    sn_prev.since_ctc1++;
  if (sn_cond_branch_p (insn))
    {
      sn_prev.branch_at = sn_here () - 4;
      sn_prev.branch_seen = 1;
    }
}

/* The nops ps2eeas puts before the instruction IP.  */

static int
sn_hazard_nops (ip)
     struct mips_cl_insn *ip;
{
  unsigned long pinfo = ip->insn_mo->pinfo;
  int nops = 0;

  if (pinfo & INSN_READ_COND_CODE)
    {
      if ((sn_prev.pinfo & INSN_WRITE_COND_CODE)
	  && ! (sn_prev.pinfo & INSN_COPROC_MOVE_DELAY))
	nops = 1;
      if (SN_CTC1_DISTANCE - sn_prev.since_ctc1 > nops)
	nops = SN_CTC1_DISTANCE - sn_prev.since_ctc1;
    }
  if (sn_prev.reorder
      && (sn_prev.pinfo & INSN_COPROC_MOVE_DELAY)
      && (sn_prev.pinfo & INSN_WRITE_FPR_S)
      && nops < 1)
    {
      unsigned long reg = (sn_prev.opcode >> OP_SH_FS) & OP_MASK_FS;

      if (((pinfo & INSN_READ_FPR_S)
	   && ((ip->insn_opcode >> OP_SH_FS) & OP_MASK_FS) == reg)
	  || ((pinfo & INSN_READ_FPR_T)
	      && ((ip->insn_opcode >> OP_SH_FT) & OP_MASK_FT) == reg)
	  || ((pinfo & INSN_READ_FPR_R)
	      && ((ip->insn_opcode >> OP_SH_FR) & OP_MASK_FR) == reg))
	nops = 1;
    }
  /* (In a delay slot, see sn_div_warning, nothing.)  */
  if (sn_div_p (ip->insn_opcode) && ! sn_delay_slot)
    {
      long b = sn_since (sn_prev.branch_seen, sn_prev.branch_at);
      long l = sn_since (sn_prev.label_seen, sn_prev.label_at);

      if (b == SN_DELAY_SLOT)
	{
	  if (! sn_div_warned)
	    sn_div_delay_warning ();
	}
      else
	{
	  if (b > SN_DELAY_SLOT && b < SN_DIV_AFTER_BRANCH
	      && (int) (SN_DIV_AFTER_BRANCH - b) / 4 > nops)
	    nops = (int) (SN_DIV_AFTER_BRANCH - b) / 4;
	  if (l >= 0 && l < SN_DIV_AFTER_LABEL
	      && (int) (SN_DIV_AFTER_LABEL - l) / 4 > nops)
	    nops = (int) (SN_DIV_AFTER_LABEL - l) / 4;
	}
    }
  if (nops > 0)
    SN_NOMACRO_NOPS ();
  return nops;
}

/* The offset in the current frag chain at which the frag TARGET
   starts, or -1 if it is not in the chain.  The variable part of an
   alignment frag is worked out from the offsets before it.  */

static long
sn_frag_offset (target)
     fragS *target;
{
  return sn_frag_offset_in (frchain_now, target);
}

/* Return how many nops must precede the R5900 branch to the expression
   EP so that the loop it closes is R5900_SHORT_LOOP instructions long,
   or -1 if the branch does not close a short loop.  The loop runs from
   the symbol of EP to the branch.  ps2eeas counts every word between
   them, branches and jumps too, and the variable parts of the frags
   (alignment, .space), so the length comes from sn_frag_offset rather
   than from the words in the frags.  A branch to a symbol which is not
   yet defined in this section closes no short loop; a jump to a
   negative constant closes a loop of as many words less one.  *SIX is
   set to the padding a loop of SN_NOMACRO_LOOP instructions gets: under
   .set nomacro ps2eeas reports that padding as an error, whatever
   length it pads loops to.  */

#define SN_NOMACRO_LOOP 6

static int
mips_r5900_loop_nops (ep, six)
     expressionS *ep;
     int *six;
{
  symbolS *sym;
  long start, here;
  int words;

  *six = -1;
  if (ep->X_op == O_constant)
    {
      words = ep->X_add_number < 0 ? (int) - ep->X_add_number - 1 : -1;
      return (words >= 0 && words <= R5900_SHORT_LOOP - 2
	      ? R5900_SHORT_LOOP - 2 - words : -1);
    }
  if (ep->X_op != O_symbol)
    return -1;
  sym = ep->X_add_symbol;
  if (! S_IS_DEFINED (sym) || S_GET_SEGMENT (sym) != now_seg)
    return -1;
  /* Not a label plus a constant, "a + 0" (a relocation ps2eeas cannot
     represent).  */
  if (strcmp (S_GET_NAME (sym), FAKE_LABEL_NAME) != 0
      && (ep->X_add_number != 0 || ep->X_sn_add != 0 || ep->X_sn_fadd))
    return -1;

  start = sn_frag_offset (sym->sy_frag);
  here = sn_frag_offset (frag_now);
  if (start < 0 || here < 0)
    return -1;
  /* A target relative to "." is the address it gives (".-4"; ".+1" is
     after the branch).  */
  start = (here + (long) frag_now_fix ()
	   - (start + (long) S_GET_VALUE (sym)
	      + (strcmp (S_GET_NAME (sym), FAKE_LABEL_NAME) == 0
		 ? (long) ep->X_add_number : 0)));
  if (start < 0)
    return -1;
  words = start / 4;
  *six = (words <= SN_NOMACRO_LOOP - 1
	  ? SN_NOMACRO_LOOP - 1 - words : -1);
  return (words <= R5900_SHORT_LOOP - 2
	  ? R5900_SHORT_LOOP - 2 - words : -1);
}

/* Output an instruction.  PLACE is where to put the instruction; if
   it is NULL, this uses frag_more to get room.  IP is the instruction
   information.  ADDRESS_EXPR is an operand of the instruction to be
   used with RELOC_TYPE.  */

static void
append_insn (place, ip, address_expr, reloc_type, unmatched_hi)
     char *place;
     struct mips_cl_insn *ip;
     expressionS *address_expr;
     bfd_reloc_code_real_type reloc_type;
     boolean unmatched_hi;
{
  register unsigned long prev_pinfo, pinfo;
  char *f;
  fixS *fixp;
  int nops = 0;

  if (sn_dry)
    return;

  if (place == NULL)
    sn_align_insn ();

  /* On the R5900 a backward branch closing a loop of fewer than
     R5900_SHORT_LOOP instructions, counting the branch and its delay
     slot, is preceded by enough nops to make the loop that long.  This
     comes before the hazard checks, which then see the nops as the
     previous instructions.  */
  if (place == NULL
      && mips_cpu == 5900
      && address_expr != NULL
      && (reloc_type == BFD_RELOC_16_PCREL_S2
	  || (reloc_type == BFD_RELOC_MIPS_JMP
	      && address_expr->X_op == O_constant)))
    {
      int n, six;

      n = mips_r5900_loop_nops (address_expr, &six);
      /* "f: nop; bgez $2,f" under .set nomacro is an error, "f: bgez
	 $2,f" not, nor with the body before .set nomacro.  */
      if (six > 0)
	SN_NOMACRO_NOPS ();
      if (sn_nomacro_dropped)
	{
	  sn_nomacro_dropped = 0;
	  return;
	}
      if (n > 0)
	{
	  struct insn_label_list *l;

	  /* The labels of the branch move to the start of the padding,
	     past any alignment emitted since they were defined.  */
	  for (l = insn_labels; l != NULL; l = l->next)
	    {
	      assert (S_GET_SEGMENT (l->label) == now_seg);
	      l->label->sy_frag = frag_now;
	      S_SET_VALUE (l->label, (valueT) frag_now_fix ());
	    }
	  while (n-- > 0)
	    {
	      md_number_to_chars (frag_more (4), 0, 4);
	      sn_note_insn (0, 0);
	    }
	  prev_prev_insn.insn_mo = &dummy_opcode;
	  prev_insn.insn_mo = &dummy_opcode;
	}
    }

  if (place == NULL)
    {
      int n = sn_hazard_nops (ip);

      if (sn_nomacro_dropped)
	{
	  sn_nomacro_dropped = 0;
	  return;
	}
      while (n-- > 0)
	{
	  md_number_to_chars (frag_more (4), 0, 4);
	  sn_note_insn (0, 0);
	}
    }

  prev_pinfo = prev_insn.insn_mo->pinfo;
  pinfo = ip->insn_mo->pinfo;

  if (place == NULL && (! mips_opts.noreorder || prev_nop_frag != NULL))
    {
      int prev_prev_nop;

      /* If the previous insn required any delay slots, see if we need
	 to insert a NOP or two.  There are eight kinds of possible
	 hazards, of which an instruction can have at most one type.
	 (1) a load from memory delay
	 (2) a load from a coprocessor delay
	 (3) an unconditional branch delay
	 (4) a conditional branch delay
	 (5) a move to coprocessor register delay
	 (6) a load coprocessor register from memory delay
	 (7) a coprocessor condition code delay
	 (8) a HI/LO special register delay

	 There are a lot of optimizations we could do that we don't.
	 In particular, we do not, in general, reorder instructions.
	 If you use gcc with optimization, it will reorder
	 instructions and generally do much more optimization then we
	 do here; repeating all that work in the assembler would only
	 benefit hand written assembly code, and does not seem worth
	 it.  */

      /* This is how a NOP is emitted.  */
#define emit_nop() md_number_to_chars (frag_more (4), 0, 4)

      /* The previous insn might require a delay slot, depending upon
	 the contents of the current insn.  */
      if (mips_opts.isa < 4
	  && (((prev_pinfo & INSN_LOAD_COPROC_DELAY)
               && ! cop_interlocks_seq)
	      || (! gpr_interlocks_seq
		  && (prev_pinfo & INSN_LOAD_MEMORY_DELAY))))
	{
	  /* A load from a coprocessor or from memory.  All load
	     delays delay the use of general register rt for one
	     instruction on the r3000.  The r6000 and r4000 use
	     interlocks.  */
          /* Itbl support may require additional care here. */
	  know (prev_pinfo & INSN_WRITE_GPR_T);
	  if (mips_optimize == 0
	      || insn_uses_reg (ip,
				((prev_insn.insn_opcode >> OP_SH_RT)
				 & OP_MASK_RT),
				MIPS_GR_REG))
	    ++nops;
	}
      else if (mips_opts.isa < 4
	       && (((prev_pinfo & INSN_COPROC_MOVE_DELAY)
                    && ! cop_interlocks_seq)
		   || (mips_opts.isa < 2
		       && (prev_pinfo & INSN_COPROC_MEMORY_DELAY)
		       && ! cop_interlocks_seq)))
	{
	  /* A generic coprocessor delay.  The previous instruction
	     modified a coprocessor general or control register.  If
	     it modified a control register, we need to avoid any
	     coprocessor instruction (this is probably not always
	     required, but it sometimes is).  If it modified a general
	     register, we avoid using that register.

	     On the r6000 and r4000 loading a coprocessor register
	     from memory is interlocked, and does not require a delay.

	     This case is not handled very well.  There is no special
	     knowledge of CP0 handling, and the coprocessors other
	     than the floating point unit are not distinguished at
	     all.  */
          /* Itbl support may require additional care here. FIXME!
             Need to modify this to include knowledge about 
             user specified delays!  */
	  if (prev_pinfo & INSN_WRITE_FPR_T)
	    {
	      if (mips_optimize == 0
		  || insn_uses_reg (ip,
				    ((prev_insn.insn_opcode >> OP_SH_FT)
				     & OP_MASK_FT),
				    MIPS_FP_REG))
		++nops;
	    }
	  else if (prev_pinfo & INSN_WRITE_FPR_S)
	    {
	      if (mips_optimize == 0
		  || insn_uses_reg (ip,
				    ((prev_insn.insn_opcode >> OP_SH_FS)
				     & OP_MASK_FS),
				    MIPS_FP_REG))
		++nops;
	    }
	  else
	    {
	      /* We don't know exactly what the previous instruction
		 does.  If the current instruction uses a coprocessor
		 register, we must insert a NOP.  If previous
		 instruction may set the condition codes, and the
		 current instruction uses them, we must insert two
		 NOPS.  */
              /* Itbl support may require additional care here. */
	      if (mips_optimize == 0
		  || ((prev_pinfo & INSN_WRITE_COND_CODE)
		      && (pinfo & INSN_READ_COND_CODE)))
		nops += 2;
	      else if (pinfo & INSN_COP)
		++nops;
	    }
	}
      else if (mips_opts.isa < 4
	       && (prev_pinfo & INSN_WRITE_COND_CODE)
               && ! cop_interlocks_seq)
	{
	  /* The previous instruction sets the coprocessor condition
	     codes, but does not require a general coprocessor delay
	     (this means it is a floating point comparison
	     instruction).  If this instruction uses the condition
	     codes, we need to insert a single NOP.  */
          /* Itbl support may require additional care here. */
	  if (mips_optimize == 0
	      || (pinfo & INSN_READ_COND_CODE))
	    ++nops;
	}
      else if (prev_pinfo & INSN_READ_LO)
	{
	  /* The previous instruction reads the LO register; if the
	     current instruction writes to the LO register, we must
	     insert two NOPS.  Some newer processors have interlocks. 
	     Also the tx39's multiply instructions can be exectuted 
             immediatly after a read from HI/LO (without the delay),
             though the tx39's divide insns still do require the 
	     delay. */
	  if (! (hilo_interlocks_seq
		 || (mips_cpu == 3900 && (pinfo & INSN_MULT)))
	      && (mips_optimize == 0
		  || (pinfo & INSN_WRITE_LO)))
	    nops += 2;
	}
      else if (prev_insn.insn_mo->pinfo & INSN_READ_HI)
	{
	  /* The previous instruction reads the HI register; if the
	     current instruction writes to the HI register, we must
	     insert a NOP.  Some newer processors have interlocks.
	     Also the note tx39's multiply above. */
	  if (! (hilo_interlocks_seq
		 || (mips_cpu == 3900 && (pinfo & INSN_MULT)))
	      && (mips_optimize == 0
		  || (pinfo & INSN_WRITE_HI)))
	    nops += 2;
	}

      /* If the previous instruction was in a noreorder section, then
         we don't want to insert the nop after all.  */
      /* Itbl support may require additional care here. */
      if (prev_insn_unreordered)
	nops = 0;

      /* There are two cases which require two intervening
	 instructions: 1) setting the condition codes using a move to
	 coprocessor instruction which requires a general coprocessor
	 delay and then reading the condition codes 2) reading the HI
	 or LO register and then writing to it (except on processors
	 which have interlocks).  If we are not already emitting a NOP
	 instruction, we must check for these cases compared to the
	 instruction previous to the previous instruction.  */
      if ((mips_opts.isa < 4
	   && (prev_prev_insn.insn_mo->pinfo & INSN_COPROC_MOVE_DELAY)
	   && (prev_prev_insn.insn_mo->pinfo & INSN_WRITE_COND_CODE)
	   && (pinfo & INSN_READ_COND_CODE)
	   && ! cop_interlocks_seq)
	  || ((prev_prev_insn.insn_mo->pinfo & INSN_READ_LO)
	      && (pinfo & INSN_WRITE_LO)
	      && ! (hilo_interlocks_seq
		    || (mips_cpu == 3900 && (pinfo & INSN_MULT))))
	  || ((prev_prev_insn.insn_mo->pinfo & INSN_READ_HI)
	      && (pinfo & INSN_WRITE_HI)
	      && ! (hilo_interlocks_seq
		    || (mips_cpu == 3900 && (pinfo & INSN_MULT)))))
	prev_prev_nop = 1;
      else
	prev_prev_nop = 0;

      if (prev_prev_insn_unreordered)
	prev_prev_nop = 0;

      if (prev_prev_nop && nops == 0)
	++nops;

      /* ps2eeas's nops came above.  */
      nops = 0;

      /* If we are being given a nop instruction, don't bother with
	 one of the nops we would otherwise output.  This will only
	 happen when a nop instruction is used with mips_optimize set
	 to 0.  */
      if (nops > 0
	  && ! mips_opts.noreorder
	  && ip->insn_opcode == 0)
	--nops;

      /* Now emit the right number of NOP instructions.  */
      if (nops > 0 && ! mips_opts.noreorder)
	{
	  int i;
	  struct insn_label_list *l;

	  for (i = 0; i < nops; i++)
	    emit_nop ();

	  if (listing)
	    {
	      listing_prev_line ();
	      /* We may be at the start of a variant frag.  In case we
                 are, make sure there is enough space for the frag
                 after the frags created by listing_prev_line.  The
                 argument to frag_grow here must be at least as large
                 as the argument to all other calls to frag_grow in
                 this file.  We don't have to worry about being in the
                 middle of a variant frag, because the variants insert
                 all needed nop instructions themselves.  */
	      frag_grow (40);
	    }

	  for (l = insn_labels; l != NULL; l = l->next)
	    {
	      assert (S_GET_SEGMENT (l->label) == now_seg);
	      l->label->sy_frag = frag_now;
	      S_SET_VALUE (l->label, (valueT) frag_now_fix ());
	    }
	}
      else if (prev_nop_frag != NULL)
	{
	  /* We have a frag holding nops we may be able to remove.  If
             we don't need any nops, we can decrease the size of
             prev_nop_frag by the size of one instruction.  If we do
             need some nops, we count them in prev_nops_required. */
	  if (prev_nop_frag_since == 0)
	    {
	      if (nops == 0)
		{
		  prev_nop_frag->fr_fix -= 4;
		  --prev_nop_frag_holds;
		}
	      else
		prev_nop_frag_required += nops;
	    }
	  else
	    {
	      if (prev_prev_nop == 0)
		{
		  prev_nop_frag->fr_fix -= 4;
		  --prev_nop_frag_holds;
		}
	      else
		++prev_nop_frag_required;
	    }

	  if (prev_nop_frag_holds <= prev_nop_frag_required)
	    prev_nop_frag = NULL;

	  ++prev_nop_frag_since;

	  /* Sanity check: by the time we reach the second instruction
             after prev_nop_frag, we should have used up all the nops
             one way or another.  */
	  assert (prev_nop_frag_since <= 1 || prev_nop_frag == NULL);
	}
    }

  if (place != NULL)
    f = place;
  else
    f = frag_more (4);

  fixp = NULL;
  if (address_expr != NULL && reloc_type < BFD_RELOC_UNUSED)
    {
      if (address_expr->X_op == O_constant)
	{
	  switch (reloc_type)
	    {
	    case BFD_RELOC_32:
	      ip->insn_opcode |= address_expr->X_add_number;
	      break;

	    case BFD_RELOC_LO16:
	      ip->insn_opcode |= address_expr->X_add_number & 0xffff;
	      break;

	    case BFD_RELOC_MIPS_JMP:
	      /* ps2eeas takes a constant target from -0x8000 to 0x7fff,
		 the words of it (rounded down; -2 from -4 to -1) put in
		 the instruction as they are, a negative number over the
		 opcode too.  */
	      {
		offsetT c = address_expr->X_add_number;

		if (c < -0x8000 || c > 0x7fff)
		  as_bad (_("Value out of range"));
		else
		  ip->insn_opcode |= (unsigned long) (c < 0 && c >= -4
						      ? -2 : c >> 2);
	      }
	      break;


	    case BFD_RELOC_16_PCREL_S2:
	      goto need_reloc;

	    default:
	      internalError ();
	    }
	}
      else
	{
	need_reloc:
	  /* Don't generate a reloc if we are writing into a variant
	     frag.  */
	  if (place == NULL)
	    {
	      fixp = fix_new_exp (frag_now, f - frag_now->fr_literal,
				  /* The low halfword (.set nomacro).  */
				  reloc_type == BFD_RELOC_16 ? 2 :
				  4,
				  address_expr,
				  reloc_type == BFD_RELOC_16_PCREL_S2,
				  reloc_type);
	      fixp->tc_fix_data = (sn_bad_reloc == 2 ? 6
				   : sn_bad_reloc == 3 ? 5
				   : sn_bad_reloc ? 4
				   : reloc_type == BFD_RELOC_16 ? 3
				   : reloc_type == BFD_RELOC_16_PCREL_S2
				   ? (sn_branch_addend ? 4 : 0)
				   : sn_nomacro_gprel);
	      /* ps2eeas: but for an address worked out in its second pass
		 as a symbol plus a constant ("lw $2,bar+x; x = 1"; see
		 adjust_reloc_syms).  */
	      if (sn_bad_reloc == 1
		  && (reloc_type == BFD_RELOC_HI16_S
		      || reloc_type == BFD_RELOC_LO16
		      || reloc_type == BFD_RELOC_MIPS_GPREL
		      || reloc_type == BFD_RELOC_16)
		  && address_expr->X_op == O_symbol
		  && strcmp (S_GET_NAME (address_expr->X_add_symbol),
			     FAKE_LABEL_NAME) == 0
		  && address_expr->X_add_symbol->sy_frag == &zero_address_frag)
		fixp->fx_sn_orig = address_expr->X_add_symbol;
	      /* ps2eeas: an immediate of 16 bits put in place in its
		 second pass, or the addend of its R_MIPS_16, is from
		 0 to 0xffff for an unsigned field ("ori $2,$3,x-1" is out
		 of range), else from -0x8000 to 0x7fff ("lui $2,x;
		 x=0x8000" is).  */
	      if (reloc_type == BFD_RELOC_16)
		{
		  if (strchr (ip->insn_mo->args, 'i') != NULL)
		    fixp->fx_sn_unsigned = 1;
		  else
		    fixp->fx_signed = 1;
		}

	      /* ps2eeas: a branch to a constant is only a relocation it
		 cannot represent, whatever the constant.  */
	      if (reloc_type == BFD_RELOC_16_PCREL_S2
		  && address_expr->X_op == O_constant)
		fixp->fx_no_overflow = 1;
	      /* ps2eeas: a branch to a label of the section before it,
		 out of its reach (one after it, see sn_check_symbols).  */
	      if (reloc_type == BFD_RELOC_16_PCREL_S2
		  && fixp->tc_fix_data == 0
		  && address_expr->X_op == O_symbol
		  && S_IS_DEFINED (address_expr->X_add_symbol)
		  && S_GET_SEGMENT (address_expr->X_add_symbol) == now_seg
		  && sn_frag_offset (address_expr->X_add_symbol->sy_frag) >= 0
		  && sn_frag_offset (frag_now) >= 0
		  && (sn_frag_offset (address_expr->X_add_symbol->sy_frag)
		      + (long) S_GET_VALUE (address_expr->X_add_symbol)
		      + (long) address_expr->X_add_number
		      - (sn_frag_offset (frag_now)
			 + (long) (f - frag_now->fr_literal) + 4)
		      < -0x20000))
		as_bad (_("Value out of range"));
	      if (unmatched_hi)
		{
		  struct mips_hi_fixup *hi_fixup;

		  assert (reloc_type == BFD_RELOC_HI16_S);
		  hi_fixup = ((struct mips_hi_fixup *)
			      xmalloc (sizeof (struct mips_hi_fixup)));
		  hi_fixup->fixp = fixp;
		  hi_fixup->seg = now_seg;
		  hi_fixup->next = mips_hi_fixup_list;
		  mips_hi_fixup_list = hi_fixup;
		}
	    }
	}
    }

  md_number_to_chars (f, ip->insn_opcode, 4);
  if (place == NULL)
    {
      sn_note_insn (ip->insn_opcode, ip->insn_mo->pinfo);
      sn_delay_slot = (mips_opts.noreorder
		       && (pinfo & (INSN_UNCOND_BRANCH_DELAY
				    | INSN_COND_BRANCH_DELAY
				    | INSN_COND_BRANCH_LIKELY)) != 0);
      if (sn_counting && ! sn_uncounted)
	{
	  sn_count++;
	  sn_count_pinfo = pinfo;
	}
    }

  /* Update the register mask information.  */
  if (pinfo & INSN_WRITE_GPR_D)
    mips_gprmask |= 1 << ((ip->insn_opcode >> OP_SH_RD) & OP_MASK_RD);
  if ((pinfo & (INSN_WRITE_GPR_T | INSN_READ_GPR_T)) != 0)
    mips_gprmask |= 1 << ((ip->insn_opcode >> OP_SH_RT) & OP_MASK_RT);
  if (pinfo & INSN_READ_GPR_S)
    mips_gprmask |= 1 << ((ip->insn_opcode >> OP_SH_RS) & OP_MASK_RS);
  if (pinfo & INSN_WRITE_GPR_31)
    mips_gprmask |= 1 << 31;
  if (pinfo & INSN_WRITE_FPR_D)
    mips_cprmask[1] |= 1 << ((ip->insn_opcode >> OP_SH_FD) & OP_MASK_FD);
  if ((pinfo & (INSN_WRITE_FPR_S | INSN_READ_FPR_S)) != 0)
    mips_cprmask[1] |= 1 << ((ip->insn_opcode >> OP_SH_FS) & OP_MASK_FS);
  if ((pinfo & (INSN_WRITE_FPR_T | INSN_READ_FPR_T)) != 0)
    mips_cprmask[1] |= 1 << ((ip->insn_opcode >> OP_SH_FT) & OP_MASK_FT);
  if ((pinfo & INSN_READ_FPR_R) != 0)
    mips_cprmask[1] |= 1 << ((ip->insn_opcode >> OP_SH_FR) & OP_MASK_FR);
  if (pinfo & INSN_COP)
    {
      /* We don't keep enough information to sort these cases out. 
	 The itbl support does keep this information however, although 
	 we currently don't support itbl fprmats as part of the cop 
	 instruction.  May want to add this support in the future. */
    }
  /* Never set the bit for $0, which is always zero.  */
  mips_gprmask &=~ 1 << 0;


  if (place == NULL && ! mips_opts.noreorder)
    {
      /* Filling the branch delay slot is more complex.  We try to
	 switch the branch with the previous instruction, which we can
	 do if the previous instruction does not set up a condition
	 that the branch tests and if the branch is not itself the
	 target of any branch.  */
      if ((pinfo & INSN_UNCOND_BRANCH_DELAY)
	  || (pinfo & INSN_COND_BRANCH_DELAY))
	{
	  /* ps2eeas never fills a delay slot itself.  */
	  emit_nop ();
	  sn_note_insn (0, 0);
	  /* Update the previous insn information.  */
	  prev_prev_insn = *ip;
	  prev_insn.insn_mo = &dummy_opcode;
	  prev_insn_is_delay_slot = 1;

	  /* If that was an unconditional branch, forget the previous
	     insn information.  */
	  if (pinfo & INSN_UNCOND_BRANCH_DELAY)
	    {
	      prev_prev_insn.insn_mo = &dummy_opcode;
	      prev_insn.insn_mo = &dummy_opcode;
	    }

	  prev_insn_fixp = NULL;
	  prev_insn_reloc_type = BFD_RELOC_UNUSED;
	}
      else if (pinfo & INSN_COND_BRANCH_LIKELY)
	{
	  /* We don't yet optimize a branch likely.  What we should do
	     is look at the target, copy the instruction found there
	     into the delay slot, and increment the branch to jump to
	     the next instruction.  */
	  emit_nop ();
	  sn_note_insn (0, 0);
	  /* Update the previous insn information.  */
	  prev_prev_insn = *ip;
	  prev_insn.insn_mo = &dummy_opcode;
	  prev_insn_fixp = NULL;
	  prev_insn_reloc_type = BFD_RELOC_UNUSED;
	}
      else
	{
	  /* Update the previous insn information.  */
	  if (nops > 0)
	    prev_prev_insn.insn_mo = &dummy_opcode;
	  else
	    prev_prev_insn = prev_insn;
	  prev_insn = *ip;

	  /* Any time we see a branch, we always fill the delay slot
	     immediately; since this insn is not a branch, we know it
	     is not in a delay slot.  */
	  prev_insn_is_delay_slot = 0;

	  prev_insn_fixp = fixp;
	  prev_insn_reloc_type = reloc_type;
	}

      prev_prev_insn_unreordered = prev_insn_unreordered;
      prev_insn_unreordered = 0;
      prev_insn_frag = frag_now;
      prev_insn_where = f - frag_now->fr_literal;
      prev_insn_valid = 1;
    }
  else if (place == NULL)
    {
      /* We need to record a bit of information even when we are not
         reordering.  */
      prev_prev_insn = prev_insn;
      prev_insn = *ip;
      prev_insn_reloc_type = reloc_type;
      prev_prev_insn_unreordered = prev_insn_unreordered;
      prev_insn_unreordered = 1;
    }

  /* We just output an insn, so the next one doesn't have a label.  */
  mips_clear_insn_labels ();

  /* We must ensure that a fixup associated with an unmatched %hi
     reloc does not become a variant frag.  Otherwise, the
     rearrangement of %hi relocs in frob_file may confuse
     tc_gen_reloc.  */
  if (unmatched_hi)
    {
      frag_wane (frag_now);
      frag_new (0);
    }
}

/* This function forgets that there was any previous instruction or
   label.  If PRESERVE is non-zero, it remembers enough information to
   know whether nops are needed before a noreorder section. */

static void
mips_no_prev_insn (preserve)
     int preserve;
{
  if (! preserve)
    {
      prev_insn.insn_mo = &dummy_opcode;
      prev_prev_insn.insn_mo = &dummy_opcode;
      prev_nop_frag = NULL;
      prev_nop_frag_holds = 0;
      prev_nop_frag_required = 0;
      prev_nop_frag_since = 0;
    }
  prev_insn_valid = 0;
  prev_insn_is_delay_slot = 0;
  prev_insn_unreordered = 0;
  prev_insn_reloc_type = BFD_RELOC_UNUSED;
  prev_prev_insn_unreordered = 0;
  mips_clear_insn_labels ();
}

/* This function must be called whenever we turn on noreorder or emit
   something other than instructions.  It inserts any NOPS which might
   be needed by the previous instruction, and clears the information
   kept for the previous instructions.  The INSNS parameter is true if
   instructions are to follow. */

static void
mips_emit_delays (insns)
     boolean insns;
{
  /* ps2eeas's nops depend on the next instruction only, so none are
     emitted here.  */

  if (sn_dry)
    return;


  mips_no_prev_insn (insns);
}

/* Build an instruction created by a macro expansion.  This is passed
   a pointer to the count of instructions created so far, an
   expression, the name of the instruction to build, an operand format
   string, and corresponding arguments.  */

#ifdef USE_STDARG
static void
macro_build (char *place,
	     int *counter,
	     expressionS * ep,
	     const char *name,
	     const char *fmt,
	     ...)
#else
static void
macro_build (place, counter, ep, name, fmt, va_alist)
     char *place;
     int *counter;
     expressionS *ep;
     const char *name;
     const char *fmt;
     va_dcl
#endif
{
  struct mips_cl_insn insn;
  bfd_reloc_code_real_type r;
  va_list args;
  int insn_isa;

#ifdef USE_STDARG
  va_start (args, fmt);
#else
  va_start (args);
#endif

  /*
   * If the macro is about to expand into a second instruction,
   * print a warning if needed. We need to pass ip as a parameter
   * to generate a better warning message here...
   */
  if (mips_opts.warn_about_macros && place == NULL && *counter == 1)
    SN_NOMACRO_ERROR ();

  if (place == NULL)
    *counter += 1;		/* bump instruction counter */

  r = BFD_RELOC_UNUSED;
  insn.insn_mo = (struct mips_opcode *) hash_find (op_hash, name);
  assert (insn.insn_mo);
  assert (strcmp (name, insn.insn_mo->name) == 0);

  /* Search until we get a match for NAME.  */
  while (1)
    {
      if ((insn.insn_mo->membership & INSN_ISA) == INSN_ISA1)
	insn_isa = 1;
      else if ((insn.insn_mo->membership & INSN_ISA) == INSN_ISA2)
	insn_isa = 2;
      else if ((insn.insn_mo->membership & INSN_ISA) == INSN_ISA3)
	insn_isa = 3;
      else if ((insn.insn_mo->membership & INSN_ISA) == INSN_ISA4)
	insn_isa = 4;
      else
	insn_isa = 15;

      if (strcmp (fmt, insn.insn_mo->args) == 0
	  && insn.insn_mo->pinfo != INSN_MACRO
	  && (insn_isa <= mips_opts.isa
	      || (mips_cpu == 4650
		  && (insn.insn_mo->membership & INSN_4650) != 0)
	      || (mips_cpu == 4010
		  && (insn.insn_mo->membership & INSN_4010) != 0)
	      || ((mips_cpu == 4100
		   || mips_cpu == 4111
		   )
		  && (insn.insn_mo->membership & INSN_4100) != 0)
	      || (mips_cpu == 3900
		  && (insn.insn_mo->membership & INSN_3900) != 0)
	      || (mips_cpu == 5900
		  && (insn.insn_mo->membership & INSN_5900) != 0))
	  && ((mips_cpu != 4650 && mips_cpu != 5900)
	      || (insn.insn_mo->pinfo & FP_D) == 0
	      /* l.d and s.d are ldc1 and sdc1 for ps2eeas.  */
	      || strcmp (name, "ldc1") == 0
	      || strcmp (name, "sdc1") == 0
	      ))
	break;

      ++insn.insn_mo;
      assert (insn.insn_mo->name);
      assert (strcmp (name, insn.insn_mo->name) == 0);
    }

  insn.insn_opcode = insn.insn_mo->match;
  for (;;)
    {
      switch (*fmt++)
	{
	case '\0':
	  break;

	case ',':
	case '(':
	case ')':
	  continue;

	case 't':
	case 'w':
	case 'E':
	  insn.insn_opcode |= va_arg (args, int) << 16;
	  continue;

	case 'c':
	case 'T':
	case 'W':
	  insn.insn_opcode |= va_arg (args, int) << 16;
	  continue;

	case 'd':
	case 'G':
	  insn.insn_opcode |= va_arg (args, int) << 11;
	  continue;

	case 'V':
	case 'S':
	  insn.insn_opcode |= va_arg (args, int) << 11;
	  continue;

	case 'z':
	  continue;

	case '<':
	  insn.insn_opcode |= va_arg (args, int) << 6;
	  continue;

	case 'D':
	  insn.insn_opcode |= va_arg (args, int) << 6;
	  continue;

	case 'B':
	  insn.insn_opcode |= va_arg (args, int) << 6;
	  continue;

	case 'q':
	  insn.insn_opcode |= va_arg (args, int) << 6;
	  continue;

	case 'b':
	case 's':
	case 'r':
	case 'v':
	  insn.insn_opcode |= va_arg (args, int) << 21;
	  continue;

	case 'i':
	case 'j':
	case 'o':
	  r = (bfd_reloc_code_real_type) va_arg (args, int);
	  assert (r == BFD_RELOC_MIPS_GPREL
		  || r == BFD_RELOC_MIPS_LITERAL
		  || r == BFD_RELOC_LO16
		  || r == BFD_RELOC_HI16_S
		  || r == BFD_RELOC_16
		  || r == BFD_RELOC_MIPS_GOT16
		  || r == BFD_RELOC_MIPS_CALL16
		  || r == BFD_RELOC_MIPS_GOT_LO16
		  || r == BFD_RELOC_MIPS_CALL_LO16
		  || (ep->X_op == O_subtract
		      && now_seg == text_section
		      && r == BFD_RELOC_PCREL_LO16));
	  continue;

	case 'u':
	  r = (bfd_reloc_code_real_type) va_arg (args, int);
	  assert (ep != NULL
		  && (ep->X_op == O_constant
		      || (ep->X_op == O_symbol
			  && (r == BFD_RELOC_HI16_S
			      || r == BFD_RELOC_HI16
			      || r == BFD_RELOC_MIPS_GOT_HI16
			      || r == BFD_RELOC_MIPS_CALL_HI16))
		      || (ep->X_op == O_subtract
			  && now_seg == text_section
			  && r == BFD_RELOC_PCREL_HI16_S)));
	  if (ep->X_op == O_constant)
	    {
	      insn.insn_opcode |= (ep->X_add_number >> 16) & 0xffff;
	      ep = NULL;
	      r = BFD_RELOC_UNUSED;
	    }
	  continue;

	case 'p':
	  assert (ep != NULL);
	  /*
	   * This allows macro() to pass an immediate expression for
	   * creating short branches without creating a symbol.
	   * Note that the expression still might come from the assembly
	   * input, in which case the value is not checked for range nor
	   * is a relocation entry generated (yuck).
	   * ps2eeas: a constant written as the target of a branch macro
	   * is as one of a branch ("blt $2,$3,0x100").
	   */
	  if (ep->X_op == O_constant && ep != &offset_expr)
	    {
	      insn.insn_opcode |= (ep->X_add_number >> 2) & 0xffff;
	      ep = NULL;
	    }
	  else
	    r = BFD_RELOC_16_PCREL_S2;
	  continue;

	case 'a':
	  assert (ep != NULL);
	  r = BFD_RELOC_MIPS_JMP;
	  continue;

	case 'C':
	  insn.insn_opcode |= va_arg (args, unsigned long);
	  continue;

	default:
	  internalError ();
	}
      break;
    }
  va_end (args);
  assert (r == BFD_RELOC_UNUSED ? ep == NULL : ep != NULL);

  append_insn (place, &insn, ep, r,
	       sn_macro_hi && r == BFD_RELOC_HI16_S && place == NULL);
}

/*
 * Generate a "lui" instruction.
 */
static void
macro_build_lui (place, counter, ep, regnum)
     char *place;
     int *counter;
     expressionS *ep;
     int regnum;
{
  expressionS high_expr;
  struct mips_cl_insn insn;
  bfd_reloc_code_real_type r;
  CONST char *name = "lui";
  CONST char *fmt = "t,u";


  if (place == NULL)
    high_expr = *ep;
  else
    {
      high_expr.X_op = O_constant;
      high_expr.X_add_number = ep->X_add_number;
    }

  if (high_expr.X_op == O_constant)
    {
      /* we can compute the instruction now without a relocation entry */
      if (high_expr.X_add_number & 0x8000)
	high_expr.X_add_number += 0x10000;
      high_expr.X_add_number =
	((unsigned long) high_expr.X_add_number >> 16) & 0xffff;
      r = BFD_RELOC_UNUSED;
    }
  else
    {
      assert (ep->X_op == O_symbol);
      r = BFD_RELOC_HI16_S;
    }

  /*
   * If the macro is about to expand into a second instruction,
   * print a warning if needed. We need to pass ip as a parameter
   * to generate a better warning message here...
   */
  if (mips_opts.warn_about_macros && place == NULL && *counter == 1)
    SN_NOMACRO_ERROR ();

  if (place == NULL)
    *counter += 1;		/* bump instruction counter */

  insn.insn_mo = (struct mips_opcode *) hash_find (op_hash, name);
  assert (insn.insn_mo);
  assert (strcmp (name, insn.insn_mo->name) == 0);
  assert (strcmp (fmt, insn.insn_mo->args) == 0);

  insn.insn_opcode = insn.insn_mo->match | (regnum << OP_SH_RT);
  if (r == BFD_RELOC_UNUSED)
    {
      insn.insn_opcode |= high_expr.X_add_number;
      append_insn (place, &insn, NULL, r, false);
    }
  else
    append_insn (place, &insn, &high_expr, r, false);
}

/*			set_at()
 * Generates code to set the $at register to true (one)
 * if reg is less than the immediate expression.
 */
static void
set_at (counter, reg, unsignedp)
     int *counter;
     int reg;
     int unsignedp;
{
  /* ps2eeas: sltiu takes a constant of 0 to 0xffff; an address is
     loaded as by sn_imm_macro.  */
  if (imm_expr.X_op == O_constant && sn_imm_fits (unsignedp))
    {
      expressionS ep;

      ep = imm_expr;
      ep.X_add_number = ((ep.X_add_number & 0xffff) ^ 0x8000) - 0x8000;
      macro_build ((char *) NULL, counter, &ep,
		   unsignedp ? "sltiu" : "slti",
		   "t,r,j", AT, reg, (int) BFD_RELOC_LO16);
    }
  else if (imm_expr.X_op == O_constant || imm_expr.X_op == O_big)
    {
      load_register (counter, AT, &imm_expr, 0);
      macro_build ((char *) NULL, counter, NULL,
		   unsignedp ? "sltu" : "slt",
		   "d,v,t", AT, reg, AT);
    }
  else
    sn_imm_macro (counter, unsignedp ? "sltu" : "slt",
		  unsignedp ? "sltiu" : "slti", "t,r,j", AT, reg, 0);
}

/* For ps2eeas, EP plus one (for the comparisons with it less or
   equal, or greater): %lo(r) or %hi(r) plus one is a relocation it
   cannot represent.  */

static void
sn_add_one (ep)
     expressionS *ep;
{
  if (ep->X_sn_reloc == SN_RELOC_LO || ep->X_sn_reloc == SN_RELOC_HI)
    {
      sn_wrap_reloc (ep);
      ep->X_sn_reloc = SN_RELOC_BAD;
    }
  ep->X_add_number++;
}

/* Warn if an expression is not a constant.  */

static void
check_absolute_expr (ip, ex)
     struct mips_cl_insn *ip;
     expressionS *ex;
{
  if (ex->X_op == O_big)
    as_bad (_("unsupported large constant"));
  else if (ex->X_op != O_constant)
    as_bad (_("Operand must be a constant"));
}

/* Count the leading zeroes by performing a binary chop. This is a
   bulky bit of source, but performance is a LOT better for the
   majority of values than a simple loop to count the bits:
       for (lcnt = 0; (lcnt < 32); lcnt++)
         if ((v) & (1 << (31 - lcnt)))
           break;
  However it is not code size friendly, and the gain will drop a bit
  on certain cached systems.
*/
#define COUNT_TOP_ZEROES(v)             \
  (((v) & ~0xffff) == 0                 \
   ? ((v) & ~0xff) == 0                 \
     ? ((v) & ~0xf) == 0                \
       ? ((v) & ~0x3) == 0              \
         ? ((v) & ~0x1) == 0            \
           ? !(v)                       \
             ? 32                       \
             : 31                       \
           : 30                         \
         : ((v) & ~0x7) == 0            \
           ? 29                         \
           : 28                         \
       : ((v) & ~0x3f) == 0             \
         ? ((v) & ~0x1f) == 0           \
           ? 27                         \
           : 26                         \
         : ((v) & ~0x7f) == 0           \
           ? 25                         \
           : 24                         \
     : ((v) & ~0xfff) == 0              \
       ? ((v) & ~0x3ff) == 0            \
         ? ((v) & ~0x1ff) == 0          \
           ? 23                         \
           : 22                         \
         : ((v) & ~0x7ff) == 0          \
           ? 21                         \
           : 20                         \
       : ((v) & ~0x3fff) == 0           \
         ? ((v) & ~0x1fff) == 0         \
           ? 19                         \
           : 18                         \
         : ((v) & ~0x7fff) == 0         \
           ? 17                         \
           : 16                         \
   : ((v) & ~0xffffff) == 0             \
     ? ((v) & ~0xfffff) == 0            \
       ? ((v) & ~0x3ffff) == 0          \
         ? ((v) & ~0x1ffff) == 0        \
           ? 15                         \
           : 14                         \
         : ((v) & ~0x7ffff) == 0        \
           ? 13                         \
           : 12                         \
       : ((v) & ~0x3fffff) == 0         \
         ? ((v) & ~0x1fffff) == 0       \
           ? 11                         \
           : 10                         \
         : ((v) & ~0x7fffff) == 0       \
           ? 9                          \
           : 8                          \
     : ((v) & ~0xfffffff) == 0          \
       ? ((v) & ~0x3ffffff) == 0        \
         ? ((v) & ~0x1ffffff) == 0      \
           ? 7                          \
           : 6                          \
         : ((v) & ~0x7ffffff) == 0      \
           ? 5                          \
           : 4                          \
       : ((v) & ~0x3fffffff) == 0       \
         ? ((v) & ~0x1fffffff) == 0     \
           ? 3                          \
           : 2                          \
         : ((v) & ~0x7fffffff) == 0     \
           ? 1                          \
           : 0)

/*			load_register()
 *  This routine generates the least number of instructions neccessary to load
 *  an absolute expression value into a register.
 */
/* Emit "INSN REG,REG,SHIFT" for a doubleword shift left or right by
   SHIFT (1 to 63).  */

static void
sn_dshift (counter, reg, left, shift)
     int *counter;
     int reg;
     int left;
     int shift;
{
  if (shift >= 32)
    macro_build ((char *) NULL, counter, NULL,
		 left ? "dsll32" : "dsrl32", "d,w,<", reg, reg, shift - 32);
  else
    macro_build ((char *) NULL, counter, NULL,
		 left ? "dsll" : "dsrl", "d,w,<", reg, reg, shift);
}

/* Load the 64-bit constant V, which does not fit in 32 bits, into REG
   with the instructions ps2eeas uses:
   - all ones shifted right or left: li -1 and one shift;
   - a negative value whose top 16 bits are all ones: an lui of the 16
     bits from its sign bit (the bit above its highest zero bit);
   - otherwise an ori of the 16 bits from its highest set bit;
   then, while bits are left below what is loaded, the 16 bits from the
   highest set bit of what is left (or all of it, if that fits in 16
   bits) with a dsll to make room (none if the lui left room) and an
   ori; and a last dsll for zeros at the end.  */

static void
sn_load_register64 (counter, reg, v)
     int *counter;
     int reg;
     unsigned long long v;
{
  expressionS ex;
  unsigned long long rest;
  int k, top, bit0;

  ex.X_op = O_constant;
  ex.X_unsigned = 0;
  for (k = 1; k < 64; k++)
    if (v == (~0ULL >> k) || v == (~0ULL << k))
      {
	ex.X_add_number = -1;
	macro_build ((char *) NULL, counter, &ex, "addiu", "t,r,j", reg, 0,
		     (int) BFD_RELOC_LO16);
	sn_dshift (counter, reg, v == (~0ULL << k), k);
	return;
      }
  if ((v >> 48) == 0xffff)
    {
      /* TOP is the sign bit.  */
      for (top = 47; v & (1ULL << top); top--)
	;
      top++;
      ex.X_add_number = ((v >> (top - 15)) & 0xffff) << 16;
      macro_build ((char *) NULL, counter, &ex, "lui", "t,u", reg,
		   (int) BFD_RELOC_HI16);
      bit0 = top - 31;
    }
  else
    {
      for (top = 63; ! (v & (1ULL << top)); top--)
	;
      ex.X_add_number = (v >> (top - 15)) & 0xffff;
      macro_build ((char *) NULL, counter, &ex, "ori", "t,r,i", reg, 0,
		   (int) BFD_RELOC_LO16);
      bit0 = top - 15;
    }
  rest = v & ((1ULL << (top - 15)) - 1);
  while (rest != 0)
    {
      int high, low;

      for (high = top - 16; ! (rest & (1ULL << high)); high--)
	;
      low = high < 16 ? 0 : high - 15;
      if (bit0 > low)
	sn_dshift (counter, reg, 1, bit0 - low);
      bit0 = low;
      ex.X_add_number = rest >> low;
      macro_build ((char *) NULL, counter, &ex, "ori", "t,r,i", reg, reg,
		   (int) BFD_RELOC_LO16);
      rest &= (1ULL << low) - 1;
    }
  if (bit0 > 0)
    sn_dshift (counter, reg, 1, bit0);
}

static void
load_register (counter, reg, ep, dbl)
     int *counter;
     int reg;
     expressionS *ep;
     int dbl;
{
  int freg;
  expressionS hi32, lo32;
  expressionS sext;

  /* ps2eeas takes a 32-bit value as signed: "li $2,0xffffffff" is
     "li $2,-1".  */
  if (! dbl && ep->X_op == O_constant
      && (ep->X_add_number & ~(offsetT) 0xffffffff) == 0
      && (ep->X_add_number & 0x80000000) != 0)
    {
      sext = *ep;
      sext.X_add_number |= ~(offsetT) 0xffffffff;
      ep = &sext;
    }

  if (ep->X_op != O_big)
    {
      assert (ep->X_op == O_constant);
      if (ep->X_add_number < 0x8000
	  && (ep->X_add_number >= 0
	      || (ep->X_add_number >= -0x8000
		  && (! dbl
		      || ! ep->X_unsigned
		      || sizeof (ep->X_add_number) > 4))))
	{
	  /* We can handle 16 bit signed values with an addiu to
	     $zero.  No need to ever use daddiu here, since $zero and
	     the result are always correct in 32 bit mode.  */
	  macro_build ((char *) NULL, counter, ep, "addiu", "t,r,j", reg, 0,
		       (int) BFD_RELOC_LO16);
	  return;
	}
      else if (ep->X_add_number >= 0 && ep->X_add_number < 0x10000)
	{
	  /* We can handle 16 bit unsigned values with an ori to
             $zero.  */
	  macro_build ((char *) NULL, counter, ep, "ori", "t,r,i", reg, 0,
		       (int) BFD_RELOC_LO16);
	  return;
	}
      else if ((((ep->X_add_number &~ (offsetT) 0x7fffffff) == 0
		 || ((ep->X_add_number &~ (offsetT) 0x7fffffff)
		     == ~ (offsetT) 0x7fffffff))
		&& (! dbl
		    || ! ep->X_unsigned
		    || sizeof (ep->X_add_number) > 4
		    || (ep->X_add_number & 0x80000000) == 0))
	       || ((mips_opts.isa < 3 || ! dbl)
		   && (ep->X_add_number &~ (offsetT) 0xffffffff) == 0)
	       || (mips_opts.isa < 3
		   && ! dbl
		   && ((ep->X_add_number &~ (offsetT) 0xffffffff)
		       == ~ (offsetT) 0xffffffff)))
	{
	  /* 32 bit values require an lui.  */
	  macro_build ((char *) NULL, counter, ep, "lui", "t,u", reg,
		       (int) BFD_RELOC_HI16);
	  if ((ep->X_add_number & 0xffff) != 0)
	    macro_build ((char *) NULL, counter, ep, "ori", "t,r,i", reg, reg,
			 (int) BFD_RELOC_LO16);
	  return;
	}
    }

  /* The value is larger than 32 bits.  */
  sn_wide_load = 1;

  if (mips_opts.isa < 3)
    {
      as_bad (_("Number larger than 32 bits"));
      macro_build ((char *) NULL, counter, ep, "addiu", "t,r,j", reg, 0,
		   (int) BFD_RELOC_LO16);
      return;
    }

  if (ep->X_op == O_constant
      || (ep->X_op == O_big && ep->X_add_number <= 4))
    {
      unsigned long long v;

      if (ep->X_op == O_constant)
	v = (unsigned long long) ep->X_add_number;
      else
	v = ((unsigned long long) (generic_bignum[0] & 0xffff)
	     | ((unsigned long long) (generic_bignum[1] & 0xffff) << 16)
	     | ((unsigned long long) (generic_bignum[2] & 0xffff) << 32)
	     | (ep->X_add_number == 4
		? (unsigned long long) (generic_bignum[3] & 0xffff) << 48
		: 0));
      sn_load_register64 (counter, reg, v);
      return;
    }

  if (ep->X_op != O_big)
    {
      hi32 = *ep;
      hi32.X_add_number = (valueT) hi32.X_add_number >> 16;
      hi32.X_add_number = (valueT) hi32.X_add_number >> 16;
      hi32.X_add_number &= 0xffffffff;
      lo32 = *ep;
      lo32.X_add_number &= 0xffffffff;
    }
  else
    {
      assert (ep->X_add_number > 2);
      if (ep->X_add_number == 3)
	generic_bignum[3] = 0;
      else if (ep->X_add_number > 4)
	as_bad (_("Number larger than 64 bits"));
      lo32.X_op = O_constant;
      lo32.X_add_number = generic_bignum[0] + (generic_bignum[1] << 16);
      hi32.X_op = O_constant;
      hi32.X_add_number = generic_bignum[2] + (generic_bignum[3] << 16);
    }

  if (hi32.X_add_number == 0)
    freg = 0;
  else
    {
      int shift, bit;
      unsigned long hi, lo;

      if (hi32.X_add_number == 0xffffffff)
        {
          if ((lo32.X_add_number & 0xffff8000) == 0xffff8000)
            {
              macro_build ((char *) NULL, counter, &lo32, "addiu", "t,r,j",
			   reg, 0, (int) BFD_RELOC_LO16);
              return;
            }
          if (lo32.X_add_number & 0x80000000)
            {
              macro_build ((char *) NULL, counter, &lo32, "lui", "t,u", reg,
                           (int) BFD_RELOC_HI16);
	      if (lo32.X_add_number & 0xffff)
		macro_build ((char *) NULL, counter, &lo32, "ori", "t,r,i",
			     reg, reg, (int) BFD_RELOC_LO16);
              return;
            }
        }

      /* Check for 16bit shifted constant.  We know that hi32 is
         non-zero, so start the mask on the first bit of the hi32
         value.  */
      shift = 17;
      do
       {
	 unsigned long himask, lomask;

	 if (shift < 32)
	   {
	     himask = 0xffff >> (32 - shift);
	     lomask = (0xffff << shift) & 0xffffffff;
	   }
	 else
	   {
	     himask = 0xffff << (shift - 32);
	     lomask = 0;
	   }
	 if ((hi32.X_add_number & ~ (offsetT) himask) == 0
	     && (lo32.X_add_number & ~ (offsetT) lomask) == 0)
	   {
	     expressionS tmp;

	     tmp.X_op = O_constant;
	     if (shift < 32)
	       tmp.X_add_number = ((hi32.X_add_number << (32 - shift))
				   | (lo32.X_add_number >> shift));
	     else
	       tmp.X_add_number = hi32.X_add_number >> (shift - 32);
	     macro_build ((char *) NULL, counter, &tmp, "ori", "t,r,i", reg, 0,
			  (int) BFD_RELOC_LO16);
	     macro_build ((char *) NULL, counter, NULL,
			  (shift >= 32) ? "dsll32" : "dsll",
			  "d,w,<", reg, reg,
			  (shift >= 32) ? shift - 32 : shift);
	     return;
	   }
         shift++;
       } while (shift <= (64 - 16));

      /* Find the bit number of the lowest one bit, and store the
         shifted value in hi/lo.  */
      hi = (unsigned long) (hi32.X_add_number & 0xffffffff);
      lo = (unsigned long) (lo32.X_add_number & 0xffffffff);
      if (lo != 0)
	{
	  bit = 0;
	  while ((lo & 1) == 0)
	    {
	      lo >>= 1;
	      ++bit;
	    }
	  lo |= (hi & (((unsigned long) 1 << bit) - 1)) << (32 - bit);
	  hi >>= bit;
	}
      else
	{
	  bit = 32;
	  while ((hi & 1) == 0)
	    {
	      hi >>= 1;
	      ++bit;
	    }
	  lo = hi;
	  hi = 0;
	}

      /* Optimize if the shifted value is a (power of 2) - 1.  */
      if ((hi == 0 && ((lo + 1) & lo) == 0)
	  || (lo == 0xffffffff && ((hi + 1) & hi) == 0))
        {
          shift = COUNT_TOP_ZEROES ((unsigned int) hi32.X_add_number);
	  if (shift != 0)
            {
	      expressionS tmp;

	      /* This instruction will set the register to be all
                 ones.  */
              tmp.X_op = O_constant;
              tmp.X_add_number = (offsetT) -1;
              macro_build ((char *) NULL, counter, &tmp, "addiu", "t,r,j",
			   reg, 0, (int) BFD_RELOC_LO16);
              if (bit != 0)
                {
                  bit += shift;
                  macro_build ((char *) NULL, counter, NULL,
                               (bit >= 32) ? "dsll32" : "dsll",
                               "d,w,<", reg, reg,
                               (bit >= 32) ? bit - 32 : bit);
                }
              macro_build ((char *) NULL, counter, NULL,
			   (shift >= 32) ? "dsrl32" : "dsrl",
                           "d,w,<", reg, reg,
			   (shift >= 32) ? shift - 32 : shift);
              return;
            }
        }

      /* Sign extend hi32 before calling load_register, because we can
         generally get better code when we load a sign extended value.  */
      if ((hi32.X_add_number & 0x80000000) != 0)
	hi32.X_add_number |= ~ (offsetT) 0xffffffff;
      load_register (counter, reg, &hi32, 0);
      freg = reg;
    }
  if ((lo32.X_add_number & 0xffff0000) == 0)
    {
      if (freg != 0)
	{
	  macro_build ((char *) NULL, counter, NULL, "dsll32", "d,w,<", reg,
		       freg, 0);
	  freg = reg;
	}
    }
  else
    {
      expressionS mid16;

      if ((freg == 0) && (lo32.X_add_number == 0xffffffff))
        {
	  macro_build ((char *) NULL, counter, &lo32, "lui", "t,u", reg,
		       (int) BFD_RELOC_HI16);
          macro_build ((char *) NULL, counter, NULL, "dsrl32", "d,w,<", reg,
                       reg, 0);
          return;
        }

      if (freg != 0)
	{
	  macro_build ((char *) NULL, counter, NULL, "dsll", "d,w,<", reg,
		       freg, 16);
	  freg = reg;
	}
      mid16 = lo32;
      mid16.X_add_number >>= 16;
      macro_build ((char *) NULL, counter, &mid16, "ori", "t,r,i", reg,
		   freg, (int) BFD_RELOC_LO16);
      macro_build ((char *) NULL, counter, NULL, "dsll", "d,w,<", reg,
		   reg, 16);
      freg = reg;
    }
  if ((lo32.X_add_number & 0xffff) != 0)
    macro_build ((char *) NULL, counter, &lo32, "ori", "t,r,i", reg, freg,
		 (int) BFD_RELOC_LO16);
}

/* load_register for li, dli and li.d: ps2eeas lets the instructions
   loading a constant of more than 32 bits be in a delay slot.  */

static void
sn_li_register (counter, reg, ep, dbl)
     int *counter;
     int reg;
     expressionS *ep;
     int dbl;
{
  int n = sn_count;

  sn_wide_load = 0;
  load_register (counter, reg, ep, dbl);
  if (sn_wide_load)
    sn_count = n;
}

/* Load an address into a register.  */

static void
load_address (counter, reg, ep)
     int *counter;
     int reg;
     expressionS *ep;
{
  char *p;

  /* ps2eeas: relocations it cannot represent.  */
  if (sn_value_operand (ep))
    sn_bad_expr (ep);

  if (ep->X_op == O_constant)
    {
      load_register (counter, reg, ep, 0);
      return;
    }

  /* If this is a reference to a GP relative symbol, we want
       addiu	$reg,$gp,<sym>		(BFD_RELOC_MIPS_GPREL)
     Otherwise we want
       lui		$reg,<sym>		(BFD_RELOC_HI16_S)
       addiu	$reg,$reg,<sym>		(BFD_RELOC_LO16)
     If we have an addend, we always use the latter form.  */
  if ((valueT) ep->X_add_number >= MAX_GPREL_OFFSET
      || nopic_need_relax (ep->X_add_symbol, 1))
    p = NULL;
  else
    {
      frag_grow (20);
      macro_build ((char *) NULL, counter, ep,
		   ((bfd_arch_bits_per_address (stdoutput) == 32
		     || mips_opts.isa < 3)
		    ? "addiu" : "daddiu"),
		   "t,r,j", reg, GP, (int) BFD_RELOC_MIPS_GPREL);
      p = frag_var (rs_machine_dependent, 8, 0,
		    RELAX_ENCODE (4, 8, 0, 4, 0,
				  mips_opts.warn_about_macros),
		    ep->X_add_symbol, (offsetT) 0, (char *) NULL);
    }
  macro_build_lui (p, counter, ep, reg);
  if (p != NULL)
    p += 4;
  macro_build (p, counter, ep,
	       ((bfd_arch_bits_per_address (stdoutput) == 32
		 || mips_opts.isa < 3)
		? "addiu" : "daddiu"),
	       "t,r,j", reg, reg, (int) BFD_RELOC_LO16);
}

/* The rest of an immediate macro "INSN DREG,SREG,imm_expr" whose
   immediate does not fit its one-instruction form IMM_INSN (of format
   FMT): ps2eeas loads the immediate into DREG (into $at if DREG is
   SREG), the way la loads an address, and does INSN with the three
   registers; another expression ("4-r") likewise, put in place in its
   second pass.  Under .set nomacro, a constant is "Value out of
   range", and an address is put in IMM_INSN with R_MIPS_16 (for sub
   and subu, with no IMM_INSN, ps2eeas cannot represent the
   relocation).  Returns whether $at is free.  */

static int
sn_imm_macro (counter, insn, imm_insn, fmt, dreg, sreg, dbl)
     int *counter;
     const char *insn;
     const char *imm_insn;
     const char *fmt;
     int dreg;
     int sreg;
     int dbl;
{
  int tempreg = dreg != sreg ? dreg : AT;
  int address = (imm_expr.X_op == O_symbol
		 && imm_expr.X_sn_reloc != SN_RELOC_BAD);

  /* %lo(r) or %hi(r) goes in IMM_INSN ("addu $2,$3,%lo(r)"); without
     one ("sub $2,$3,%lo(r)"), negated in addi, addiu, daddi or daddiu,
     a value put in place in the second pass (a relocation ps2eeas
     cannot represent).  */
  if (imm_insn == NULL
      && (imm_expr.X_sn_reloc == SN_RELOC_LO
	  || imm_expr.X_sn_reloc == SN_RELOC_HI
	  /* Under .set nomacro, any expression ("sub $2,$3,r").  */
	  || (mips_opts.warn_about_macros
	      && imm_expr.X_op != O_constant && imm_expr.X_op != O_big)))
    {
      expressionS ep;

      ep = imm_expr;
      sn_wrap_reloc (&ep);
      ep.X_add_symbol = make_expr_symbol (&ep);
      ep.X_op = O_uminus;
      ep.X_add_number = 0;
      sn_bad_reloc = 3;
      macro_build ((char *) NULL, counter, &ep,
		   (strcmp (insn, "sub") == 0 ? "addi"
		    : strcmp (insn, "dsub") == 0 ? "daddi"
		    : dbl ? "daddiu" : "addiu"),
		   "t,r,j", dreg, sreg, (int) BFD_RELOC_LO16);
      sn_bad_reloc = 0;
      return 1;
    }
  if (imm_insn != NULL
      && (imm_expr.X_sn_reloc == SN_RELOC_LO
	  || imm_expr.X_sn_reloc == SN_RELOC_HI))
    {
      sn_macro_hi = 1;
      sn_bad_reloc = sn_reloc_operand_bad (&imm_expr);
      macro_build ((char *) NULL, counter, &imm_expr, imm_insn, fmt, dreg,
		   sreg, (int) (imm_expr.X_sn_reloc == SN_RELOC_LO
				? BFD_RELOC_LO16 : BFD_RELOC_HI16_S));
      sn_bad_reloc = 0;
      sn_macro_hi = 0;
      return 1;
    }

  if (mips_opts.warn_about_macros)
    {
      expressionS ep;

      if (imm_expr.X_op == O_constant || imm_expr.X_op == O_big)
	{
	  as_bad (_("Value out of range"));
	  return 1;
	}
      ep = imm_expr;
      if (imm_insn == NULL || ! address)
	sn_bad_expr (&ep);
      macro_build ((char *) NULL, counter, &ep,
		   imm_insn != NULL ? imm_insn : dbl ? "daddiu" : "addiu",
		   imm_insn != NULL ? fmt : "t,r,j", dreg, sreg,
		   (int) BFD_RELOC_16);
      sn_bad_reloc = 0;
      return 1;
    }
  /* Any other expression is loaded as an address.  */
  if (imm_expr.X_op != O_constant && imm_expr.X_op != O_big)
    {
      load_address (counter, tempreg, &imm_expr);
      sn_bad_reloc = 0;
    }
  /* (A constant of 32 bits is loaded as by li for a doubleword
     operation too, "daddu $2,$3,0xffffffff" adds -1.)  */
  else
    load_register (counter, tempreg, &imm_expr,
		   dbl && ! (imm_expr.X_op == O_constant
			     && sn_type (&imm_expr) != SN_BIG
			     && imm_expr.X_add_number >= -(offsetT) 0x80000000
			     && (imm_expr.X_add_number
				 <= (offsetT) 0xffffffff)));
  macro_build ((char *) NULL, counter, NULL, insn, "d,v,t", dreg, sreg,
	       tempreg);
  return tempreg != AT;
}

/* The traps with an immediate operand: any expression is allowed (see
   the trap macros).  */

static int
sn_trap_imm (mask)
     int mask;
{
  return (mask == M_TEQ_I || mask == M_TGE_I || mask == M_TGEU_I
	  || mask == M_TLT_I || mask == M_TLTU_I || mask == M_TNE_I);
}

/* For ps2eeas, the macros whose immediate operand may be an address.  */

static int
sn_address_imm (mask)
     int mask;
{
  switch (mask)
    {
    case M_ADD_I: case M_ADDU_I: case M_DADD_I: case M_DADDU_I:
    case M_AND_I: case M_OR_I: case M_XOR_I:
    case M_SLT_I: case M_SLTU_I:
    case M_SUB_I: case M_SUBU_I: case M_DSUB_I: case M_DSUBU_I:
    case M_LI: case M_DLI:
      return 1;
    default:
      return 0;
    }
}

/* For ps2eeas, the comparison macros whose immediate operand may be an
   address, but not under .set nomacro.  */

static int
sn_compare_imm (mask)
     int mask;
{
  switch (mask)
    {
    case M_SEQ_I: case M_SNE_I: case M_SGE_I: case M_SGEU_I:
    case M_SLE_I: case M_SLEU_I:
    case M_BEQ_I: case M_BEQL_I: case M_BNE_I: case M_BNEL_I:
    case M_BGE_I: case M_BGEL_I: case M_BGEU_I: case M_BGEUL_I:
    case M_BGT_I: case M_BGTL_I: case M_BGTU_I: case M_BGTUL_I:
    case M_BLE_I: case M_BLEL_I: case M_BLEU_I: case M_BLEUL_I:
    case M_BLT_I: case M_BLTL_I: case M_BLTU_I: case M_BLTUL_I:
      return ! mips_opts.warn_about_macros;
    default:
      return 0;
    }
}

/* Whether the address EP of a macro is not a symbol plus a constant
   (nor a constant): a value ps2eeas puts in place in its second pass,
   a relocation it cannot represent if it is not a constant then ("r *
   2", "%hi(r) + 4", "%lo(r)" taken as a value).  */

static int
sn_value_operand (ep)
     expressionS *ep;
{
  if (ep->X_op == O_constant)
    return 0;
  return (ep->X_op != O_symbol || ep->X_sn_reloc != 0
	  || (S_GET_SEGMENT (ep->X_add_symbol) == expr_section
	      && ! ep->X_add_symbol->sn_node));
}

/* ps2eeas: the address EP plus the base register BREG (if not 0) into
   $at, for the unaligned loads and stores but ulh and ulhu: a 16-bit
   constant with a base register in one addiu, else the address loaded
   and the base register added to it ("addu $at,BREG,$at").  */

static void
sn_unaligned_address (counter, ep, breg)
     int *counter;
     expressionS *ep;
     int breg;
{
  if (ep->X_op == O_constant && breg != 0
      && ep->X_add_number >= -0x8000 && ep->X_add_number < 0x8000)
    {
      macro_build ((char *) NULL, counter, ep, "addiu", "t,r,j", AT, breg,
		   (int) BFD_RELOC_LO16);
      return;
    }
  load_address (counter, AT, ep);
  if (breg != 0)
    macro_build ((char *) NULL, counter, (expressionS *) NULL, "addu",
		 "d,v,t", AT, breg, AT);
}

/* Make *EP a symbol of the expression (%lo or %hi at its top applied),
   plus a constant, and the fixups made from it relocations ps2eeas
   cannot represent, but for a value that is a constant in its second
   pass (put in place then), until sn_bad_reloc is cleared.  */

static void
sn_bad_expr (ep)
     expressionS *ep;
{
  sn_wrap_reloc (ep);
  ep->X_sn_reloc = 0;
  if (ep->X_op != O_symbol)
    {
      ep->X_add_symbol = make_expr_symbol (ep);
      ep->X_op = O_symbol;
      ep->X_op_symbol = NULL;
      ep->X_add_number = 0;
    }
  sn_bad_reloc = 1;
}

/* lui and ori loading the expression imm_expr into REG, with
   relocations ps2eeas cannot represent (but for a symbol known only in
   the second pass to be absolute, see sn_absolute_fix).  */

static void
sn_bad_pair (counter, reg)
     int *counter;
     int reg;
{
  expressionS ep;

  ep = imm_expr;
  sn_bad_expr (&ep);
  sn_bad_reloc = 2;
  macro_build_lui ((char *) NULL, counter, &ep, reg);
  macro_build ((char *) NULL, counter, &ep, "ori", "t,r,i", reg, reg,
	       (int) BFD_RELOC_LO16);
  sn_bad_reloc = 0;
}

/* ld loading the address EP into REG from an entry of .lit8 off $gp
   (with lui if -G is below 8, but under .set nomacro), for dli and
   dla; an address which is not a symbol plus an offset (or
   has %hi or %lo) is a relocation ps2eeas cannot represent.  */

static void
sn_lit8_address (counter, reg, ep)
     int *counter;
     int reg;
     expressionS *ep;
{
  segT seg = now_seg;
  subsegT subseg = now_subseg;
  expressionS lit, addr;
  fixS *fixp;
  int bad;
  char *p;

  addr = *ep;
  memset (&lit, 0, sizeof lit);
  bad = sn_value_operand (&addr);
  if (bad)
    sn_bad_expr (&addr);
  subseg_new (".lit8", (subsegT) 0);
  bfd_set_section_flags (stdoutput, now_seg,
			 SEC_ALLOC | SEC_LOAD | SEC_DATA);
  frag_align (3, 0, 0);
  record_alignment (now_seg, 3);
  lit.X_op = O_symbol;
  lit.X_add_symbol = symbol_new ("L0\001", now_seg,
				 (valueT) frag_now_fix (), frag_now);
  lit.X_add_number = 0;
  p = frag_more (8);
  memset (p, 0, 8);
  fixp = fix_new_exp (frag_now, p - frag_now->fr_literal, 8, &addr, 0,
		      BFD_RELOC_64);
  if (bad)
    {
      fixp->tc_fix_data = 4;
      /* (But for a symbol plus a constant in the second pass.)  */
      fixp->fx_sn_orig = addr.X_add_symbol;
    }
  sn_bad_reloc = 0;
  subseg_set (seg, subseg);
  if (g_switch_value >= 8 || mips_opts.warn_about_macros)
    macro_build ((char *) NULL, counter, &lit, "ld", "t,o(b)", reg,
		 (int) BFD_RELOC_MIPS_GPREL, GP);
  else
    {
      macro_build_lui ((char *) NULL, counter, &lit, reg);
      macro_build ((char *) NULL, counter, &lit, "ld", "t,o(b)", reg,
		   (int) BFD_RELOC_LO16, reg);
    }
}

/* ps2eeas expands the branch macros alike whatever their operands: no
   shorter form for $0, 0 or 1 ("blt $2,$0,f" is slt and bne).  */
#define SN_BRANCH_SHORTCUT(c) 0

/* ps2eeas: a macro needing $at after .set noat is an error.  */
#define SN_NOAT_MESSAGE() \
  as_bad (_("Assembler does not have AT register available"))

/*
 *			Build macros
 *   This routine implements the seemingly endless macro or synthesized
 * instructions and addressing modes in the mips assembly language. Many
 * of these macros are simple and are similar to each other. These could
 * probably be handled by some kind of table or grammer aproach instead of
 * this verbose method. Others are not simple macros but are more like
 * optimizing code generation.
 *   One interesting optimization is when several store macros appear
 * consecutivly that would load AT with the upper half of the same address.
 * The ensuing load upper instructions are ommited. This implies some kind
 * of global optimization. We currently only optimize within a single macro.
 *   For many of the load and store macros if the address is specified as a
 * constant expression in the first 64k of memory (ie ld $2,0x4000c) we
 * first load register 'at' with zero and use it as the base register. The
 * mips assembler simply uses register $zero. Just one tiny optimization
 * we're missing.
 */
static void
macro (ip)
     struct mips_cl_insn *ip;
{
  register int treg, sreg, dreg, breg;
  int tempreg;
  int mask;
  int icnt = 0;
  int used_at;
  expressionS expr1;
  const char *s;
  const char *s2;
  const char *fmt;
  int likely = 0;
  int dbl = 0;
  int coproc = 0;
  int lr = 0;
  int imm = 0;
  offsetT maxnum;
  int off;
  bfd_reloc_code_real_type r;
  char *p;
  int hold_mips_optimize;


  treg = (ip->insn_opcode >> 16) & 0x1f;
  dreg = (ip->insn_opcode >> 11) & 0x1f;
  sreg = breg = (ip->insn_opcode >> 21) & 0x1f;
  mask = ip->insn_mo->mask;

  expr1.X_op = O_constant;
  expr1.X_op_symbol = NULL;
  expr1.X_add_symbol = NULL;
  expr1.X_add_number = 1;

  switch (mask)
    {
    case M_DABS:
      dbl = 1;
    case M_ABS:
      /* ps2eeas, unless .set noat:
	 sra $at,$a0,31		(dsra32 for dabs)
	 xor v0,$a0,$at
	 subu v0,v0,$at
	 */
      if (! mips_opts.noat)
	{
	  macro_build ((char *) NULL, &icnt, NULL, dbl ? "dsra32" : "sra",
		       "d,w,<", AT, sreg, 31);
	  macro_build ((char *) NULL, &icnt, NULL, "xor", "d,v,t",
		       dreg, sreg, AT);
	  macro_build ((char *) NULL, &icnt, NULL, "subu", "d,v,t",
		       dreg, dreg, AT);
	  return;
	}

      /* bgez $a0,.+12
	 move v0,$a0
	 sub v0,$zero,$a0
	 */

      mips_emit_delays (true);
      ++mips_opts.noreorder;
      mips_any_noreorder = 1;

      expr1.X_add_number = 8;
      macro_build ((char *) NULL, &icnt, &expr1, "bgez", "s,p", sreg);
      if (dreg == sreg)
	macro_build ((char *) NULL, &icnt, NULL, "nop", "", 0);
      else
	macro_build ((char *) NULL, &icnt, NULL, "move", "d,s", dreg, sreg, 0);
      macro_build ((char *) NULL, &icnt, NULL,
		   dbl ? "dsub" : "sub",
		   "d,v,t", dreg, 0, sreg);

      --mips_opts.noreorder;
      return;

    case M_ADD_I:
      s = "addi";
      s2 = "add";
      goto do_addi;
    case M_ADDU_I:
      s = "addiu";
      s2 = "addu";
      goto do_addi;
    case M_DADD_I:
      dbl = 1;
      s = "daddi";
      s2 = "dadd";
      goto do_addi;
    case M_DADDU_I:
      dbl = 1;
      s = "daddiu";
      s2 = "daddu";
    do_addi:
      if (imm_expr.X_op == O_constant && sn_imm_fits (0))
	{
	  macro_build ((char *) NULL, &icnt, &imm_expr, s, "t,r,j", treg, sreg,
		       (int) BFD_RELOC_LO16);
	  return;
	}
      if (sn_imm_macro (&icnt, s2, s, "t,r,j", treg, sreg, dbl))
	return;
      break;

    case M_AND_I:
      s = "andi";
      s2 = "and";
      goto do_bit;
    case M_OR_I:
      s = "ori";
      s2 = "or";
      goto do_bit;
    case M_NOR_I:
      s = "";
      s2 = "nor";
      goto do_bit;
    case M_XOR_I:
      s = "xori";
      s2 = "xor";
    do_bit:
      if (imm_expr.X_op == O_constant && sn_imm_fits (1))
	{
	  if (mask != M_NOR_I)
	    macro_build ((char *) NULL, &icnt, &imm_expr, s, "t,r,i", treg,
			 sreg, (int) BFD_RELOC_LO16);
	  else
	    {
	      macro_build ((char *) NULL, &icnt, &imm_expr, "ori", "t,r,i",
			   treg, sreg, (int) BFD_RELOC_LO16);
	      macro_build ((char *) NULL, &icnt, NULL, "nor", "d,v,t",
			   treg, treg, 0);
	    }
	  return;
	}

      /* nor loads the immediate into $at whatever the registers.  */
      if (mask != M_NOR_I)
	{
	  if (sn_imm_macro (&icnt, s2, s, "t,r,i", treg, sreg, 0))
	    return;
	  break;
	}
      load_register (&icnt, AT, &imm_expr, 0);
      macro_build ((char *) NULL, &icnt, NULL, s2, "d,v,t", treg, sreg, AT);
      break;

    case M_BEQ_I:
      s = "beq";
      goto beq_i;
    case M_BEQL_I:
      s = "beql";
      likely = 1;
      goto beq_i;
    case M_BNE_I:
      s = "bne";
      goto beq_i;
    case M_BNEL_I:
      s = "bnel";
      likely = 1;
    beq_i:
      if (imm_expr.X_op == O_constant && imm_expr.X_add_number == 0)
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr, s, "s,t,p", sreg,
		       0);
	  return;
	}
      if (imm_expr.X_op == O_constant || imm_expr.X_op == O_big)
	load_register (&icnt, AT, &imm_expr, 0);
      else
	sn_bad_pair (&icnt, AT);
      macro_build ((char *) NULL, &icnt, &offset_expr, s, "s,t,p", sreg, AT);
      break;

    case M_BGEL:
      likely = 1;
    case M_BGE:
      if (SN_BRANCH_SHORTCUT (treg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bgezl" : "bgez",
		       "s,p", sreg);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "blezl" : "blez",
		       "s,p", treg);
	  return;
	}
      macro_build ((char *) NULL, &icnt, NULL, "slt", "d,v,t", AT, sreg, treg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "beql" : "beq",
		   "s,t,p", AT, 0);
      break;

    case M_BGTL_I:
      likely = 1;
    case M_BGT_I:
      /* check for > max integer */
      maxnum = 0x7fffffff;
      if (mips_opts.isa >= 3 && sizeof (maxnum) > 4)
	{
	  maxnum <<= 16;
	  maxnum |= 0xffff;
	  maxnum <<= 16;
	  maxnum |= 0xffff;
	}
      if (imm_expr.X_op == O_constant
	  && imm_expr.X_add_number >= maxnum
	  && (mips_opts.isa < 3 || sizeof (maxnum) > 4))
	{
	do_false:
	  /* result is always false */
	  if (! likely)
	    {
	      as_warn (_("Branch %s is always false (nop)"), ip->insn_mo->name);
	      macro_build ((char *) NULL, &icnt, NULL, "nop", "", 0);
	    }
	  else
	    {
	      as_warn (_("Branch likely %s is always false"), ip->insn_mo->name);
	      macro_build ((char *) NULL, &icnt, &offset_expr, "bnel",
			   "s,t,p", 0, 0);
	    }
	  return;
	}
      sn_add_one (&imm_expr);
      /* FALLTHROUGH */
    case M_BGE_I:
    case M_BGEL_I:
      if (mask == M_BGEL_I)
	likely = 1;
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bgezl" : "bgez",
		       "s,p", sreg);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 1))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bgtzl" : "bgtz",
		       "s,p", sreg);
	  return;
	}
      maxnum = 0x7fffffff;
      if (mips_opts.isa >= 3 && sizeof (maxnum) > 4)
	{
	  maxnum <<= 16;
	  maxnum |= 0xffff;
	  maxnum <<= 16;
	  maxnum |= 0xffff;
	}
      maxnum = - maxnum - 1;
      if (imm_expr.X_op == O_constant
	  && imm_expr.X_add_number <= maxnum
	  && (mips_opts.isa < 3 || sizeof (maxnum) > 4))
	{
	do_true:
	  /* result is always true */
	  as_warn (_("Branch %s is always true"), ip->insn_mo->name);
	  macro_build ((char *) NULL, &icnt, &offset_expr, "b", "p");
	  return;
	}
      set_at (&icnt, sreg, 0);
      /* ps2eeas: bnel for bgel.  */
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   (! likely ? "beq" : mask == M_BGEL_I ? "bnel" : "beql"),
		   "s,t,p", AT, 0);
      break;

    case M_BGEUL:
      likely = 1;
    case M_BGEU:
      if (SN_BRANCH_SHORTCUT (treg == 0))
	goto do_true;
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "beql" : "beq",
		       "s,t,p", 0, treg);
	  return;
	}
      macro_build ((char *) NULL, &icnt, NULL, "sltu", "d,v,t", AT, sreg,
		   treg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "beql" : "beq",
		   "s,t,p", AT, 0);
      break;

    case M_BGTUL_I:
      likely = 1;
    case M_BGTU_I:
      if (SN_BRANCH_SHORTCUT (sreg == 0)
	  || (mips_opts.isa < 3
	      && imm_expr.X_op == O_constant
	      && imm_expr.X_add_number == 0xffffffff))
	goto do_false;
      sn_add_one (&imm_expr);
      /* FALLTHROUGH */
    case M_BGEU_I:
    case M_BGEUL_I:
      if (mask == M_BGEUL_I)
	likely = 1;
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 0))
	goto do_true;
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 1))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bnel" : "bne",
		       "s,t,p", sreg, 0);
	  return;
	}
      set_at (&icnt, sreg, 1);
      /* ps2eeas: bnel for bgeul.  */
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   (! likely ? "beq" : mask == M_BGEUL_I ? "bnel" : "beql"),
		   "s,t,p", AT, 0);
      break;

    case M_BGTL:
      likely = 1;
    case M_BGT:
      if (SN_BRANCH_SHORTCUT (treg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bgtzl" : "bgtz",
		       "s,p", sreg);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bltzl" : "bltz",
		       "s,p", treg);
	  return;
	}
      macro_build ((char *) NULL, &icnt, NULL, "slt", "d,v,t", AT, treg, sreg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "bnel" : "bne",
		   "s,t,p", AT, 0);
      break;

    case M_BGTUL:
      likely = 1;
    case M_BGTU:
      if (SN_BRANCH_SHORTCUT (treg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bnel" : "bne",
		       "s,t,p", sreg, 0);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	goto do_false;
      macro_build ((char *) NULL, &icnt, NULL, "sltu", "d,v,t", AT, treg,
		   sreg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "bnel" : "bne",
		   "s,t,p", AT, 0);
      break;

    case M_BLEL:
      likely = 1;
    case M_BLE:
      if (SN_BRANCH_SHORTCUT (treg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "blezl" : "blez",
		       "s,p", sreg);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bgezl" : "bgez",
		       "s,p", treg);
	  return;
	}
      macro_build ((char *) NULL, &icnt, NULL, "slt", "d,v,t", AT, treg, sreg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "beql" : "beq",
		   "s,t,p", AT, 0);
      break;

    case M_BLEL_I:
      likely = 1;
    case M_BLE_I:
      maxnum = 0x7fffffff;
      if (mips_opts.isa >= 3 && sizeof (maxnum) > 4)
	{
	  maxnum <<= 16;
	  maxnum |= 0xffff;
	  maxnum <<= 16;
	  maxnum |= 0xffff;
	}
      if (imm_expr.X_op == O_constant
	  && imm_expr.X_add_number >= maxnum
	  && (mips_opts.isa < 3 || sizeof (maxnum) > 4))
	goto do_true;
      sn_add_one (&imm_expr);
      /* FALLTHROUGH */
    case M_BLT_I:
    case M_BLTL_I:
      if (mask == M_BLTL_I)
	likely = 1;
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bltzl" : "bltz",
		       "s,p", sreg);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 1))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "blezl" : "blez",
		       "s,p", sreg);
	  return;
	}
      set_at (&icnt, sreg, 0);
      /* ps2eeas: beql for bltl.  */
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   (! likely ? "bne" : mask == M_BLTL_I ? "beql" : "bnel"),
		   "s,t,p", AT, 0);
      break;

    case M_BLEUL:
      likely = 1;
    case M_BLEU:
      /* But ps2eeas makes "bleul $2,$0" a beql.  */
      if (SN_BRANCH_SHORTCUT (treg == 0) || (likely && treg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "beql" : "beq",
		       "s,t,p", sreg, 0);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	goto do_true;
      /* Under .set nomacro ps2eeas only warns of bleul.  */
      if (likely && mips_opts.warn_about_macros)
	{
	  as_warn (_("Macro expansion is disabled. 2.96 Compiler error. \
Contact support@snsys.com"));
	  mips_opts.warn_about_macros = 0;
	  macro_build ((char *) NULL, &icnt, NULL, "sltu", "d,v,t", AT,
		       treg, sreg);
	  macro_build ((char *) NULL, &icnt, &offset_expr, "beql", "s,t,p",
		       AT, 0);
	  mips_opts.warn_about_macros = 1;
	  break;
	}
      macro_build ((char *) NULL, &icnt, NULL, "sltu", "d,v,t", AT, treg,
		   sreg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "beql" : "beq",
		   "s,t,p", AT, 0);
      break;

    case M_BLEUL_I:
      likely = 1;
    case M_BLEU_I:
      if (SN_BRANCH_SHORTCUT (sreg == 0)
	  || (mips_opts.isa < 3
	      && imm_expr.X_op == O_constant
	      && imm_expr.X_add_number == 0xffffffff))
	goto do_true;
      sn_add_one (&imm_expr);
      /* FALLTHROUGH */
    case M_BLTU_I:
    case M_BLTUL_I:
      if (mask == M_BLTUL_I)
	likely = 1;
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 0))
	goto do_false;
      if (SN_BRANCH_SHORTCUT (imm_expr.X_op == O_constant
			      && imm_expr.X_add_number == 1))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "beql" : "beq",
		       "s,t,p", sreg, 0);
	  return;
	}
      set_at (&icnt, sreg, 1);
      /* ps2eeas: beql for bltul.  */
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   (! likely ? "bne" : mask == M_BLTUL_I ? "beql" : "bnel"),
		   "s,t,p", AT, 0);
      break;

    case M_BLTL:
      likely = 1;
    case M_BLT:
      if (SN_BRANCH_SHORTCUT (treg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bltzl" : "bltz",
		       "s,p", sreg);
	  return;
	}
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bgtzl" : "bgtz",
		       "s,p", treg);
	  return;
	}
      macro_build ((char *) NULL, &icnt, NULL, "slt", "d,v,t", AT, sreg, treg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "bnel" : "bne",
		   "s,t,p", AT, 0);
      break;

    case M_BLTUL:
      likely = 1;
    case M_BLTU:
      if (SN_BRANCH_SHORTCUT (treg == 0))
	goto do_false;
      if (SN_BRANCH_SHORTCUT (sreg == 0))
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       likely ? "bnel" : "bne",
		       "s,t,p", 0, treg);
	  return;
	}
      macro_build ((char *) NULL, &icnt, NULL, "sltu", "d,v,t", AT, sreg,
		   treg);
      macro_build ((char *) NULL, &icnt, &offset_expr,
		   likely ? "bnel" : "bne",
		   "s,t,p", AT, 0);
      break;

    case M_DDIV_3:
      dbl = 1;
    case M_DIV_3:
      s = "mflo";
      goto do_div3;
    case M_DREM_3:
      dbl = 1;
    case M_REM_3:
      s = "mfhi";
    do_div3:
      /* ps2eeas has no special case for a divisor of $0.  */
      mips_emit_delays (true);
      ++mips_opts.noreorder;
      mips_any_noreorder = 1;
      if (mips_trap)
	{
	  macro_build ((char *) NULL, &icnt, NULL, "teq", "s,t", treg, 0);
	  macro_build ((char *) NULL, &icnt, NULL,
		       dbl ? "ddiv" : "div",
		       "z,s,t", sreg, treg);
	}
      else
	{
	  expr1.X_add_number = 8;
	  macro_build ((char *) NULL, &icnt, &expr1, "bne", "s,t,p", treg, 0);
	  macro_build ((char *) NULL, &icnt, NULL,
		       dbl ? "ddiv" : "div",
		       "z,s,t", sreg, treg);
	    macro_build ((char *) NULL, &icnt, NULL, "break", BREAK_FMT, 7);
	}
      expr1.X_add_number = -1;
      macro_build ((char *) NULL, &icnt, &expr1,
		   dbl ? "daddiu" : "addiu",
		   "t,r,j", AT, 0, (int) BFD_RELOC_LO16);
      expr1.X_add_number = mips_trap ? (dbl ? 12 : 8) : (dbl ? 20 : 16);
      /* With two operands ("div $2,$3"), ps2eeas compares another
	 register (sn_third_reg) and the divisor, not the divisor and the
	 dividend, with -1 and 0x80000000, and leaves the result in lo or
	 hi.  */
      macro_build ((char *) NULL, &icnt, &expr1, "bne", "s,t,p",
		   sn_two_operands ? sn_third_reg : treg, AT);
      if (dbl)
	{
	  expr1.X_add_number = 1;
	  macro_build ((char *) NULL, &icnt, &expr1, "daddiu", "t,r,j", AT, 0,
		       (int) BFD_RELOC_LO16);
	  macro_build ((char *) NULL, &icnt, NULL, "dsll32", "d,w,<", AT, AT,
		       31);
	}
      else
	{
	  expr1.X_add_number = 0x80000000;
	  macro_build ((char *) NULL, &icnt, &expr1, "lui", "t,u", AT,
		       (int) BFD_RELOC_HI16);
	}
      if (mips_trap)
	{
	  macro_build ((char *) NULL, &icnt, NULL, "teq", "s,t", sreg, AT);
	  /* We want to close the noreorder block as soon as possible, so
	     that later insns are available for delay slot filling.  */
	  --mips_opts.noreorder;
	}
      else
	{
	  expr1.X_add_number = 8;
	  macro_build ((char *) NULL, &icnt, &expr1, "bne", "s,t,p",
		       sn_two_operands ? treg : sreg, AT);
	  macro_build ((char *) NULL, &icnt, NULL, "nop", "", 0);

	  /* We want to close the noreorder block as soon as possible, so
	     that later insns are available for delay slot filling.  */
	  --mips_opts.noreorder;

	    macro_build ((char *) NULL, &icnt, NULL, "break", BREAK_FMT, 6);
	}
      if (! sn_two_operands)
	macro_build ((char *) NULL, &icnt, NULL, s, "d", dreg);
      break;

    case M_DIV_3I:
      s = "div";
      s2 = "mflo";
      goto do_divi;
    case M_DIVU_3I:
      s = "divu";
      s2 = "mflo";
      goto do_divi;
    case M_REM_3I:
      s = "div";
      s2 = "mfhi";
      goto do_divi;
    case M_REMU_3I:
      s = "divu";
      s2 = "mfhi";
      goto do_divi;
    case M_DDIV_3I:
      dbl = 1;
      s = "ddiv";
      s2 = "mflo";
      goto do_divi;
    case M_DDIVU_3I:
      dbl = 1;
      s = "ddivu";
      s2 = "mflo";
      goto do_divi;
    case M_DREM_3I:
      dbl = 1;
      s = "ddiv";
      s2 = "mfhi";
      goto do_divi;
    case M_DREMU_3I:
      dbl = 1;
      s = "ddivu";
      s2 = "mfhi";
    do_divi:
      /* ps2eeas has no special case for a divisor of 0 or 1, and a
	 remainder by -1 is "addu d,$0,$0".  */
      if (imm_expr.X_op == O_constant
	  && imm_expr.X_add_number == -1
	  && s[strlen (s) - 1] != 'u')
	{
	  if (strcmp (s2, "mflo") == 0)
	    {
	      if (dbl)
		macro_build ((char *) NULL, &icnt, NULL, "dneg", "d,w", dreg,
			     sreg);
	      else
		macro_build ((char *) NULL, &icnt, NULL, "neg", "d,w", dreg,
			     sreg);
	    }
	  else
	    macro_build ((char *) NULL, &icnt, NULL, "addu", "d,v,t", dreg, 0,
			 0);
	  return;
	}

      load_register (&icnt, AT, &imm_expr, dbl);
      macro_build ((char *) NULL, &icnt, NULL, s, "z,s,t", sreg, AT);
      macro_build ((char *) NULL, &icnt, NULL, s2, "d", dreg);
      break;

    case M_DIVU_3:
      s = "divu";
      s2 = "mflo";
      goto do_divu3;
    case M_REMU_3:
      s = "divu";
      s2 = "mfhi";
      goto do_divu3;
    case M_DDIVU_3:
      s = "ddivu";
      s2 = "mflo";
      goto do_divu3;
    case M_DREMU_3:
      s = "ddivu";
      s2 = "mfhi";
    do_divu3:
      mips_emit_delays (true);
      ++mips_opts.noreorder;
      mips_any_noreorder = 1;
      if (mips_trap)
	{
	  macro_build ((char *) NULL, &icnt, NULL, "teq", "s,t", treg, 0);
	  macro_build ((char *) NULL, &icnt, NULL, s, "z,s,t", sreg, treg);
	  /* We want to close the noreorder block as soon as possible, so
	     that later insns are available for delay slot filling.  */
	  --mips_opts.noreorder;
	}
      else
	{
	  expr1.X_add_number = 8;
	  macro_build ((char *) NULL, &icnt, &expr1, "bne", "s,t,p", treg, 0);
	  macro_build ((char *) NULL, &icnt, NULL, s, "z,s,t", sreg, treg);

	  /* We want to close the noreorder block as soon as possible, so
	     that later insns are available for delay slot filling.  */
	  --mips_opts.noreorder;
	    macro_build ((char *) NULL, &icnt, NULL, "break", BREAK_FMT, 7);
	}
      if (! sn_two_operands)
	macro_build ((char *) NULL, &icnt, NULL, s2, "d", dreg);
      return;

    case M_DLA_AB:
      dbl = 1;
    case M_LA_AB:
      /* Load the address of a symbol into a register.  If breg is not
	 zero, we then add a base register to it.  */

      /* ps2eeas takes la and dla for macros whatever the address
	 ("la $2,4" too).  */
      if (mips_opts.warn_about_macros)
	{
	  SN_NOMACRO_ERROR ();
	  return;
	}

      /* dla of an address with no base register loads it from .lit8,
	 like dli.  */
      if (dbl && breg == 0 && offset_expr.X_op != O_constant)
	{
	  sn_lit8_address (&icnt, treg, &offset_expr);
	  return;
	}

      /* "la $2,%lo(r)($3)" is an addiu ("%hi(r)" one no %lo pairs).  */
      if (sn_reloc_operator != 0 && breg != 0)
	{
	  sn_bad_reloc = sn_reloc_operand_bad (&offset_expr);
	  macro_build ((char *) NULL, &icnt, &offset_expr, "addiu", "t,r,j",
		       treg, breg,
		       (int) (sn_reloc_operator == 'h' ? BFD_RELOC_HI16_S
			      : BFD_RELOC_LO16));
	  return;
	}

      /* ps2eeas: "la $2,($3)" is "la $2,0($3)", and a 16-bit constant
	 with a base register is one addiu (daddiu for dla).  */
      if (offset_expr.X_op == O_absent && breg != 0)
	{
	  offset_expr.X_op = O_constant;
	  offset_expr.X_add_number = 0;
	}
      if (offset_expr.X_op == O_constant && breg != 0
	  && offset_expr.X_add_number >= -0x8000
	  && offset_expr.X_add_number < 0x8000)
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr,
		       dbl ? "daddiu" : "addiu", "t,r,j",
		       treg, breg, (int) BFD_RELOC_LO16);
	  return;
	}
      /* ps2eeas: relocations it cannot represent.  */
      if (sn_value_operand (&offset_expr))
        sn_bad_expr (&offset_expr);
      if (treg == breg)
	{
	  tempreg = AT;
	  used_at = 1;
	}
      else
	{
	  tempreg = treg;
	  used_at = 0;
	}

      if (offset_expr.X_op == O_constant)
	load_register (&icnt, tempreg, &offset_expr, dbl);
      else
	{
	  /* If this is a reference to an GP relative symbol, we want
	       addiu	$tempreg,$gp,<sym>	(BFD_RELOC_MIPS_GPREL)
	     Otherwise we want
	       lui	$tempreg,<sym>		(BFD_RELOC_HI16_S)
	       addiu	$tempreg,$tempreg,<sym>	(BFD_RELOC_LO16)
	     If we have a constant, we need two instructions anyhow,
	     so we may as well always use the latter form.  */
	  if ((valueT) offset_expr.X_add_number >= MAX_GPREL_OFFSET
	      || nopic_need_relax (offset_expr.X_add_symbol, 1))
	    p = NULL;
	  else
	    {
	      frag_grow (20);
	      macro_build ((char *) NULL, &icnt, &offset_expr,
			   ((bfd_arch_bits_per_address (stdoutput) == 32
		     	     || mips_opts.isa  < 3)
			    ? "addiu" : "daddiu"),
			   "t,r,j", tempreg, GP, (int) BFD_RELOC_MIPS_GPREL);
	      p = frag_var (rs_machine_dependent, 8, 0,
			    RELAX_ENCODE (4, 8, 0, 4, 0,
					  mips_opts.warn_about_macros),
			    offset_expr.X_add_symbol, (offsetT) 0,
			    (char *) NULL);
	    }
	  macro_build_lui (p, &icnt, &offset_expr, tempreg);
	  if (p != NULL)
	    p += 4;
	  macro_build (p, &icnt, &offset_expr,
		       ((bfd_arch_bits_per_address (stdoutput) == 32
			 || mips_opts.isa  < 3)
			? "addiu" : "daddiu"),
		       "t,r,j", tempreg, tempreg, (int) BFD_RELOC_LO16);
	}

      /* ps2eeas adds the base register first (daddu for dla).  */
      if (breg != 0)
	macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
		     dbl ? "daddu" : "addu", "d,v,t", treg, breg, tempreg);

      if (! used_at)
	return;

      break;

    case M_J_A:
      /* The j instruction may not be used in PIC code, since it
	 requires an absolute address.  We convert it to a b
	 instruction.  */
      macro_build ((char *) NULL, &icnt, &offset_expr, "j", "a");
      return;

      /* The jal instructions must be handled as macros because when
	 generating PIC code they expand to multi-instruction
	 sequences.  Normally they are simple instructions.  */
    case M_JAL_1:
      dreg = RA;
      /* Fall through.  */
    case M_JAL_2:
      macro_build ((char *) NULL, &icnt, (expressionS *) NULL, "jalr",
		   "d,s", dreg, sreg);

      return;

    case M_JAL_A:
      macro_build ((char *) NULL, &icnt, &offset_expr, "jal", "a");

      return;

    case M_LB_AB:
      s = "lb";
      goto ld;
    case M_LBU_AB:
      s = "lbu";
      goto ld;
    case M_LH_AB:
      s = "lh";
      goto ld;
    case M_LHU_AB:
      s = "lhu";
      goto ld;
    case M_LW_AB:
      s = "lw";
      goto ld;
    case M_LWC0_AB:
      s = "lwc0";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ld;
    case M_LWC1_AB:
      s = "lwc1";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ld;
    case M_LWC2_AB:
      s = "lwc2";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ld;
    case M_LWC3_AB:
      s = "lwc3";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ld;
    case M_LWL_AB:
      s = "lwl";
      lr = 1;
      goto ld;
    case M_LWR_AB:
      s = "lwr";
      lr = 1;
      goto ld;
    case M_LDC1_AB:
      if (mips_cpu == 4650)
	{
	  as_bad (_("opcode not supported on this processor"));
	  return;
	}
      s = "ldc1";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ld;
    case M_LDC2_AB:
      s = "ldc2";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ld;
    case M_LDC3_AB:
      s = "ldc3";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ld;
    case M_LDL_AB:
      s = "ldl";
      lr = 1;
      goto ld;
    case M_LDR_AB:
      s = "ldr";
      lr = 1;
      goto ld;
    case M_LL_AB:
      s = "ll";
      goto ld;
    case M_LLD_AB:
      s = "lld";
      goto ld;
    case M_LWU_AB:
      s = "lwu";
    ld:
      if (breg == treg || coproc || lr)
	{
	  tempreg = AT;
	  used_at = 1;
	}
      else
	{
	  tempreg = treg;
	  used_at = 0;
	}
      goto ld_st;
    case M_SB_AB:
      s = "sb";
      goto st;
    case M_SH_AB:
      s = "sh";
      goto st;
    case M_SW_AB:
      s = "sw";
      goto st;
    case M_SWC0_AB:
      s = "swc0";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto st;
    case M_SWC1_AB:
      s = "swc1";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto st;
    case M_SWC2_AB:
      s = "swc2";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto st;
    case M_SWC3_AB:
      s = "swc3";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto st;
    case M_SWL_AB:
      s = "swl";
      goto st;
    case M_SWR_AB:
      s = "swr";
      goto st;
    case M_SC_AB:
      s = "sc";
      goto st;
    case M_SCD_AB:
      s = "scd";
      goto st;
    case M_SDC1_AB:
      if (mips_cpu == 4650)
	{
	  as_bad (_("opcode not supported on this processor"));
	  return;
	}
      s = "sdc1";
      coproc = 1;
      /* Itbl support may require additional care here. */
      goto st;
    case M_SDC2_AB:
      s = "sdc2";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto st;
    case M_SDC3_AB:
      s = "sdc3";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto st;
    case M_SDL_AB:
      s = "sdl";
      goto st;
    case M_SDR_AB:
      s = "sdr";
      goto st;
    case M_LQ_AB:
      s = "lq";
      goto ld;
    case M_LQC2_AB:
      /* ps2eeas addresses the quadword with $at, as for a store.  */
      s = "lqc2";
      goto st;
    case M_SQC2_AB:
      s = "sqc2";
      goto st;
    case M_SQ_AB:
      s = "sq";
    st:
      tempreg = AT;
      used_at = 1;
    ld_st:
      /* Itbl support may require additional care here. */
      if (mask == M_LWC1_AB
	  || mask == M_SWC1_AB
	  || mask == M_LDC1_AB
	  || mask == M_SDC1_AB
	  || mask == M_L_DAB
	  || mask == M_S_DAB)
	fmt = "T,o(b)";
      else if (coproc)
	fmt = "E,o(b)";
      else
	fmt = "t,o(b)";

      /* ps2eeas: relocations it cannot represent.  */
      if (sn_value_operand (&offset_expr))
        sn_bad_expr (&offset_expr);

      /* ps2eeas takes a big constant address (see sn_big_operand) with
	 no base register for its low 32 bits rounded to their high half;
	 with one it must be in -2**31 .. 2**32-1, as must any other
	 constant.  Without one, a long long whose low half would need
	 its high half adjusted is out of range.  */
      if (offset_expr.X_op == O_constant && ! mips_opts.warn_about_macros)
	{
	  offsetT v = offset_expr.X_add_number;

	  if (offset_expr.X_sn_type == SN_BIG)
	    {
	      if (sn_base_given
		  && ! sn_big_in (&offset_expr, -(offsetT) 0x80000000,
				  (offsetT) 0xffffffff))
		as_bad (_("Value out of range"));
	      else if (! sn_base_given)
		offset_expr.X_add_number
		  = (offsetT) (int) (((unsigned int) v + 0x8000)
				     & 0xffff0000);
	    }
	  else if (sn_base_given
		   ? v < -(offsetT) 0x80000000 || v > (offsetT) 0xffffffff
		   : (v & 0x8000) != 0 && sn_type (&offset_expr) == SN_LONG)
	    as_bad (_("Value out of range"));
	}

      /* With .set nomacro ps2eeas makes any load or store one
	 instruction: a constant offset must fit in 16 bits, a symbol
	 with a base register (even "($0)") gets an R_MIPS_16 relocation
	 and one without is addressed off $gp.  */
      if (mips_opts.warn_about_macros)
	{
	  if (offset_expr.X_op == O_constant)
	    {
	      if (offset_expr.X_add_number < -0x8000
		  || offset_expr.X_add_number >= 0x8000)
		as_bad (_("Value out of range"));
	      macro_build ((char *) NULL, &icnt, &offset_expr, s, fmt, treg,
			   (int) BFD_RELOC_LO16, breg);
	    }
	  else
	    {
	      sn_nomacro_gprel = sn_bare_symbol ? 2 : 1;
	      macro_build ((char *) NULL, &icnt, &offset_expr, s, fmt, treg,
			   (int) (sn_base_given ? BFD_RELOC_16
				  : BFD_RELOC_MIPS_GPREL),
			   sn_base_given ? breg : GP);
	      sn_nomacro_gprel = 0;
	    }
	  return;
	}

      /* A constant expression in PIC code can be handled just as it
	 is in non PIC code.  */
      /* If this is a reference to a GP relative symbol, and there
	 is no base register, we want
	   <op>	$treg,<sym>($gp)	(BFD_RELOC_MIPS_GPREL)
	 Otherwise, if there is no base register, we want
	   lui	$tempreg,<sym>		(BFD_RELOC_HI16_S)
	   <op>	$treg,<sym>($tempreg)	(BFD_RELOC_LO16)
	 If we have a constant, we need two instructions anyhow,
	 so we always use the latter form.

	 If we have a base register, and this is a reference to a
	 GP relative symbol, we want
	   addu	$tempreg,$breg,$gp
	   <op>	$treg,<sym>($tempreg)	(BFD_RELOC_MIPS_GPREL)
	 Otherwise we want
	   lui	$tempreg,<sym>		(BFD_RELOC_HI16_S)
	   addu	$tempreg,$tempreg,$breg
	   <op>	$treg,<sym>($tempreg)	(BFD_RELOC_LO16)
	 With a constant we always use the latter case.  (ps2eeas: a
	 base register written, even $0, is added.)  */
      if (breg == 0 && ! sn_base_given)
	{
	  /* A big constant address may be rounded to 0 (see
	     above).  */
	  if (offset_expr.X_op == O_constant
	      || (valueT) offset_expr.X_add_number >= MAX_GPREL_OFFSET
	      || nopic_need_relax (offset_expr.X_add_symbol, 1))
	    p = NULL;
	  else
	    {
	      frag_grow (20);
	      macro_build ((char *) NULL, &icnt, &offset_expr, s, fmt,
			   treg, (int) BFD_RELOC_MIPS_GPREL, GP);
	      p = frag_var (rs_machine_dependent, 8, 0,
			    RELAX_ENCODE (4, 8, 0, 4, 0,
					  (mips_opts.warn_about_macros
					   || (used_at
					       && mips_opts.noat))),
			    offset_expr.X_add_symbol, (offsetT) 0,
			    (char *) NULL);
	      used_at = 0;
	    }
	  macro_build_lui (p, &icnt, &offset_expr, tempreg);
	  if (p != NULL)
	    p += 4;
	  macro_build (p, &icnt, &offset_expr, s, fmt, treg,
		       (int) BFD_RELOC_LO16, tempreg);
	}
      else
	{
	  /* ps2eeas loads and stores with a base register never use
	     $gp.  */
	  p = NULL;
	  macro_build_lui (p, &icnt, &offset_expr, tempreg);
	  if (p != NULL)
	    p += 4;
	  macro_build (p, &icnt, (expressionS *) NULL,
		       ((bfd_arch_bits_per_address (stdoutput) == 32
			 || mips_opts.isa < 3)
			? "addu" : "daddu"),
		       "d,v,t", tempreg, tempreg, breg);
	  if (p != NULL)
	    p += 4;
	  macro_build (p, &icnt, &offset_expr, s, fmt, treg,
		       (int) BFD_RELOC_LO16, tempreg);
	}


      if (! used_at)
	return;

      break;

    case M_LI:
    case M_LI_S:
      /* "li $2,%hi(r)" is a macro for ps2eeas, one with relocations it
	 cannot represent.  */
      if (mips_opts.warn_about_macros && imm_expr.X_op != O_constant)
	{
	  SN_NOMACRO_ERROR ();
	  return;
	}
      if (imm_expr.X_op != O_constant && imm_expr.X_op != O_big)
	sn_bad_pair (&icnt, treg);
      else
	sn_li_register (&icnt, treg, &imm_expr, 0);
      return;

    case M_DLI:
      /* ps2eeas loads an address from .lit8 (one instruction, also
	 under .set nomacro).  */
      if (imm_expr.X_op != O_constant && imm_expr.X_op != O_big)
	{
	  sn_lit8_address (&icnt, treg, &imm_expr);
	  return;
	}
      sn_li_register (&icnt, treg, &imm_expr, 1);
      return;

    case M_LI_SS:
      /* ps2eeas loads 0.0 from $0.  */
      if (imm_expr.X_op == O_constant && imm_expr.X_add_number == 0)
	{
	  macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
		       "mtc1", "t,G", 0, treg);
	  return;
	}
      if (imm_expr.X_op == O_constant)
	{
	  load_register (&icnt, AT, &imm_expr, 0);
	  macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
		       "mtc1", "t,G", AT, treg);
	  break;
	}
      else
	{
	  assert (offset_expr.X_op == O_symbol
		  && strcmp (segment_name (S_GET_SEGMENT
					   (offset_expr.X_add_symbol)),
			     ".lit4") == 0
		  && offset_expr.X_add_number == 0);
	  macro_build ((char *) NULL, &icnt, &offset_expr, "lwc1", "T,o(b)",
		       treg, (int) BFD_RELOC_MIPS_GPREL, GP);
	  return;
	}

    case M_LI_D:
      /* If we have a constant in IMM_EXPR, then in mips3 mode it is
         the entire value, and in mips1 mode it is the high order 32
         bits of the value and the low order 32 bits are either zero
         or in offset_expr.  */
      if (imm_expr.X_op == O_constant || imm_expr.X_op == O_big)
	{
	  if (mips_opts.isa >= 3)
	    sn_li_register (&icnt, treg, &imm_expr, 1);
	  else
	    {
	      int hreg, lreg;

	      if (target_big_endian)
		{
		  hreg = treg;
		  lreg = treg + 1;
		}
	      else
		{
		  hreg = treg + 1;
		  lreg = treg;
		}

	      if (hreg <= 31)
		load_register (&icnt, hreg, &imm_expr, 0);
	      if (lreg <= 31)
		{
		  if (offset_expr.X_op == O_absent)
		    macro_build ((char *) NULL, &icnt, NULL, "move", "d,s",
				 lreg, 0);
		  else
		    {
		      assert (offset_expr.X_op == O_constant);
		      load_register (&icnt, lreg, &offset_expr, 0);
		    }
		}
	    }
	  return;
	}

      /* We know that sym is in the .rdata section.  First we get the
	 upper 16 bits of the address.  */
      /* FIXME: This won't work for a 64 bit address.  */
      macro_build_lui ((char *) NULL, &icnt, &offset_expr, AT);

	
      /* Now we load the register(s).  */
      if (mips_opts.isa >= 3)
	macro_build ((char *) NULL, &icnt, &offset_expr, "ld", "t,o(b)",
		     treg, (int) BFD_RELOC_LO16, AT);
      else
	{
	  macro_build ((char *) NULL, &icnt, &offset_expr, "lw", "t,o(b)",
		       treg, (int) BFD_RELOC_LO16, AT);
	  if (treg != 31)
	    {
	      /* FIXME: How in the world do we deal with the possible
		 overflow here?  */
	      offset_expr.X_add_number += 4;
	      macro_build ((char *) NULL, &icnt, &offset_expr, "lw", "t,o(b)",
			   treg + 1, (int) BFD_RELOC_LO16, AT);
	    }
	}

      /* To avoid confusion in tc_gen_reloc, we must ensure that this
	 does not become a variant frag.  */
      frag_wane (frag_now);
      frag_new (0);

      break;

    case M_LI_DD:
      /* ps2eeas loads 0.0 from $0.  */
      if (imm_expr.X_op == O_constant && imm_expr.X_add_number == 0)
	{
	  macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
		       "mtc1", "t,G", 0, treg);
	  return;
	}
      /* With $at, a value with only the upper 16 bits set is built
	 in the general register of the same number; ps2eeas moves
	 nothing into the floating point register.  */
      if (! mips_opts.noat && imm_expr.X_op == O_constant)
	{
	  expr1.X_add_number = (imm_expr.X_add_number >> 48) & 0xffff;
	  macro_build ((char *) NULL, &icnt, &expr1, "ori", "t,r,i",
		       treg, 0, (int) BFD_RELOC_LO16);
	  macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
		       "dsll32", "d,w,<", treg, treg, 16);
	  return;
	}
      /* If we have a constant in IMM_EXPR, then in mips3 mode it is
         the entire value, and in mips1 mode it is the high order 32
         bits of the value and the low order 32 bits are either zero
         or in offset_expr.  */
      if (imm_expr.X_op == O_constant || imm_expr.X_op == O_big)
	{
	  load_register (&icnt, AT, &imm_expr, mips_opts.isa >= 3);
	  if (mips_opts.isa >= 3)
	    macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
			 "dmtc1", "t,S", AT, treg);
	  else
	    {
	      macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
			   "mtc1", "t,G", AT, treg + 1);
	      if (offset_expr.X_op == O_absent)
		macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
			     "mtc1", "t,G", 0, treg);
	      else
		{
		  assert (offset_expr.X_op == O_constant);
		  load_register (&icnt, AT, &offset_expr, 0);
		  macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
			       "mtc1", "t,G", AT, treg);
		}
	    }
	  break;
	}

      assert (offset_expr.X_op == O_symbol
	      && offset_expr.X_add_number == 0);
      s = segment_name (S_GET_SEGMENT (offset_expr.X_add_symbol));
      if (strcmp (s, ".lit8") == 0 && g_switch_value < 8)
	{
	  /* Only with $at: lui $at,%hi(L); ldc1 $fN,%lo(L)($at).  */
	  macro_build_lui ((char *) NULL, &icnt, &offset_expr, AT);
	  macro_build ((char *) NULL, &icnt, &offset_expr, "ldc1",
		       "T,o(b)", treg, (int) BFD_RELOC_LO16, AT);
	  frag_wane (frag_now);
	  frag_new (0);
	  break;
	}
      if (strcmp (s, ".lit8") == 0)
	{
	  if (mips_opts.isa >= 2)
	    {
	      macro_build ((char *) NULL, &icnt, &offset_expr, "ldc1",
			   "T,o(b)", treg, (int) BFD_RELOC_MIPS_GPREL, GP);
	      return;
	    }
	  breg = GP;
	  r = BFD_RELOC_MIPS_LITERAL;
	  goto dob;
	}
      else
	{
	  assert (strcmp (s, RDATA_SECTION_NAME) == 0);
	  /* FIXME: This won't work for a 64 bit address.  */
	  macro_build_lui ((char *) NULL, &icnt, &offset_expr, AT);

	      
	  if (mips_opts.isa >= 2)
	    {
	      macro_build ((char *) NULL, &icnt, &offset_expr, "ldc1",
			   "T,o(b)", treg, (int) BFD_RELOC_LO16, AT);

	      /* To avoid confusion in tc_gen_reloc, we must ensure
		 that this does not become a variant frag.  */
	      frag_wane (frag_now);
	      frag_new (0);

	      break;
	    }
	  breg = AT;
	  r = BFD_RELOC_LO16;
	  goto dob;
	}

    case M_L_DOB:
      if (mips_cpu == 4650)
	{
	  as_bad (_("opcode not supported on this processor"));
	  return;
	}
      /* Even on a big endian machine $fn comes before $fn+1.  We have
	 to adjust when loading from memory.  */
      r = BFD_RELOC_LO16;
      /* For ps2eeas "l.d $f2,4($3)" is "ldc1 $f2,4($3)".  */
      macro_build ((char *) NULL, &icnt, &offset_expr, "ldc1", "T,o(b)",
		   treg, (int) r, breg);
      return;
    dob:
      assert (mips_opts.isa < 2);
      macro_build ((char *) NULL, &icnt, &offset_expr, "lwc1", "T,o(b)",
		   target_big_endian ? treg + 1 : treg,
		   (int) r, breg);
      /* FIXME: A possible overflow which I don't know how to deal
	 with.  */
      offset_expr.X_add_number += 4;
      macro_build ((char *) NULL, &icnt, &offset_expr, "lwc1", "T,o(b)",
		   target_big_endian ? treg : treg + 1,
		   (int) r, breg);

      /* To avoid confusion in tc_gen_reloc, we must ensure that this
	 does not become a variant frag.  */
      frag_wane (frag_now);
      frag_new (0);

      if (breg != AT)
	return;
      break;

    case M_L_DAB:
      /*
       * The MIPS assembler seems to check for X_add_number not
       * being double aligned and generating:
       *	lui	at,%hi(foo+1)
       *	addu	at,at,v1
       *	addiu	at,at,%lo(foo+1)
       *	lwc1	f2,0(at)
       *	lwc1	f3,4(at)
       * But, the resulting address is the same after relocation so why
       * generate the extra instruction?
       */
      if (mips_cpu == 4650)
	{
	  as_bad (_("opcode not supported on this processor"));
	  return;
	}
      /* Itbl support may require additional care here. */
      coproc = 1;
      if (mips_opts.isa >= 2)
	{
	  s = "ldc1";
	  goto ld;
	}

      s = "lwc1";
      fmt = "T,o(b)";
      goto ldd_std;

    case M_S_DAB:
      if (mips_cpu == 4650)
	{
	  as_bad (_("opcode not supported on this processor"));
	  return;
	}

      if (mips_opts.isa >= 2)
	{
	  s = "sdc1";
	  goto st;
	}

      s = "swc1";
      fmt = "T,o(b)";
      /* Itbl support may require additional care here. */
      coproc = 1;
      goto ldd_std;

    case M_LD_AB:
      if (mips_opts.isa >= 3)
	{
	  s = "ld";
	  goto ld;
	}

      s = "lw";
      fmt = "t,o(b)";
      goto ldd_std;

    case M_SD_AB:
      if (mips_opts.isa >= 3)
	{
	  s = "sd";
	  goto st;
	}

      s = "sw";
      fmt = "t,o(b)";

    ldd_std:
      /* ps2eeas: relocations it cannot represent.  */
      if (sn_value_operand (&offset_expr))
        sn_bad_expr (&offset_expr);

      /* Even on a big endian machine $fn comes before $fn+1.  We have
	 to adjust when loading from memory.  We set coproc if we must
	 load $fn+1 first.  */
      /* Itbl support may require additional care here. */
      if (! target_big_endian)
	coproc = 0;

      /* If this is a reference to a GP relative symbol, we want
	   <op>	$treg,<sym>($gp)	(BFD_RELOC_MIPS_GPREL)
	   <op>	$treg+1,<sym>+4($gp)	(BFD_RELOC_MIPS_GPREL)
	 If we have a base register, we use this
	   addu	$at,$breg,$gp
	   <op>	$treg,<sym>($at)	(BFD_RELOC_MIPS_GPREL)
	   <op>	$treg+1,<sym>+4($at)	(BFD_RELOC_MIPS_GPREL)
	 If this is not a GP relative symbol, we want
	   lui	$at,<sym>		(BFD_RELOC_HI16_S)
	   <op>	$treg,<sym>($at)	(BFD_RELOC_LO16)
	   <op>	$treg+1,<sym>+4($at)	(BFD_RELOC_LO16)
	 If there is a base register, we add it to $at after the
	 lui instruction.  If there is a constant, we always use
	 the last case.  */
      if ((valueT) offset_expr.X_add_number >= MAX_GPREL_OFFSET
	  || nopic_need_relax (offset_expr.X_add_symbol, 1))
	{
	  p = NULL;
	  used_at = 1;
	}
      else
	{
	  int off;

	  if (breg == 0)
	    {
	      frag_grow (28);
	      tempreg = GP;
	      off = 0;
	      used_at = 0;
	    }
	  else
	    {
	      frag_grow (36);
	      macro_build ((char *) NULL, &icnt, (expressionS *) NULL,
			   ((bfd_arch_bits_per_address (stdoutput) == 32
			     || mips_opts.isa < 3)
			    ? "addu" : "daddu"),
			   "d,v,t", AT, breg, GP);
	      tempreg = AT;
	      off = 4;
	      used_at = 1;
	    }

	  /* Itbl support may require additional care here. */
	  macro_build ((char *) NULL, &icnt, &offset_expr, s, fmt,
		       coproc ? treg + 1 : treg,
		       (int) BFD_RELOC_MIPS_GPREL, tempreg);
	  offset_expr.X_add_number += 4;

	  /* Set mips_optimize to 2 to avoid inserting an
	     undesired nop.  */
	  hold_mips_optimize = mips_optimize;
	  mips_optimize = 2;
	  /* Itbl support may require additional care here. */
	  macro_build ((char *) NULL, &icnt, &offset_expr, s, fmt,
		       coproc ? treg : treg + 1,
		       (int) BFD_RELOC_MIPS_GPREL, tempreg);
	  mips_optimize = hold_mips_optimize;

	  p = frag_var (rs_machine_dependent, 12 + off, 0,
			RELAX_ENCODE (8 + off, 12 + off, 0, 4 + off, 1,
				      used_at && mips_opts.noat),
			offset_expr.X_add_symbol, (offsetT) 0,
			(char *) NULL);

	  /* We just generated two relocs.  When tc_gen_reloc
	     handles this case, it will skip the first reloc and
	     handle the second.  The second reloc already has an
	     extra addend of 4, which we added above.  We must
	     subtract it out, and then subtract another 4 to make
	     the first reloc come out right.  The second reloc
	     will come out right because we are going to add 4 to
	     offset_expr when we build its instruction below.

	     If we have a symbol, then we don't want to include
	     the offset, because it will wind up being included
	     when we generate the reloc.  */

	  if (offset_expr.X_op == O_constant)
	    offset_expr.X_add_number -= 8;
	  else
	    {
	      offset_expr.X_add_number = -4;
	      offset_expr.X_op = O_constant;
	    }
	}
      macro_build_lui (p, &icnt, &offset_expr, AT);
      if (p != NULL)
	p += 4;
      if (breg != 0)
	{
	  macro_build (p, &icnt, (expressionS *) NULL,
		       ((bfd_arch_bits_per_address (stdoutput) == 32
			 || mips_opts.isa < 3)
			? "addu" : "daddu"),
		       "d,v,t", AT, breg, AT);
	  if (p != NULL)
	    p += 4;
	}
      /* Itbl support may require additional care here. */
      macro_build (p, &icnt, &offset_expr, s, fmt,
		   coproc ? treg + 1 : treg,
		   (int) BFD_RELOC_LO16, AT);
      if (p != NULL)
	p += 4;
      /* FIXME: How do we handle overflow here?  */
      offset_expr.X_add_number += 4;
      /* Itbl support may require additional care here. */
      macro_build (p, &icnt, &offset_expr, s, fmt,
		   coproc ? treg : treg + 1,
		   (int) BFD_RELOC_LO16, AT);


      if (! used_at)
	return;

      break;

    case M_LD_OB:
      s = "lw";
      goto sd_ob;
    case M_SD_OB:
      s = "sw";
    sd_ob:
      assert (bfd_arch_bits_per_address (stdoutput) == 32 || mips_opts.isa < 3);
      macro_build ((char *) NULL, &icnt, &offset_expr, s, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, breg);
      offset_expr.X_add_number += 4;
      macro_build ((char *) NULL, &icnt, &offset_expr, s, "t,o(b)", treg + 1,
		   (int) BFD_RELOC_LO16, breg);
      return;

   /* New code added to support COPZ instructions.
      This code builds table entries out of the macros in mip_opcodes.
      R4000 uses interlocks to handle coproc delays.
      Other chips (like the R3000) require nops to be inserted for delays.

      FIXME: Currently, we require that the user handle delays.
      In order to fill delay slots for non-interlocked chips,
      we must have a way to specify delays based on the coprocessor.
      Eg. 4 cycles if load coproc reg from memory, 1 if in cache, etc.
      What are the side-effects of the cop instruction?
      What cache support might we have and what are its effects?
      Both coprocessor & memory require delays. how long???
      What registers are read/set/modified? 

      If an itbl is provided to interpret cop instructions,
      this knowledge can be encoded in the itbl spec. */

    case M_COP0:
      s = "c0";
      goto copz;
    case M_COP1:
      s = "c1";
      goto copz;
    case M_COP2:
      s = "c2";
      goto copz;
    case M_COP3:
      s = "c3";
    copz:
      /* For now we just do C (same as Cz).  The parameter will be
         stored in insn_opcode by mips_ip.  */
      macro_build ((char *) NULL, &icnt, (expressionS *) NULL, s, "C",
		   ip->insn_opcode);
      return;

#ifdef LOSING_COMPILER
    default:
      /* Try and see if this is a new itbl instruction.
         This code builds table entries out of the macros in mip_opcodes.
         FIXME: For now we just assemble the expression and pass it's
         value along as a 32-bit immediate.
         We may want to have the assembler assemble this value, 
         so that we gain the assembler's knowledge of delay slots,
         symbols, etc.
         Would it be more efficient to use mask (id) here? */
      if (itbl_have_entries 
	  && (immed_expr = itbl_assemble (ip->insn_mo->name, "")))
        {
	  s = ip->insn_mo->name;
	  s2 = "cop3";
	  coproc = ITBL_DECODE_PNUM (immed_expr);;
	  macro_build ((char *) NULL, &icnt, &immed_expr, s, "C");
	  return;
        }
      macro2 (ip);
      return;
    }
  if (mips_opts.noat)
    SN_NOAT_MESSAGE ();
}
          
static void
macro2 (ip)
     struct mips_cl_insn *ip;
{
  register int treg, sreg, dreg, breg;
  int tempreg;
  int mask;
  int icnt = 0;
  int used_at;
  expressionS expr1;
  const char *s;
  const char *s2;
  const char *fmt;
  int likely = 0;
  int dbl = 0;
  int coproc = 0;
  int lr = 0;
  int imm = 0;
  int off;
  offsetT maxnum;
  bfd_reloc_code_real_type r;
  char *p;
          
  treg = (ip->insn_opcode >> 16) & 0x1f;
  dreg = (ip->insn_opcode >> 11) & 0x1f;
  sreg = breg = (ip->insn_opcode >> 21) & 0x1f;
  mask = ip->insn_mo->mask;
          
  expr1.X_op = O_constant;
  expr1.X_op_symbol = NULL;
  expr1.X_add_symbol = NULL;
  expr1.X_add_number = 1;
          
  switch (mask)
    {
#endif /* LOSING_COMPILER */

    case M_DMUL:
      dbl = 1;
    case M_MUL:
      macro_build ((char *) NULL, &icnt, NULL,
		   /* For ps2eeas "mul $2,$3,$4" is "mult $3,$4".  */
		   dbl ? "dmult" : "mult",
		   "s,t", sreg, treg);
      macro_build ((char *) NULL, &icnt, NULL, "mflo", "d", dreg);
      return;

    case M_DMUL_I:
      dbl = 1;
    case M_MUL_I:
      /* The MIPS assembler some times generates shifts and adds.  I'm
	 not trying to be that fancy. GCC should do this for us
	 anyway.  */
      load_register (&icnt, AT, &imm_expr, dbl);
      macro_build ((char *) NULL, &icnt, NULL,
		   dbl ? "dmult" : "mult",
		   "s,t", sreg, AT);
      macro_build ((char *) NULL, &icnt, NULL, "mflo", "d", dreg);
      break;

    case M_DMULO_I:
      dbl = 1;
    case M_MULO_I:
      imm = 1;
      goto do_mulo;

    case M_DMULO:
      dbl = 1;
    case M_MULO:
    do_mulo:
      mips_emit_delays (true);
      ++mips_opts.noreorder;
      mips_any_noreorder = 1;
      if (imm)
	load_register (&icnt, AT, &imm_expr, dbl);
      macro_build ((char *) NULL, &icnt, NULL,
		   dbl ? "dmult" : "mult",
		   "s,t", sreg, imm ? AT : treg);
      /* ps2eeas: mfhi before the shift.  */
      macro_build ((char *) NULL, &icnt, NULL, "mflo", "d", dreg);
      macro_build ((char *) NULL, &icnt, NULL, "mfhi", "d", AT);
      macro_build ((char *) NULL, &icnt, NULL,
		   dbl ? "dsra32" : "sra",
		   "d,w,<", dreg, dreg, 31);
      if (mips_trap)
	macro_build ((char *) NULL, &icnt, NULL, "tne", "s,t", dreg, AT);
      else
	{
	  expr1.X_add_number = 8;
	  macro_build ((char *) NULL, &icnt, &expr1, "beq", "s,t,p", dreg, AT);
	  macro_build ((char *) NULL, &icnt, NULL, "nop", "", 0);
	    macro_build ((char *) NULL, &icnt, NULL, "break", BREAK_FMT, 6);
	}
      --mips_opts.noreorder;
      macro_build ((char *) NULL, &icnt, NULL, "mflo", "d", dreg);
      break;

    case M_DMULOU_I:
      dbl = 1;
    case M_MULOU_I:
      imm = 1;
      goto do_mulou;

    case M_DMULOU:
      dbl = 1;
    case M_MULOU:
    do_mulou:
      mips_emit_delays (true);
      ++mips_opts.noreorder;
      mips_any_noreorder = 1;
      if (imm)
	load_register (&icnt, AT, &imm_expr, dbl);
      macro_build ((char *) NULL, &icnt, NULL,
		   dbl ? "dmultu" : "multu",
		   "s,t", sreg, imm ? AT : treg);
      /* ps2eeas: mflo first.  */
      macro_build ((char *) NULL, &icnt, NULL, "mflo", "d", dreg);
      macro_build ((char *) NULL, &icnt, NULL, "mfhi", "d", AT);
      if (mips_trap)
	macro_build ((char *) NULL, &icnt, NULL, "tne", "s,t", AT, 0);
      else
	{
	  expr1.X_add_number = 8;
	  macro_build ((char *) NULL, &icnt, &expr1, "beq", "s,t,p", AT, 0);
	  macro_build ((char *) NULL, &icnt, NULL, "nop", "", 0);
	    macro_build ((char *) NULL, &icnt, NULL, "break", BREAK_FMT, 6);
	}
      --mips_opts.noreorder;
      break;

    case M_ROL:
      macro_build ((char *) NULL, &icnt, NULL, "subu", "d,v,t", AT, 0, treg);
      macro_build ((char *) NULL, &icnt, NULL, "srlv", "d,t,s", AT, sreg, AT);
      macro_build ((char *) NULL, &icnt, NULL, "sllv", "d,t,s", dreg, sreg,
		   treg);
      macro_build ((char *) NULL, &icnt, NULL, "or", "d,v,t", dreg, dreg, AT);
      break;

    case M_ROL_I:
      if (imm_expr.X_op != O_constant)
	as_bad (_("rotate count too large"));
      /* ps2eeas shifts back by 32 less the count, by 32 for a count of
	 0, which in the shift amount's field sets the low bit of the
	 register's ("rol $2,$3,0" is "srl $3,$3,0").  */
      macro_build ((char *) NULL, &icnt, NULL, "sll", "d,w,<", AT, sreg,
		   (int) (imm_expr.X_add_number & 0x1f));
      macro_build ((char *) NULL, &icnt, NULL, "srl", "d,w,<",
		   dreg | ((imm_expr.X_add_number & 0x1f) == 0), sreg,
		   (int) ((0 - imm_expr.X_add_number) & 0x1f));
      macro_build ((char *) NULL, &icnt, NULL, "or", "d,v,t", dreg, dreg, AT);
      break;

    case M_ROR:
      macro_build ((char *) NULL, &icnt, NULL, "subu", "d,v,t", AT, 0, treg);
      macro_build ((char *) NULL, &icnt, NULL, "sllv", "d,t,s", AT, sreg, AT);
      macro_build ((char *) NULL, &icnt, NULL, "srlv", "d,t,s", dreg, sreg,
		   treg);
      macro_build ((char *) NULL, &icnt, NULL, "or", "d,v,t", dreg, dreg, AT);
      break;

    case M_ROR_I:
      if (imm_expr.X_op != O_constant)
	as_bad (_("rotate count too large"));
      /* (As for rol.)  */
      macro_build ((char *) NULL, &icnt, NULL, "srl", "d,w,<", AT, sreg,
		   (int) (imm_expr.X_add_number & 0x1f));
      macro_build ((char *) NULL, &icnt, NULL, "sll", "d,w,<",
		   dreg | ((imm_expr.X_add_number & 0x1f) == 0), sreg,
		   (int) ((0 - imm_expr.X_add_number) & 0x1f));
      macro_build ((char *) NULL, &icnt, NULL, "or", "d,v,t", dreg, dreg, AT);
      break;

    case M_S_DOB:
      if (mips_cpu == 4650)
	{
	  as_bad (_("opcode not supported on this processor"));
	  return;
	}
      macro_build ((char *) NULL, &icnt, &offset_expr, "sdc1", "T,o(b)",
		   treg, (int) BFD_RELOC_LO16, breg);
      return;
      assert (mips_opts.isa < 2);
      /* Even on a big endian machine $fn comes before $fn+1.  We have
	 to adjust when storing to memory.  */
      macro_build ((char *) NULL, &icnt, &offset_expr, "swc1", "T,o(b)",
		   target_big_endian ? treg + 1 : treg,
		   (int) BFD_RELOC_LO16, breg);
      offset_expr.X_add_number += 4;
      macro_build ((char *) NULL, &icnt, &offset_expr, "swc1", "T,o(b)",
		   target_big_endian ? treg : treg + 1,
		   (int) BFD_RELOC_LO16, breg);
      return;

    case M_SEQ:
      /* ps2eeas: xor and sltiu, even with $0 ("seq $2,$0,$3").  */
      macro_build ((char *) NULL, &icnt, NULL, "xor", "d,v,t", dreg,
		   sreg, treg);
      macro_build ((char *) NULL, &icnt, &expr1, "sltiu", "t,r,j", dreg,
		   dreg, (int) BFD_RELOC_LO16);
      return;

    case M_SEQ_I:
    case M_SNE_I:
      /* Two instructions or more, whatever the value ("seq
	 $2,$3,0x10000" is not out of range under .set nomacro).  */
      if (mips_opts.warn_about_macros)
	{
	  SN_NOMACRO_ERROR ();
	  return;
	}
      /* ps2eeas: xori for a constant of 0 to 0xffff; any other value,
	 address or %lo(r) as by sn_imm_macro.  */
      if (imm_expr.X_op == O_constant && sn_imm_fits (1))
	{
	  macro_build ((char *) NULL, &icnt, &imm_expr, "xori", "t,r,i", dreg,
		       sreg, (int) BFD_RELOC_LO16);
	  used_at = 0;
	}
      else
	used_at = ! sn_imm_macro (&icnt, "xor", "xori", "t,r,i", dreg, sreg,
				  0);
      if (mask == M_SEQ_I)
	macro_build ((char *) NULL, &icnt, &expr1, "sltiu", "t,r,j", dreg,
		     dreg, (int) BFD_RELOC_LO16);
      else
	macro_build ((char *) NULL, &icnt, NULL, "sltu", "d,v,t", dreg, 0,
		     dreg);
      if (used_at)
	break;
      return;

    case M_SGE:		/* sreg >= treg <==> not (sreg < treg) */
      s = "slt";
      goto sge;
    case M_SGEU:
      s = "sltu";
    sge:
      macro_build ((char *) NULL, &icnt, NULL, s, "d,v,t", dreg, sreg, treg);
      /* ps2eeas lets the xori of sge and sgeu be in a delay slot.  */
      sn_uncounted++;
      macro_build ((char *) NULL, &icnt, &expr1, "xori", "t,r,i", dreg, dreg,
		   (int) BFD_RELOC_LO16);
      sn_uncounted--;
      return;

    case M_SGE_I:		/* sreg >= I <==> not (sreg < I) */
    case M_SGEU_I:
    case M_SLE_I:		/* sreg <= I <==> sreg < I + 1 */
    case M_SLEU_I:
      /* ps2eeas: slti for a constant of 16 bits, sltiu for one of 0 to
	 0xffff; any other value, address or %lo(r) as by
	 sn_imm_macro.  */
      {
	int unsignedp = mask == M_SGEU_I || mask == M_SLEU_I;

	if (mask == M_SLE_I || mask == M_SLEU_I)
	  sn_add_one (&imm_expr);
	if (imm_expr.X_op == O_constant
	    && (unsignedp
		? (imm_expr.X_add_number >= 0
		   && imm_expr.X_add_number < 0x10000)
		: (imm_expr.X_add_number >= -0x8000
		   && imm_expr.X_add_number < 0x8000)))
	  {
	    imm_expr.X_add_number = (((imm_expr.X_add_number & 0xffff)
				      ^ 0x8000) - 0x8000);
	    macro_build ((char *) NULL, &icnt, &imm_expr,
			 unsignedp ? "sltiu" : "slti",
			 "t,r,j", dreg, sreg, (int) BFD_RELOC_LO16);
	    used_at = 0;
	  }
	else
	  used_at = ! sn_imm_macro (&icnt, unsignedp ? "sltu" : "slt",
				    unsignedp ? "sltiu" : "slti", "t,r,j",
				    dreg, sreg, 0);
	if (mask == M_SGE_I || mask == M_SGEU_I)
	  {
	    sn_uncounted++;
	    macro_build ((char *) NULL, &icnt, &expr1, "xori", "t,r,i", dreg,
			 dreg, (int) BFD_RELOC_LO16);
	    sn_uncounted--;
	  }
      }
      if (used_at)
	break;
      return;

    case M_SGT:		/* sreg > treg  <==>  treg < sreg */
      s = "slt";
      goto sgt;
    case M_SGTU:
      s = "sltu";
    sgt:
      macro_build ((char *) NULL, &icnt, NULL, s, "d,v,t", dreg, treg, sreg);
      return;

    case M_SGT_I:		/* sreg > I  <==>  I < sreg */
      s = "slt";
      goto sgti;
    case M_SGTU_I:
      s = "sltu";
    sgti:
      load_register (&icnt, AT, &imm_expr, 0);
      macro_build ((char *) NULL, &icnt, NULL, s, "d,v,t", dreg, AT, sreg);
      break;

    case M_SLE:		/* sreg <= treg  <==>  treg >= sreg  <==>  not (treg < sreg) */
      s = "slt";
      goto sle;
    case M_SLEU:
      s = "sltu";
    sle:
      macro_build ((char *) NULL, &icnt, NULL, s, "d,v,t", dreg, treg, sreg);
      macro_build ((char *) NULL, &icnt, &expr1, "xori", "t,r,i", dreg, dreg,
		   (int) BFD_RELOC_LO16);
      return;

    case M_SLT_I:
      if (imm_expr.X_op == O_constant && sn_imm_fits (0))
	{
	  macro_build ((char *) NULL, &icnt, &imm_expr, "slti", "t,r,j",
		       dreg, sreg, (int) BFD_RELOC_LO16);
	  return;
	}
      if (sn_imm_macro (&icnt, "slt", "slti", "t,r,j", dreg, sreg, 0))
	return;
      break;

    case M_SLTU_I:
      if (imm_expr.X_op == O_constant && sn_imm_fits (0))
	{
	  macro_build ((char *) NULL, &icnt, &imm_expr, "sltiu", "t,r,j",
		       dreg, sreg, (int) BFD_RELOC_LO16);
	  return;
	}
      if (sn_imm_macro (&icnt, "sltu", "sltiu", "t,r,j", dreg, sreg, 0))
	return;
      break;

    case M_SNE:
      /* ps2eeas: xor and sltu, even with $0.  */
      macro_build ((char *) NULL, &icnt, NULL, "xor", "d,v,t", dreg,
		   sreg, treg);
      macro_build ((char *) NULL, &icnt, NULL, "sltu", "d,v,t", dreg, 0,
		   dreg);
      return;

    case M_DSUB_I:
      dbl = 1;
    case M_SUB_I:
      if (imm_expr.X_op == O_constant && sn_sub_imm ())
	{
	  macro_build ((char *) NULL, &icnt, &imm_expr,
		       dbl ? "daddi" : "addi",
		       "t,r,j", dreg, sreg, (int) BFD_RELOC_LO16);
	  return;
	}
      if (sn_imm_macro (&icnt, dbl ? "dsub" : "sub", NULL, NULL, dreg, sreg,
			dbl))
	return;
      break;

    case M_DSUBU_I:
      dbl = 1;
    case M_SUBU_I:
      if (imm_expr.X_op == O_constant && sn_sub_imm ())
	{
	  macro_build ((char *) NULL, &icnt, &imm_expr,
		       dbl ? "daddiu" : "addiu",
		       "t,r,j", dreg, sreg, (int) BFD_RELOC_LO16);
	  return;
	}
      if (sn_imm_macro (&icnt, dbl ? "dsubu" : "subu", NULL, NULL, dreg,
			sreg, dbl))
	return;
      break;

    case M_TEQ_I:
      s = "teq";
      s2 = "teqi";
      goto trap;
    case M_TGE_I:
      s = "tge";
      s2 = "tgei";
      goto trap;
    case M_TGEU_I:
      s = "tgeu";
      s2 = "tgeiu";
      goto trap;
    case M_TLT_I:
      s = "tlt";
      s2 = "tlti";
      goto trap;
    case M_TLTU_I:
      s = "tltu";
      s2 = "tltiu";
      goto trap;
    case M_TNE_I:
      s = "tne";
      s2 = "tnei";
    trap:
      /* ps2eeas makes a trap of a constant from -0x8000 to 0xffff the
	 immediate form (dropping a code), and of anything else the
	 trap comparing with $0, with the code (sn_trap_expr; the code,
	 if any, has replaced imm_expr); neither uses $at (no error
	 under .set noat).  */
      if (sn_trap_expr.X_op == O_constant
	  && sn_big_operand (&sn_trap_expr, -0x8000, 0xffff, 16)
	  && sn_trap_expr.X_add_number >= -0x8000
	  && sn_trap_expr.X_add_number < 0x10000)
	macro_build ((char *) NULL, &icnt, &sn_trap_expr, s2, "s,j", sreg,
		     (int) BFD_RELOC_LO16);
      else
	macro_build ((char *) NULL, &icnt, NULL, s, "s,t,q", sreg, 0,
		     (int) ((ip->insn_opcode >> 6) & 0x3ff));
      return;

    case M_TRUNCWS:
      /* The R5900's cvt.w.s always rounds toward zero.  */
      if (mips_cpu == 5900)
	{
	  macro_build ((char *) NULL, &icnt, NULL, "cvt.w.s", "D,S",
		       (ip->insn_opcode >> 6) & 0x1f,
		       (ip->insn_opcode >> 11) & 0x1f);
	  break;
	}
      /* Fall through.  */
    case M_TRUNCWD:
      assert (mips_opts.isa < 2);
      sreg = (ip->insn_opcode >> 11) & 0x1f;	/* floating reg */
      dreg = (ip->insn_opcode >> 06) & 0x1f;	/* floating reg */

      /*
       * Is the double cfc1 instruction a bug in the mips assembler;
       * or is there a reason for it?
       */
      mips_emit_delays (true);
      ++mips_opts.noreorder;
      mips_any_noreorder = 1;
      macro_build ((char *) NULL, &icnt, NULL, "cfc1", "t,G", treg, 31);
      macro_build ((char *) NULL, &icnt, NULL, "cfc1", "t,G", treg, 31);
      macro_build ((char *) NULL, &icnt, NULL, "nop", "");
      expr1.X_add_number = 3;
      macro_build ((char *) NULL, &icnt, &expr1, "ori", "t,r,i", AT, treg,
		   (int) BFD_RELOC_LO16);
      expr1.X_add_number = 2;
      macro_build ((char *) NULL, &icnt, &expr1, "xori", "t,r,i", AT, AT,
		     (int) BFD_RELOC_LO16);
      macro_build ((char *) NULL, &icnt, NULL, "ctc1", "t,G", AT, 31);
      macro_build ((char *) NULL, &icnt, NULL, "nop", "");
      macro_build ((char *) NULL, &icnt, NULL,
	      mask == M_TRUNCWD ? "cvt.w.d" : "cvt.w.s", "D,S", dreg, sreg);
      macro_build ((char *) NULL, &icnt, NULL, "ctc1", "t,G", treg, 31);
      macro_build ((char *) NULL, &icnt, NULL, "nop", "");
      --mips_opts.noreorder;
      break;

    case M_ULH:
      s = "lb";
      goto ulh;
    case M_ULHU:
      s = "lbu";
    ulh:
      /* ps2eeas: an offset too large for the second byte is an address
	 (see ulh_a).  The high byte goes to $at, and the base register
	 is not used.  */
      if (offset_expr.X_add_number >= 0x7fff)
	goto ulh_a;
      if (! target_big_endian)
	offset_expr.X_add_number += 1;
      macro_build ((char *) NULL, &icnt, &offset_expr, s, "t,o(b)", AT,
		   (int) BFD_RELOC_LO16, 0);
      if (! target_big_endian)
	offset_expr.X_add_number -= 1;
      else
	offset_expr.X_add_number += 1;
      macro_build ((char *) NULL, &icnt, &offset_expr, "lbu", "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, 0);
      macro_build ((char *) NULL, &icnt, NULL, "sll", "d,w,<", AT, AT, 8);
      macro_build ((char *) NULL, &icnt, NULL, "or", "d,v,t", treg, treg, AT);
      break;

    case M_ULD:
      s = "ldl";
      s2 = "ldr";
      off = 7;
      goto ulw;
    case M_ULW:
      s = "lwl";
      s2 = "lwr";
      off = 3;
    ulw:
      /* ps2eeas: an offset too large for the last byte is an
	 address.  */
      if (offset_expr.X_add_number >= 0x8000 - off)
	goto ulwa;
      if (! target_big_endian)
	offset_expr.X_add_number += off;
      macro_build ((char *) NULL, &icnt, &offset_expr, s, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, breg);
      if (! target_big_endian)
	offset_expr.X_add_number -= off;
      else
	offset_expr.X_add_number += off;
      macro_build ((char *) NULL, &icnt, &offset_expr, s2, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, breg);
      return;

    case M_ULD_A:
      s = "ldl";
      s2 = "ldr";
      off = 7;
      goto ulwa;
    case M_ULW_A:
      s = "lwl";
      s2 = "lwr";
      off = 3;
    ulwa:
      sn_unaligned_address (&icnt, &offset_expr, breg);
      if (! target_big_endian)
	expr1.X_add_number = off;
      else
	expr1.X_add_number = 0;
      macro_build ((char *) NULL, &icnt, &expr1, s, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, AT);
      if (! target_big_endian)
	expr1.X_add_number = 0;
      else
	expr1.X_add_number = off;
      macro_build ((char *) NULL, &icnt, &expr1, s2, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, AT);
      break;

    case M_ULH_A:
      s = "lb";
      goto ulh_a;
    case M_ULHU_A:
      s = "lbu";
    ulh_a:
      /* ps2eeas does not add a base register, but adds $0 when there
	 is none.  */
      load_address (&icnt, AT, &offset_expr);
      if (! sn_base_given)
	macro_build ((char *) NULL, &icnt, (expressionS *) NULL, "addu",
		     "d,v,t", AT, 0, AT);
      if (target_big_endian)
	expr1.X_add_number = 0;
      else
	expr1.X_add_number = 1;
      macro_build ((char *) NULL, &icnt, &expr1, s, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, AT);
      if (target_big_endian)
	expr1.X_add_number = 1;
      else
	expr1.X_add_number = 0;
      macro_build ((char *) NULL, &icnt, &expr1, "lbu", "t,o(b)", AT,
		   (int) BFD_RELOC_LO16, AT);
      macro_build ((char *) NULL, &icnt, NULL, "sll", "d,w,<", treg,
		   treg, 8);
      macro_build ((char *) NULL, &icnt, NULL, "or", "d,v,t", treg,
		   treg, AT);
      break;

    case M_USH:
      /* ps2eeas: an offset too large for the second byte is an
	 address.  */
      if (offset_expr.X_add_number >= 0x7fff)
	goto usha;
      if (target_big_endian)
	offset_expr.X_add_number += 1;
      macro_build ((char *) NULL, &icnt, &offset_expr, "sb", "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, breg);
      macro_build ((char *) NULL, &icnt, NULL, "srl", "d,w,<", AT, treg, 8);
      if (target_big_endian)
	offset_expr.X_add_number -= 1;
      else
	offset_expr.X_add_number += 1;
      macro_build ((char *) NULL, &icnt, &offset_expr, "sb", "t,o(b)", AT,
		   (int) BFD_RELOC_LO16, breg);
      break;

    case M_USD:
      s = "sdl";
      s2 = "sdr";
      off = 7;
      goto usw;
    case M_USW:
      s = "swl";
      s2 = "swr";
      off = 3;
    usw:
      /* ps2eeas: an offset too large for the last byte is an
	 address.  */
      if (offset_expr.X_add_number >= 0x8000 - off)
	goto uswa;
      if (! target_big_endian)
	offset_expr.X_add_number += off;
      macro_build ((char *) NULL, &icnt, &offset_expr, s, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, breg);
      if (! target_big_endian)
	offset_expr.X_add_number -= off;
      else
	offset_expr.X_add_number += off;
      macro_build ((char *) NULL, &icnt, &offset_expr, s2, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, breg);
      return;

    case M_USD_A:
      s = "sdl";
      s2 = "sdr";
      off = 7;
      goto uswa;
    case M_USW_A:
      s = "swl";
      s2 = "swr";
      off = 3;
    uswa:
      sn_unaligned_address (&icnt, &offset_expr, breg);
      if (! target_big_endian)
	expr1.X_add_number = off;
      else
	expr1.X_add_number = 0;
      macro_build ((char *) NULL, &icnt, &expr1, s, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, AT);
      if (! target_big_endian)
	expr1.X_add_number = 0;
      else
	expr1.X_add_number = off;
      macro_build ((char *) NULL, &icnt, &expr1, s2, "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, AT);
      break;

    case M_USH_A:
    usha:
      sn_unaligned_address (&icnt, &offset_expr, breg);
      if (! target_big_endian)
	expr1.X_add_number = 0;
      macro_build ((char *) NULL, &icnt, &expr1, "sb", "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, AT);
      macro_build ((char *) NULL, &icnt, NULL, "srl", "d,w,<", treg,
		   treg, 8);
      if (! target_big_endian)
	expr1.X_add_number = 1;
      else
	expr1.X_add_number = 0;
      macro_build ((char *) NULL, &icnt, &expr1, "sb", "t,o(b)", treg,
		   (int) BFD_RELOC_LO16, AT);
      if (! target_big_endian)
	expr1.X_add_number = 0;
      else
	expr1.X_add_number = 1;
      macro_build ((char *) NULL, &icnt, &expr1, "lbu", "t,o(b)", AT,
		   (int) BFD_RELOC_LO16, AT);
      macro_build ((char *) NULL, &icnt, NULL, "sll", "d,w,<", treg,
		   treg, 8);
      macro_build ((char *) NULL, &icnt, NULL, "or", "d,v,t", treg,
		   treg, AT);
      break;

    default:
      /* FIXME: Check if this is one of the itbl macros, since they
	 are added dynamically. */
      as_bad (_("Macro %s not implemented yet"), ip->insn_mo->name);
      break;
    }
  if (mips_opts.noat)
    SN_NOAT_MESSAGE ();
}

/* For consistency checking, verify that all bits are specified either
   by the match/mask part of the instruction definition, or by the
   operand list.  */
static int
validate_mips_insn (opc)
     const struct mips_opcode *opc;
{
  const char *p = opc->args;
  char c;
  unsigned long used_bits = opc->mask;

  if ((used_bits & opc->match) != opc->match)
    {
      as_bad (_("internal: bad mips opcode (mask error): %s %s"),
	      opc->name, opc->args);
      return 0;
    }
#define USE_BITS(mask,shift)	(used_bits |= ((mask) << (shift)))
  while (*p)
    switch (c = *p++)
      {
      case ',': break;
      case '(': break;
      case ')': break;
      case '[': break;
      case ']': break;
      case 'e':	USE_BITS (OP_MASK_VECBYTE,	OP_SH_VECBYTE);	break;
      case '%':	USE_BITS (OP_MASK_VECALIGN,	OP_SH_VECALIGN); break;
      case '<': USE_BITS (OP_MASK_SHAMT,	OP_SH_SHAMT);	break;
      case '>':	USE_BITS (OP_MASK_SHAMT,	OP_SH_SHAMT);	break;
      case 'A': break;
      case 'B':	USE_BITS (OP_MASK_SYSCALL,	OP_SH_SYSCALL);	break;
      case 'C':	USE_BITS (OP_MASK_COPZ,		OP_SH_COPZ);	break;
      case 'D':	USE_BITS (OP_MASK_FD,		OP_SH_FD);	break;
      case 'E':	USE_BITS (OP_MASK_RT,		OP_SH_RT);	break;
      case 'F': break;
      case 'G':	USE_BITS (OP_MASK_RD,		OP_SH_RD);	break;
      case 'I': break;
      case 'L': break;
      case 'M':	USE_BITS (OP_MASK_CCC,		OP_SH_CCC);	break;
      case 'N':	USE_BITS (OP_MASK_BCC,		OP_SH_BCC);	break;
      case 'R':	USE_BITS (OP_MASK_FR,		OP_SH_FR);	break;
      case 'S':	USE_BITS (OP_MASK_FS,		OP_SH_FS);	break;
      case 'T':	USE_BITS (OP_MASK_FT,		OP_SH_FT);	break;
      case 'V':	USE_BITS (OP_MASK_FS,		OP_SH_FS);	break;
      case 'W':	USE_BITS (OP_MASK_FT,		OP_SH_FT);	break;
      case 'a':	USE_BITS (OP_MASK_TARGET,	OP_SH_TARGET);	break;
      case 'b':	USE_BITS (OP_MASK_RS,		OP_SH_RS);	break;
      case 'c':	USE_BITS (OP_MASK_CODE,		OP_SH_CODE);	break;
      case 'd':	USE_BITS (OP_MASK_RD,		OP_SH_RD);	break;
      case 'f': break;
      case 'h':	USE_BITS (OP_MASK_PREFX,	OP_SH_PREFX);	break;
      case 'i':	USE_BITS (OP_MASK_IMMEDIATE,	OP_SH_IMMEDIATE); break;
      case 'j':	USE_BITS (OP_MASK_DELTA,	OP_SH_DELTA);	break;
      case 'k':	USE_BITS (OP_MASK_CACHE,	OP_SH_CACHE);	break;
      case 'l': break;
      case 'o': USE_BITS (OP_MASK_DELTA,	OP_SH_DELTA);	break;
      case 'p':	USE_BITS (OP_MASK_DELTA,	OP_SH_DELTA);	break;
      case 'q':	USE_BITS (OP_MASK_CODE2,	OP_SH_CODE2);	break;
      case 'r': USE_BITS (OP_MASK_RS,		OP_SH_RS);	break;
      case 's':	USE_BITS (OP_MASK_RS,		OP_SH_RS);	break;
      case 't':	USE_BITS (OP_MASK_RT,		OP_SH_RT);	break;
      case 'u':	USE_BITS (OP_MASK_IMMEDIATE,	OP_SH_IMMEDIATE); break;
      case 'v':	USE_BITS (OP_MASK_RS,		OP_SH_RS);	break;
      case 'w':	USE_BITS (OP_MASK_RT,		OP_SH_RT);	break;
      case 'x': break;
      case 'z': break;
      case 'P': USE_BITS (OP_MASK_PERFREG,	OP_SH_PERFREG);	break;
      case 'm': break;
      case '+':
	switch (c = *p++)
	  {
	  case 'D':
	  case 'X':
	  case 'Y':
	  case 'F': USE_BITS (OP_MASK_DEST,	OP_SH_DEST);	break;
	  case '5':
	  case 'd':
	  case 'i':
	  case 'j': USE_BITS (OP_MASK_FD,	OP_SH_FD);	break;
	  case '6':
	  case '8':
	  case 'W':
	  case 's':
	  case 'u':
	  case 'p':
	  case 'm':
	  case 'r': USE_BITS (OP_MASK_FS,	OP_SH_FS);	break;
	  case '7':
	  case '9':
	  case 'V':
	  case 'N':
	  case 't':
	  case 'q':
	  case 'n': USE_BITS (OP_MASK_FT,	OP_SH_FT);	break;
	  case 'L': USE_BITS (OP_MASK_FS,	OP_SH_FS);
		    USE_BITS (OP_MASK_FSF,	OP_SH_FSF);	break;
	  case 'M': USE_BITS (OP_MASK_FT,	OP_SH_FT);
		    USE_BITS (OP_MASK_FTF,	OP_SH_FTF);	break;
	  case 'c': USE_BITS (OP_MASK_VCALLMS,	OP_SH_VCALLMS);	break;
	  case 'A':
	  case 'Q':
	  case 'I':
	  case 'R': break;
	  default:
	    as_bad (_("internal: bad mips opcode (unknown operand type `+%c'): %s %s"),
		    c, opc->name, opc->args);
	    return 0;
	  }
	break;
      default:
	as_bad (_("internal: bad mips opcode (unknown operand type `%c'): %s %s"),
		c, opc->name, opc->args);
	return 0;
      }
#undef USE_BITS
  if (used_bits != 0xffffffff)
    {
      as_bad (_("internal: bad mips opcode (bits 0x%lx undefined): %s %s"),
	      ~used_bits & 0xffffffff, opc->name, opc->args);
      return 0;
    }
  return 1;
}

/* This routine assembles an instruction into its binary format.  As a
   side effect, it sets one of the global variables imm_reloc or
   offset_reloc to the type of relocation to do if one of the operands
   is an address expression.  */

/* The error ps2eeas gives for a base register at S, its '(', which is
   missing, not a register or not followed by its ')'; NULL if there is
   none.  */

static const char *
sn_base_error (s)
     char *s;
{
  const char *msg = sn_base_text_error (s);
  char *r = s + 1, *end;

  while (*r == ' ' || *r == '\t')
    r++;
  if (msg == NULL || *r == '\0' || *r == ')')
    return msg;
  switch (sn_base_expr (r, &end))
    {
    case -1:
      return _("Error in base register specification");
    case -2:
      return _("Illegal base register specified");
    case -3:
      return msg;
    case -4:
      return _("Missing / misplaced ')' in expression");
    default:
      return NULL;
    }
}

/* Report MSG, the error of a base register (see sn_base_error): a
   syntax error in its expression ends the statement, as one found
   while reading an expression does (see expr.c).  */

static void
sn_base_bad (msg)
     const char *msg;
{
  as_bad ("%s", msg);
  if (strcmp (msg, _("Syntax error in expression")) == 0)
    sn_end_statement ();
}

/* The base register at R, after its '(', as an expression ps2eeas
   reads: a general register, as it is or through an operation that
   leaves it ("($3)", "+$3", "$3 * 1", "1 * $3", "$3 / 1"), before a
   ')', at which *END is set.  Return its number; -1 for another value
   ("$3 + 0", "-$3"), -2 for a floating point register; -3 if the
   expression has an error, -4 if no ')' follows it.  Nothing is
   reported.  */

static int
sn_base_expr (r, end)
     char *r;
     char **end;
{
  char *save = input_line_pointer, *p;
  int errors = had_errors (), expr_error = sn_expr_error, bad;
  expressionS e;
  symbolS *sym;

  sn_hold_messages ();
  sn_expr_error = 0;
  input_line_pointer = r;
  expression (&e);
  p = input_line_pointer;
  input_line_pointer = save;
  bad = sn_release_messages (0) != 0 || sn_expr_error;
  sn_expr_error = expr_error;
  sn_set_errors (errors);
  if (bad)
    return -3;
  while (*p == ' ' || *p == '\t')
    p++;
  if (*p != ')')
    return -4;
  *end = p;
  if (e.X_op != O_symbol || ! sn_bare_expr (&e))
    return -1;
  sym = S_GET_SEGMENT (e.X_add_symbol) == reg_section ? e.X_add_symbol
	: sn_register_alias (e.X_add_symbol);
  if (sym == NULL)
    return -1;
  return sym->sn_fpr ? -2 : (int) S_GET_VALUE (sym);
}

/* The error of the base register at S, a '(', read as it is written
   ("($3)"), or NULL.  */

static const char *
sn_base_text_error (s)
     char *s;
{
  const char *msg = NULL;
  char *r = s + 1;

  while (*r == ' ' || *r == '\t')
    r++;
  if (*r == '\0')
    msg = _("Unexpected end of line in expression");
  else if (*r == ')')
    msg = _("Syntax error in expression");
  else
    {
      char *p = r;
      int ok = 0, fpr = 0;

      /* A floating point register ("$f3").  */
      if (p[0] == '$' && p[1] == 'f'
	  && isdigit ((unsigned char) p[2]))
	{
	  int n = 0;

	  for (p += 2; isdigit ((unsigned char) *p); p++)
	    n = n * 10 + *p - '0';
	  fpr = (n <= 31 && ! is_part_of_name (*p)
		 && sn_regnum_ok (r + 2, p - (r + 2), 1)
		 && ! sn_register_redefined (r, p - r));
	  if (! fpr)
	    p = r;
	}
      if (fpr)
	;
      else if (p[0] == '$' && isdigit ((unsigned char) p[1]))
	{
	  int n = 0;

	  for (p++; isdigit ((unsigned char) *p); p++)
	    n = n * 10 + *p - '0';
	  ok = n <= 31 && sn_regnum_ok (r + 1, p - (r + 1), 0);
	}
      else if (p[0] == '$')
	ok = sn_gpr_name (&p) >= 0;
      if (ok && (is_part_of_name (*p) || sn_register_redefined (r, p - r)))
	ok = 0;
      while (*p == ' ' || *p == '\t')
	p++;
      if ((ok || fpr) && *p != ')')
	msg = _("Missing / misplaced ')' in expression");
      else if (fpr)
	msg = _("Illegal base register specified");
      else if (! ok)
	msg = (strchr (r, ')') == NULL
	       ? _("Missing / misplaced ')' in expression")
	       : _("Error in base register specification"));
    }
  return msg;
}

/* Whether the operands at S have an offset with an error in its base
   register ("0(x)", "$f32(x)"; not "(x)", an expression), or a
   floating point register for an offset, an index register ("$f4($3)"):
   ps2eeas reports those before a floating point register out of
   range.  */

static int
sn_offset_base_error (s)
     char *s;
{
  char *p = strchr (s, '('), *q, *o;

  if (p == NULL)
    return 0;
  for (q = p; q > s && (q[-1] == ' ' || q[-1] == '\t'); q--)
    ;
  if (q == s || q[-1] == ',')
    return 0;
  if (sn_base_error (p) != NULL)
    return 1;
  for (o = q; o > s && o[-1] != ','; o--)
    ;
  while (*o == ' ' || *o == '\t')
    o++;
  if (o[0] != '$' || o[1] != 'f' || ! isdigit ((unsigned char) o[2]))
    return 0;
  for (o += 2; isdigit ((unsigned char) *o); o++)
    ;
  return o == q;
}

/* The offset of a load or store INSN just read (offset_expr, ending at
   expr_end): a constant of more than 32 bits before a base register is
   out of range, an error before text after the operands ("lw
   $2,0x100000000($3) x"); not for the unaligned ones, which take
   any, nor for pref, which takes the low 32 bits.  */

static void
sn_offset_range (insn)
     const struct mips_opcode *insn;
{
  char *b = expr_end;

  if (offset_expr.X_op != O_constant
      || (insn->name[0] == 'u'
	  && (insn->name[1] == 'l' || insn->name[1] == 's'))
      || strcmp (insn->name, "pref") == 0
      || ! (offset_expr.X_sn_type == SN_BIG
	    || offset_expr.X_add_number < -(offsetT) 0x80000000
	    || offset_expr.X_add_number > (offsetT) 0xffffffff))
    return;
  while (*b == ' ' || *b == '\t')
    b++;
  if (*b == '(')
    sn_offset_bad = 1;
}

/* Operands at S which match none of the forms of their instruction:
   ps2eeas reads them first, each an expression with its base register,
   and reports the first error of one of them ("lw Q,4($vf1)" has an
   error in its base register, "lw ($vi2++),4($2)" a syntax error)
   before their addressing mode.  Return whether it found one.  */

static int
sn_operands_syntax (s)
     char *s;
{
  char *save = input_line_pointer;
  int bad = 0;

  if (sn_expr_error)
    return 0;
  for (;;)
    {
      expressionS e;
      char *p;

      while (*s == ' ' || *s == '\t')
	s++;
      if (*s == '\0')
	break;
      /* A register in parentheses is a base register, whatever
	 follows it ("($3)(4)").  */
      if (*s == '(' && sn_base_error (s) == NULL)
	{
	  s = strchr (strchr (s, ')'), ',');
	  if (s == NULL)
	    break;
	  s++;
	  continue;
	}
      input_line_pointer = s;
      expression (&e);
      if (sn_expr_error)
	{
	  bad = 1;
	  break;
	}
      p = input_line_pointer;
      while (*p == ' ' || *p == '\t')
	p++;
      if (*p == '(')
	{
	  const char *msg = sn_base_error (p);
	  char *d = s;

	  /* A floating point register is an index register ("c.lt.s
	     $fcc0,$f3,$f4($3)").  */
	  if (s[0] == '$' && s[1] == 'f')
	    for (d = s + 2; isdigit ((unsigned char) *d); d++)
	      ;
	  if (msg == NULL && d > s + 2)
	    {
	      while (*d == ' ' || *d == '\t')
		d++;
	      if (d == p)
		msg = _("Illegal index register specified");
	    }
	  if (msg != NULL)
	    {
	      sn_base_bad (msg);
	      sn_expr_error = 1;
	      bad = 1;
	      break;
	    }
	}
      s = strchr (p, ',');
      if (s == NULL)
	break;
      s++;
    }
  input_line_pointer = save;
  return bad;
}

/* Whether S, where the operands of an instruction end (or its base
   register should start), is text after them, an error of its own: not
   a comma (another operand), an operand at the start or after a comma,
   nor more of a register's name ("$f3x").  START is where the operands
   start.  */

static int
sn_trailing (s, start)
     char *s;
     char *start;
{
  char *o = s;

  if (*s == ',' || s == start || s[-1] == ',')
    return 0;
  while (o > start && o[-1] != ',' && o[-1] != ' ')
    o--;
  return ! (*o == '$' && is_part_of_name (s[-1]) && is_part_of_name (*s));
}

/* The code just read into imm_expr, of an instruction (break, syscall,
   a trap, cache) which ps2eeas reports, once the operands have matched
   (sn_operand_error), if not a constant from 0 to MAX: out of range if
   negative or of more than 32 bits, else illegal.  Return nonzero for a
   register's name, which does not match.  */

static const char *
sn_code_message (max)
     offsetT max;
{
  if (imm_expr.X_op != O_constant)
    return _("Operand must be a constant");
  if (imm_expr.X_add_number < 0
      || imm_expr.X_add_number > (offsetT) 0xffffffff)
    return _("Value out of range");
  if (imm_expr.X_add_number > max)
    return _("Illegal operand value");
  return NULL;
}

static int
sn_code_operand (max)
     offsetT max;
{
  const char *msg;

  if (sn_register_operand)
    return 1;
  msg = sn_code_message (max);
  if (msg != NULL && sn_operand_error == NULL)
    sn_operand_error = msg;
  return 0;
}

/* Whether EP, an address, is a symbol alone, with no constant added
   ("c", "(c)", "c*1"; not "c+0"): ps2eeas addresses it off $gp.  */

static int
sn_bare_expr (ep)
     const expressionS *ep;
{
  return (ep->X_op == O_symbol && ep->X_add_number == 0
	  && ep->X_sn_add == 0 && ! ep->X_sn_fadd && ep->X_sn_reloc == 0);
}

/* The error of the first code of "break CODE,CODE", which ps2eeas
   weighs against the second's: a code not constant before one out of
   range, before one too large, whichever code it is ("break 0x400,x"
   needs a constant, "break 0x400,-1" is out of range).  */

static const char *sn_break_code_error;

static int
sn_code_rank (msg)
     const char *msg;
{
  if (msg == NULL)
    return 0;
  if (strcmp (msg, _("Operand must be a constant")) == 0)
    return 3;
  if (strcmp (msg, _("Value out of range")) == 0)
    return 2;
  return 1;
}

/* ps2eeas puts every instruction on a word boundary, padding with
   zeros, with the labels defined since the instruction before, and
   gives its section at least the alignment of a word; before it reads
   the operands (".byte 1; la $2,." loads 4).  */

static void
sn_align_insn ()
{
  long off = sn_frag_offset (frag_now);

  if (off >= 0 && ((off + (long) frag_now_fix ()) & 3) != 0)
    {
      struct insn_label_list *l;

      frag_align (2, 0, 0);
      for (l = insn_labels; l != NULL; l = l->next)
	{
	  l->label->sy_frag = frag_now;
	  S_SET_VALUE (l->label, (valueT) frag_now_fix ());
	}
    }
  record_alignment (now_seg, 2);
}

/* Whether the line STR, whose mnemonic is LEN characters, has more
   operands than any form of the mnemonic takes ("addiu $2,$3,4,1").  */

static int
sn_too_many_operands (str, len)
     const char *str;
     size_t len;
{
  char name[32];
  const struct mips_opcode *o;
  const char *p;
  int n = 0, max = -1, depth = 0;
  char quote = 0;

  if (len >= sizeof name)
    return 0;
  memcpy (name, str, len);
  name[len] = '\0';
  o = (const struct mips_opcode *) hash_find (op_hash, name);
  if (o == NULL)
    return 0;
  for (; o < &mips_opcodes[NUMOPCODES] && strcmp (o->name, name) == 0; o++)
    {
      int k = *o->args != '\0';

      for (p = o->args; *p != '\0'; p++)
	if (*p == ',')
	  k++;
      if (k > max)
	max = k;
    }
  for (p = str + len; *p == ' ' || *p == '\t'; p++)
    ;
  if (*p != '\0')
    n = 1;
  for (; *p != '\0'; p++)
    if (quote != 0)
      {
	if (*p == '\\' && p[1] != '\0')
	  p++;
	else if (*p == quote)
	  quote = 0;
      }
    else if (*p == '"' || *p == '\'')
      quote = *p;
    else if (*p == '(')
      depth++;
    else if (*p == ')')
      depth--;
    else if (*p == ',' && depth == 0)
      n++;
  return n > max;
}

/* Whether the operand of the letter ARGS[0] of a form, which ends at S
   (with a base register in parentheses if ARGS[0] is '('), is the
   form's last and another operand follows ("mtsab $2,0x10000,1"): the
   form does not match, an error of the operand's value is not
   reported.  */

static int
sn_more_operands (args, s)
     const char *args;
     const char *s;
{
  if (*args == '(')
    {
      s = strchr (s, ')');
      if (s == NULL)
	return 0;
      s++;
      args = ")";
    }
  if (args[1] != '\0')
    return 0;
  while (*s == ' ' || *s == '\t')
    s++;
  return *s == ',';
}

/* Whether the '(' at P starts a register in parentheses (more of them
   around it allowed); if so, whether it is $at in *AT.  */

static int
sn_paren_register (p, at)
     const char *p;
     int *at;
{
  const char *name;
  int n = 0;

  while (*p == '(' || *p == ' ' || *p == '\t')
    if (*p++ == '(')
      n++;
  if (*p != '$')
    return 0;
  name = p;
  for (p++; isalnum ((unsigned char) *p); p++)
    ;
  *at = ((p - name == 3 && strncmp (name, "$at", 3) == 0)
	 || (p - name == 2 && name[1] == '1')
	 || (p - name == 3 && strncmp (name, "$01", 3) == 0))
	&& ! sn_register_redefined ((char *) name, p - name);
  while (n > 0)
    {
      while (*p == ' ' || *p == '\t')
	p++;
      if (*p != ')')
	return 0;
      p++;
      n--;
    }
  return 1;
}

/* After the instruction is read: ps2eeas warns of a base register $at
   (sn_read_operands) if no error came while the instruction was read
   (ERRORS is how many there were before), unless the operand before
   it ended there with text after it ("lw $2,4 x($at)"; see
   SN_AT_BASE_TEXT).  */

static void
sn_at_base_warn (errors)
     int errors;
{
  if (sn_at_base_pending && had_errors () == errors && ! mips_opts.noat
      && ! sn_at_base_skipped)
    as_warn (_("Use of AT register"));
  sn_at_base_pending = sn_at_base_skipped = 0;
  sn_at_base_paren = NULL;
}

/* Text at the end of the line starts at S: the base register $at is
   in it.  */
#define SN_AT_BASE_TEXT(s) \
  do \
    if (sn_at_base_paren != NULL && (s) <= sn_at_base_paren) \
      sn_at_base_skipped = 1; \
  while (0)

/* Warn of $at named at S, an operand or a base register.  */

static void
sn_at_operand (s)
     char *s;
{
  int n;

  while (*s == ' ' || *s == '\t')
    s++;
  if (mips_opts.noat || s[0] != '$')
    return;
  if (s[1] == '1')
    n = 2;
  else if (s[1] == '0' && s[2] == '1')
    n = 3;
  else if (s[1] == 'a' && s[2] == 't')
    n = 3;
  else
    return;
  if ((s[n] == '\0' || s[n] == ',' || s[n] == '(' || s[n] == ')'
       || s[n] == ' ' || s[n] == '\t')
      && ! sn_register_redefined (s, n))
    as_warn (_("Use of AT register"));
}

/* ps2eeas reads the operands of an instruction, but a VU0 macro
   instruction's, from S before it matches them.  An operand missing
   before a comma, or at the end of the line after one, is an error in
   an expression ("addu $2,$3,$4,", "jr $31,,"; "addu" too); each $at
   among them (but a coprocessor's register "$1") is warned of, up to
   the first with text after it that is not a comma ("add $1 x,$2,$3").
   The moves to and from COP2 and its loads and stores, with VU0
   registers, have only their own operands: a comma after them starts
   text at the end of the line (sn_trailing_from).  Given anything but
   the name of a VU0 register, they are read again as taking a general
   register (lqc2, sqc2) or a coprocessor register's number (the moves):
   $at or "$1" first, and $at as the coprocessor register, are warned
   of once more.  Return nonzero after an error.  */

static int
sn_read_operands (insn, s)
     const struct mips_opcode *insn;
     char *s;
{
  const struct mips_opcode *o;
  const char *kind = insn->args;
  int op = insn->match >> 26;
  int bare_form = 0, limit = 0, i;

  if (sn_no_operands)
    return 0;
  for (o = insn;
       o < &mips_opcodes[NUMOPCODES] && strcmp (o->name, insn->name) == 0;
       o++)
    if (o->args[0] == '\0')
      bare_form = 1;

  {
    const char *kinds;
    int slot = sn_cop2_slot (insn, &kinds);
    unsigned int regno;
    char *p = s, *end;

    if (slot > 0)
      {
	p = strchr (s, ',');
	if (p == NULL)
	  slot = -1;
	else
	  p++;
      }
    if (slot >= 0)
      {
	/* Two operands, the second a base register for a load or store
	   (its comma after the VU0 register).  */
	if (sn_vu0_name (p, kinds, &regno, &end))
	  {
	    limit = slot > 0 || strchr (end, ',') != NULL ? 2 : 0;
	    /* A load's or store's VU0 register not followed by a comma
	       is an error before the base register is read.  */
	    while (slot == 0 && (*end == ' ' || *end == '\t'))
	      end++;
	    if (slot == 0 && *end != ',')
	      return 0;
	  }
	else
	  {
	    sn_at_operand (s);
	    if (slot > 0)
	      {
		while (*p == ' ' || *p == '\t')
		  p++;
		if (! mips_opts.noat && strncmp (p, "$at", 3) == 0
		    && strchr (",() \t", p[3]) != NULL)
		  as_warn (_("Use of AT register"));
	      }
	  }
      }
  }

  for (i = 0;; i++)
    {
      char *p;
      int depth = 0, junk = 0, based = 0;

      while (*s == ' ' || *s == '\t')
	s++;
      if (*s == ',' || *s == '\0')
	{
	  if (*s == '\0' && i == 0 && bare_form)
	    return 0;
	  if (*s == ',')
	    {
	      as_bad (_("Syntax error in expression"));
	      sn_end_statement ();
	    }
	  else
	    as_bad (_("Unexpected end of line in expression"));
	  sn_expr_error = 1;
	  return 1;
	}
      /* Not a coprocessor's register, nor a floating point register
	 of a move to or from COP1, which may be named "$1" ("mfc1
	 $2,$1"; but "add.s $f1,$f2,$1" names $at).  */
      if (*kind == '\0'
	  || (strchr ("EGK+", *kind) == NULL
	      && (strchr ("DSTRVW", *kind) == NULL
		  || op != 0x11 || ((insn->match >> 21) & 0x1f) >= 8)))
	sn_at_operand (s);
      for (p = s; *p != '\0' && (*p != ',' || depth > 0); p++)
	if (*p == '(')
	  {
	    /* A base register: a register in parentheses at the start
	       of the operand or after an operand (not an operator, nor
	       %lo or %hi: "4+($1)", "%lo($1)"), the first, with no text
	       before it ("4 x($1)").  */
	    if (depth == 0 && ! junk && ! based)
	      {
		const char *q = p;
		int at;

		while (q > s && (q[-1] == ' ' || q[-1] == '\t'))
		  q--;
		if ((q == s || strchr ("+-*/%|&^~!<>=(", q[-1]) == NULL)
		    && ! (q - s >= 3 && q[-3] == '%'
			  && ((q[-2] == 'l' && q[-1] == 'o')
			      || (q[-2] == 'h' && q[-1] == 'i')))
		    && sn_paren_register (p, &at))
		  {
		    based = 1;
		    if (at && ! sn_at_base_pending)
		      {
			sn_at_base_pending = 1;
			sn_at_base_paren = p;
		      }
		  }
	      }
	    depth++;
	  }
	else if (*p == ')')
	  depth--;
	else if (*p == ' ' && depth == 0 && p[1] != '\0' && p[1] != ','
		 && p[1] != '(')
	  junk = 1;
      if (junk || *p == '\0')
	return 0;
      if (i + 1 == limit)
	{
	  sn_trailing_from = p;
	  return 0;
	}
      s = p + 1;
      kind += strcspn (kind, ",");
      if (*kind == ',')
	kind++;
    }
}

/* Whether INSN, matched as IP, is a jalr ("jalr $31", "jal $2,$2")
   whose return address register is its source.  */

static int
sn_same_link_register (insn, ip)
     const struct mips_opcode *insn;
     const struct mips_cl_insn *ip;
{
  int rd = (ip->insn_opcode >> OP_SH_RD) & OP_MASK_RD;
  int rs = (ip->insn_opcode >> OP_SH_RS) & OP_MASK_RS;

  if (insn->pinfo == INSN_MACRO)
    {
      if (insn->mask == M_JAL_1)
	rd = RA;
      else if (insn->mask != M_JAL_2)
	return 0;
    }
  else if ((insn->match & 0xfc00003f) != 0x00000009)
    return 0;
  return rd == rs;
}

/* ps2eeas compares a big constant (see sn_big_in) with the range MIN ..
   MAX of the operand it is used for: whether E, if big, is in it.  One
   which is becomes its low BITS bits, extended with their sign unless
   MIN is 0.  */

static int
sn_big_operand (e, min, max, bits)
     expressionS *e;
     offsetT min;
     valueT max;
     int bits;
{
  valueT v;

  if (e->X_op != O_constant || e->X_sn_type != SN_BIG)
    return 1;
  if (! sn_big_in (e, min, max))
    return 0;
  v = (valueT) e->X_add_number;
  if (bits < 64)
    {
      v &= ((valueT) 1 << bits) - 1;
      if (min < 0 && (v & ((valueT) 1 << (bits - 1))) != 0)
	v -= (valueT) 1 << bits;
    }
  e->X_add_number = (offsetT) v;
  e->X_sn_type = 0;
  e->X_sn_wide = 0;
  return 1;
}

/* Whether the constant imm_expr fits an immediate instruction taking 0
   to 0xffff (UNSIGNEDP) or -0x8000 to 0x7fff, as the big constant it
   was if it was one (see sn_imm_big).  */

static int
sn_imm_fits (unsignedp)
     int unsignedp;
{
  if (sn_imm_big_p)
    return sn_big_in (&sn_imm_big, unsignedp ? 0 : -0x8000,
		      unsignedp ? 0xffff : 0x7fff);
  return (unsignedp
	  ? imm_expr.X_add_number >= 0 && imm_expr.X_add_number < 0x10000
	  : imm_expr.X_add_number >= -0x8000
	    && imm_expr.X_add_number < 0x8000);
}

/* Whether the negation of the constant imm_expr fits an add immediate
   instruction (-0x8000 to 0x7fff), negated as ps2eeas negates a big
   constant if it was one; if it does, imm_expr is that negation.  */

static int
sn_sub_imm ()
{
  if (sn_imm_big_p)
    {
      expressionS t;

      t = sn_imm_big;
      sn_unary_big ('-', &t);
      if (! sn_big_operand (&t, -0x8000, 0x7fff, 16))
	return 0;
      imm_expr = t;
      return 1;
    }
  if (imm_expr.X_add_number <= -0x8000 || imm_expr.X_add_number > 0x8000)
    return 0;
  imm_expr.X_add_number = - imm_expr.X_add_number;
  return 1;
}

/* The big constant E (see sn_big_operand) loaded by li or la, or by dli
   or dla (DBL): its low 32 bits if in -2**31 .. 2**32-1 (not for DBL),
   else its low 64 if in -2**63 .. 2**64-1; whether it is either.  */

static int
sn_big_li (e, dbl)
     expressionS *e;
     int dbl;
{
  return ((! dbl && sn_big_operand (e, -(offsetT) 0x80000000,
				    (valueT) 0xffffffff, 32))
	  || sn_big_operand (e, - (offsetT) 0x7fffffffffffffffLL - 1,
			     ~ (valueT) 0, 64));
}

/* For ps2eeas a wide constant (a big constant of 2**64 or more, see
   sn_big_in) read as the operand sn_cur_arg of the instruction
   sn_cur_insn ("li $2,'abcdefghi'") is out of range, whatever else is
   wrong: whether it is; not as a branch's target, a trap's operand, a
   floating point value or the address of a load or store without a
   base register (see the ld_st macro).  */

static int
sn_wide_counts ()
{
  const struct mips_opcode *o = sn_cur_insn;
  char *p;

  if (o == NULL)
    return 1;
  if (strchr ("pFLfl", sn_cur_arg) != NULL)
    return 0;
  if (o->pinfo == INSN_MACRO ? sn_trap_imm (o->mask)
      : ((o->pinfo & INSN_TRAP) != 0 && strchr (o->args, 's') != NULL
	 && sn_cur_arg != 'q'))
    return 0;
  /* pref takes the offset's low 32 bits (see mips_ip).  */
  if (sn_cur_arg == 'o' && strcmp (o->name, "pref") == 0)
    return 0;
  if ((sn_cur_arg == 'A' || sn_cur_arg == 'o')
      && ! (o->pinfo == INSN_MACRO
	    && (o->mask == M_LA_AB || o->mask == M_DLA_AB)))
    {
      for (p = expr_end; *p == ' ' || *p == '\t'; p++)
	;
      return *p == '(';
    }
  return 1;
}

static void
mips_ip (str, ip)
     char *str;
     struct mips_cl_insn *ip;
{
  char *s;
  const char *args;
  char c;
  struct mips_opcode *insn;
  char *argsStart;
  unsigned int regno;
  unsigned int lastregno = 0;
  int vu0_name;
  char *s_reset;
  char save_c = 0;
  int full_opcode_match = 1;
  /* Set once an instruction matched all its operands but text came
     after them.  */
  int sn_trailing_text = 0;
  /* Set once a form of the instruction has been tried.  */
  int sn_tried = 0;
  int gpr;

  insn_error = NULL;

  /* If the instruction contains a '.', we first try to match an instruction
     including the '.'.  Then we try again without the '.'.  */
  insn = NULL;
  for (s = str; *s != '\0' && !isspace(*s); ++s)
    continue;

  /* If we stopped on whitespace, then replace the whitespace with null for
     the call to hash_find.  Save the character we replaced just in case we
     have to re-parse the instruction.  */
  if (isspace (*s))
    {
      save_c = *s;
      *s++ = '\0';
    }
	
  /* ps2eeas: cvt.s.s and cvt.s.d are cvt.s.w.  */
  if (strcmp (str, "cvt.s.s") == 0 || strcmp (str, "cvt.s.d") == 0)
    str[6] = 'w';
  insn = (struct mips_opcode *) hash_find (op_hash, str);
  if (insn != NULL && ! sn_has_mnemonic (insn))
    insn = NULL;

  /* If we didn't find the instruction in the opcode table, try again, but
     this time with just the instruction up to, but not including the
     first '.'.  */
  if (insn == NULL)
    {
      /* Restore the character we overwrite above (if any).  */ 
      if (save_c)
	*(--s) = save_c;

      /* Scan up to the first '.' or whitespace.  */
      for (s = str; *s != '\0' && *s != '.' && !isspace (*s); ++s)
	continue;

      /* If we did not find a '.', then we can quit now.  */
      if (*s != '.')
	{
	  insn_error = "unrecognized opcode";
	  return;
	}

      /* Lookup the instruction in the hash table.  */
      *s++ = '\0';
      if ((insn = (struct mips_opcode *) hash_find (op_hash, str)) == NULL
	  || ! sn_has_mnemonic (insn))
	{
	  insn_error = "unrecognized opcode";
	  return;
	}

      full_opcode_match = 0;
    }

  /* A VU0 instruction without operands keeps its '.' as text after
     them ("vwaitq.").  */
  if (! full_opcode_match && insn->args[0] == '\0'
      && (insn->match >> 25) == 0x25)
    {
      static char dotted[256];

      dotted[0] = '.';
      strncpy (dotted + 1, s, sizeof dotted - 2);
      dotted[sizeof dotted - 1] = '\0';
      s = dotted;
    }
  argsStart = s;
  {
    const struct mips_opcode *o;

    sn_no_operands = 1;
    for (o = insn;
	 o < &mips_opcodes[NUMOPCODES] && strcmp (o->name, insn->name) == 0;
	 o++)
      if (o->args[0] != '\0')
	sn_no_operands = 0;
  }
  sn_trailing_from = NULL;
  sn_index_register = 0;
  if (full_opcode_match
      && ! (insn->args[0] == '+' && (insn->match >> 25) == 0x25)
      && sn_read_operands (insn, s))
    return;
  for (;;)
    {
      int insn_isa;
      boolean ok;

      assert (strcmp (insn->name, str) == 0);
      sn_two_operands = 0;
      sn_branch_addend = 0;
      sn_reloc_operator = 0;
      sn_reloc_bad = 0;
      sn_register_operand = 0;
      sn_operand_error = NULL;
      sn_offset_bad = 0;

      if ((insn->membership & INSN_ISA) == INSN_ISA1)
	insn_isa = 1;
      else if ((insn->membership & INSN_ISA) == INSN_ISA2)
	insn_isa = 2;
      else if ((insn->membership & INSN_ISA) == INSN_ISA3)
	insn_isa = 3;
      else if ((insn->membership & INSN_ISA) == INSN_ISA4)
	insn_isa = 4;
      else
	insn_isa = 15;

      ok = sn_insn_ok (insn, insn_isa);

      if (! ok)
	{
	  if (insn + 1 < &mips_opcodes[NUMOPCODES]
	      && strcmp (insn->name, insn[1].name) == 0)
	    {
	      ++insn;
	      continue;
	    }
	  /* ps2eeas: the operands matched none of the forms before
	     ("c.eq.s $f0,$f1,x"); two operands of a branch on a
	     condition code, neither a general register, are its form
	     with the condition code, not available ("bc1t 1f,x").  */
	  if (sn_tried)
	    {
	      if (strncmp (insn->args, "N,", 2) == 0
		  && strchr (argsStart, ',') != NULL)
		{
		  char *p = argsStart;
		  int reg = 0;

		  for (;;)
		    {
		      char *q;

		      while (*p == ' ' || *p == '\t')
			p++;
		      q = p;
		      if (*p == '$'
			  && (isdigit ((unsigned char) p[1])
			      || sn_gpr_name (&q) >= 0))
			reg = 1;
		      p = strchr (p, ',');
		      if (p == NULL)
			break;
		      p++;
		    }
		  if (! reg)
		    {
		      insn_error
			= _("Opcode not available for this processor");
		      return;
		    }
		}
	      /* Three operands of a comparison, the first not a
		 register, are its form with the condition code
		 ("c.eq.s $fcc1,$f2,$f4").  */
	      if (strncmp (insn->args, "M,", 2) == 0
		  && strchr (argsStart, ',') != NULL
		  && strchr (strchr (argsStart, ',') + 1, ',') != NULL)
		{
		  char *p = argsStart, *q;

		  while (*p == ' ' || *p == '\t')
		    p++;
		  q = p;
		  if (! (*p == '$'
			 && (isdigit ((unsigned char) p[1])
			     || (p[1] == 'f' && isdigit ((unsigned char) p[2]))
			     || sn_gpr_name (&q) >= 0)))
		    {
		      int i, ok = 1;

		      /* (Only if the others are floating point
			 registers.)  */
		      q = strchr (argsStart, ',');
		      for (i = 0; i < 2 && ok; i++)
			{
			  int n = 0, digits = 0;

			  q++;
			  while (*q == ' ' || *q == '\t')
			    q++;
			  ok = (q[0] == '$' && q[1] == 'f'
				&& ! (q[2] == '0'
				      && isdigit ((unsigned char) q[3])));
			  for (q += 2; ok && isdigit ((unsigned char) *q);
			       q++, digits++)
			    n = n * 10 + *q - '0';
			  ok = ok && digits > 0 && n < 32
			       && (*q == (i == 0 ? ',' : '\0')
				   || (i == 1 && (*q == ' ' || *q == '\t')));
			}
		      if (ok)
			{
			  insn_error
			    = _("Opcode not available for this processor");
			  return;
			}
		    }
		}
	      goto sn_no_match;
	    }
	  if (insn_isa == 15 
              || insn_isa <= mips_opts.isa)
	    insn_error = _("opcode not supported on this processor");
	  else
	    {
	      static char buf[100];

	      sprintf (buf, _("opcode requires -mips%d or greater"), insn_isa);
	      insn_error = buf;
	    }
	  return;
	}

      sn_tried = 1;

      /* The VU0 macro instructions (not their loads and stores, nor
	 the moves to and from them).  */
      if (insn->args[0] == '+' && (insn->match >> 25) == 0x25)
	{
	  sn_vu0_ip (insn, argsStart, full_opcode_match, ip);
	  return;
	}

      ip->insn_mo = insn;
      ip->insn_opcode = insn->match;
      sn_cur_insn = insn;
      for (args = insn->args;; ++args)
	{
	  if (*s == ' ')
	    ++s;
	  sn_cur_arg = *args;
	  switch (*args)
	    {
	    case '\0':		/* end of args */
	      /* A base register where none is taken has the wrong
		 addressing mode ("li $2,4($3)"), but for the errors of
		 the base register itself ("li $2,4(x)").  */
	      if (*s == '(' && args != insn->args && insn->args[0] != 'm'
		  && strchr (insn->args, '(') == NULL)
		{
		  const char *msg = sn_base_error (s);
		  char *o = s;

		  /* A floating point register before it is an index
		     register ("add.s $f0,$f1,$f2($3)").  */
		  while (o > argsStart && isdigit ((unsigned char) o[-1]))
		    o--;
		  if (msg == NULL && o < s && o - 2 >= argsStart
		      && o[-1] == 'f' && o[-2] == '$')
		    {
		      insn_error = _("Illegal index register specified");
		      return;
		    }

		  if (msg != NULL)
		    {
		      sn_base_bad (msg);
		      sn_expr_error = 1;
		      return;
		    }
		}
	      if (*s == '\0')
		{
		  if (sn_register_operand)
		    break;
		  if (R5900_FP_D_MACRO (insn))
		    insn_error = _("opcode not supported on this processor");
		  else if (sn_operand_error != NULL)
		    insn_error = sn_operand_error;
		  else if (sn_same_link_register (insn, ip))
		    insn_error = _("The source and return address registers \
are the same");
		  return;
		}
	      /* Text after the operands; but "syscall $1" is not "syscall"
		 with text after it, nor is a base register where none is
		 taken ("li $2,4($3)" has the wrong addressing mode).  */
	      if (sn_no_operands || s == sn_trailing_from
		  || (args != insn->args
		      && (*s != '(' || strchr (insn->args, '(') != NULL)
		      && sn_trailing (s, argsStart)))
		{
		  SN_AT_BASE_TEXT (s);
		  /* An operand which must be a constant is reported
		     first ("break x y"); but for a rotate amount, after a
		     register with text after it ("rol $2,$3,$4 x"), or
		     after a form before that matched with text after it
		     ("dsll $2,$3,33 x", dsll32's).  */
		  if (sn_operand_error != NULL && ! sn_trail.seen
		      && ! (sn_trailing_text && insn->pinfo == INSN_MACRO
			    && (insn->mask == M_ROL_I
				|| insn->mask == M_ROR_I)))
		    {
		      insn_error = sn_operand_error;
		      return;
		    }
		  if (sn_offset_bad)
		    {
		      insn_error = _("Value out of range");
		      return;
		    }
		  sn_trailing_text = 1;
		  sn_save_trail (ip);
		}
	      break;

	    case ',':
	      if (*s++ == *args)
		continue;
	      s--;
	      /* For ps2eeas a move to or from COP2 needs the comma.  */
	      {
		const char *kinds;

		if (sn_cop2_slot (insn, &kinds) > 0)
		  {
		    insn_error = _("Missing / misplaced comma");
		    return;
		  }
	      }
	      if ((args[1] == 'r' || args[1] == 'v')
		  && ! sn_source_omitted (insn, args[1]))
		break;
	      switch (*++args)
		{
		case 'r':
		case 'v':
		  ip->insn_opcode |= lastregno << 21;
		  continue;

		case 'w':
		case 'W':
		  ip->insn_opcode |= lastregno << 16;
		  continue;

		case 'V':
		  ip->insn_opcode |= lastregno << 11;
		  continue;
		}
	      break;

	    case '(':
	      /* Handle optional base register.
		 Either the base register is omitted or
		 we must have a left paren. */
	      /* This is dependent on the next operand specifier
		 is a base register specification.  */
	      assert (args[1] == 'b' || args[1] == '5'
		      || args[1] == '-' || args[1] == '4' || args[1] == '+');
	      if (*s == '\0')
		{
		  if (sn_register_operand)
		    break;
		  if (R5900_FP_D_MACRO (insn))
		    insn_error = _("opcode not supported on this processor");
		  else if (sn_operand_error != NULL)
		    insn_error = sn_operand_error;
		  return;
		}
	      /* (For lqc2 and sqc2 another operand is text after them,
		 "lqc2 $vf1,4,5".)  */
	      if ((*s != '(' && sn_trailing (s, argsStart))
		  || (*s == ',' && strncmp (insn->args, "+V,", 3) == 0
		      && ! sn_register_operand))
		{
		  SN_AT_BASE_TEXT (s);
		  /* As at the end of the operands.  */
		  if (sn_operand_error != NULL)
		    {
		      insn_error = sn_operand_error;
		      return;
		    }
		  sn_trailing_text = 1;
		  sn_save_trail (ip);
		}
	      /* For ps2eeas a base register missing or not a register, or
		 its ')' missing, is an error of its own.  */
	      if (*s == '(' && args[1] == 'b')
		{
		  const char *msg = sn_base_error (s);

		  if (msg != NULL)
		    {
		      as_bad ("%s", msg);
		      sn_expr_error = 1;
		      return;
		    }
		}
	      sn_base_given = 1;

	    case ')':		/* these must match exactly */
	    case '[':
	    case ']':
	      if (*s++ == *args)
		continue;
	      break;

	    case 'e':		/* VR5400 vector element */
	      my_getExpression (&imm_expr, s);
	      check_absolute_expr (ip, &imm_expr);
	      if ((unsigned long) imm_expr.X_add_number
		  > (unsigned long) OP_MASK_VECBYTE)
		{
		  as_bad (_("bad byte vector index (%ld)"),
			  (long) imm_expr.X_add_number);
		  imm_expr.X_add_number = 0;
		}
	      ip->insn_opcode |= imm_expr.X_add_number << OP_SH_VECBYTE;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;

	    case '%':		/* VR5400 vector byte alignment */
	      my_getExpression (&imm_expr, s);
	      check_absolute_expr (ip, &imm_expr);
	      if ((unsigned long) imm_expr.X_add_number
		  > (unsigned long) OP_MASK_VECALIGN)
		{
		  as_bad (_("bad byte vector index (%ld)"),
			  (long) imm_expr.X_add_number);
		  imm_expr.X_add_number = 0;
		}
	      ip->insn_opcode |= imm_expr.X_add_number << OP_SH_VECALIGN;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;

	    case '<':		/* must be at least one digit */
	      /*
	       * According to the manual, if the shift amount is greater
	       * than 31 or less than 0 the the shift amount should be
	       * mod 32. In reality the mips assembler issues an error.
	       * We issue a warning and mask out all but the low 5 bits.
	       */
	      my_getExpression (&imm_expr, s);
	      if (sn_delay_shift (insn))
		return;
	      /* ps2eeas: "sll $2,$3,32" and "sll $2,$3,-1".  */
	      if (sn_code_operand (31))
		break;
	      imm_expr.X_add_number &= 0x1f;
	      ip->insn_opcode |= imm_expr.X_add_number << 6;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;

	    case '>':		/* shift amount minus 32 */
	      my_getExpression (&imm_expr, s);
	      if (sn_register_operand)
		break;
	      if (sn_delay_shift (insn))
		return;
	      /* A shift amount not a constant is reported by the form
		 with "<" (sn_code_operand).  */
	      if (imm_expr.X_op != O_constant)
		break;
	      if ((unsigned long) imm_expr.X_add_number < 32
		  || (unsigned long) imm_expr.X_add_number > 63)
		break;
	      ip->insn_opcode |= (imm_expr.X_add_number - 32) << 6;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;


	    case 'k':		/* cache code */
	    case 'h':		/* prefx code */
	      my_getExpression (&imm_expr, s);
	      if (sn_code_operand (31))
		break;
	      /* ps2eeas's words for the hint of pref.  */
	      if ((insn->match >> 26) == 0x33 && sn_operand_error != NULL
		  && strcmp (sn_operand_error, "Value out of range") != 0)
		sn_operand_error
		  = (imm_expr.X_op != O_constant
		     ? _("Hint code must be a constant")
		     : _("Hint code out of range"));
	      imm_expr.X_add_number &= 0x1f;
	      if (*args == 'k')
		ip->insn_opcode |= imm_expr.X_add_number << OP_SH_CACHE;
	      else
		ip->insn_opcode |= imm_expr.X_add_number << OP_SH_PREFX;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;

	    case 'c':		/* break code */
	      my_getExpression (&imm_expr, s);
	      if (sn_register_operand)
		break;
	      if (args[1] == ',')
		sn_break_code_error = sn_code_message (1023);
	      else
		sn_code_operand (1023);
	      ip->insn_opcode |= (imm_expr.X_add_number & 0x3ff) << 16;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;

	    case 'q':		/* lower break code */
	      /* For ps2eeas the second code of break has 20 bits, as the
		 code alone, put over the first ("break 1,1024" is "break
		 1024"); a trap's has 10.  */
	      my_getExpression (&imm_expr, s);
	      if ((insn->match & 0x3f) == 0x0d)
		{
		  const char *msg;

		  if (sn_register_operand)
		    break;
		  msg = sn_code_message (0xfffff);
		  if (sn_code_rank (sn_break_code_error) > sn_code_rank (msg))
		    msg = sn_break_code_error;
		  if (msg != NULL && sn_operand_error == NULL)
		    sn_operand_error = msg;
		}
	      else
		{
		  if (sn_code_operand (1023))
		    break;
		  if (imm_expr.X_op != O_constant)
		    sn_operand_error = _("Code must be a constant");
		  imm_expr.X_add_number &= 0x3ff;
		}
	      ip->insn_opcode |= imm_expr.X_add_number << 6;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;

	    case 'B':		/* syscall code */
	      my_getExpression (&imm_expr, s);
	      if (sn_code_operand (0xfffff))
		break;
	      ip->insn_opcode |= (imm_expr.X_add_number & 0xfffff) << 6;
	      imm_expr.X_op = O_absent;
	      s = expr_end;
	      continue;

            case 'C':           /* Coprocessor code */
              my_getExpression (&imm_expr, s);
	      /* ps2eeas: a register there does not match; a value of
		 more than 32 bits is out of range, one of more than 25
		 (or negative) illegal; one not constant is an error but
		 where more operands follow ("cop0 x,$2" has the wrong
		 addressing mode).  */
	      if (sn_register_operand)
		break;
	      if (imm_expr.X_op == O_big)
		check_absolute_expr (ip, &imm_expr);
	      else if (imm_expr.X_op != O_constant && sn_operand_error == NULL)
		sn_operand_error = _("Operand must be a constant");
	      if (imm_expr.X_op == O_constant && sn_operand_error == NULL)
		{
		  if (imm_expr.X_add_number > (offsetT) 0xffffffff
		      || imm_expr.X_add_number < -(offsetT) 0x80000000)
		    sn_operand_error = _("Value out of range");
		  else if ((imm_expr.X_add_number & 0xffffffff) >= (1 << 25))
		    sn_operand_error = _("Illegal operand value");
		}
              imm_expr.X_add_number &= ((1<<25) - 1);
              ip->insn_opcode |= imm_expr.X_add_number;
              imm_expr.X_op = O_absent;
              s = expr_end;
              continue;

	    case 'P':		/* Performance register */
              my_getExpression (&imm_expr, s);
	      /* A register there does not match.  */
	      if (sn_register_operand)
		break;
	      /* Not a constant: as for 'C'.  */
	      if (imm_expr.X_op == O_big)
		check_absolute_expr (ip, &imm_expr);
	      else if (imm_expr.X_op != O_constant && sn_operand_error == NULL)
		sn_operand_error = _("Operand must be a constant");
	      /* ps2eeas: 0 or 1, else an error whatever follows (but
		 another operand, which does not match).  */
	      if (imm_expr.X_op == O_constant
		  && (imm_expr.X_add_number < 0
		      || imm_expr.X_add_number > (offsetT) 0xffffffff)
		  && ! sn_more_operands (args, expr_end))
		{
		  insn_error = _("Value out of range");
		  return;
		}
	      if (imm_expr.X_op == O_constant && imm_expr.X_add_number > 1
		  && ! sn_more_operands (args, expr_end))
		{
		  insn_error = _("Illegal operand value");
		  return;
		}
              ip->insn_opcode |= (imm_expr.X_add_number << 1);
              imm_expr.X_op = O_absent;
              s = expr_end;
              continue;

	    case 'b':		/* base register */
	    case 'd':		/* destination register */
	    case 's':		/* source register */
	    case 't':		/* target register */
	    case 'r':		/* both target and source */
	    case 'v':		/* both dest and source */
	    case 'w':		/* both dest and target */
	    case 'E':		/* coprocessor target register */
	    case 'G':		/* coprocessor destination register */
	    case 'x':		/* ignore register name */
	    case 'z':		/* must be zero register */
	      s_reset = s;
	      /* A base register written as an expression which is one
		 ("4(($3))", "4(+$3)", "4($3*1)").  */
	      if (*args == 'b' && args[1] == ')' && s[-1] == '('
		  && sn_base_text_error (s - 1) != NULL)
		{
		  char *end;
		  int r = sn_base_expr (s, &end);

		  if (r >= 0)
		    {
		      ip->insn_opcode |= r << OP_SH_RS;
		      lastregno = r;
		      s = end;
		      continue;
		    }
		}
	      /* A VU0 integer or control register, as used by cfc2 and
		 ctc2, with or without the '$' ($vi0 to $vi31, either
		 case); text right after it is text at the end of the
		 line.  */
	      {
		char *end;

		vu0_name = (*args == 'G' && mips_cpu == 5900
			    && (insn->match >> 26) == 0x12
			    && sn_vu0_name (s, "i", &regno, &end));
		if (vu0_name)
		  {
		    s = end;
		    if (is_part_of_name (*s) || *s == '.')
		      {
			sn_trailing_text = 1;
			break;
		      }
		  }
	      }
	      if (s[0] == '$' || vu0_name)
		{

		  if (vu0_name)
		    ;
		  else if (isdigit (s[1]))
		    {
		      char *d = ++s;

		      regno = 0;
		      do
			{
			  regno *= 10;
			  regno += *s - '0';
			  ++s;
			}
		      while (isdigit (*s));
		      /* For ps2eeas "$40" and "$001" are not registers
			 but symbols' names.  */
		      if (regno > 31 || ! sn_regnum_ok (d, s - d, 0))
			{
			  s = s_reset;
			  goto notreg;
			}
		      /* A COP2 control register's number ends the
			 operand ("cfc2 $2,$1+1").  */
		      if (*args == 'G' && (insn->match >> 26) == 0x12
			  && *s != '\0' && *s != ' ' && *s != ',')
			break;
		    }
		  else if (*args != 'E' && *args != 'G'
			   && (gpr = sn_gpr_name (&s)) >= 0)
		    regno = gpr;
		  else if (*args == 'E' || *args == 'G')
		    goto notreg;
		  else
		    {
		      if (s[1] == 'f' && s[2] == 'p')
			{
			  s += 3;
			  regno = FP;
			}
		      else if (s[1] == 's' && s[2] == 'p')
			{
			  s += 3;
			  regno = SP;
			}
		      else if (s[1] == 'g' && s[2] == 'p')
			{
			  s += 3;
			  regno = GP;
			}
		      else if (s[1] == 'a' && s[2] == 't')
			{
			  s += 3;
			  regno = AT;
			}
		      /* Not $kt0 and $kt1 for ps2eeas.  */
		      else if (itbl_have_entries)
			{
			  char *p, *n;
			  int r;

			  p = s+1; 	/* advance past '$' */
			  n = itbl_get_field (&p);  /* n is name */

			  /* See if this is a register defined in an 
			     itbl entry */
			  r = itbl_get_reg_val (n);
			  if (r)
			    {
			      /* Get_field advances to the start of
				 the next field, so we need to back
				 rack to the end of the last field. */
			      if (p) 
				s = p - 1;
			      else 
				s = strchr (s,'\0');
			      regno = r;
			    }
			  else
			    goto notreg;
			  }
		      else
			goto notreg;
		    }
		  /* Not a name set to something else ("$3 = 4").  */
		  if (! vu0_name
		      && sn_register_redefined (s_reset, s - s_reset))
		    {
		      s = s_reset;
		      goto notreg;
		    }
		  c = *args;
		  if (*s == ' ')
		    s++;
		  /* "and $2,$3" is "and $2,$2,$3" (not "neg $2,$3,").  */
		  if (args[1] != *s && args[1] == ',')
		    {
		      if (sn_source_omitted (insn, c))
			{
			  regno = lastregno;
			  s = s_reset;
			  args++;
			  sn_two_operands = 1;
			}
		    }
		  /* 'z' only matches $0.  */
		  if (c == 'z' && regno != 0)
		    break;

	/* Now that we have assembled one operand, we use the args string 
	 * to figure out where it goes in the instruction. */
		  switch (c)
		    {
		    case 'r':
		    case 's':
		    case 'v':
		    case 'b':
		      ip->insn_opcode |= regno << 21;
		      break;
		    case 'd':
		    case 'G':
		      ip->insn_opcode |= regno << 11;
		      break;
		    case 'w':
		    case 't':
		    case 'E':
		      ip->insn_opcode |= regno << 16;
		      /* ps2eeas: lwc1 and swc1 of a general register have
			 the wrong addressing mode, unless the rest of the
			 operands is wrong too ("lwc1 $2,4(x)").  */
		      if (*args == 'E' && sn_operand_error == NULL
			  && (strcmp (insn->name, "lwc1") == 0
			      || strcmp (insn->name, "swc1") == 0))
			sn_operand_error = _("Illegal addressing mode");
		      break;
		    case 'x':
		      /* This case exists because on the r3000 trunc
			 expands into a macro which requires a gp
			 register.  On the r6000 or r4000 it is
			 assembled into a single instruction which
			 ignores the register.  Thus the insn version
			 is MIPS_ISA2 and uses 'x', and the macro
			 version is MIPS_ISA1 and uses 't'.  */
		      break;
		    case 'z':
		      /* This case is for the div instruction, which
			 acts differently if the destination argument
			 is $0.  This only matches $0, and is checked
			 outside the switch.  */
		      break;
		    case 'D':
		      /* Itbl operand; not yet implemented. FIXME ?? */
		      break;
		      /* What about all other operands like 'i', which
			 can be specified in the opcode table? */
		    }
		  lastregno = regno;
		  continue;
		}
	    notreg:
	      /* For the general register of a move to or from COP2 with
		 a VU0 register, ps2eeas takes a floating point register's
		 number ("qmtc2 $f1,$vf1" is "qmtc2 $1,$vf1") and reads
		 anything else as an expression, for register 0.  */
	      {
		const char *kinds;
		char *comma = strchr (s_reset, ',');
		unsigned int vu0reg;
		char *vu0end;

		if (*args == 't' && mips_cpu == 5900
		    && sn_cop2_slot (insn, &kinds) > 0 && comma != NULL
		    && sn_vu0_name (comma + 1, kinds, &vu0reg, &vu0end))
		  {
		    char *p = s_reset;
		    int wide = sn_wide_seen;

		    regno = 0;
		    s = s_reset;
		    if (p[0] == '$' && p[1] == 'f'
			&& isdigit ((unsigned char) p[2]))
		      {
			unsigned int n = 0;

			for (p += 2; isdigit ((unsigned char) *p); p++)
			  n = n * 10 + *p - '0';
			if (n <= 31 && ! is_part_of_name (*p)
			    && sn_regnum_ok (s_reset + 2, p - (s_reset + 2),
					     1))
			  {
			    regno = n;
			    s = p;
			  }
		      }
		    if (s == s_reset)
		      {
			expressionS ep;

			my_getExpression (&ep, s);
			s = expr_end;
			sn_wide_seen = wide;
			if (sn_expr_error)
			  return;
		      }
		    ip->insn_opcode |= regno << OP_SH_RT;
		    lastregno = regno;
		    if (*s == ' ')
		      s++;
		    continue;
		  }
	      }
	      /* ps2eeas reads anything else as an expression, and reports
		 its errors ("mfc0 $2,%LO(r)").  */
	      if (*s_reset == '%')
		{
		  expressionS ep;
		  char *save = expr_end;

		  my_getExpression (&ep, s_reset);
		  expr_end = save;
		  if (sn_expr_error)
		    return;
		}
	      /* The MMI shifts by a constant take the destination for
		 the omitted source ("psllh $2,3" is "psllh $2,$2,3").  */
	      if (*args == 't' && args[1] == ',' && args[2] == '<'
		  && (insn->match >> 26) == 0x1c)
		{
		  ip->insn_opcode |= lastregno << 16;
		  args++;
		  continue;
		}
	      if (! sn_source_omitted (insn, *args))
		break;
	      switch (*args++)
		{
		case 'r':
		case 'v':
		  ip->insn_opcode |= lastregno << 21;
		  continue;
		case 'w':
		  ip->insn_opcode |= lastregno << 16;
		  continue;
		}
	      break;

	    case 'D':		/* floating point destination register */
	    case 'S':		/* floating point source register */
	    case 'T':		/* floating point target register */
	    case 'R':		/* floating point source register */
	    case 'V':
	    case 'W':
	      s_reset = s;
	      if (s[0] == '$' && s[1] == 'f' && isdigit (s[2])
		  && ! sn_register_redefined (s, 2 + strspn (s + 2,
							      "0123456789")))
		{
		  char *d = s += 2;

		  regno = 0;
		  do
		    {
		      regno *= 10;
		      regno += *s - '0';
		      ++s;
		    }
		  while (isdigit (*s));

		  /* (Reported once, whichever form of the instruction
		     comes to it; after an error in a base register that
		     follows, "s.s $f32,0(x)".)  */
		  if ((regno > 31 || ! sn_regnum_ok (d, s - d, 1))
		      && ! sn_expr_error
		      && ! sn_offset_base_error (d - 2))
		    {
		      as_bad (_("Illegal addressing mode"));
		      sn_expr_error = 1;
		    }

		  if ((regno & 1) != 0
		      && mips_opts.isa < 3
		      && ! (strcmp (str, "mtc1") == 0
			    || strcmp (str, "mfc1") == 0
			    || strcmp (str, "lwc1") == 0
			    || strcmp (str, "swc1") == 0
			    || strcmp (str, "l.s") == 0
			    || strcmp (str, "s.s") == 0))
		    as_warn (_("Float register should be even, was %d"),
			     regno);

		  c = *args;
		  if (*s == ' ')
		    s++;
		  if (args[1] != *s)
		    {
		      if (c == 'V' || c == 'W')
			{
			  regno = lastregno;
			  s = s_reset;
			  args++;
			}
		    }
		  switch (c)
		    {
		    case 'D':
		      ip->insn_opcode |= regno << 6;
		      break;
		    case 'V':
		    case 'S':
		      ip->insn_opcode |= regno << 11;
		      break;
		    case 'W':
		    case 'T':
		      ip->insn_opcode |= regno << 16;
		      break;
		    case 'R':
		      ip->insn_opcode |= regno << 21;
		      break;
		    }
		  lastregno = regno;
		  continue;
		}


	      switch (*args++)
		{
		case 'V':
		  ip->insn_opcode |= lastregno << 11;
		  continue;
		case 'W':
		  ip->insn_opcode |= lastregno << 16;
		  continue;
		}
	      break;

	    case 'I':
	      /* "li $2,%lo(r)" */
	      if (insn->pinfo == INSN_MACRO
		  && (insn->mask == M_LI || insn->mask == M_DLI)
		  && *s == '%')
		{
		  c = my_getSmallExpression (&imm_expr, s);
		  if (insn->mask == M_DLI)
		    sn_reloc_operator = (c != 0 || imm_expr.X_sn_reloc == 0
					 ? c : 'l');
		}
	      else
		my_getExpression (&imm_expr, s);
	      /* A big constant is loaded as by li; a trap's is compared
		 with the range of its immediate (see the trap macros).  */
	      sn_imm_big = imm_expr;
	      sn_imm_big_p = (imm_expr.X_op == O_constant
			      && imm_expr.X_sn_type == SN_BIG);
	      if (! (insn->pinfo == INSN_MACRO && sn_trap_imm (insn->mask))
		  && ! sn_big_li (&imm_expr, (insn->pinfo == INSN_MACRO
					      && insn->mask == M_DLI)))
		sn_wide_seen = 1;
	      sn_trap_expr = imm_expr;
	      /* The macros with an immediate instruction put %lo(r) or
		 %hi(r) in it (see sn_imm_macro).  */
	      if ((imm_expr.X_sn_reloc == SN_RELOC_LO
		   || imm_expr.X_sn_reloc == SN_RELOC_HI)
		  && insn->pinfo == INSN_MACRO
		  && (sn_address_imm (insn->mask)
		      || sn_compare_imm (insn->mask)))
		sn_reloc_bad = sn_reloc_operand_bad (&imm_expr);
	      /* ps2eeas's words for the rotate amount ("rol $2,$3,x"),
		 reported first.  */
	      if (insn->pinfo == INSN_MACRO
		  && (insn->mask == M_ROL_I || insn->mask == M_ROR_I))
		{
		  if (imm_expr.X_op != O_constant)
		    sn_operand_error = _("Operand must be constant");
		  else if (imm_expr.X_add_number < 0
			   || imm_expr.X_add_number > (offsetT) 0xffffffff)
		    sn_operand_error = _("Value out of range");
		  else if (imm_expr.X_add_number > 31)
		    sn_operand_error = _("Illegal operand value");
		  imm_expr.X_op = O_constant;
		}
	      if (imm_expr.X_op != O_big
		  && imm_expr.X_op != O_constant
		  && ! (insn->pinfo == INSN_MACRO
			&& (sn_address_imm (insn->mask)
			    || sn_compare_imm (insn->mask)
			    || sn_trap_imm (insn->mask))))
		{
		  /* Under .set nomacro the macro itself is the error.  */
		  if (insn->pinfo == INSN_MACRO
		      && mips_opts.warn_about_macros)
		    insn_error = _("Macro expansion is disabled");
		  else
		    insn_error = _("absolute expression required");
		}
	      {
		/* As for la, $gp is used for the name alone of a
		   symbol.  */
		sn_bare_symbol = sn_bare_expr (&imm_expr);
	      }
	      s = expr_end;
	      continue;

	    case 'A':
	      /* "($3)" alone is a zero offset from the base register; see
		 sn_reloc_operator for "%hi(r)".  */
	      if (*s == '(' || (*s == ' ' && s[1] == '(')
		  || (*s == '%' && (s[1] == 'h' || s[1] == 'l')))
		my_getSmallExpression (&offset_expr, s);
	      else
		my_getExpression (&offset_expr, s);
	      /* ("(%hi(r))" too.)  */
	      sn_reloc_operator = sn_reloc_char (&offset_expr);
	      if (sn_reloc_operator == 0 && args[1] == '('
		  && ! (insn->pinfo == INSN_MACRO
			&& (insn->mask == M_LA_AB || insn->mask == M_DLA_AB)))
		sn_offset_range (insn);
	      if (insn->pinfo == INSN_MACRO
		  && (insn->mask == M_LA_AB || insn->mask == M_DLA_AB)
		  && ! sn_big_li (&offset_expr, 0))
		sn_wide_seen = 1;
	      imm_reloc = BFD_RELOC_32;
	      sn_base_given = 0;
	      {
		/* ps2eeas addresses a symbol off $gp only if the address
		   is the symbol's name alone (parentheses allowed, "c+0"
		   is not).  */
		sn_bare_symbol = sn_bare_expr (&offset_expr);
	      }
	      s = expr_end;
	      continue;

	    case 'F':
	    case 'L':
	    case 'f':
	    case 'l':
	      {
		int f64;
		char *save_in;
		unsigned char temp[8];
		unsigned int length;
		segT seg;
		subsegT subseg;
		char *p;

		/* These only appear as the last operand in an
		   instruction, and every instruction that accepts
		   them in any variant accepts them in all variants.
		   This means we don't have to worry about backing out
		   any changes if the instruction does not match.

		   The difference between them is the size of the
		   floating point constant and where it goes.  For 'F'
		   and 'L' the constant is 64 bits; for 'f' and 'l' it
		   is 32 bits.  Where the constant is placed is based
		   on how the MIPS assembler does things:
		    F -- .rdata
		    L -- .lit8
		    f -- immediate value
		    l -- .lit4

		    The .lit4 and .lit8 sections are only used if
		    permitted by the -G argument.  */

		f64 = *args == 'F' || *args == 'L';

		/* ps2eeas takes an expression with a constant value, an
		   integer or a floating point value (see expr.c), but not
		   a register ("li.s $f1,$3"), nor one in parentheses as
		   for a base register ("li.d $f2,($f4)").  */
		{
		  expressionS e;
		  double d;
		  int reg = sn_note_register_operand (s);

		  if (reg == 2)
		    {
		      insn_error = _("Illegal base register specified");
		      return;
		    }
		  if (reg)
		    break;
		  save_in = input_line_pointer;
		  input_line_pointer = s;
		  sn_float_wanted = 1;
		  expression (&e);
		  sn_float_wanted = 0;
		  sn_expr_missing (&e);
		  s = input_line_pointer;
		  input_line_pointer = save_in;
		  if (e.X_op != O_constant && e.X_op != O_sn_float)
		    {
		      insn_error = _("Operand must be a constant");
		      return;
		    }
		  d = sn_float_value (&e);
		  if (f64)
		    {
		      bfd_vma bits;

		      memcpy (&bits, &d, 8);
		      bfd_putl64 (bits, temp);
		    }
		  else
		    {
		      volatile float f = (float) d;
		      unsigned int bits;

		      memcpy (&bits, (const void *) &f, 4);
		      bfd_putl32 ((bfd_vma) bits, temp);
		    }
		  length = f64 ? 8 : 4;
		}

		/* ps2eeas loads every floating point constant into a
		   register as an immediate value, but for li.s and li.d
		   of a floating point register after .set noat: these
		   load it from .lit4 or .lit8 off $gp, if -G lets them,
		   and 0.0 from $0.  With $at, li.d does the same for
		   any value but 0.0 and those with only the upper 16
		   bits set, whatever -G says.  */
		if ((*args == 'l' || *args == 'L')
		    && memcmp (temp, "\0\0\0\0\0\0\0\0", length) != 0
		    && (mips_opts.noat
			? g_switch_value >= length
			: (*args == 'L'
			   && memcmp (temp, "\0\0\0\0\0\0", 6) != 0)))
		  {
		    seg = now_seg;
		    subseg = now_subseg;
		    subseg_new (*args == 'l' ? ".lit4" : ".lit8", (subsegT) 0);
		    bfd_set_section_flags (stdoutput, now_seg,
					   SEC_ALLOC | SEC_LOAD | SEC_DATA);
		    frag_align (*args == 'l' ? 2 : 3, 0, 0);
		    record_alignment (now_seg, *args == 'l' ? 2 : 3);
		    offset_expr.X_op = O_symbol;
		    offset_expr.X_add_symbol =
		      symbol_new ("L0\001", now_seg,
				  (valueT) frag_now_fix (), frag_now);
		    offset_expr.X_add_number = 0;
		    p = frag_more ((int) length);
		    memcpy (p, temp, length);
		    subseg_set (seg, subseg);
		    imm_expr.X_op = O_absent;
		  }
		else if (*args == 'F' || *args == 'L')
		  {
		    imm_expr.X_op = O_constant;
		    imm_expr.X_add_number = bfd_getl64 (temp);
		  }
		else
		  {
		    imm_expr.X_op = O_constant;
		    imm_expr.X_add_number = bfd_getl32 (temp);
		  }
	      }
	      continue;

	    case 'i':		/* 16 bit unsigned immediate */
	    case 'j':		/* 16 bit signed immediate */
	      imm_reloc = BFD_RELOC_LO16;
	      c = my_getSmallExpression (&imm_expr, s);
	      /* A trap of %lo(r) or %hi(r) compares with $0 (see the trap
		 macros).  */
	      if (c != '\0' && insn->pinfo != INSN_MACRO
		  && (insn->pinfo & INSN_TRAP) != 0)
		break;
	      if (c != '\0')
		{
		  if (c != 'l')
		    {
		      if (imm_expr.X_op == O_constant)
			imm_expr.X_add_number =
			  (imm_expr.X_add_number >> 16) & 0xffff;
		      else if (c == 'h')
			{
			  imm_reloc = BFD_RELOC_HI16_S;
			  imm_unmatched_hi = true;
			}
		      else
			imm_reloc = BFD_RELOC_HI16;
		    }
		  else if (imm_expr.X_op == O_constant)
		    imm_expr.X_add_number &= 0xffff;
		}
	      /* For ps2eeas li of anything but a constant is a macro, and
		 under .set nomacro an address alone is put in place with
		 R_MIPS_16.  */
	      if (imm_expr.X_op != O_constant && imm_expr.X_op != O_big
		  && (strcmp (insn->name, "li") == 0
		      || strcmp (insn->name, "dli") == 0))
		break;
	      /* So is li of a big constant (see sn_big_li).  */
	      if (imm_expr.X_op == O_constant && imm_expr.X_sn_type == SN_BIG
		  && (strcmp (insn->name, "li") == 0
		      || strcmp (insn->name, "dli") == 0))
		break;
	      /* Not a trap's, which compares with $0 (".set nomacro;
		 teq $3,x"), nor that of mtsab or mtsah, which have no
		 macro.  */
	      if (c == '\0' && imm_expr.X_op == O_symbol
		  && mips_opts.warn_about_macros
		  && (insn->pinfo & INSN_TRAP) == 0
		  && insn + 1 < &mips_opcodes[NUMOPCODES]
		  && strcmp (insn->name, insn[1].name) == 0)
		{
		  imm_reloc = BFD_RELOC_16;
		  s = expr_end;
		  continue;
		}
	      if (*args == 'i')
		{
		  int big_in = (c != '\0'
				|| sn_big_operand (&imm_expr, 0, 0xffff, 16));

		  if ((c == '\0' && imm_expr.X_op != O_constant)
		      || ((imm_expr.X_add_number < 0
                           || imm_expr.X_add_number >= 0x10000
			   || ! big_in)
                          && imm_expr.X_op == O_constant))
		    {
		      if (insn + 1 < &mips_opcodes[NUMOPCODES] &&
			  !strcmp (insn->name, insn[1].name))
			break;
		      if (imm_expr.X_op != O_constant
			  && imm_expr.X_op != O_big)
			insn_error = _("absolute expression required");
		      else if (! sn_wide_seen
			       && ! sn_more_operands (args, expr_end))
			as_bad (_("16 bit expression not in range 0..65535"));
		    }
		}
	      else
		{
		  int more, big_in;
		  offsetT max;

		  /* The upper bound should be 0x8000, but
		     unfortunately the MIPS assembler accepts numbers
		     from 0x8000 to 0xffff and sign extends them, and
		     we want to be compatible.  We only permit this
		     extended range for an instruction which does not
		     provide any further alternates, since those
		     alternates may handle other cases.  People should
		     use the numbers they mean, rather than relying on
		     a mysterious sign extension.  */
		  more = (insn + 1 < &mips_opcodes[NUMOPCODES] &&
			  strcmp (insn->name, insn[1].name) == 0);
		  if (more)
		    max = 0x8000;
		  else
		    max = 0x10000;
		  big_in = (c != '\0'
			    || sn_big_operand (&imm_expr, -0x8000,
					       (valueT) max - 1, 16));

		  /* (mtsab and mtsah take no %hi or %lo of an
		     address.)  */
		  if (((c == '\0' || ! more) && imm_expr.X_op != O_constant)
		      || ((imm_expr.X_add_number < -0x8000
                           || imm_expr.X_add_number >= max
			   || ! big_in)
                          && imm_expr.X_op == O_constant)
		      || (more
			  && imm_expr.X_add_number < 0
			  && mips_opts.isa >= 3
			  && imm_expr.X_unsigned
			  && sizeof (imm_expr.X_add_number) <= 4))
		    {
		      if (more)
			break;
		      /* (Before text after it: "mtsah $2,r x".)  */
		      if (imm_expr.X_op != O_constant
			  && imm_expr.X_op != O_big)
			{
			  insn_error = _("absolute expression required");
			  if (insn->pinfo != INSN_MACRO
			      && sn_operand_error == NULL)
			    sn_operand_error = _("Operand must be a constant");
			}
		      else if (! sn_wide_seen)
			{
			  /* Before text after the operands ("mtsah
			     $2,0x10000 x"); a base register after it has
			     the wrong addressing mode.  */
			  char *t = expr_end;

			  while (*t == ' ' || *t == '\t')
			    t++;
			  if (*t != '\0' && *t != ',' && *t != '(')
			    {
			      insn_error = _("Value out of range");
			      return;
			    }
			  if (*t != '(' && ! sn_more_operands (args, expr_end))
			    as_bad (_("Value out of range"));
			}
		    }
		}
	      s = expr_end;
	      continue;

	    case 'o':		/* 16 bit offset */
	      /* ps2eeas: a floating point register alone in parentheses
		 is a base register ("lb $2,($f3)").  */
	      if (*s == '(' && args[1] == '(')
		{
		  const char *msg = sn_base_error (s);

		  char *rp = strchr (s, ')');

		  if (msg != NULL && rp != NULL
		      && (rp[1] == '\0' || rp[1] == ',' || rp[1] == '(')
		      && strcmp (msg,
				 _("Illegal base register specified")) == 0)
		    {
		      sn_base_bad (msg);
		      sn_expr_error = 1;
		      return;
		    }
		}
	      c = my_getSmallExpression (&offset_expr, s);
	      if (c == 0 && args[1] == '(')
		sn_offset_range (insn);

	      /* ps2eeas: cache and pref need a base register; the offset
		 of cache is a constant of 16 bits, that of pref its low
		 16 bits ("pref 1,r($3)" is "pref 1,%lo(r)($3)"), but for
		 a constant whose low half would need its high half
		 adjusted.  */
	      if (strcmp (insn->name, "cache") == 0
		  || strcmp (insn->name, "pref") == 0)
		{
		  char *b = expr_end;
		  const char *msg;

		  while (*b == ' ' || *b == '\t')
		    b++;
		  if (*b != '(')
		    break;
		  msg = sn_base_error (b);
		  if (msg != NULL)
		    {
		      sn_base_bad (msg);
		      sn_expr_error = 1;
		      return;
		    }
		  if (*insn->name == 'c')
		    {
		      if (offset_expr.X_op != O_constant)
			{
			  insn_error = _("Operand must be a constant");
			  return;
			}
		      /* (Another operand after the base register does not
			 match.)  A code not constant is reported first.  */
		      if (c == 0
			  && (offset_expr.X_add_number >= 0x8000
			      || offset_expr.X_add_number < -0x8000)
			  && ! sn_more_operands ("(", b))
			{
			  insn_error = (sn_code_rank (sn_operand_error) == 3
					? sn_operand_error
					: _("Value out of range"));
			  return;
			}
		    }
		  else if (c == 0 && offset_expr.X_op == O_constant)
		    {
		      offsetT v = offset_expr.X_add_number;

		      /* ps2eeas cuts an offset of more than 16 bits to
			 16, but for an int with the sign bit of the 16
			 set ("pref 1,0x18000($3)"); a big constant is
			 0.  */
		      if (sn_type (&offset_expr) == SN_BIG)
			v = 0;
		      else if (v >= 0x8000 || v < -0x8000)
			{
			  if (v == (int) v && (v & 0x8000) != 0)
			    {
			      /* (After the hint's error.)  */
			      insn_error = (sn_operand_error != NULL
					    ? sn_operand_error
					    : _("Value out of range"));
			      return;
			    }
			  v = ((v & 0xffff) ^ 0x8000) - 0x8000;
			}
		      offset_expr.X_add_number = v;
		      offset_expr.X_sn_type = SN_INT;
		      offset_expr.X_sn_wide = 0;
		    }
		  else if (c == 0
			   || (c == 'h' && offset_expr.X_op != O_constant))
		    {
		      /* (pref's "%hi(r)" is r's high half, once known, as
			 "%hi(r)+0" is, even under .set nomacro.)  */
		      if (c == 'h')
			{
			  sn_wrap_reloc (&offset_expr);
			  sn_reloc_bad = 1;
			}
		      offset_reloc = BFD_RELOC_LO16;
		      s = expr_end;
		      continue;
		    }
		}

	      /* If this value won't fit into a 16 bit offset, then go
		 find a macro that will generate the 32 bit offset
		 code pattern.  As a special hack, we accept the
		 difference of two local symbols as a constant.  This
		 is required to suppose embedded PIC switches, which
		 use an instruction which looks like
		     lw $4,$L12-$LS12($4)
		 The problem with handling this in a more general
		 fashion is that the macro function doesn't expect to
		 see anything which can be handled in a single
		 constant instruction.  */
	      if (c == 0
		  && ! sn_big_operand (&offset_expr, -0x8000, 0x7fff, 16))
		break;
	      if (c == 0
		  && (offset_expr.X_op != O_constant
		      || offset_expr.X_add_number >= 0x8000
		      || offset_expr.X_add_number < -0x8000))
		break;

	      /* "lw $2,%lo(r)" with no base register is a macro.  */
	      if (c == 'l' && offset_expr.X_op != O_constant
		  && *expr_end != '(')
		break;
	      if (c == 'h' || c == 'H')
		{
		  /* Under .set nomacro ps2eeas puts %hi(r) in place ("lw
		     $2,%hi(r)($3)"), which no %lo pairs, a relocation it
		     cannot represent without a base register; else the
		     macro's relocations cannot be represented.  */
		  if (offset_expr.X_op != O_constant)
		    {
		      char *t = expr_end;

		      if (! mips_opts.warn_about_macros)
			break;
		      while (*t == ' ' || *t == '\t')
			t++;
		      if (*t != '(')
			sn_reloc_bad = 1;
		      offset_reloc = BFD_RELOC_HI16_S;
		      s = expr_end;
		      continue;
		    }
		  offset_expr.X_add_number =
		    (offset_expr.X_add_number >> 16) & 0xffff;
		}
	      offset_reloc = BFD_RELOC_LO16;
	      s = expr_end;
	      continue;

	    case 'p':		/* pc relative offset */
	      offset_reloc = BFD_RELOC_16_PCREL_S2;
	      my_getExpression (&offset_expr, s);
	      /* ps2eeas cannot branch to a symbol with an addend ("1b+4",
		 "1b+0", or a symbol standing for one, "x = a + 4; b x";
		 but "a * 1"); "." with one is an address.  */
	      sn_branch_addend
		= (offset_expr.X_op == O_symbol
		   && strcmp (S_GET_NAME (offset_expr.X_add_symbol),
			      FAKE_LABEL_NAME) != 0
		   && ! sn_bare_expr (&offset_expr));
	      s = expr_end;
	      continue;

	    case 'u':		/* upper 16 bits */
	      /* For ps2eeas a register in parentheses is not an upper
		 half ("lui $2,($3)x").  */
	      if (*s == '(' && sn_base_error (s) == NULL)
		{
		  char *q = strchr (s, ')') + 1;

		  if (*q == '\0' || *q == ' ' || is_part_of_name (*q))
		    break;
		}
	      c = my_getSmallExpression (&imm_expr, s);
	      imm_reloc = BFD_RELOC_LO16;
	      if (c)
		{
		  if (c != 'l')
		    {
		      if (imm_expr.X_op == O_constant)
			imm_expr.X_add_number =
			  (imm_expr.X_add_number >> 16) & 0xffff;
		      else if (c == 'h')
			{
			  imm_reloc = BFD_RELOC_HI16_S;
			  imm_unmatched_hi = true;
			}
		      else
			imm_reloc = BFD_RELOC_HI16;
		    }
		  else if (imm_expr.X_op == O_constant)
		    imm_expr.X_add_number &= 0xffff;
		}
	      /* ps2eeas takes "lui $2,-1" as "lui $2,0xffff", and "lui
		 $2,r+4" with R_MIPS_16 against r.  */
	      if (imm_expr.X_op == O_constant && ! imm_expr.X_sn_wide
		  && (! sn_big_operand (&imm_expr, -0x8000, 0xffff, 16)
		      || imm_expr.X_add_number < -0x8000
		      || imm_expr.X_add_number >= 0x10000))
		{
		  /* (Before text after the operands, "lui $2,0x10000
		     x".)  */
		  char *t = expr_end;

		  while (*t == ' ' || *t == '\t')
		    t++;
		  if (*t != '\0' && *t != ',' && *t != '(')
		    {
		      insn_error = _("Value out of range");
		      return;
		    }
		  /* (A base register after it has the wrong addressing
		     mode.)  */
		  if (*t != '(' && ! sn_more_operands (args, expr_end))
		    as_bad (_("Value out of range"));
		}
	      if (c == 0 && imm_expr.X_op != O_constant)
		imm_reloc = BFD_RELOC_16;
	      s = expr_end;
	      continue;

	    case 'a':		/* 26 bit address */
	      /* For ps2eeas %hi and %lo make a relocation it cannot
		 represent, and a floating point value is out of range.  */
	      if (*s == '%' && (s[1] == 'h' || s[1] == 'l'))
		sn_reloc_operator = my_getSmallExpression (&offset_expr, s);
	      else
		my_getExpression (&offset_expr, s);
	      /* A constant target out of range (see append_insn) is an
		 error before text after it, and nothing is assembled
		 ("jal 0x10000 x"; "jal 0x10000; b x" leaves no delay
		 slot); a floating point one out of range from -0x8000 to
		 below 0x8000 likewise, else it is out of range itself;
		 neither is reported for another operand or a base
		 register after it ("jal 1.5,$3" has the wrong addressing
		 mode).  */
	      {
		char *t = expr_end;
		int bad = 0;

		while (*t == ' ' || *t == '\t')
		  t++;
		if (offset_expr.X_op == O_constant)
		  {
		    if (sn_float_seen && sn_float_last != 0)
		      bad = sn_float_last < -0x8000 || sn_float_last >= 0x8000;
		    else
		      bad = (offset_expr.X_add_number < -0x8000
			     || offset_expr.X_add_number > 0x7fff);
		  }
		if (*t != ',' && *t != '(' && (bad || sn_float_seen))
		  {
		    as_bad (bad ? _("Value out of range")
			    : _("Operand out of range"));
		    sn_expr_error = 1;
		    return;
		  }
	      }
	      s = expr_end;
	      offset_reloc = BFD_RELOC_MIPS_JMP;
	      continue;

	    case 'N':		/* 3 bit branch condition code */
	    case 'M':		/* 3 bit compare condition code */
	      if (strncmp (s, "$fcc", 4) != 0)
		break;
	      s += 4;
	      regno = 0;
	      do
		{
		  regno *= 10;
		  regno += *s - '0';
		  ++s;
		}
	      while (isdigit (*s));
	      if (regno > 7)
		as_bad (_("invalid condition code register $fcc%d"), regno);
	      if (*args == 'N')
		ip->insn_opcode |= regno << OP_SH_BCC;
	      else
		ip->insn_opcode |= regno << OP_SH_CCC;
              continue;

	    case 'm':		/* no operand at all */
	      continue;

	    case '+':		/* R5900 VU0 operands (see sn_vu0_ip) */
	      switch (*++args)
		{
		case 'V':	/* VU0 register, no mask */
		case 'W':
		  {
		    char *end;

		    /* For ps2eeas the register of lqc2 and sqc2 ($vfN)
		       is followed by a comma; that of qmfc2 and qmtc2
		       ($vfN or $viN, else a register's number "$N")
		       by the end of the operands.  */
		    if (sn_vu0_name (s, *args == 'V' ? "f" : "fi", &regno,
				     &end))
		      {
			s = end;
			if (*args == 'V')
			  {
			    while (*s == ' ' || *s == '\t')
			      s++;
			    if (*s != ',')
			      {
				insn_error = _("Missing / misplaced comma");
				return;
			      }
			  }
			else if (is_part_of_name (*s) || *s == '.')
			  {
			    sn_trailing_text = 1;
			    break;
			  }
		      }
		    else if (*args == 'W' && s[0] == '$'
			     && isdigit ((unsigned char) s[1]))
		      {
			char *d = s + 1;

			regno = 0;
			for (s++; isdigit ((unsigned char) *s); s++)
			  regno = regno * 10 + *s - '0';
			if (regno > 31 || (*s != '\0' && *s != ' ')
			    || ! sn_regnum_ok (d, s - d, 0))
			  break;
		      }
		    else
		      break;
		  }
		  if (*args == 'V')
		    ip->insn_opcode |= regno << OP_SH_FT;
		  else
		    ip->insn_opcode |= regno << OP_SH_FS;
		  continue;

		default:
		  as_bad (_("bad char = '+%c'\n"), *args);
		  internalError ();
		}
	      break;

	    default:
	      as_bad (_("bad char = '%c'\n"), *args);
	      internalError ();
	    }
	  break;
	}
      /* Args don't match.  */
      if (insn + 1 < &mips_opcodes[NUMOPCODES] &&
	  !strcmp (insn->name, insn[1].name))
	{
	  ++insn;
	  s = argsStart;
	  continue;
	}
    sn_no_match:
      if (! sn_index_register && ! sn_trailing_text
	  && sn_operands_syntax (argsStart))
	return;
      insn_error = (sn_index_register ? _("Illegal index register specified")
		    : sn_trailing_text ? _("Unexpected text at end of line")
		    : _("illegal operands"));
      return;
    }
}


#define LP '('
#define RP ')'

/* The end of the general register written "$N" or "$NAME" at P, after
   blanks, for a base register; NULL if there is none there, or .set
   gave its name another meaning.  */

static char *
sn_register_end (p)
     char *p;
{
  char *name;
  int ok = 0;

  while (*p == ' ' || *p == '\t')
    p++;
  name = p;
  if (p[0] == '$' && isdigit ((unsigned char) p[1]))
    {
      int n = 0;
      char *d = p + 1;

      for (p++; isdigit ((unsigned char) *p); p++)
	n = n * 10 + *p - '0';
      ok = n <= 31 && sn_regnum_ok (d, p - d, 0);
    }
  else if (p[0] == '$')
    ok = sn_gpr_name (&p) >= 0;
  if (ok && sn_register_redefined (name, p - name))
    ok = 0;
  return ok ? p : NULL;
}

static int
my_getSmallExpression (ep, str)
     expressionS *ep;
     char *str;
{
  char *sp;
  /* Whether the operand starts with %lo or %hi.  */
  int c = 0;

  if (*str == ' ')
    str++;
  if (*str == LP
      || (*str == '%' &&
	  ((str[1] == 'h' && str[2] == 'i')
	   || (str[1] == 'l' && str[2] == 'o'))
	  && str[3] == LP))
    {
      c = *str == '%';

      /*
       * A small expression may be followed by a base register.
       * Scan to the end of this operand, and then back over a possible
       * base register.  Then scan the small expression up to that
       * point.  (Based on code in sparc.c...)
       */
      /* For ps2eeas a register in parentheses at the start is the base
	 register, even with another in parentheses after it ("($1)($3)"
	 has text after the operand).  */
      /* And "(($3))" is the base register $3.  */
      if (c == 0 && str[1] == LP)
	{
	  char *q = sn_register_end (str + 2);

	  if (q != NULL && q[0] == RP && q[1] == RP
	      && (q[2] == '\0' || q[2] == ','))
	    {
	      str[0] = ' ';
	      q[1] = ' ';
	      ep->X_op = O_constant;
	      ep->X_add_number = 0;
	      ep->X_add_symbol = NULL;
	      ep->X_op_symbol = NULL;
	      ep->X_sn_reloc = 0;
	      expr_end = str + 1;
	      return 0;
	    }
	}
      if (c == 0)
	{
	  char *q = sn_register_end (str + 1);

	  if (q != NULL && ! is_part_of_name (*q))
	    {
	      while (*q == ' ' || *q == '\t')
		q++;
	      if (*q == RP
		  && (q[1] == LP || q[1] == ' ' || is_part_of_name (q[1])))
		{
		  sp = str;
		  goto do_it;
		}
	    }
	}
      for (sp = str; *sp && *sp != ','; sp++)
	;
      if (sp - 4 >= str && sp[-1] == RP)
	{
	  char *lp, *q;

	  /* ps2eeas's names of the registers ("($a0)").  */
	  for (lp = sp - 2; lp > str && *lp != LP; lp--)
	    ;
	  q = lp + 1;
	  if (*lp == LP && *q == '$' && ! isdigit ((unsigned char) q[1])
	      && sn_gpr_name (&q) >= 0 && q == sp - 1
	      && ! sn_register_redefined (lp + 1, q - (lp + 1)))
	    {
	      sp = lp;
	      goto do_it;
	    }
	  if (isdigit (sp[-2]))
	    {
	      char *rp = sp - 1;

	      for (sp -= 3; sp >= str && isdigit (*sp); sp--)
		;
	      /* (But "($32)" alone is the symbol $32.)  */
	      if (*sp == '$' && sp > str && sp[-1] == LP
		  && sn_regnum_ok (sp + 1, rp - (sp + 1), 0)
		  && ! sn_register_redefined (sp, rp - sp)
		  && ! (sp - 1 == str && atoi (sp + 1) > 31))
		{
		  sp--;
		  goto do_it;
		}
	    }
	  else if (sp - 5 >= str
		   && sp[-5] == LP
		   && sp[-4] == '$'
		   && ((sp[-3] == 'f' && sp[-2] == 'p')
		       || (sp[-3] == 's' && sp[-2] == 'p')
		       || (sp[-3] == 'g' && sp[-2] == 'p')
		       || (sp[-3] == 'a' && sp[-2] == 't'))
		   && ! sn_register_redefined (sp - 4, 3))
	    {
	      sp -= 5;
	    do_it:
	      /* "%lo($3)" is %lo of a register, not a base register.  */
	      if (c && sp == str + 3)
		goto whole;
	      if (sp == str)
		{
		  /* no expression means zero offset */
		  ep->X_op = O_constant;
		  expr_end = sp;
		  ep->X_add_symbol = NULL;
		  ep->X_op_symbol = NULL;
		  ep->X_add_number = 0;
		  ep->X_sn_reloc = 0;
		}
	      else
		{
		  *sp = '\0';
		  my_getExpression (ep, str);
		  *sp = LP;
		}
	      return sn_reloc_char (ep);
	    }
	}
    }
 whole:
  my_getExpression (ep, str);
  return sn_reloc_char (ep);
}

/* A register's name alone, or in parentheses, is a register operand
   to ps2eeas, not a value ("lui $2,$1", "lw $2,$1($3)", "j ($1)"); a
   floating point register's before a base register is an index
   register ("lw $2,$f1($3)").  Set sn_register_operand if the operand
   at STR is one; return 2 for a floating point register in
   parentheses, else whether it is.  */

static int
sn_note_register_operand (str)
     char *str;
{
  char *p = str, *q;
  int n, paren, fpr;

  while (*p == ' ' || *p == '\t')
    p++;
  paren = *p == '(';
  if (paren)
    for (p++; *p == ' ' || *p == '\t'; p++)
      ;
  n = sn_register_name (p);
  if (n == 0)
    return 0;
  q = p + n;
  if (paren)
    {
      while (*q == ' ' || *q == '\t')
	q++;
      if (*q++ != ')')
	return 0;
    }
  if (! (*q == '\0' || *q == ',' || *q == '(' || *q == ')'
	 || *q == ' ' || *q == '\t'))
    return 0;
  sn_register_operand = 1;
  fpr = p[1] == 'f' && isdigit ((unsigned char) p[2]);
  if (! paren && *q == '(' && fpr)
    sn_index_register = 1;
  return paren && fpr ? 2 : 1;
}

/* For my_getSmallExpression: 'l' for %lo(r), 'h' for %hi(r), the
   relocation of the operand EP just read (which my_getExpression has
   taken as one that cannot be represented); else 0.  */

static int
sn_reloc_char (ep)
     expressionS *ep;
{
  if (ep->X_sn_reloc != SN_RELOC_LO && ep->X_sn_reloc != SN_RELOC_HI)
    return 0;
  sn_reloc_bad = sn_reloc_operand_bad (ep);
  return ep->X_sn_reloc == SN_RELOC_LO ? 'l' : 'h';
}

/* Whether EP, %lo or %hi of an expression, is of one that is not a
   symbol plus a constant ("%hi(r * 2)", "%hi(%lo(r))"): a relocation
   ps2eeas cannot represent, put in place if a constant in its second
   pass.  */

static int
sn_reloc_operand_bad (ep)
     expressionS *ep;
{
  return (ep->X_op != O_symbol
	  || (S_GET_SEGMENT (ep->X_add_symbol) == expr_section
	      && ! ep->X_add_symbol->sn_node));
}

void
my_getExpression (ep, str)
     expressionS *ep;
     char *str;
{
  char *save_in;

  save_in = input_line_pointer;
  input_line_pointer = str;
  expression (ep);
  sn_expr_missing (ep);
  expr_end = input_line_pointer;
  input_line_pointer = save_in;
  if (ep->X_op == O_constant && ep->X_sn_wide && sn_wide_counts ())
    sn_wide_seen = 1;
  /* A symbol set to %lo or %hi of an expression not known yet ("x =
     %hi(r)"), alone, is that %lo or %hi ("addiu $2,$3,x" is one
     instruction).  */
  if (ep->X_op == O_symbol && ep->X_add_number == 0 && ! ep->X_sn_add
      && ep->X_sn_reloc == 0)
    {
      symbolS *t = ep->X_add_symbol;

      while (t->sn_reloc_op == 0 && t->sn_alias != NULL
	     && ! t->sn_alias_add
	     && S_GET_SEGMENT (t) == undefined_section)
	t = t->sn_alias;
      if ((t->sn_reloc_op == SN_RELOC_LO || t->sn_reloc_op == SN_RELOC_HI)
	  && S_GET_SEGMENT (t) == undefined_section)
	{
	  *ep = t->sy_value;
	  ep->X_sn_reloc = t->sn_reloc_op;
	}
    }
  /* %lo or %hi, but where the operand takes it (see sn_reloc_char).  */
  if (ep->X_sn_reloc != 0)
    sn_reloc_bad = 1;

  sn_note_register_operand (str);
}

/* Turn a string in input_line_pointer into a floating point constant
   of type type, and store the appropriate bytes in *litP.  The number
   of LITTLENUMS emitted is stored in *sizeP .  An error message is
   returned, or NULL on OK.  */

char *
md_atof (type, litP, sizeP)
     int type;
     char *litP;
     int *sizeP;
{
  int prec;
  LITTLENUM_TYPE words[4];
  char *t;
  int i;

  switch (type)
    {
    case 'f':
      prec = 2;
      break;

    case 'd':
      prec = 4;
      break;

    default:
      *sizeP = 0;
      return _("bad call to md_atof");
    }

  t = atof_ieee (input_line_pointer, type, words);
  if (t)
    input_line_pointer = t;

  *sizeP = prec * 2;

  if (! target_big_endian)
    {
      for (i = prec - 1; i >= 0; i--)
	{
	  md_number_to_chars (litP, (valueT) words[i], 2);
	  litP += 2;
	}
    }
  else
    {
      for (i = 0; i < prec; i++)
	{
	  md_number_to_chars (litP, (valueT) words[i], 2);
	  litP += 2;
	}
    }
     
  return NULL;
}

void
md_number_to_chars (buf, val, n)
     char *buf;
     valueT val;
     int n;
{
  if (target_big_endian)
    number_to_chars_bigendian (buf, val, n);
  else
    number_to_chars_littleendian (buf, val, n);
}

/* The only option of the target is -G NUM (see parse_args in as.c):
   data of NUM bytes or fewer is addressed from $gp.  */

int
md_parse_option (c, arg)
     int c;
     char *arg;
{
  switch (c)
    {
    case 'G':
      g_switch_value = atoi (arg);
      g_switch_seen = 1;
      break;

    default:
      return 0;
    }

  return 1;
}



void
mips_init_after_args ()
{
  /* initialize opcodes */
  bfd_mips_num_opcodes = bfd_mips_num_builtin_opcodes;
  mips_opcodes = (struct mips_opcode*) mips_builtin_opcodes;
}

long
md_pcrel_from (fixP)
     fixS *fixP;
{
  if (OUTPUT_FLAVOR != bfd_target_aout_flavour
      && fixP->fx_addsy != (symbolS *) NULL
      && ! S_IS_DEFINED (fixP->fx_addsy))
    {
      /* This makes a branch to an undefined symbol be a branch to the
	 current location.  */
      return 4;
    }

  /* return the address of the delay slot */
  return fixP->fx_size + fixP->fx_where + fixP->fx_frag->fr_address;
}

/* This is called by emit_expr via TC_CONS_FIX_NEW when creating a
   reloc for a cons.  We could use the definition there, except that
   we want to handle 64 bit relocs specially.  */

void
cons_fix_new_mips (frag, where, nbytes, exp)
     fragS *frag;
     int where;
     unsigned int nbytes;
     expressionS *exp;
{
  fixS *f;

#ifndef OBJ_ELF
  /* If we are assembling in 32 bit mode, turn an 8 byte reloc into a
     4 byte reloc.  */
  if (nbytes == 8 && ! mips_64)
    {
      if (target_big_endian)
	where += 4;
      nbytes = 4;
    }
#endif

  /* ps2eeas cannot represent the relocation of a byte (".byte ext").  */
  if (nbytes == 1)
    {
      f = fix_new_exp (frag_now, where, 1, exp, 0, BFD_RELOC_8);
      f->tc_fix_data = 4;
      return;
    }
  /* Nor of 16 bytes; a value known in the second pass is put in place,
     sign extended (".octa x; x = -1").  */
  if (nbytes == 16)
    {
      f = fix_new_exp (frag_now, where, 16, exp, 0, BFD_RELOC_64);
      f->tc_fix_data = 7;
      return;
    }
  if (nbytes != 2 && nbytes != 4 && nbytes != 8)
    as_bad (_("Unsupported reloc size %d"), nbytes);

  f = fix_new_exp (frag_now, where, (int) nbytes, exp, 0,
		   (nbytes == 2
		    ? BFD_RELOC_16
		    : (nbytes == 4 ? BFD_RELOC_32 : BFD_RELOC_64)));
  /* An addend out of range (".word x + 0xffffffffffffffff"; see
     sn_add_const).  */
  if ((exp->X_op == O_symbol || exp->X_op == O_subtract) && exp->X_sn_wide)
    f->fx_sn_wide = 1;
  /* Nor that of %lo or %hi (".word %lo(r)").  */
  if (sn_cons_reloc)
    f->tc_fix_data = 4;
}

/* Sort any unmatched HI16_S relocs so that they immediately precede
   the corresponding LO reloc.  This is called before md_apply_fix and
   tc_gen_reloc.  Unmatched HI16_S relocs can only be generated by
   explicit use of the %hi modifier.  */

void
mips_frob_file ()
{
  /* ps2eeas pairs %hi and %lo relocations so:
     each %lo, in order, takes the first %hi against the same symbol and
     offset that no earlier %lo took, wherever it is, and that %hi goes
     just before it.  Then each %hi left goes just before the first %lo
     against the same symbol and offset; a %hi without one is an
     error.  */
  {
    asection *sec;

    for (sec = stdoutput->sections; sec != NULL; sec = sec->next)
      {
	segment_info_type *seginfo = seg_info (sec);
	fixS *f, **fixes, **tail;
	int *taken, *hi, *late;
	int n, i, j;
	int unpaired = 0;

	if (seginfo == NULL || seginfo->fix_root == NULL)
	  continue;
	n = 0;
	for (f = seginfo->fix_root; f != NULL; f = f->fx_next)
	  n++;
	fixes = (fixS **) xmalloc (n * sizeof (fixS *));
	taken = (int *) xmalloc (n * sizeof (int));
	hi = (int *) xmalloc (n * sizeof (int));
	late = (int *) xmalloc (n * sizeof (int));
	for (f = seginfo->fix_root, i = 0; f != NULL; f = f->fx_next, i++)
	  {
	    fixes[i] = f;
	    taken[i] = 0;
	    hi[i] = -1;
	  }
	for (i = 0; i < n; i++)
	  {
	    f = fixes[i];
	    if (f->fx_r_type != BFD_RELOC_LO16 || f->fx_addsy == NULL)
	      continue;
	    for (j = 0; j < n; j++)
	      if (fixes[j]->fx_r_type == BFD_RELOC_HI16_S
		  && ! taken[j]
		  && fixes[j]->fx_addsy == f->fx_addsy
		  && fixes[j]->fx_offset == f->fx_offset)
		break;
	    if (j < n)
	      {
		taken[j] = 1;
		hi[i] = j;
	      }
	  }
	/* For a %hi left, TAKEN becomes 2 and LATE is the index of the
	   %lo it goes before.  */
	for (j = 0; j < n; j++)
	  {
	    if (fixes[j]->fx_r_type != BFD_RELOC_HI16_S || taken[j])
	      continue;
	    for (i = 0; i < n; i++)
	      if (fixes[i]->fx_r_type == BFD_RELOC_LO16
		  && fixes[i]->fx_addsy == fixes[j]->fx_addsy
		  && fixes[i]->fx_offset == fixes[j]->fx_offset)
		break;
	    if (i < n)
	      {
		taken[j] = 2;
		late[j] = i;
	      }
	    /* Not one of a symbol known only later to be a constant
	       ("lui $2,%hi(x); x=3"), nor one put in place in the second
	       pass ("lui $2,%hi(x * 2)"), nor one of a register, which
	       cannot be represented ("lui $2,%hi($3)").  */
	    else if (! unpaired
		     && fixes[j]->tc_fix_data != 4
		     && ! (fixes[j]->fx_addsy != NULL
			   && (S_GET_SEGMENT (fixes[j]->fx_addsy)
			       == absolute_section
			       || S_GET_SEGMENT (fixes[j]->fx_addsy)
				  == reg_section)))
	      {
		/* Reported once for the section, at the line of its
		   last fixup, once its relocations are written.  */
		sn_at (SN_WRITE, sec, ~ (valueT) 0);
		as_bad_where (fixes[n - 1]->fx_file, fixes[n - 1]->fx_line,
			      _("Could not pair all HI relocs with LOs"));
		sn_at_none ();
		unpaired = 1;
	      }
	  }
	tail = &seginfo->fix_root;
	for (i = 0; i < n; i++)
	  {
	    if (taken[i])
	      continue;
	    if (hi[i] >= 0)
	      {
		*tail = fixes[hi[i]];
		tail = &(*tail)->fx_next;
	      }
	    for (j = 0; j < n; j++)
	      if (taken[j] == 2 && late[j] == i)
		{
		  *tail = fixes[j];
		  tail = &(*tail)->fx_next;
		}
	    *tail = fixes[i];
	    seginfo->fix_tail = fixes[i];
	    tail = &(*tail)->fx_next;
	  }
	*tail = NULL;
	free (fixes);
	free (taken);
	free (hi);
	free (late);
      }
  }
}

/* Only the relocations of the C++ vtable entries are kept even if
   their value is known.  */

/*ARGSUSED*/
int
mips_force_relocation (fixp)
     fixS *fixp;
{
  if (fixp->fx_r_type == BFD_RELOC_VTABLE_INHERIT
      || fixp->fx_r_type == BFD_RELOC_VTABLE_ENTRY)
    return 1;

  return 0;
}

/* Apply a fixup to the object file.  */

int
md_apply_fix (fixP, valueP)
     fixS *fixP;
     valueT *valueP;
{
  unsigned char *buf;
  long insn, value;

  /* ps2eeas puts the value of a fixup it cannot represent in place in
     its second pass; if that is not a constant, it is an error (but
     for a floating point value, see sn_absolute_fix); so is an
     expression of symbols not known then ("lui $2,%hi(-x)").  */
  if ((((fixP->tc_fix_data >= 4 && fixP->tc_fix_data <= 6)
	|| (fixP->fx_addsy == NULL && ! fixP->fx_pcrel))
       && fixP->fx_sn_typed == 2 && ! fixP->fx_tcbit)
      || fixP->fx_sn_bad)
    {
      sn_bad_fixup (fixP);
      fixP->fx_done = 1;
      return 1;
    }

  if (fixP->fx_addsy == NULL && ! fixP->fx_pcrel
      && sn_absolute_fix (fixP, (offsetT) *valueP))
    return 1;

  if (fixP->tc_fix_data == 7 && (fixP->fx_addsy != NULL || fixP->fx_pcrel))
    {
      sn_bad_fixup (fixP);
      fixP->fx_done = 1;
      return 1;
    }

  /* A fixup ps2eeas cannot represent is an error, but for data, whose
     value known in the second pass is put in place as it is.  */
  if ((fixP->tc_fix_data == 4
       && ! (fixP->fx_addsy == NULL && ! fixP->fx_pcrel
	     && (fixP->fx_r_type == BFD_RELOC_16
		 || fixP->fx_r_type == BFD_RELOC_32
		 || fixP->fx_r_type == BFD_RELOC_64
		 || fixP->fx_r_type == BFD_RELOC_MIPS15_S3)))
      || fixP->tc_fix_data == 5 || fixP->tc_fix_data == 6)
    {
      sn_bad_fixup (fixP);
      fixP->fx_done = 1;
      return 1;
    }

  assert (fixP->fx_size == 4
	  || fixP->fx_r_type == BFD_RELOC_16
	  || fixP->fx_r_type == BFD_RELOC_64
	  || fixP->fx_r_type == BFD_RELOC_VTABLE_INHERIT
	  || fixP->fx_r_type == BFD_RELOC_VTABLE_ENTRY);

  value = *valueP;

  /* If we aren't adjusting this fixup to be against the section
     symbol, we need to adjust the value.  */
#ifdef OBJ_ELF
  if (fixP->fx_addsy != NULL && OUTPUT_FLAVOR == bfd_target_elf_flavour)
    if (S_IS_WEAK (fixP->fx_addsy)
        || (fixP->fx_addsy->sy_used_in_reloc
            && (bfd_get_section_flags (stdoutput,
                                       S_GET_SEGMENT (fixP->fx_addsy))
                & SEC_LINK_ONCE != 0)
               || !strncmp (segment_name (S_GET_SEGMENT (fixP->fx_addsy)),
                            ".gnu.linkonce",
                            sizeof (".gnu.linkonce") - 1)))

      {
        value -= S_GET_VALUE (fixP->fx_addsy);
        if (value != 0 && ! fixP->fx_pcrel)
          {
            /* In this case, the bfd_install_relocation routine will
               incorrectly add the symbol value back in.  We just want
               the addend to appear in the object file.  */
            value -= S_GET_VALUE (fixP->fx_addsy);
          }
      }
#endif


  fixP->fx_addnumber = value;	/* Remember value for tc_gen_reloc */

  if (fixP->fx_addsy == NULL && ! fixP->fx_pcrel)
    fixP->fx_done = 1;

  switch (fixP->fx_r_type)
    {
    case BFD_RELOC_MIPS_JMP:
      /* ps2eeas wants a target that is a symbol plus a multiple of four
	 (not less than 0), and a symbol known only later to be absolute
	 is a relocation it cannot represent.  */
      if (fixP->tc_fix_data != 4)
	{
	  if (fixP->fx_addsy == NULL)
	    sn_bad_fixup (fixP);
	  else if ((offsetT) fixP->fx_offset < 0 || (fixP->fx_offset & 3) != 0)
	    as_bad_where (fixP->fx_file, fixP->fx_line,
			  _("Value out of range"));
	}
      /* Fall through.  */
    case BFD_RELOC_HI16:
    case BFD_RELOC_HI16_S:
    case BFD_RELOC_MIPS_GPREL:
    case BFD_RELOC_MIPS_LITERAL:
    case BFD_RELOC_MIPS_CALL16:
    case BFD_RELOC_MIPS_GOT16:
    case BFD_RELOC_MIPS_GPREL32:
    case BFD_RELOC_MIPS_GOT_HI16:
    case BFD_RELOC_MIPS_GOT_LO16:
    case BFD_RELOC_MIPS_CALL_HI16:
    case BFD_RELOC_MIPS_CALL_LO16:
      /* (A jump to a symbol less "." is left to tc_gen_reloc.)  */
      if (fixP->fx_pcrel && fixP->fx_r_type != BFD_RELOC_MIPS_JMP)
	as_bad_where (fixP->fx_file, fixP->fx_line,
		      _("Invalid PC relative reloc"));
      /* Nothing needed to do. The value comes from the reloc entry */
      break;

    case BFD_RELOC_MIPS15_S3:
      /* ps2eeas puts the addend of a vcallms address in place as it is,
	 not divided by 8 as BFD would, and it must fit the 15 bits.  */
      if (fixP->fx_addsy != NULL)
	{
	  offsetT off = fixP->fx_offset;

	  if (off < 0 || off > OP_MASK_VCALLMS)
	    as_bad_where (fixP->fx_file, fixP->fx_line,
			  _("Value out of range"));
	  buf = (unsigned char *) (fixP->fx_where
				   + fixP->fx_frag->fr_literal);
	  insn = bfd_getl32 (buf);
	  insn &= ~(OP_MASK_VCALLMS << OP_SH_VCALLMS);
	  insn |= (off & OP_MASK_VCALLMS) << OP_SH_VCALLMS;
	  bfd_putl32 ((bfd_vma) insn, buf);
	  /* Leave BFD nothing to add.  */
	  fixP->fx_addnumber = ((fixP->fx_addsy->bsym->flags & BSF_SECTION_SYM)
				|| ! S_IS_DEFINED (fixP->fx_addsy)
				? 0 : - (long) S_GET_VALUE (fixP->fx_addsy));
	}
      /* An address known in the second pass, as one in the first (see
	 mips_ip); not another expression ("~$1"), an error.  */
      else if (! fixP->fx_pcrel && fixP->fx_sn_typed != 2)
	{
	  offsetT v = (offsetT) *valueP;

	  if (v < 0 || v > 0x3ffff)
	    as_bad_where (fixP->fx_file, fixP->fx_line,
			  _("Value out of range"));
	  buf = (unsigned char *) (fixP->fx_where
				   + fixP->fx_frag->fr_literal);
	  insn = bfd_getl32 (buf);
	  insn &= ~(OP_MASK_VCALLMS << OP_SH_VCALLMS);
	  insn |= ((v >> 3) & OP_MASK_VCALLMS) << OP_SH_VCALLMS;
	  bfd_putl32 ((bfd_vma) insn, buf);
	}
      break;

    case BFD_RELOC_PCREL_HI16_S:
      /* The addend for this is tricky if it is internal, so we just
	 do everything here rather than in bfd_install_relocation.  */
      if ((fixP->fx_addsy->bsym->flags & BSF_SECTION_SYM) == 0)
	{
	  /* For an external symbol adjust by the address to make it
	     pcrel_offset.  We use the address of the RELLO reloc
	     which follows this one.  */
	  value += (fixP->fx_next->fx_frag->fr_address
		    + fixP->fx_next->fx_where);
	}
      if (value & 0x8000)
	value += 0x10000;
      value >>= 16;
      buf = (unsigned char *) fixP->fx_frag->fr_literal + fixP->fx_where;
      if (target_big_endian)
	buf += 2;
      md_number_to_chars (buf, value, 2);
      break;

    case BFD_RELOC_PCREL_LO16:
      /* The addend for this is tricky if it is internal, so we just
	 do everything here rather than in bfd_install_relocation.  */
      if ((fixP->fx_addsy->bsym->flags & BSF_SECTION_SYM) == 0)
	value += fixP->fx_frag->fr_address + fixP->fx_where;
      buf = (unsigned char *) fixP->fx_frag->fr_literal + fixP->fx_where;
      if (target_big_endian)
	buf += 2;
      md_number_to_chars (buf, value, 2);
      break;

    case BFD_RELOC_64:
      /* This is handled like BFD_RELOC_32, but we output a sign
         extended value if we are only 32 bits.  */
      if (fixP->fx_done)
	{
	  /* ps2eeas: all 64 bits of the value (VALUE has 32), sign
	     extended in 16 bytes, but for the high 64 bits of a big
	     constant.  */
	  if (fixP->fx_size == 16 && fixP->fx_sn_float)
	    {
	      unsigned int w[4];
	      int i;

	      /* A floating point value known in the second pass: the
		 words of its integer part, as in the first pass.  */
	      if (! sn_float_words (fixP->fx_sn_fval, w))
		{
		  as_bad_where (fixP->fx_file, fixP->fx_line,
				_("Value out of range"));
		  memset (w, 0, sizeof w);
		}
	      for (i = 0; i < 4; i++)
		md_number_to_chars (fixP->fx_frag->fr_literal + fixP->fx_where
				    + 4 * (target_big_endian ? 3 - i : i),
				    (valueT) w[i], 4);
	    }
	  else if (fixP->fx_size == 16)
	    {
	      md_number_to_chars (fixP->fx_frag->fr_literal + fixP->fx_where,
				  *valueP, 8);
	      md_number_to_chars (fixP->fx_frag->fr_literal + fixP->fx_where
				  + 8,
				  (fixP->fx_sn_big
				   ? (valueT) fixP->fx_sn_value_high
				   : (offsetT) *valueP < 0 ? -1 : 0), 8);
	    }
	  else if (8 <= sizeof (valueT))
	    md_number_to_chars (fixP->fx_frag->fr_literal + fixP->fx_where,
				*valueP, 8);
	  else
	    {
	      long w1, w2;
	      long hiv;

	      w1 = w2 = fixP->fx_where;
	      if (target_big_endian)
		w1 += 4;
	      else
		w2 += 4;
	      md_number_to_chars (fixP->fx_frag->fr_literal + w1, value, 4);
	      if ((value & 0x80000000) != 0)
		hiv = 0xffffffff;
	      else
		hiv = 0;
	      md_number_to_chars (fixP->fx_frag->fr_literal + w2, hiv, 4);
	    }
	}
      break;

    case BFD_RELOC_32:
      /* If we are deleting this reloc entry, we must fill in the
	 value now.  This can happen if we have a .word which is not
	 resolved when it appears but is later defined.  */
      if (fixP->fx_done)
	md_number_to_chars (fixP->fx_frag->fr_literal + fixP->fx_where,
			    value, 4);
      break;

    case BFD_RELOC_16:
      /* If we are deleting this reloc entry, we must fill in the
         value now.  */
      assert (fixP->fx_size == 2);
      if (fixP->fx_done)
	md_number_to_chars (fixP->fx_frag->fr_literal + fixP->fx_where,
			    value, 2);
      break;

    case BFD_RELOC_LO16:
      /* When handling an embedded PIC switch statement, we can wind
	 up deleting a LO16 reloc.  See the 'o' case in mips_ip.  */
      if (fixP->fx_done)
	{
	  if (value < -0x8000 || value > 0x7fff)
	    as_bad_where (fixP->fx_file, fixP->fx_line,
			  _("relocation overflow"));
	  buf = (unsigned char *) fixP->fx_frag->fr_literal + fixP->fx_where;
	  if (target_big_endian)
	    buf += 2;
	  md_number_to_chars (buf, value, 2);
	}
      break;

    case BFD_RELOC_16_PCREL_S2:
      /*
       * We need to save the bits in the instruction since fixup_segment()
       * might be deleting the relocation entry (i.e., a branch within
       * the current segment).
       */
      /* A branch to an odd address is reported by ps2eeas only as a
	 relocation it cannot represent; to a label off a word boundary
	 the displacement is divided toward zero (".byte 1; x = .; b
	 x").  */
      value /= 4;

      /* update old instruction data */
      buf = (unsigned char *) (fixP->fx_where + fixP->fx_frag->fr_literal);
      if (target_big_endian)
	insn = (buf[0] << 24) | (buf[1] << 16) | (buf[2] << 8) | buf[3];
      else
	insn = (buf[3] << 24) | (buf[2] << 16) | (buf[1] << 8) | buf[0];

      if (value >= -0x8000 && value < 0x8000)
	insn |= value & 0xffff;
      else if (fixP->fx_no_overflow || fixP->fx_addsy == NULL
	       || S_GET_SEGMENT (fixP->fx_addsy) == absolute_section)
	;
      else
	{
	  /* The branch offset is too large.  If this is an
             unconditional branch, we can convert it to an absolute
             jump instruction.  */
	  if (fixP->fx_done
	      && fixP->fx_frag->fr_address >= text_section->vma
	      && (fixP->fx_frag->fr_address
		  < text_section->vma + text_section->_raw_size)
	      && ((insn & 0xffff0000) == 0x10000000	 /* beq $0,$0 */
		  || (insn & 0xffff0000) == 0x04010000	 /* bgez $0 */
		  || (insn & 0xffff0000) == 0x04110000)) /* bgezal $0 */
	    {
	      if ((insn & 0xffff0000) == 0x04110000)	 /* bgezal $0 */
		insn = 0x0c000000;	/* jal */
	      else
		insn = 0x08000000;	/* j */
	      fixP->fx_r_type = BFD_RELOC_MIPS_JMP;
	      fixP->fx_done = 0;
	      fixP->fx_addsy = section_symbol (text_section);
	      fixP->fx_addnumber = (value << 2) + md_pcrel_from (fixP);
	    }
	  else
	    {
	      /* FIXME.  It would be possible in principle to handle
                 conditional branches which overflow.  They could be
                 transformed into a branch around a jump.  This would
                 require setting up variant frags for each different
                 branch type.  The native MIPS assembler attempts to
                 handle these cases, but it appears to do it
                 incorrectly.  */
	      as_bad_where (fixP->fx_file, fixP->fx_line,
			    _("Branch out of range"));
	    }
	}

      md_number_to_chars ((char *) buf, (valueT) insn, 4);
      break;

    case BFD_RELOC_VTABLE_INHERIT:
      fixP->fx_done = 0;
      if (fixP->fx_addsy
          && !S_IS_DEFINED (fixP->fx_addsy)
          && !S_IS_WEAK (fixP->fx_addsy))
        S_SET_WEAK (fixP->fx_addsy);
      break;

    case BFD_RELOC_VTABLE_ENTRY:
      fixP->fx_done = 0;
      break;

    default:
      internalError ();
    }

  return 1;
}

/* ps2eeas: a fixup against a symbol set later to a floating point
   value, or whose value is one (".word x - 1.5; x = 2"), is noted in
   fx_tcbit (see sn_absolute_fix).  */

void
mips_sn_validate_fix (fixP)
     fixS *fixP;
{
  if ((fixP->fx_addsy != NULL && fixP->fx_addsy->sn_float)
      || fixP->fx_sn_float)
    fixP->fx_tcbit = 1;
}

/* The fixup FIXP of li (lui and ori), la and the like (lui with %hi
   adjusted and the low part) or .byte, whose symbol was known only in
   the second pass to be absolute, with the value VALUE: put the value
   in place, with the messages of ps2eeas; 0 for another fixup.  */

static int
sn_absolute_fix (fixP, value)
     fixS *fixP;
     offsetT value;
{
  int li = fixP->tc_fix_data == 6;
  int fl = fixP->fx_tcbit;
  int in32;
  char *buf = fixP->fx_frag->fr_literal + fixP->fx_where;
  valueT field;

  switch (fixP->fx_r_type)
    {
    case BFD_RELOC_HI16:
    case BFD_RELOC_HI16_S:
      if (! li)
	{
	  if (fixP->fx_r_type == BFD_RELOC_HI16)
	    return 0;
	  /* la: %hi adjusted for the sign of the low part; the warning
	     is for the upper half before that ("la $2,x; x=50000").  */
	  field = ((value + 0x8000) >> 16) & 0xffff;
	  in32 = (value >= -(offsetT) 0x80000000
		  && value <= (offsetT) 0xffffffff);
	  if (in32 && (((int) value >> 16) == 0 || ((int) value >> 16) == -1))
	    as_warn_where (fixP->fx_file, fixP->fx_line,
			   _("Patching high word with zero, would a 16 bit \
instruction be better here ?"));
	  /* (write.c has checked the range of 32 bits; from 0xffff8000
	     the field wraps to 0, the %lo half is out of range.)  */
	  if (fl)
	    as_bad_where (fixP->fx_file, fixP->fx_line,
			  _("Cannot perform operation on a floating point \
value"));
	  break;
	}
      /* li: the upper half as it is.  */
      if (fl)
	as_bad_where (fixP->fx_file, fixP->fx_line,
		      _("Can only shift integer values"));
      else if (value < 0 || value > (offsetT) 0xffffffff)
	as_bad_where (fixP->fx_file, fixP->fx_line, _("Value out of range"));
      field = (value >> 16) & 0xffff;
      break;

    case BFD_RELOC_LO16:
      /* The immediate of sub and the like with %lo or %hi, negated
	 (see sn_imm_macro).  */
      if (fixP->tc_fix_data == 5)
	{
	  if (value < -0x8000 || value > 0x7fff)
	    as_bad_where (fixP->fx_file, fixP->fx_line,
			  _("Value out of range"));
	  field = value & 0xffff;
	  break;
	}
      if (fl)
	as_bad_where (fixP->fx_file, fixP->fx_line,
		      (li
		       ? _("Cannot perform bitwise operation on a floating \
point value")
		       : _("Cannot perform operation on a floating point \
value")));
      /* The low half of an address (write.c leaves its range): taken
	 as negative, of a value of 32 bits as signed ("la $2,x;
	 x=0x80008000" is out of range, "x=0x100000000" is not).  */
      else if (! li && (value & 0x8000) != 0
	       && (value < -(offsetT) 0x80000000
		   || value > (offsetT) 0x7fffffff))
	as_bad_where (fixP->fx_file, fixP->fx_line, _("Value out of range"));
      field = value & 0xffff;
      break;

    case BFD_RELOC_MIPS_GPREL:
      /* $gp relative, to a symbol known only later to be a constant
	 (".lcomm x,4; la $2,x; x=3").  */
      sn_bad_fixup (fixP);
      fixP->fx_done = 1;
      return 1;

    case BFD_RELOC_8:
      /* (write.c has checked the range.)  */
      if (fixP->tc_fix_data != 4)
	return 0;
      *buf = (char) value;
      fixP->fx_done = 1;
      fixP->fx_no_overflow = 1;
      return 1;

    default:
      return 0;
    }
  if (target_big_endian)
    buf += 2;
  md_number_to_chars (buf, field, 2);
  fixP->fx_done = 1;
  fixP->fx_no_overflow = 1;
  return 1;
}

#if 0
void
printInsn (oc)
     unsigned long oc;
{
  const struct mips_opcode *p;
  int treg, sreg, dreg, shamt;
  short imm;
  const char *args;
  int i;

  for (i = 0; i < NUMOPCODES; ++i)
    {
      p = &mips_opcodes[i];
      if (((oc & p->mask) == p->match) && (p->pinfo != INSN_MACRO))
	{
	  printf ("%08lx %s\t", oc, p->name);
	  treg = (oc >> 16) & 0x1f;
	  sreg = (oc >> 21) & 0x1f;
	  dreg = (oc >> 11) & 0x1f;
	  shamt = (oc >> 6) & 0x1f;
	  imm = oc;
	  for (args = p->args;; ++args)
	    {
	      switch (*args)
		{
		case '\0':
		  printf ("\n");
		  break;

		case ',':
		case '(':
		case ')':
		  printf ("%c", *args);
		  continue;

		case 'r':
		  assert (treg == sreg);
		  printf ("$%d,$%d", treg, sreg);
		  continue;

		case 'd':
		case 'G':
		  printf ("$%d", dreg);
		  continue;

		case 't':
		case 'E':
		  printf ("$%d", treg);
		  continue;

		case 'k':
		  printf ("0x%x", treg);
		  continue;

		case 'b':
		case 's':
		  printf ("$%d", sreg);
		  continue;

		case 'a':
		  printf ("0x%08lx", oc & 0x1ffffff);
		  continue;

		case 'i':
		case 'j':
		case 'o':
		case 'u':
		  printf ("%d", imm);
		  continue;

		case '<':
		case '>':
		  printf ("$%d", shamt);
		  continue;

		default:
		  internalError ();
		}
	      break;
	    }
	  return;
	}
    }
  printf (_("%08lx  UNDEFINED\n"), oc);
}
#endif

/* Align the current frag to a given power of two.  The MIPS assembler
   also automatically adjusts any preceding label.  */

static void
mips_align (to, fill, label)
     int to;
     int fill;
     symbolS *label;
{
  mips_emit_delays (false);
  frag_align (to, fill, 0);
  record_alignment (now_seg, to);
  /* Not a label set with "=" since ("x: x = 3").  */
  if (label != NULL && S_GET_SEGMENT (label) == now_seg)
    {
      label->sy_frag = frag_now;
      S_SET_VALUE (label, (valueT) frag_now_fix ());
    }
}

/* The last label defined (see mips_define_label).  */

static symbolS *sn_last_label;

/* The label .align moves to the aligned address: for ps2eeas the last
   label defined, if it is in the current section and nothing has been
   put after it (whatever directives came between, ".set noreorder" or
   ".data" and ".text").  */

static symbolS *
sn_label_to_align ()
{
  symbolS *label = sn_last_label;

  if (label != NULL && S_GET_SEGMENT (label) == now_seg
      && label->sy_frag == frag_now
      && S_GET_VALUE (label) == (valueT) frag_now_fix ())
    return label;
  return NULL;
}

/* .p2align and .balign move that label too: mips_sn_before_align
   finds it, mips_sn_align_label moves it after the alignment.  */

static symbolS *sn_align_label;

void
mips_sn_before_align ()
{
  sn_align_label = sn_label_to_align ();
}

void
mips_sn_align_label ()
{
  if (sn_align_label != NULL)
    {
      sn_align_label->sy_frag = frag_now;
      S_SET_VALUE (sn_align_label, (valueT) frag_now_fix ());
      sn_note_label ();
    }
}

/* Align to a given power of two.  .align 0 turns off the automatic
   alignment used by the data creating pseudo-ops.  */

static void
s_align (x)
     int x;
{
  register int temp;
  register long temp_fill;

  /*

    o  Note that the assembler pulls down any immediately preceeding label
       to the aligned address.
    o  It's not documented but auto alignment is reinstated by
       a .align pseudo instruction.
    o  Note also that after auto alignment is turned off the mips assembler
       issues an error on attempt to assemble an improperly aligned data item.
       We don't.

    */

  temp = get_absolute_expression ();
  /* ps2eeas aligns to the 32-bit 1 << TEMP, the count taken modulo 32;
     more than 32768 bytes (or a negative number) is an error.  */
  temp &= 31;
  if (temp >= 16)
    {
      as_bad (_("Alignment boundary %d too large"),
	      (int) ((unsigned int) 1 << temp));
      discard_rest_of_line ();
      return;
    }
  if (*input_line_pointer == ',')
    {
      input_line_pointer++;
      temp_fill = get_absolute_expression ();
    }
  else
    temp_fill = 0;
  if (temp)
    {
      auto_align = 1;
      mips_align (temp, (int) temp_fill, sn_label_to_align ());
    }
  else
    {
      auto_align = 0;
    }

  demand_empty_rest_of_line ();
}

void
mips_flush_pending_output ()
{
  mips_emit_delays (false);
  mips_clear_insn_labels ();
}

static void
s_change_sec (sec)
     int sec;
{
  segT seg;

#ifdef OBJ_ELF
  /* The ELF backend needs to know that we are changing sections, so
     that .previous works correctly.  We could do something like check
     for a obj_section_change_hook macro, but that might be confusing
     as it would not be appropriate to use it in the section changing
     functions in read.c, since obj-elf.c intercepts those.  FIXME:
     This should be cleaner, somehow.  */
  obj_elf_section_change_hook ();
#endif

  mips_emit_delays (false);
  /* ps2eeas takes no subsection (".bss 1" has text after it).  */
  switch (sec)
    {
    case 't':
      s_text (0);
      break;
    case 'd':
      s_data (0);
      break;
    case 'b':
      subseg_set (bss_section, (subsegT) 0);
      demand_empty_rest_of_line ();
      break;

    case 'r':
      if (USE_GLOBAL_POINTER_OPT)
	{
	  seg = subseg_new (RDATA_SECTION_NAME,
			    (subsegT) 0);
	  if (OUTPUT_FLAVOR == bfd_target_elf_flavour)
	    {
	      bfd_set_section_flags (stdoutput, seg,
				     (SEC_ALLOC
				      | SEC_LOAD
				      | SEC_READONLY
				      | SEC_RELOC
				      | SEC_DATA));
	      if (strcmp (TARGET_OS, "elf") != 0)
		bfd_set_section_alignment (stdoutput, seg, 4);
	    }
	  demand_empty_rest_of_line ();
	}
      else
	{
	  as_bad (_("No read only data section in this object file format"));
	  demand_empty_rest_of_line ();
	  return;
	}
      break;

    case 's':
      if (USE_GLOBAL_POINTER_OPT)
	{
	  seg = subseg_new (".sdata", (subsegT) 0);
	  if (OUTPUT_FLAVOR == bfd_target_elf_flavour)
	    {
	      bfd_set_section_flags (stdoutput, seg,
				     SEC_ALLOC | SEC_LOAD | SEC_RELOC
				     | SEC_DATA);
	      if (strcmp (TARGET_OS, "elf") != 0)
		bfd_set_section_alignment (stdoutput, seg, 4);
	    }
	  demand_empty_rest_of_line ();
	  break;
	}
      else
	{
	  as_bad (_("Global pointers not supported; recompile -G 0"));
	  demand_empty_rest_of_line ();
	  return;
	}

    case 'S':
      seg = subseg_new (".sbss", (subsegT) 0);
      bfd_set_section_flags (stdoutput, seg, SEC_ALLOC);
      seg_info (seg)->bss = 1;
      demand_empty_rest_of_line ();
      break;

    case '4':
    case '8':
      /* ps2eeas's .lit4 and .lit8: small data aligned to 4 and 8
	 bytes.  */
      seg = subseg_new (sec == '4' ? ".lit4" : ".lit8", (subsegT) 0);
      bfd_set_section_flags (stdoutput, seg,
			     SEC_ALLOC | SEC_LOAD | SEC_RELOC | SEC_DATA);
      record_alignment (seg, sec == '4' ? 2 : 3);
      demand_empty_rest_of_line ();
      break;
    }

  auto_align = 1;
}

void
mips_enable_auto_align ()
{
  auto_align = 1;
}

static void
s_cons (log_size)
     int log_size;
{
  symbolS *label;

  label = insn_labels != NULL ? insn_labels->label : NULL;
  mips_emit_delays (false);
  if (log_size > 0 && auto_align)
    mips_align (log_size, 0, label);
  mips_clear_insn_labels ();
  cons (1 << log_size);
}

static void
s_float_cons (type)
     int type;
{
  symbolS *label;

  label = insn_labels != NULL ? insn_labels->label : NULL;

  mips_emit_delays (false);

  if (auto_align)
    if (type == 'd')
      mips_align (3, 0, label);
    else
      mips_align (2, 0, label);

  mips_clear_insn_labels ();

  float_cons (type);
}

/* Handle .globl.  We need to override it because on Irix 5 you are
   permitted to say
       .globl foo .text
   where foo is an undefined symbol, to mean that foo should be
   considered to be the address of a function.  */

static void
s_mips_globl (x)
     int x;
{
  char *name;
  int c;
  symbolS *symbolP;

  name = input_line_pointer;
  if (! is_name_beginner ((unsigned char) *name))
    {
      as_bad (_("Illegal name specified"));
      discard_rest_of_line ();
      return;
    }
  c = get_symbol_end ();
  symbolP = symbol_find_or_make (name);
  *input_line_pointer = c;
  SKIP_WHITESPACE ();

  /* ps2eeas takes a second name after blanks, which is only made a
     symbol (a section's name, or that of one of its usual sections,
     names nothing new).  */
  if (! is_end_of_line[(unsigned char) *input_line_pointer])
    {
      char *second = input_line_pointer;

      if (! is_name_beginner ((unsigned char) *second))
	{
	  as_bad (_("Illegal name specified"));
	  discard_rest_of_line ();
	  return;
	}
      c = get_symbol_end ();
      if (bfd_get_section_by_name (stdoutput, second) == NULL
	  && ! sn_usual_section (second))
	symbol_find_or_make (second);
      *input_line_pointer = c;
    }

  S_SET_EXTERNAL (symbolP);
  symbolP->sn_globl_seen = 1;
  demand_empty_rest_of_line ();
}

static void
s_option (x)
     int x;
{
  /* ps2eeas knows only the PIC options, which it does not support, and
     ignores the rest of the line.  */
  if (strncasecmp (input_line_pointer, "pic", 3) == 0)
    as_bad (_("PIC mode not supported"));
  else
    as_bad (_("Unrecognised option"));
  discard_rest_of_line ();
}

/* This structure is used to hold a stack of .set values.  */

struct mips_option_stack
{
  struct mips_option_stack *next;
  struct mips_set_options options;
};

static struct mips_option_stack *mips_opts_stack;

/* Handle the .set pseudo-op.  */

static void
s_mipsset (x)
     int x;
{
  char *name = input_line_pointer, ch;

  while (!is_end_of_line[(unsigned char) *input_line_pointer])
    input_line_pointer++;
  ch = *input_line_pointer;
  *input_line_pointer = '\0';

  if (strcmp (name, "reorder") == 0)
    {
      if (mips_opts.noreorder && prev_nop_frag != NULL)
	{
	  /* If we still have pending nops, we can discard them.  The
	     usual nop handling will insert any that are still
	     needed. */
	  prev_nop_frag->fr_fix -= (prev_nop_frag_holds
				    * 4);
	  prev_nop_frag = NULL;
	}
      mips_opts.noreorder = 0;
    }
  else if (strcmp (name, "noreorder") == 0)
    {
      mips_emit_delays (true);
      mips_opts.noreorder = 1;
      mips_any_noreorder = 1;
      sn_noreorder_seen = 1;
    }
  else if (strcmp (name, "at") == 0)
    {
      mips_opts.noat = 0;
    }
  else if (strcmp (name, "noat") == 0)
    {
      mips_opts.noat = 1;
    }
  else if (strcmp (name, "macro") == 0)
    {
      mips_opts.warn_about_macros = 0;
      sn_nomacro_since_insn = 0;
    }
  else if (strcmp (name, "nomacro") == 0)
    {
      mips_opts.warn_about_macros = 1;
    }
  else if (strcmp (name, "move") == 0 || strcmp (name, "novolatile") == 0)
    {
      mips_opts.nomove = 0;
    }
  else if (strcmp (name, "nomove") == 0 || strcmp (name, "volatile") == 0)
    {
      mips_opts.nomove = 1;
    }
  /* ps2eeas: no branch optimisation, nor a change of the ISA: "mips0"
     to "mips4" are taken for a name with text after it.  */
  else if (strcmp (name, "bopt") == 0)
    as_bad (_("Branch optimisation not supportee"));
  else if (strcmp (name, "nobopt") == 0)
    {
      mips_opts.nobopt = 1;
    }
  else if (strncmp (name, "mips", 4) == 0)
    {
      if (name[4] >= '0' && name[4] <= '4' && name[5] == '\0')
	as_bad (_("Unexpected text at end of line"));
      else
	as_bad (_("Unrecognised mips version"));
    }
  else if (strcmp (name, "autoextend") == 0)
    ;
  else if (strcmp (name, "noautoextend") == 0)
    ;
  else if (strcmp (name, "push") == 0)
    {
      struct mips_option_stack *s;

      s = (struct mips_option_stack *) xmalloc (sizeof *s);
      s->next = mips_opts_stack;
      s->options = mips_opts;
      mips_opts_stack = s;
    }
  else if (strcmp (name, "pop") == 0)
    {
      struct mips_option_stack *s;

      s = mips_opts_stack;
      if (s == NULL)
	as_bad (_(".set pop with no .set push"));
      else
	{
	  /* If we're changing the reorder mode we need to handle
             delay slots correctly.  */
	  if (s->options.noreorder && ! mips_opts.noreorder)
	    mips_emit_delays (true);
	  else if (! s->options.noreorder && mips_opts.noreorder)
	    {
	      if (prev_nop_frag != NULL)
		{
		  prev_nop_frag->fr_fix -= (prev_nop_frag_holds
					    * 4);
		  prev_nop_frag = NULL;
		}
	    }

	  mips_opts = s->options;
	  mips_opts_stack = s->next;
	  free (s);
	}
    }
  else
    {
      as_bad (_("Unrecognised option in .set directive"));
    }
  *input_line_pointer = ch;
  demand_empty_rest_of_line ();
}

/* ps2eeas has the directives of SVR4 PIC code, .cpload, .cprestore,
   .gpword, .cpadd and .abicalls (WHICH, from 0), but does not
   implement them: it stops at one.  */

static void
s_sn_pic (which)
     int which;
{
  static const char *const names[] =
  {
    "cpload", "cprestore", "gpword", "cpadd", "abicalls"
  };

  /* It stops there, writing nothing.  */
  as_bad (_(".%s not implemented"), names[which]);
  sn_abort ();
}

/* Handle the .weakext pseudo-op as defined in Kane and Heinrich.
 */

static void
s_mips_weakext (ignore)
     int ignore;
{
  char *name;
  int c;
  symbolS *symbolP;
  expressionS exp;

  /* ps2eeas wants a name, then possibly another after a comma or
     blanks.  */
  name = input_line_pointer;
  if (! is_name_beginner ((unsigned char) *name))
    {
      as_bad (_("Illegal name specified"));
      discard_rest_of_line ();
      return;
    }
  c = get_symbol_end ();
  symbolP = symbol_find_or_make (name);
  *input_line_pointer = c;

  SKIP_WHITESPACE ();

  if (! is_end_of_line[(unsigned char) *input_line_pointer])
    {
      char *second;

      if (*input_line_pointer == ',')
	{
	  ++input_line_pointer;
	  SKIP_WHITESPACE ();
	}
      second = input_line_pointer;
      if (! is_name_beginner ((unsigned char) *second))
	{
	  as_bad (_("Illegal name specified"));
	  discard_rest_of_line ();
	  return;
	}
      if (S_IS_DEFINED (symbolP))
	{
	  as_bad ("Ignoring attempt to redefine symbol `%s'.",
		  S_GET_NAME (symbolP));
	  discard_rest_of_line ();
	  return;
	}
      c = get_symbol_end ();
      memset (&exp, 0, sizeof exp);
      exp.X_op = O_symbol;
      exp.X_add_symbol = symbol_find_or_make (second);
      *input_line_pointer = c;
      symbolP->sy_value = exp;
    }
  /* It leaves a common symbol as it is.  */
  if (! S_IS_COMMON (symbolP))
    S_SET_WEAK (symbolP);

  demand_empty_rest_of_line ();
}

/* ps2eeas's .xdef makes global each of the names after it, separated
   by commas or blanks.  */

static void
s_sn_xdef (ignore)
     int ignore;
{
  do
    {
      char *name = input_line_pointer;
      symbolS *symbolP;
      int c;

      if (! is_name_beginner ((unsigned char) *name))
	{
	  as_bad (_("Illegal name specified"));
	  discard_rest_of_line ();
	  return;
	}
      c = get_symbol_end ();
      symbolP = symbol_find_or_make (name);
      *input_line_pointer = c;
      S_SET_EXTERNAL (symbolP);
      symbolP->sn_globl_seen = 1;
      SKIP_WHITESPACE ();
      if (*input_line_pointer == ',')
	{
	  input_line_pointer++;
	  SKIP_WHITESPACE ();
	}
    }
  while (! is_end_of_line[(unsigned char) *input_line_pointer]);
  demand_empty_rest_of_line ();
}

/* Skip the rest of a line with an error.  */

static void
sn_discard_line ()
{
  while (! is_end_of_line[(unsigned char) *input_line_pointer])
    input_line_pointer++;
  input_line_pointer++;
}

/* ps2eeas's ".extern NAME[,SIZE]": NAME goes into the symbol table,
   undefined (unless defined in the file) with the size of its first
   .extern, which decides whether it is addressed off $gp.  */

static void
s_sn_extern (ignore)
     int ignore;
{
  char *name;
  int c;
  symbolS *sym;
  expressionS exp;
  valueT size = 0;
  int sized = 0;
  int errors;

  SKIP_WHITESPACE ();
  name = input_line_pointer;
  c = get_symbol_end ();
  if (name == input_line_pointer || ! is_name_beginner (*name))
    {
      *input_line_pointer = c;
      as_bad (_("Illegal name specified"));
      sn_discard_line ();
      return;
    }
  sym = symbol_find_or_make (name);
  *input_line_pointer = c;
  SKIP_WHITESPACE ();
  if (*input_line_pointer == ',')
    {
      ++input_line_pointer;
      SKIP_WHITESPACE ();
      if (is_end_of_line[(unsigned char) *input_line_pointer])
	{
	  as_bad (_("Unexpected end of line in expression"));
	  sn_discard_line ();
	  return;
	}
      errors = had_errors ();
      expression (&exp);
      if (had_errors () != errors)
	{
	  sn_discard_line ();
	  return;
	}
      if (exp.X_op != O_constant || sn_float_seen)
	{
	  as_bad (_("Constant integer expression required"));
	  sn_discard_line ();
	  return;
	}
      size = exp.X_add_number;
      sized = 1;
      SKIP_WHITESPACE ();
    }
  /* Text after the operands is reported once they are taken.  */
  if (! S_IS_DEFINED (sym) && ! S_IS_COMMON (sym)
      && ! sym->sn_extern_seen)
    {
      sym->sn_extern_seen = 1;
      sym->sn_extern_sized = sized;
      sym->sn_extern_size = size;
    }
  if (! is_end_of_line[(unsigned char) *input_line_pointer])
    {
      as_bad (_("Unexpected text at end of line"));
      sn_discard_line ();
      return;
    }
  demand_empty_rest_of_line ();
}

/* Read the name of .ent or .end; NULL after an error.  The rest of the
   line must be empty, else the name is read with an error, but if
   IGNORE_REST (.end with no .ent, whose error is the only one).  */

static symbolS *
sn_proc_name (ignore_rest)
     int ignore_rest;
{
  char *name;
  int c;
  symbolS *sym;

  SKIP_WHITESPACE ();
  if (! is_name_beginner ((unsigned char) *input_line_pointer))
    {
      as_bad (_("Illegal name specified"));
      sn_discard_line ();
      return NULL;
    }
  name = input_line_pointer;
  c = get_symbol_end ();
  sym = symbol_find_or_make (name);
  *input_line_pointer = c;
  SKIP_WHITESPACE ();
  if (! is_end_of_line[(unsigned char) *input_line_pointer])
    {
      if (! ignore_rest)
	as_bad (_("Unexpected text at end of line"));
      sn_discard_line ();
    }
  else
    input_line_pointer++;
  return sym;
}

/* ps2eeas's .ent NAME: the procedure is a function, described in
   .mdebug.  A procedure still open is the error, whatever the operand
   (".ent x; .ent 1").  */

static void
s_sn_ent (ignore)
     int ignore;
{
  symbolS *sym;

  if (sn_mdebug_proc () != NULL)
    {
      as_bad (_("Missing .end directive for previous .ent"));
      sn_discard_line ();
      return;
    }
  sym = sn_proc_name (0);
  if (sym == NULL)
    return;
  sym->bsym->flags |= BSF_FUNCTION;
  sn_mdebug_ent (sym);
}

/* .end NAME.  */

static void
s_sn_end (ignore)
     int ignore;
{
  symbolS *cur = sn_mdebug_proc ();
  symbolS *sym = sn_proc_name (cur == NULL);

  if (sym == NULL)
    return;
  if (cur == NULL)
    as_bad (_(".end with no corresponding .ent"));
  else if (sym != cur)
    as_bad (_(".end name does not match preceding .ent name"));
  else
    sn_mdebug_end ();
}

/* Read the frame register (the return register if RET) of .frame ($N
   or $NAME) into *REG and the character after it.  Anything else is
   read as an expression, whose errors come first.  Returns 0 after an
   error.  */

static int
sn_frame_reg (reg, ret)
     int *reg;
     int ret;
{
  char *s;
  expressionS exp;

  SKIP_WHITESPACE ();
  s = input_line_pointer;
  if (*s == '$' && isdigit ((unsigned char) s[1]))
    {
      *reg = 0;
      for (s++; isdigit ((unsigned char) *s); s++)
	*reg = *reg * 10 + *s - '0';
      if (*reg > 31 || isalpha ((unsigned char) *s) || *s == '_'
	  || ! sn_regnum_ok (input_line_pointer + 1,
			     s - (input_line_pointer + 1), 0))
	*reg = -1;
    }
  else if (*s == '$')
    *reg = sn_gpr_name (&s);
  else
    *reg = -1;
  if (*reg >= 0)
    {
      input_line_pointer = s;
      SKIP_WHITESPACE ();
      return 1;
    }

  /* A floating point register ("$f2").  */
  s = input_line_pointer;
  if (s[0] == '$' && s[1] == 'f' && isdigit ((unsigned char) s[2]))
    {
      int n = 0;

      for (s += 2; isdigit ((unsigned char) *s); s++)
	n = n * 10 + *s - '0';
      if (n <= 31 && ! is_part_of_name (*s)
	  && sn_regnum_ok (input_line_pointer + 2,
			   s - (input_line_pointer + 2), 1))
	{
	  as_bad (ret ? _("Illegal return register specified")
		  : _("Illegal frame register specified"));
	  sn_discard_line ();
	  return 0;
	}
    }

  if (is_end_of_line[(unsigned char) *input_line_pointer])
    as_bad (_("Unexpected end of line in expression"));
  else
    {
      expression (&exp);
      sn_expr_missing (&exp);
      if (! sn_expr_error)
	as_bad (_("Register required"));
    }
  sn_discard_line ();
  return 0;
}

/* Read a constant into *V.  Returns 0 after an error.  */

static int
sn_constant (v)
     long *v;
{
  expressionS exp;

  SKIP_WHITESPACE ();
  if (is_end_of_line[(unsigned char) *input_line_pointer])
    {
      as_bad (_("Unexpected end of line in expression"));
      sn_discard_line ();
      return 0;
    }
  expression (&exp);
  sn_expr_missing (&exp);
  if (sn_expr_error)
    {
      sn_discard_line ();
      return 0;
    }
  if (exp.X_op != O_constant || sn_float_seen)
    {
      as_bad (_("Constant integer expression required"));
      sn_discard_line ();
      return 0;
    }
  *v = exp.X_add_number;
  SKIP_WHITESPACE ();
  return 1;
}

/* Skip the comma after a field.  Returns 0 after an error.  */

static int
sn_comma ()
{
  if (*input_line_pointer != ',')
    {
      as_bad (_("Missing / misplaced comma"));
      sn_discard_line ();
      return 0;
    }
  input_line_pointer++;
  return 1;
}

/* The rest of the line must be empty.  */

static int
sn_line_end ()
{
  if (! is_end_of_line[(unsigned char) *input_line_pointer])
    {
      as_bad (_("Unexpected text at end of line"));
      sn_discard_line ();
      return 0;
    }
  input_line_pointer++;
  return 1;
}

/* .frame REG,OFFSET,PCREG.  */

static void
s_sn_frame (ignore)
     int ignore;
{
  int reg, pcreg;
  long offset;

  /* The operands are read first, the text after them checked last.  */
  if (! (sn_frame_reg (&reg, 0) && sn_comma () && sn_constant (&offset)
	 && sn_comma () && sn_frame_reg (&pcreg, 1)))
    return;
  if (sn_mdebug_proc () == NULL)
    {
      as_bad (_(".frame without no corresponding .ent directive"));
      sn_discard_line ();
      return;
    }
  if (sn_line_end ())
    sn_mdebug_frame (reg, offset, pcreg);
}

/* .mask (KIND 'R') and .fmask ('F') MASK,OFFSET.  */

static void
s_sn_mask (kind)
     int kind;
{
  long mask, offset;

  /* The operands are read first, the text after them checked last.  */
  if (! (sn_constant (&mask) && sn_comma () && sn_constant (&offset)))
    return;
  if (sn_mdebug_proc () == NULL)
    {
      as_bad (kind == 'F'
	      ? _(".fmask without no corresponding .ent directive")
	      : _(".mask without no corresponding .ent directive"));
      sn_discard_line ();
      return;
    }
  if (sn_line_end ())
    sn_mdebug_mask (kind, mask, offset);
}

valueT
md_section_align (seg, addr)
     asection *seg;
     valueT addr;
{
  int align = bfd_get_section_alignment (stdoutput, seg);

#ifdef OBJ_ELF
  /* We don't need to align ELF sections to the full alignment.
     However, Irix 5 may prefer that we align them at least to a 16
     byte boundary.  We don't bother to align the sections if we are
     targeted for an embedded system.  */
  if (strcmp (TARGET_OS, "elf") == 0)
    return addr;
  if (align > 4)
    align = 4;
#endif

  return ((addr + (1 << align) - 1) & (-1 << align));
}

/* Utility routine, called from above as well.  If called while the
   input file is still being read, it's only an approximation.  (For
   example, a symbol may later become defined which appeared to be
   undefined earlier.)  */

static int
nopic_need_relax (sym, before_relaxing)
     symbolS *sym;
     int before_relaxing;
{
  if (sym == 0)
    return 0;

  /* ps2eeas decides when it reads the instruction, for good: $gp is
     used (with -G other than 0) for the name alone of a symbol already
     defined in .sdata or .sbss, or of a symbol not yet defined whose
     size of .extern or .comm (not .size, a signed 32-bit number) is at
     most the -G value.  */
  if (! before_relaxing)
    return 0;
  if (! sn_bare_symbol || g_switch_value == 0)
    return 1;
  if (S_IS_DEFINED (sym) && ! S_IS_COMMON (sym))
    {
      const char *segname = segment_name (S_GET_SEGMENT (sym));

      return (strcmp (segname, ".sdata") != 0
	      && strcmp (segname, ".sbss") != 0
	      && strcmp (segname, ".lit4") != 0
	      && strcmp (segname, ".lit8") != 0);
    }
  if (S_IS_COMMON (sym))
    return (long) (int) S_GET_VALUE (sym) > (long) g_switch_value;
  return ! mips_sn_extern_small (sym);

  if (USE_GLOBAL_POINTER_OPT)
    {
      const char *symname;
      int change;

      /* Find out whether this symbol can be referenced off the GP
	 register.  It can be if it is smaller than the -G size or if
	 it is in the .sdata or .sbss section.  Certain symbols can
	 not be referenced off the GP, although it appears as though
	 they can.  */
      symname = S_GET_NAME (sym);
      if (symname != (const char *) NULL
	  && (strcmp (symname, "eprol") == 0
	      || strcmp (symname, "etext") == 0
	      || strcmp (symname, "_gp") == 0
	      || strcmp (symname, "edata") == 0
	      || strcmp (symname, "_fbss") == 0
	      || strcmp (symname, "_fdata") == 0
	      || strcmp (symname, "_ftext") == 0
	      || strcmp (symname, "end") == 0
	      || strcmp (symname, "_gp_disp") == 0))
	change = 1;
      else if ((! S_IS_DEFINED (sym) || S_IS_COMMON (sym))
	       && (0
		   /* We must defer this decision until after the whole
		      file has been read, since there might be a .extern
		      after the first use of this symbol.  */
		   || (before_relaxing
		       && S_GET_VALUE (sym) == 0)
		   || (S_GET_VALUE (sym) != 0
		       && S_GET_VALUE (sym) <= g_switch_value)))
	change = 0;
      else
	{
	  const char *segname;

	  segname = segment_name (S_GET_SEGMENT (sym));
	  assert (strcmp (segname, ".lit8") != 0
		  && strcmp (segname, ".lit4") != 0);
	  change = (strcmp (segname, ".sdata") != 0
		    && strcmp (segname, ".sbss") != 0);
	}
      return change;
    }
  else
    /* We are not optimizing for the GP register.  */
    return 1;
}

/* Estimate the size of a frag before relaxing.  We are not really
   relaxing here, and the final size is encoded in the subtype
   information.  */

/*ARGSUSED*/
int
md_estimate_size_before_relax (fragp, segtype)
     fragS *fragp;
     asection *segtype;
{
  int change;

  change = nopic_need_relax (fragp->fr_symbol, 0);


  if (change)
    {
      /* Record the offset to the first reloc in the fr_opcode field.
	 This lets md_convert_frag and tc_gen_reloc know that the code
	 must be expanded.  */
      fragp->fr_opcode = (fragp->fr_literal
			  + fragp->fr_fix
			  - RELAX_OLD (fragp->fr_subtype)
			  + RELAX_RELOC1 (fragp->fr_subtype));
      /* FIXME: This really needs as_warn_where.  */
      /* ps2eeas has no such warning for the expanded form.  */
    }

  if (! change)
    return 0;
  else
    return RELAX_NEW (fragp->fr_subtype) - RELAX_OLD (fragp->fr_subtype);
}

/* This is called to see whether a reloc against a defined symbol
   should be converted into a reloc against a section.  */

int
mips_fix_adjustable (fixp)
     fixS *fixp;
{
  if (fixp->fx_r_type == BFD_RELOC_VTABLE_INHERIT
      || fixp->fx_r_type == BFD_RELOC_VTABLE_ENTRY)
    return 0;
  if (fixp->fx_addsy == NULL)
    return 1;
  /* ps2eeas relocates against every symbol it puts in the symbol
     table, and against the section for the others; but a $gp
     relative reference to a global symbol is against its section.  */
  if (fixp->fx_r_type == BFD_RELOC_MIPS_GPREL
      && S_IS_EXTERNAL (fixp->fx_addsy)
      /* Under .set nomacro only for the name alone of a defined
	 symbol.  */
      && (fixp->tc_fix_data == 0
	  || (fixp->tc_fix_data == 2
	      && S_IS_DEFINED (fixp->fx_addsy)
	      && ! S_IS_COMMON (fixp->fx_addsy)
	      && ! S_IS_WEAK (fixp->fx_addsy))))
    return 1;
  if (! S_IS_LOCAL (fixp->fx_addsy))
    return 0;
  return 1;
}

/* The special function of a relocation whose contents tc_gen_reloc
   wrote itself.  */

static bfd_reloc_status_type
sn_reloc_in_place (abfd, reloc_entry, symbol, data, input_section,
		   output_bfd, error_message)
     bfd *abfd;
     arelent *reloc_entry;
     asymbol *symbol;
     PTR data;
     asection *input_section;
     bfd *output_bfd;
     char **error_message;
{
  return bfd_reloc_ok;
}

/* HOWTO with sn_reloc_in_place for its special function.  */

static reloc_howto_type *
sn_in_place_howto (howto)
     reloc_howto_type *howto;
{
  static struct reloc_howto_struct copies[8];
  int i;

  for (i = 0; i < 8 && copies[i].name != NULL; i++)
    if (copies[i].type == howto->type)
      return &copies[i];
  assert (i < 8);
  copies[i] = *howto;
  copies[i].special_function = sn_reloc_in_place;
  return &copies[i];
}

/* Translate internal representation of relocation info to BFD target
   format.  */

arelent **
tc_gen_reloc (section, fixp)
     asection *section;
     fixS *fixp;
{
  static arelent *retval[4];
  arelent *reloc;
  bfd_reloc_code_real_type code;

  reloc = retval[0] = (arelent *) xmalloc (sizeof (arelent));
  retval[1] = NULL;

  reloc->sym_ptr_ptr = &fixp->fx_addsy->bsym;
  reloc->address = fixp->fx_frag->fr_address + fixp->fx_where;

  if (fixp->fx_r_type == BFD_RELOC_PCREL_LO16)
    {
      /* We use a special addend for an internal RELLO reloc.  */
      if (fixp->fx_addsy->bsym->flags & BSF_SECTION_SYM)
	reloc->addend = reloc->address - S_GET_VALUE (fixp->fx_subsy);
      else
	reloc->addend = fixp->fx_addnumber + reloc->address;
    }
  else if (fixp->fx_r_type == BFD_RELOC_PCREL_HI16_S)
    {
      assert (fixp->fx_next != NULL
	      && fixp->fx_next->fx_r_type == BFD_RELOC_PCREL_LO16);
      /* We use a special addend for an internal RELHI reloc.  The
	 reloc is relative to the RELLO; adjust the addend
	 accordingly.  */
      if (fixp->fx_addsy->bsym->flags & BSF_SECTION_SYM)
	reloc->addend = (fixp->fx_next->fx_frag->fr_address
			 + fixp->fx_next->fx_where
			 - S_GET_VALUE (fixp->fx_subsy));
      else
	reloc->addend = (fixp->fx_addnumber
			 + fixp->fx_next->fx_frag->fr_address
			 + fixp->fx_next->fx_where);
    }
  else if (fixp->fx_pcrel == 0)
    reloc->addend = fixp->fx_addnumber;
  else
    {
      if (OUTPUT_FLAVOR != bfd_target_aout_flavour)
	/* A gruesome hack which is a result of the gruesome gas reloc
	   handling.  */
	reloc->addend = reloc->address;
      else
	reloc->addend = -reloc->address;
    }

  /* If this is a variant frag, we may need to adjust the existing
     reloc and generate a new one.  */
  if (fixp->fx_frag->fr_opcode != NULL
      && (fixp->fx_r_type == BFD_RELOC_MIPS_GPREL
	  || fixp->fx_r_type == BFD_RELOC_MIPS_GOT16
	  || fixp->fx_r_type == BFD_RELOC_MIPS_CALL16
	  || fixp->fx_r_type == BFD_RELOC_MIPS_GOT_HI16
	  || fixp->fx_r_type == BFD_RELOC_MIPS_GOT_LO16
	  || fixp->fx_r_type == BFD_RELOC_MIPS_CALL_HI16
	  || fixp->fx_r_type == BFD_RELOC_MIPS_CALL_LO16))
    {
      arelent *reloc2;

      /* If this is not the last reloc in this frag, then we have two
	 GPREL relocs, or a GOT_HI16/GOT_LO16 pair, or a
	 CALL_HI16/CALL_LO16, both of which are being replaced.  Let
	 the second one handle all of them.  */
      if (fixp->fx_next != NULL
	  && fixp->fx_frag == fixp->fx_next->fx_frag)
	{
	  assert ((fixp->fx_r_type == BFD_RELOC_MIPS_GPREL
		   && fixp->fx_next->fx_r_type == BFD_RELOC_MIPS_GPREL)
		  || (fixp->fx_r_type == BFD_RELOC_MIPS_GOT_HI16
		      && (fixp->fx_next->fx_r_type
			  == BFD_RELOC_MIPS_GOT_LO16))
		  || (fixp->fx_r_type == BFD_RELOC_MIPS_CALL_HI16
		      && (fixp->fx_next->fx_r_type
			  == BFD_RELOC_MIPS_CALL_LO16)));
	  retval[0] = NULL;
	  return retval;
	}

      fixp->fx_where = fixp->fx_frag->fr_opcode - fixp->fx_frag->fr_literal;
      reloc->address = fixp->fx_frag->fr_address + fixp->fx_where;
      reloc2 = retval[1] = (arelent *) xmalloc (sizeof (arelent));
      retval[2] = NULL;
      reloc2->sym_ptr_ptr = &fixp->fx_addsy->bsym;
      reloc2->address = (reloc->address
			 + (RELAX_RELOC2 (fixp->fx_frag->fr_subtype)
			    - RELAX_RELOC1 (fixp->fx_frag->fr_subtype)));
      reloc2->addend = fixp->fx_addnumber;
      reloc2->howto = bfd_reloc_type_lookup (stdoutput, BFD_RELOC_LO16);
      assert (reloc2->howto != NULL);

      if (RELAX_RELOC3 (fixp->fx_frag->fr_subtype))
	{
	  arelent *reloc3;

	  reloc3 = retval[2] = (arelent *) xmalloc (sizeof (arelent));
	  retval[3] = NULL;
	  *reloc3 = *reloc2;
	  reloc3->address += 4;
	}

      assert (fixp->fx_r_type == BFD_RELOC_MIPS_GPREL);
      fixp->fx_r_type = BFD_RELOC_HI16_S;

    }

  /* Since MIPS ELF uses Rel instead of Rela, encode the vtable entry
     to be used in the relocation's section offset.  */
  if (fixp->fx_r_type == BFD_RELOC_VTABLE_ENTRY)
    {
      reloc->address = reloc->addend;
      reloc->addend = 0;
    }

  /* Since DIFF_EXPR_OK is defined in tc-mips.h, it is possible that
     fixup_segment converted a non-PC relative reloc into a PC
     relative reloc.  In such a case, we need to convert the reloc
     code.  */
  code = fixp->fx_r_type;
  if (fixp->fx_pcrel)
    {
      switch (code)
	{
	case BFD_RELOC_8:
	  code = BFD_RELOC_8_PCREL;
	  break;
	case BFD_RELOC_16:
	case BFD_RELOC_MIPS_JMP:
	  /* ps2eeas makes 32 and 64-bit ones only (".half a - .", "j a
	     - ."), the others relocations it cannot represent.  */
	  code = BFD_RELOC_UNUSED;
	  break;
	case BFD_RELOC_32:
	  code = BFD_RELOC_32_PCREL;
	  break;
	case BFD_RELOC_64:
	  code = BFD_RELOC_64_PCREL;
	  break;
	case BFD_RELOC_8_PCREL:
	case BFD_RELOC_16_PCREL:
	case BFD_RELOC_32_PCREL:
	case BFD_RELOC_64_PCREL:
	case BFD_RELOC_16_PCREL_S2:
	case BFD_RELOC_PCREL_HI16_S:
	case BFD_RELOC_PCREL_LO16:
	  break;
	default:
	  as_bad_where (fixp->fx_file, fixp->fx_line,
			_("Cannot make %s relocation PC relative"),
			bfd_get_reloc_code_name (code));
	}
    }

  /* To support a PC relative reloc when generating embedded PIC code
     for ECOFF, we use a Cygnus extension.  We check for that here to
     make sure that we don't let such a reloc escape normally.  */
  if (OUTPUT_FLAVOR == bfd_target_ecoff_flavour
      && code == BFD_RELOC_16_PCREL_S2)
    reloc->howto = NULL;
  else
    reloc->howto = bfd_reloc_type_lookup (stdoutput, code);

  if (reloc->howto == NULL)
    {
      sn_bad_fixup (fixp);
      retval[0] = NULL;
    }
  else if (code == BFD_RELOC_MIPS_GPREL)
    {
      /* ps2eeas puts in place the offset from a $gp 0x4000 bytes into
	 the symbol's section (-0x4000 for a symbol of its own, the
	 offset less 0x4000 for its section, also for an undefined
	 symbol, an error if it was only made global) or, for a common
	 symbol, a weak one of type object or an undefined one an
	 .extern named, the addend.  BFD is kept from changing it.  */
      offsetT val = reloc->addend;
      bfd_byte *buf = (bfd_byte *) fixp->fx_frag->fr_literal + fixp->fx_where;
      symbolS *sym = fixp->fx_addsy;

      if (fixp->tc_fix_data == 1)
	/* .set nomacro, NAME+N: N.  */
	val = fixp->fx_offset;
      else if (fixp->tc_fix_data == 2
	       && (sym->bsym->flags & BSF_SECTION_SYM) == 0)
	{
	  /* .set nomacro, NAME alone, against the symbol: 0 for a
	     common symbol, a weak one of type object or
	     an undefined one an .extern named, an error for one only made
	     global, else -0x4000 (also for an undefined one).  */
	  if (S_IS_COMMON (sym)
	      || (S_IS_WEAK (sym) && (sym->bsym->flags & BSF_OBJECT) != 0)
	      || (! S_IS_DEFINED (sym) && sym->sn_extern_seen))
	    val = 0;
	  else
	    {
	      if (! S_IS_DEFINED (sym) && S_IS_EXTERNAL (sym)
		  && ! S_IS_WEAK (sym))
		as_bad_where (fixp->fx_file, fixp->fx_line,
			      _("Undefined local label '%s'"),
			      S_GET_NAME (sym));
	      val = -0x4000;
	    }
	}
      else if (S_IS_DEFINED (sym) && ! S_IS_COMMON (sym)
	  && ! (S_IS_WEAK (sym) && (sym->bsym->flags & BSF_OBJECT) != 0))
	val -= 0x4000;
      /* ".lcomm x,4; la $2,x; x = y".  */
      else if (! S_IS_DEFINED (sym) && ! S_IS_COMMON (sym)
	       && (sym->bsym->flags & BSF_SECTION_SYM) == 0
	       && ! (S_IS_WEAK (sym) && (sym->bsym->flags & BSF_OBJECT) != 0)
	       && ! sym->sn_extern_seen)
	{
	  if (S_IS_EXTERNAL (sym) && ! S_IS_WEAK (sym))
	    as_bad_where (fixp->fx_file, fixp->fx_line,
			  _("Undefined local label '%s'"), S_GET_NAME (sym));
	  val -= 0x4000;
	}
      if (val < -0x8000 || val >= 0x8000)
	as_bad_where (fixp->fx_file, fixp->fx_line, _("Value out of range"));
      bfd_putl16 (val & 0xffff, buf);
      reloc->howto = sn_in_place_howto (reloc->howto);
    }
  else if (fixp->tc_fix_data == 3)
    {
      /* .set nomacro, NAME+N with a base register: N in place.  */
      bfd_putl16 (fixp->fx_offset & 0xffff,
		  (bfd_byte *) fixp->fx_frag->fr_literal + fixp->fx_where);
      reloc->howto = sn_in_place_howto (reloc->howto);
    }
  else if (reloc->addend == 0 && fixp->fx_offset != 0 && ! fixp->fx_pcrel
	   && S_IS_DEFINED (fixp->fx_addsy) && ! S_IS_COMMON (fixp->fx_addsy)
	   && (fixp->fx_addsy->bsym->flags & BSF_SECTION_SYM) == 0
	   && (code == BFD_RELOC_HI16_S || code == BFD_RELOC_LO16
	       || code == BFD_RELOC_32))
	{
      /* The addend of a symbol defined here goes in place; md_apply_fix
	 leaves BFD the addend less the symbol's value, which BFD drops
	 when that is 0 (the addend equals the value).  */
      offsetT off = fixp->fx_offset;
      bfd_byte *buf = (bfd_byte *) fixp->fx_frag->fr_literal + fixp->fx_where;

      if (code == BFD_RELOC_32)
	bfd_putl32 (off, buf);
      else
	bfd_putl16 ((code == BFD_RELOC_HI16_S ? (off + 0x8000) >> 16 : off)
		    & 0xffff, buf);
      reloc->howto = sn_in_place_howto (reloc->howto);
    }

  return retval;
}

/* Relax a machine dependent frag.  This returns the amount by which
   the current size of the frag should change: none, since their
   final size is known before relaxing (see
   md_estimate_size_before_relax).  */

int
mips_relax_frag (fragp, stretch)
     fragS *fragp;
     long stretch;
{
  return 0;
}

/* Convert a machine dependent frag.  */

void
md_convert_frag (abfd, asec, fragp)
     bfd *abfd;
     segT asec;
     fragS *fragp;
{
  int old, new;
  char *fixptr;

  if (fragp->fr_opcode == NULL)
    return;

  old = RELAX_OLD (fragp->fr_subtype);
  new = RELAX_NEW (fragp->fr_subtype);
  fixptr = fragp->fr_literal + fragp->fr_fix;

  if (new > 0)
    memmove (fixptr - old, fixptr, new);

  fragp->fr_fix += new - old;
}

#ifdef OBJ_ELF

#endif

/* This function is called whenever a label is defined.  It is used
   when handling branch delays; if a branch has a label, we assume we
   can not move it.  */

void
mips_define_label (sym)
     symbolS *sym;
{
  struct insn_label_list *l;

  if (free_insn_labels == NULL)
    l = (struct insn_label_list *) xmalloc (sizeof *l);
  else
    {
      l = free_insn_labels;
      free_insn_labels = l->next;
    }

  l->label = sym;
  l->next = insn_labels;
  insn_labels = l;
  sn_note_label ();
  sn_last_label = sym;
  mips_sn_check_extern (sym, segment_name (now_seg));
}

#if defined (OBJ_ELF) || defined (OBJ_MAYBE_ELF)

/* Some special processing for a MIPS ELF file.  */

void
mips_elf_final_processing ()
{
  /* Write out the register information.  */
  if (mips_regmask_frag == NULL)
    ;
  else if (! mips_64)
    {
      Elf32_RegInfo s;

      s.ri_gprmask = mips_gprmask;
      s.ri_cprmask[0] = mips_cprmask[0];
      s.ri_cprmask[1] = mips_cprmask[1];
      s.ri_cprmask[2] = mips_cprmask[2];
      s.ri_cprmask[3] = mips_cprmask[3];
      /* The gp_value field is set by the MIPS ELF backend.  */

      bfd_mips_elf32_swap_reginfo_out (stdoutput, &s,
				       ((Elf32_External_RegInfo *)
					mips_regmask_frag));
    }
  else
    {
      Elf64_Internal_RegInfo s;

      s.ri_gprmask = mips_gprmask;
      s.ri_pad = 0;
      s.ri_cprmask[0] = mips_cprmask[0];
      s.ri_cprmask[1] = mips_cprmask[1];
      s.ri_cprmask[2] = mips_cprmask[2];
      s.ri_cprmask[3] = mips_cprmask[3];
      /* The gp_value field is set by the MIPS ELF backend.  */

      bfd_mips_elf64_swap_reginfo_out (stdoutput, &s,
				       ((Elf64_External_RegInfo *)
					mips_regmask_frag));
    }

  /* Set the MIPS ELF flag bits.  FIXME: There should probably be some
     sort of BFD interface for this.  */
  if (mips_any_noreorder)
    elf_elfheader (stdoutput)->e_flags |= EF_MIPS_NOREORDER;
}

#endif /* OBJ_ELF || OBJ_MAYBE_ELF */

static void
md_obj_begin ()
{
}

static long
get_number ()
{
  int negative = 0;
  long val = 0;

  if (*input_line_pointer == '-')
    {
      ++input_line_pointer;
      negative = 1;
    }
  if (!isdigit (*input_line_pointer))
    as_bad (_("Expected simple number."));
  if (input_line_pointer[0] == '0')
    {
      if (input_line_pointer[1] == 'x')
	{
	  input_line_pointer += 2;
	  while (isxdigit (*input_line_pointer))
	    {
	      val <<= 4;
	      val |= hex_value (*input_line_pointer++);
	    }
	  return negative ? -val : val;
	}
      else
	{
	  ++input_line_pointer;
	  while (isdigit (*input_line_pointer))
	    {
	      val <<= 3;
	      val |= *input_line_pointer++ - '0';
	    }
	  return negative ? -val : val;
	}
    }
  if (!isdigit (*input_line_pointer))
    {
      printf (_(" *input_line_pointer == '%c' 0x%02x\n"),
	      *input_line_pointer, *input_line_pointer);
      as_warn (_("Invalid number"));
      return -1;
    }
  while (isdigit (*input_line_pointer))
    {
      val *= 10;
      val += *input_line_pointer++ - '0';
    }
  return negative ? -val : val;
}

/* The .file directive; just like the usual .file directive, but there
   is an initial number which is the ECOFF file index.  */

static void
s_file (x)
     int x;
{
  int line;
  char *name;
  int len;

  /* ps2eeas wants the file number in decimal; the file name is a
     string or, without the quotes, the rest of the line as it is.  */
  if (! isdigit ((unsigned char) *input_line_pointer))
    {
      as_bad (_("Decimal number expected"));
      while (! is_end_of_line[(unsigned char) *input_line_pointer])
	++input_line_pointer;
      demand_empty_rest_of_line ();
      return;
    }
  line = get_number ();
  SKIP_WHITESPACE ();
  if (*input_line_pointer == '"')
    {
      char *start = input_line_pointer;

      name = demand_copy_string (&len);
      if (name == NULL)
	{
	  ignore_rest_of_line ();
	  return;
	}
      input_line_pointer = start;
      s_app_file (0);
    }
  else
    {
      char *start = input_line_pointer;

      while (! is_end_of_line[(unsigned char) *input_line_pointer])
	++input_line_pointer;
      len = input_line_pointer - start;
      name = xmalloc (len + 1);
      memcpy (name, start, len);
      name[len] = 0;
      new_logical_line (name, -1);
      demand_empty_rest_of_line ();
      register_dependency (name);
#ifdef obj_app_file
      obj_app_file (name);
#endif
    }
  /* Each .file starts a file descriptor of .mdebug.  */
  sn_file_seen = 1;
  sn_mdebug_file (name);
}


/* The .loc directive.  */

#if 0
static void
s_loc (x)
     int x;
{
  symbolS *symbolP;
  int lineno;
  int addroff;

  assert (now_seg == text_section);

  lineno = get_number ();
  addroff = frag_now_fix ();

  symbolP = symbol_new ("", N_SLINE, addroff, frag_now);
  S_SET_TYPE (symbolP, N_SLINE);
  S_SET_OTHER (symbolP, 0);
  S_SET_DESC (symbolP, lineno);
  symbolP->sy_segment = now_seg;
}
#endif


  
