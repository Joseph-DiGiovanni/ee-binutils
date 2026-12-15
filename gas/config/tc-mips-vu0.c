/* tc-mips-vu0.c -- the VU0 macro instructions of ps2eeas.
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
#include "opcode/mips.h"
#include "tc-mips-vu0.h"

#include <ctype.h>

/* The VU0 macro instructions of ps2eeas.  Their operands are read
   first, up to three of them (a comma may follow the third): each a vf
   or vi register, ACC, Q, I or R, a vi register in parentheses, or an
   expression.  Then the forms of the instruction are matched against
   them, and only the form that matches checks the xyzw letters of the
   operands, the values and the text left after the operands.  */

/* The kinds of VU0 operand.  */
#define SN_VU0_VF	1	/* $vfN and its xyzw letters */
#define SN_VU0_VI	2	/* $viN */
#define SN_VU0_ACC	3	/* ACC and its xyzw letters */
#define SN_VU0_Q	4
#define SN_VU0_I	5
#define SN_VU0_R	6
#define SN_VU0_MEM	7	/* (viN), (--viN) or (viN++), and xyzw */
#define SN_VU0_GPR	8	/* a general or floating point register */
#define SN_VU0_EXPR	9	/* anything else */

struct sn_vu0_operand
{
  int kind;
  int reg;
  /* The xyzw letters given, 8 for x to 1 for w; 0 if none.  */
  int fields;
  /* For SN_VU0_MEM: -1 for (--vi), 1 for (vi++), 0 for (vi); and
     whether the register is a general one ("($3)").  */
  int incr;
  int gpr;
  expressionS ex;
  /* Whether EX is a wide constant (see sn_wide_counts).  */
  int wide;
};

/* Whether C continues the name of a VU0 operand ("$vf1.x", "Q_").  */
#define SN_VU0_NAME_CHAR(c) \
  (isalnum ((unsigned char) (c)) || (c) == '_' || (c) == '.' || (c) == '$')

/* Read the xyzw letters at *PS, in either case and in any order and
   number; return their mask, 8 for x to 1 for w, and advance *PS past
   them.  */

static int
sn_vu0_letters (ps)
     char **ps;
{
  char *s = *ps;
  int mask = 0;

  for (;; s++)
    {
      switch (SN_TOLOWER (*s))
	{
	case 'x': mask |= 8; continue;
	case 'y': mask |= 4; continue;
	case 'z': mask |= 2; continue;
	case 'w': mask |= 1; continue;
	}
      break;
    }
  *ps = s;
  return mask;
}

/* Read the register at *PS into OP: a vf register and its xyzw
   letters, a vi register, ACC and its letters (which may follow white
   space), Q, I or R, with or without '$' and in either case; or a
   general or floating point register.  The name must end there.
   Return 1 and advance *PS past it, or 0 if there is none.  */

static int
sn_vu0_register (ps, op)
     char **ps;
     struct sn_vu0_operand *op;
{
  char *s = *ps;
  char *name, *end, *p;
  int dollar = *s == '$';
  int r;

  if (dollar)
    s++;
  name = s;
  for (end = name; SN_VU0_NAME_CHAR (*end); end++)
    ;
  op->fields = 0;
  op->reg = 0;
  if (SN_TOLOWER (name[0]) == 'v'
      && (SN_TOLOWER (name[1]) == 'f' || SN_TOLOWER (name[1]) == 'i')
      && isdigit ((unsigned char) name[2]))
    {
      for (p = name + 2, r = 0; isdigit ((unsigned char) *p); p++)
	if (r <= 31)
	  r = r * 10 + *p - '0';
      if (r > 31)
	return 0;
      op->kind = SN_TOLOWER (name[1]) == 'f' ? SN_VU0_VF : SN_VU0_VI;
      if (op->kind == SN_VU0_VF)
	op->fields = sn_vu0_letters (&p);
      if (p != end)
	return 0;
      op->reg = r;
    }
  else if (SN_TOLOWER (name[0]) == 'a' && SN_TOLOWER (name[1]) == 'c'
	   && SN_TOLOWER (name[2]) == 'c')
    {
      p = name + 3;
      op->fields = sn_vu0_letters (&p);
      if (p != end)
	return 0;
      if (op->fields == 0)
	{
	  /* "ACC xyz".  */
	  char *q = p;

	  while (*q == ' ' || *q == '\t')
	    q++;
	  if (q != p)
	    {
	      r = sn_vu0_letters (&q);
	      if (r != 0 && ! SN_VU0_NAME_CHAR (*q))
		{
		  op->fields = r;
		  end = q;
		}
	    }
	}
      op->kind = SN_VU0_ACC;
    }
  else if (end - name == 1
	   && (SN_TOUPPER (*name) == 'Q' || SN_TOUPPER (*name) == 'I'
	       || SN_TOUPPER (*name) == 'R'))
    op->kind = (SN_TOUPPER (*name) == 'Q' ? SN_VU0_Q
		: SN_TOUPPER (*name) == 'I' ? SN_VU0_I : SN_VU0_R);
  else if (dollar)
    {
      /* "$3", "$f3", "$sp".  */
      p = name;
      if (*p == 'f' && isdigit ((unsigned char) p[1]))
	p++;
      if (isdigit ((unsigned char) *p))
	{
	  char *d = p;

	  for (r = 0; isdigit ((unsigned char) *p); p++)
	    {
	      if (r <= 31)
		r = r * 10 + *p - '0';
	    }
	  if (! sn_regnum_ok (d, p - d, *name == 'f'))
	    r = -1;
	}
      else
	{
	  p = name - 1;
	  r = sn_gpr_name (&p);
	}
      if (r < 0 || r > 31 || p != end)
	return 0;
      op->kind = SN_VU0_GPR;
      op->reg = r;
    }
  else
    return 0;
  *ps = end;
  return 1;
}

/* Read the VU0 operand at *PS into OP and advance *PS past it.  */

static void
sn_vu0_operand (ps, op)
     char **ps;
     struct sn_vu0_operand *op;
{
  char *s = *ps;
  int wide;

  op->incr = 0;
  op->gpr = 0;
  op->wide = 0;
  if (*s == '(')
    {
      /* "(vi)", "(--vi)", "(vi++)", optionally with white space inside,
	 and xyzw letters after them, which may follow white space.
	 Anything else in parentheses is an expression.  */
      struct sn_vu0_operand r;
      char *t = s + 1;
      int incr = 0;

      while (*t == ' ' || *t == '\t')
	t++;
      if (t[0] == '-' && t[1] == '-')
	{
	  incr = -1;
	  t += 2;
	  while (*t == ' ' || *t == '\t')
	    t++;
	}
      if (sn_vu0_register (&t, &r)
	  && (r.kind == SN_VU0_VI || (r.kind == SN_VU0_GPR && incr == 0)))
	{
	  while (*t == ' ' || *t == '\t')
	    t++;
	  if (incr == 0 && r.kind == SN_VU0_VI && t[0] == '+' && t[1] == '+')
	    {
	      char *u = t + 2;

	      while (*u == ' ' || *u == '\t')
		u++;
	      if (*u == ')')
		{
		  incr = 1;
		  t = u;
		}
	    }
	  if (*t == ')')
	    {
	      char *f = ++t;

	      while (*f == ' ' || *f == '\t')
		f++;
	      op->fields = sn_vu0_letters (&f);
	      if (op->fields != 0)
		t = f;
	      op->kind = SN_VU0_MEM;
	      op->reg = r.reg;
	      op->incr = incr;
	      op->gpr = r.kind == SN_VU0_GPR;
	      *ps = t;
	      return;
	    }
	}
    }
  else if (sn_vu0_register (&s, op)
	   /* A general register is a register only alone ("$3+1" is an
	      expression).  */
	   && (op->kind != SN_VU0_GPR || strchr ("+-*/%&|^<>!=", *s) == NULL
	       || *s == '\0'))
    {
      *ps = s;
      return;
    }
  op->kind = SN_VU0_EXPR;
  op->fields = 0;
  /* A wide constant is out of range only where an expression is the
     operand (see sn_vu0_match).  */
  wide = sn_wide_seen;
  sn_wide_seen = 0;
  my_getExpression (&op->ex, *ps);
  op->wide = sn_wide_seen;
  sn_wide_seen = wide;
  *ps = expr_end;
  /* An operand left out before a comma ("$vf1,,$vf2").  */
  if (op->ex.X_op == O_absent && ! sn_expr_error)
    {
      as_bad (_("Syntax error in expression"));
      sn_end_statement ();
      sn_expr_error = 1;
    }
}

/* Whether the operand O is of the kind the letter C of a form wants.  */

static int
sn_vu0_kind_ok (c, o)
     int c;
     const struct sn_vu0_operand *o;
{
  int want, incr = 0;

  switch (c)
    {
    case 'A': want = SN_VU0_ACC; break;
    case 'Q': want = SN_VU0_Q; break;
    case 'I': want = SN_VU0_I; break;
    case 'R': want = SN_VU0_R; break;
    case 'd': case 's': case 't': case 'u': case 'r':
      want = SN_VU0_VI;
      break;
    case 'i': case 'j': want = SN_VU0_EXPR; break;
    case 'p': case 'q': incr = 1; want = SN_VU0_MEM; break;
    case 'm': case 'n': incr = -1; want = SN_VU0_MEM; break;
    case 'S': want = SN_VU0_MEM; break;
    default: want = SN_VU0_VF; break;
    }
  return (o->kind == want
	  && ! (want == SN_VU0_MEM && (o->gpr || o->incr != incr)));
}

/* Whether MASK has exactly one of the xyzw bits.  */
#define SN_VU0_ONE_FIELD(mask) \
  ((mask) == 8 || (mask) == 4 || (mask) == 2 || (mask) == 1)

/* The suffix of vmtir, the field of its second operand ("vmtir.y
   $vi1,$vf2"), or 0.  */
static int sn_vu0_fsf;

/* Match the NOPS operands OPS, REST the text after them, against the
   form INSN of a VU0 instruction whose xyzw suffix (letter DKIND of the
   form, 0 for none) gave DEST.  Return 0 if they do not match; else
   assemble INSN into IP, or set insn_error, and return 1.  */

static int
sn_vu0_match (insn, ops, nops, dkind, dest, rest, ip)
     struct mips_opcode *insn;
     struct sn_vu0_operand *ops;
     int nops;
     int dkind;
     int dest;
     char *rest;
     struct mips_cl_insn *ip;
{
  char spec[4];
  struct sn_vu0_operand *use[4];
  int nspec = 0, opt = -1;
  const char *a;
  int i, j;
  unsigned int prev = 0;

  /* The operands of the form: "+L" is 'L', "(+s)" is 'S'.  */
  for (a = insn->args; *a != '\0'; a++)
    if (*a == '(')
      {
	spec[nspec++] = 'S';
	a += 3;
      }
    else if (*a == '+' && strchr ("DXYF", *++a) == NULL)
      {
	/* An operand that may be left out, for the operand before it.  */
	if (*a == '8' || *a == '9' || *a == 'u')
	  opt = nspec;
	spec[nspec++] = *a;
      }

  if (nops == nspec)
    for (i = 0; i < nspec; i++)
      use[i] = &ops[i];
  else if (nops == nspec - 1
	   && (opt >= 0 || (nspec == 1 && spec[0] == 'r')))
    for (i = j = 0; i < nspec; i++)
      use[i] = i == opt || spec[i] == 'r' ? NULL : &ops[j++];
  else
    {
      /* With more operands, those of the form that match it up to a
	 wide constant as the immediate make it out of range
	 ("viaddi $vi1,$vi2,0x10000000000000000,1").  */
      if (nops > nspec)
	for (i = 0; i < nspec && sn_vu0_kind_ok (spec[i], &ops[i]); i++)
	  if ((spec[i] == 'i' || spec[i] == 'j') && ops[i].wide)
	    sn_wide_seen = 1;
      return 0;
    }

  for (i = 0; i < nspec; i++)
    {
      struct sn_vu0_operand *o = use[i];

      if (o == NULL)
	continue;
      if (! sn_vu0_kind_ok (spec[i], o))
	return 0;
      if ((spec[i] == 'i' || spec[i] == 'j') && o->wide)
	sn_wide_seen = 1;
    }

  /* "vadd.xyz $vf1,$vf2" leaves $vf2 as its third operand.  */
  sn_two_operands = nops < nspec && opt >= 0;
  ip->insn_mo = insn;
  ip->insn_opcode = insn->match;
  /* Without a suffix, the fields of the first operand that has any
     are the instruction's ("vadd $vf1xyz,$vf2,$vf3"), else xyzw.  */
  if (dest < 0)
    {
      dest = 0xf;
      for (i = 0; i < nspec; i++)
	if (use[i] != NULL && use[i]->fields != 0
	    && strchr ("56789pqmnS", spec[i]) != NULL)
	  {
	    dest = use[i]->fields;
	    break;
	  }
    }
  if (dkind == 'X' && dest != 0xe)
    {
      insn_error = _("dest must be xyz");
      return 1;
    }
  for (i = 0; i < nspec; i++)
    {
      struct sn_vu0_operand *o = use[i];
      offsetT v;

      if (o == NULL)
	continue;
      switch (spec[i])
	{
	case 'A':
	  /* The letters of ACC are not checked against the suffix.  */
	  if (dkind == 'D')
	    break;
	  /* Fall through.  */
	case '5': case '6': case '7': case '8': case '9':
	case 'p': case 'q': case 'm': case 'n': case 'S':
	  if (o->fields != 0 && o->fields != dest)
	    {
	      insn_error = (dkind == 'X' || dkind == 'Y'
			    ? _("dest must be xyz")
			    : _("DEST field in operand does not match \
DEST field in instruction"));
	      return 1;
	    }
	  break;
	case 'N':
	  if (o->fields != 0 && o->fields != (8 >> (insn->match & 3)))
	    {
	      insn_error = (dkind == 'Y' ? _("broadcast field must be w")
			    : _("DEST field in operand does not match \
DEST field in instruction"));
	      return 1;
	    }
	  break;
	case 'L': case 'M':
	  if (sn_vu0_fsf != 0)
	    {
	      if (o->fields != 0 && o->fields != sn_vu0_fsf)
		{
		  insn_error = _("DEST field in operand does not match \
DEST field in instruction");
		  return 1;
		}
	      if (! SN_VU0_ONE_FIELD (sn_vu0_fsf))
		{
		  insn_error = _("only one field may be specified");
		  return 1;
		}
	      o->fields = sn_vu0_fsf;
	    }
	  if (! SN_VU0_ONE_FIELD (o->fields))
	    {
	      insn_error = _("Invalid FSF/FTF specification");
	      return 1;
	    }
	  break;
	case 'i': case 'j':
	  if (o->ex.X_op != O_constant)
	    {
	      insn_error = _("constant expression expected");
	      return 1;
	    }
	  v = spec[i] == 'j' ? - o->ex.X_add_number : o->ex.X_add_number;
	  /* (A big constant by its value, "0xfffffffffffffff0" is out of
	     range.)  */
	  if (sn_type (&o->ex) == SN_BIG
	      ? ! sn_big_in (&o->ex, spec[i] == 'j' ? -15 : -16,
			     spec[i] == 'j' ? 16 : 15)
	      : v < -16 || v > 15)
	    {
	      insn_error = _("5 bit expression not in range -16..15");
	      return 1;
	    }
	  break;
	case 'r':
	  if (o->reg != 27)
	    {
	      insn_error = _("expected vi27");
	      return 1;
	    }
	  break;
	}
    }
  if (*rest != '\0')
    {
      insn_error = _("junk at end of line");
      return 1;
    }

  if (dkind != 0)
    ip->insn_opcode |= dest << OP_SH_DEST;
  for (i = 0; i < nspec; i++)
    {
      struct sn_vu0_operand *o = use[i];
      unsigned int r = o != NULL ? (unsigned int) o->reg : prev;
      int field;

      switch (spec[i])
	{
	case '5': case 'd':
	  ip->insn_opcode |= r << OP_SH_FD;
	  break;
	case '6': case '8': case 's': case 'u': case 'p': case 'm': case 'S':
	  ip->insn_opcode |= r << OP_SH_FS;
	  break;
	case '7': case '9': case 'N': case 't': case 'q': case 'n':
	  ip->insn_opcode |= r << OP_SH_FT;
	  break;
	case 'L': case 'M':
	  field = (o->fields == 8 ? 0 : o->fields == 4 ? 1
		   : o->fields == 2 ? 2 : 3);
	  if (spec[i] == 'L')
	    ip->insn_opcode |= (r << OP_SH_FS) | (field << OP_SH_FSF);
	  else
	    ip->insn_opcode |= (r << OP_SH_FT) | (field << OP_SH_FTF);
	  break;
	case 'i': case 'j':
	  ip->insn_opcode |= (((spec[i] == 'j' ? - o->ex.X_add_number
				: o->ex.X_add_number) & 0x1f)
			      << OP_SH_FD);
	  break;
	case 'r':
	  ip->insn_opcode |= 27 << OP_SH_FS;
	  break;
	}
      prev = r;
    }
  return 1;
}

/* Assemble the VU0 macro instruction INSN, or another form of its
   name, into IP: S is where its operands start, or its suffix if FULL
   is zero (the mnemonic had a '.').  */

void
sn_vu0_ip (insn, s, full, ip)
     struct mips_opcode *insn;
     char *s;
     int full;
     struct mips_cl_insn *ip;
{
  struct sn_vu0_operand ops[3];
  int nops = 0, gpr = 0;
  int dkind = 0, dest = 0;
  const char *name = insn->name;
  /* A suffix of vopmsub or vopmula which is not one is reported once
     the operands match a form ("vopmsub.q $vf1,$vf2,$vf3").  */
  int bad_suffix = 0;

  /* The xyzw suffix: "+D" any mask (xyzw if none), "+X" and "+Y" only
     xyz (the default; for "+Y" that is checked first), "+F" one
     field.  Any other instruction takes the suffix for its first
     operand.  */
  if (strchr ("DXYF", insn->args[1]) != NULL)
    {
      dkind = insn->args[1];
      if (! full)
	{
	  char *p = s;

	  dest = sn_vu0_letters (&p);
	  if (*p != '\0' && *p != ' ' && *p != '\t')
	    {
	      if (dkind != 'X')
		{
		  insn_error = _("Invalid dest specification");
		  return;
		}
	      bad_suffix = 1;
	      dest = 0xe;
	      while (*p != '\0' && *p != ' ' && *p != '\t')
		p++;
	    }
	  s = p;
	}
      if (dkind == 'F')
	{
	  if (! SN_VU0_ONE_FIELD (dest))
	    {
	      insn_error = _("only one field may be specified");
	      return;
	    }
	}
      else if (dest == 0)
	dest = dkind == 'D' ? -1 : 0xe;
      if (dkind == 'Y' && dest != 0xe)
	{
	  insn_error = _("dest must be xyz");
	  return;
	}
    }

  /* vmtir takes the field of its second operand as a suffix; for
     another instruction that takes none the operands start at the '.'
     ("viadd. $vi1,$vi2,$vi3" has the operand ". $vi1").  */
  sn_vu0_fsf = 0;
  if (! full && dkind == 0 && strcmp (insn->args, "+t,+L") != 0)
    *--s = '.';
  else if (! full && dkind == 0)
    {
      char *p = s;

      sn_vu0_fsf = sn_vu0_letters (&p);
      if (*p != '\0' && *p != ' ' && *p != '\t')
	{
	  insn_error = _("Invalid dest specification");
	  return;
	}
      s = p;
    }

  while (*s == ' ' || *s == '\t')
    s++;

  /* vcallms: one expression, a microprogram address.  */
  if (insn->args[1] == 'c')
    {
      expressionS ex;

      my_getExpression (&ex, s);
      for (s = expr_end; *s == ' ' || *s == '\t'; s++)
	;
      ip->insn_mo = insn;
      ip->insn_opcode = insn->match;
      if (ex.X_op == O_constant)
	{
	  /* ps2eeas checks the address divided by 8 ("vcallms -7" is
	     "vcallms 0").  */
	  if (sn_type (&ex) == SN_BIG
	      ? ! sn_big_in (&ex, -7, 0x3ffff)
	      : ex.X_add_number <= -8 || ex.X_add_number > 0x3ffff)
	    {
	      insn_error = _("vcallms address not in range");
	      return;
	    }
	  ip->insn_opcode |= (((ex.X_add_number / 8) & OP_MASK_VCALLMS)
			      << OP_SH_VCALLMS);
	}
      else
	{
	  /* With %lo or %hi, a value put in place in the second pass
	     (see md_apply_fix).  */
	  sn_wrap_reloc (&ex);
	  ex.X_sn_reloc = 0;
	  imm_expr = ex;
	  imm_reloc = BFD_RELOC_MIPS15_S3;
	}
      if (*s != '\0')
	insn_error = _("junk at end of line");
      return;
    }

  if (*s != '\0')
    for (;;)
      {
	sn_vu0_operand (&s, &ops[nops]);
	if (ops[nops].kind == SN_VU0_GPR || ops[nops].gpr)
	  gpr = 1;
	nops++;
	while (*s == ' ' || *s == '\t')
	  s++;
	if (*s != ',')
	  break;
	s++;
	while (*s == ' ' || *s == '\t')
	  s++;
	if (nops == 3)
	  break;
	/* A general register before an operand left out at the end
	   ("vadd $3,$vf2,").  */
	if (*s == '\0' && gpr)
	  {
	    insn_error = _("illegal register");
	    return;
	  }
      }

  for (;; insn++)
    {
      if (sn_vu0_match (insn, ops, nops, dkind, dest, s, ip))
	{
	  if (bad_suffix)
	    insn_error = _("Invalid dest specification");
	  return;
	}
      if (insn + 1 >= &mips_opcodes[NUMOPCODES]
	  || strcmp (insn[1].name, name) != 0)
	break;
    }
  /* No form matched.  */
  insn_error = gpr ? _("illegal register") : _("illegal operands");
}

/* Whether the mnemonic STR, N characters with a '.', is a VU0 macro
   instruction and its xyzw suffix ("vadd.xyz", but not "vdiv.x").  */

int
sn_vu0_suffix (str, n)
     const char *str;
     size_t n;
{
  char name[16];
  size_t d = (const char *) memchr (str, '.', n) - str;
  struct mips_opcode *insn;

  if (d >= sizeof name)
    return 0;
  memcpy (name, str, d);
  name[d] = '\0';
  insn = (struct mips_opcode *) hash_find (op_hash, name);
  return (insn != NULL && insn->args[0] == '+'
	  && (strchr ("DXYF", insn->args[1]) != NULL
	      || strcmp (insn->args, "+t,+L") == 0));
}

/* Whether NAME, N characters long, an operand of a VU0 macro
   instruction if VU0, names a VU0 register rather than a symbol: Q, I
   and R, and ACC, vfN and viN (N up to 31) with or without fields, in
   either case.  */

int
sn_vu0_keeps (name, n, vu0)
     const char *name;
     size_t n;
     int vu0;
{
  size_t i = 0;
  unsigned int r = 0;

  if (! vu0)
    return 0;
  if (n == 1)
    return strchr ("qirQIR", name[0]) != NULL;
  if (n >= 3 && strncasecmp (name, "acc", 3) == 0)
    i = 3;
  else if (n >= 3 && SN_TOLOWER (name[0]) == 'v'
	   && (SN_TOLOWER (name[1]) == 'f' || SN_TOLOWER (name[1]) == 'i')
	   && isdigit ((unsigned char) name[2]))
    {
      for (i = 2; i < n && isdigit ((unsigned char) name[i]); i++)
	if ((r = r * 10 + name[i] - '0') > 31)
	  return 0;
    }
  else
    return 0;
  for (; i < n; i++)
    if (strchr ("xyzwXYZW", name[i]) == NULL)
      return 0;
  return 1;
}

/* Whether S (after blanks) starts with the name of a VU0 register, a
   floating point one ($vfN) if KINDS has 'f', an integer one ($viN) if
   it has 'i', N from 0 to 31, either case, the '$' optional; if so its
   number goes to *REGNO and the end of the name to *END.  */

int
sn_vu0_name (s, kinds, regno, end)
     char *s;
     const char *kinds;
     unsigned int *regno;
     char **end;
{
  unsigned int r = 0;
  char kind;

  while (*s == ' ' || *s == '\t')
    s++;
  if (*s == '$')
    s++;
  if (SN_TOLOWER (s[0]) != 'v')
    return 0;
  kind = SN_TOLOWER (s[1]);
  if ((kind != 'f' && kind != 'i') || strchr (kinds, kind) == NULL
      || ! isdigit ((unsigned char) s[2]))
    return 0;
  for (s += 2; isdigit ((unsigned char) *s); s++)
    if ((r = r * 10 + *s - '0') > 31)
      return 0;
  *regno = r;
  *end = s;
  return 1;
}

/* The moves to and from COP2 (qmfc2, qmtc2, cfc2, ctc2) and its loads
   and stores (lqc2, sqc2) take a VU0 register as operand SLOT: $vfN or
   $viN for qmfc2 and qmtc2, $viN for cfc2 and ctc2, $vfN for lqc2 and
   sqc2.  For INSN, one of them, return the slot, and the kinds of
   register it takes in *KINDS; -1 for another instruction.  */

int
sn_cop2_slot (insn, kinds)
     const struct mips_opcode *insn;
     const char **kinds;
{
  int op = insn->match >> 26;
  int rs = (insn->match >> 21) & 0x1f;

  if (op == 0x36 || op == 0x3e)
    {
      *kinds = "f";
      return 0;
    }
  if (op != 0x12 || (insn->match & (1 << 25)) != 0)
    return -1;
  if (rs == 1 || rs == 5)
    *kinds = "fi";
  else if (rs == 2 || rs == 6)
    *kinds = "i";
  else
    return -1;
  return 1;
}
