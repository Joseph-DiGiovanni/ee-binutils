/* sn-expr.c -- the values of ps2eeas's expressions.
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

#include <string.h>

#include "as.h"
#include "ps2eeas.h"
#include "obstack.h"

static void sn_words PARAMS ((const expressionS *, unsigned int *));
static void sn_set_words PARAMS ((expressionS *, const unsigned int *));
static void sn_mul_words PARAMS ((unsigned int *, const unsigned int *));
static void sn_fold_big PARAMS ((operatorT, expressionS *,
				 const expressionS *));
static void sn_freeze PARAMS ((symbolS *, const expressionS *));
static int sn_set_to_symbol PARAMS ((symbolS *));
static symbolS *sn_set_target PARAMS ((symbolS *, offsetT *));
static offsetT sn_integer_part PARAMS ((double));
static int sn_eval_1 PARAMS ((const expressionS *, expressionS *));
static void sn_eval_reloc PARAMS ((int, expressionS *));
static void sn_eval_bad PARAMS ((const char *, int));
static int sn_big_in_word PARAMS ((const expressionS *));

/* Set while sn_eval works out the value of a fixup in the second pass,
   where it reports nothing (see sn_fixup_value); and once it found an
   error then.  */
static int sn_eval_quiet;
static int sn_eval_failed;
/* Set while expr folds an operation in a statement with an error in an
   operand before (sn_expr_error): its error is not reported (".word
   1.5 | %lo(1e10)").  */
int sn_fold_silent;
/* Set when sn_eval_symbol went through too many symbols (a symbol set
   to an expression with itself in it).  */
static int sn_eval_too_deep;
/* The first error of an operation it found then (not a division by
   zero).  */
static const char *sn_eval_msg;

/* Set while sn_eval works in the first pass, where the difference of
   two labels is known only within a frag.  */
int sn_eval_early;

/* ps2eeas: whether the value of the symbol S is an expression which,
   through the symbols in it, has a symbol in it again; DEPTH is how
   many symbols have been followed.  */

int
sn_self_referencing (s, depth)
     symbolS *s;
     int depth;
{
  expressionS *e = &s->sy_value;

  if (e->X_op == O_constant || e->X_op == O_register
      || e->X_op == O_sn_float || e->X_op == O_illegal
      || e->X_op == O_absent)
    return 0;
  if (depth > 64)
    return 1;
  return ((e->X_add_symbol != NULL
	   && (e->X_add_symbol == s
	       || sn_self_referencing (e->X_add_symbol, depth + 1)))
	  || (e->X_op_symbol != NULL
	      && (e->X_op_symbol == s
		  || sn_self_referencing (e->X_op_symbol, depth + 1))));
}

/* The type of the integer constant E: SN_INT, SN_LONG or SN_BIG.  A
   constant not typed by expr (a symbol's value) is an int if it fits
   in one.  */

int
sn_type (e)
     const expressionS *e;
{
  if (e->X_sn_type != 0)
    return e->X_sn_type;
  return (e->X_add_number == (offsetT) (int) e->X_add_number
	  ? SN_INT : SN_LONG);
}

double
sn_float_value (e)
     const expressionS *e;
{
  double d;

  if (e->X_op == O_sn_float)
    memcpy (&d, &e->X_add_number, sizeof d);
  else if (sn_type (e) == SN_BIG)
    {
      /* ps2eeas adds the words of a big constant 16 bits apart; a
	 negative one is the negation of that of its words negated.  */
      unsigned int w[4];
      volatile double v;
      int i, neg;

      sn_words (e, w);
      neg = (w[3] & 0x80000000) != 0;
      if (neg)
	for (i = 0; i < 4; i++)
	  w[i] = - w[i];
      v = (double) w[0];
      v += (double) w[1] * 65536.0;
      v += (double) w[2] * 4294967296.0;
      v += (double) w[3] * 281474976710656.0;
      d = neg ? - v : v;
    }
  else
    d = (double) e->X_add_number;
  return d;
}

/* Whether the big constant E is in MIN .. MAX (MIN not above 0, MAX
   not below it), as ps2eeas compares a big constant with the range of
   the operand it is used for (see sn_fold_big): one of 0 or more if
   not above MAX, a negative one if below MIN.  */

int
sn_big_in (e, min, max)
     const expressionS *e;
     offsetT min;
     valueT max;
{
  expressionS l, r;

  memset (&r, 0, sizeof r);
  r.X_op = O_constant;
  r.X_sn_type = SN_LONG;
  l = *e;
  r.X_add_number = min;
  sn_fold_big (O_lt, &l, &r);
  if (l.X_add_number != 0)
    return 0;
  l = *e;
  r.X_add_number = (offsetT) max;
  if ((offsetT) max < 0)
    {
      r.X_sn_type = SN_BIG;
      r.X_sn_high = 0;
    }
  sn_fold_big (O_gt, &l, &r);
  return l.X_add_number == 0;
}

void
sn_make_float (e, d)
     expressionS *e;
     double d;
{
  e->X_op = O_sn_float;
  e->X_add_symbol = NULL;
  e->X_op_symbol = NULL;
  e->X_add_number = 0;
  memcpy (&e->X_add_number, &d, sizeof d);
  e->X_sn_type = 0;
}

/* The integer part of D, the part before the point; a value out of
   range is the smallest one.  */

static offsetT
sn_integer_part (d)
     double d;
{
  if (d < 9223372036854775808.0 && d >= -9223372036854775808.0)
    return (offsetT) d;
  return (offsetT) ((valueT) 1 << 63);
}

/* Make the floating point value E an integer (see sn_integer_part).
   One below -2**63 or of 2**64 or more is the big constant of its
   integer part, out of range but in 16 bytes, which take any value as
   sn_float_words makes it.  */

void
sn_to_integer (e)
     expressionS *e;
{
  double d = sn_float_value (e);

  e->X_sn_f128 = 1;
  e->X_sn_fval = d;
  e->X_add_number = sn_integer_part (d);
  e->X_op = O_constant;
  e->X_sn_type = SN_LONG;
  e->X_unsigned = 0;
  if (d < -9223372036854775808.0 || d >= 18446744073709551616.0)
    {
      double m = d < 0 ? -d : d, hi;
      valueT h, l;

      hi = m / 18446744073709551616.0;
      hi = hi >= 18446744073709551616.0 ? 18446744073709551615.0 : hi;
      h = (valueT) hi;
      l = (valueT) (m - (double) h * 18446744073709551616.0);
      if (d < 0)
	{
	  h = ~h + (l == 0);
	  l = - l;
	}
      e->X_add_number = (offsetT) l;
      e->X_sn_high = (offsetT) h;
      e->X_sn_type = SN_BIG;
      e->X_sn_wide = 1;
    }
}

/* The 16 bytes ps2eeas makes of the floating point value D, as words
   from the lowest into W: those of its integer part, each negated for
   a negative D.  Return 0 if D is out of their range (below -2**127,
   2**128 or more).  */

int
sn_float_words (d, w)
     double d;
     unsigned int *w;
{
  double m = d < 0 ? -d : d;
  int i;

  if (m >= 340282366920938463463374607431768211456.0
      || d < -170141183460469231731687303715884105728.0)
    return 0;
  for (i = 3; i >= 0; i--)
    {
      double unit = 1.0, q;
      int k;

      for (k = 0; k < i; k++)
	unit *= 4294967296.0;
      q = m / unit;
      q = q < 4294967296.0 ? q : 4294967295.0;
      w[i] = (unsigned int) q;
      m -= (double) w[i] * unit;
      if (m < 0)
	m = 0;
    }
  if (d < 0)
    for (i = 0; i < 4; i++)
      w[i] = - w[i];
  return 1;
}

/* ps2eeas's big constants (SN_BIG: an unsigned long long out of range
   of a long long, a string of more than 8 characters, and what is made
   from either) are of 128 bits.  The constant E as four words of 32
   bits, the least significant first, into W; an int or a long long is
   extended with its sign.  */

static void
sn_words (e, w)
     const expressionS *e;
     unsigned int *w;
{
  valueT lo = (valueT) e->X_add_number;
  valueT hi;

  if (sn_type (e) == SN_BIG)
    hi = (valueT) e->X_sn_high;
  else
    hi = e->X_add_number < 0 ? ~ (valueT) 0 : 0;
  w[0] = (unsigned int) lo;
  w[1] = (unsigned int) (lo >> 32);
  w[2] = (unsigned int) hi;
  w[3] = (unsigned int) (hi >> 32);
}

/* E = the big constant of the words W.  */

static void
sn_set_words (e, w)
     expressionS *e;
     const unsigned int *w;
{
  e->X_op = O_constant;
  e->X_add_number = (offsetT) (((valueT) w[1] << 32) | w[0]);
  e->X_sn_high = (offsetT) (((valueT) w[3] << 32) | w[2]);
  e->X_sn_type = SN_BIG;
  e->X_sn_wide = e->X_sn_high > 0;
  e->X_unsigned = 0;
}

/* ps2eeas: -E, ~E or !E (OP '-', '~' or '"', '!') of the big constant
   E.  A negation negates each word, without a carry between them.  */

void
sn_unary_big (op, e)
     int op;
     expressionS *e;
{
  unsigned int w[4];
  int i;

  sn_words (e, w);
  if (op == '!')
    {
      e->X_add_number = (w[0] | w[1] | w[2] | w[3]) == 0;
      e->X_sn_type = SN_INT;
      e->X_sn_wide = 0;
      return;
    }
  for (i = 0; i < 4; i++)
    w[i] = op == '-' ? - w[i] : ~ w[i];
  sn_set_words (e, w);
}

/* The error MSG of an operation, but while sn_eval is quiet; if ENDS,
   it ends the statement.  */

static void
sn_eval_bad (msg, ends)
     const char *msg;
     int ends;
{
  if (sn_eval_quiet)
    {
      if (! sn_eval_failed)
	sn_eval_msg = msg;
      sn_eval_failed = 1;
    }
  else if (! sn_fold_silent)
    {
      as_bad ("%s", msg);
      if (ends)
	sn_end_statement ();
    }
}

/* A division (OP O_divide) or remainder by zero, reported once for the
   statement, after which nothing else in it is.  */

void
sn_zero_divisor (op)
     operatorT op;
{
  if (sn_eval_quiet)
    {
      sn_eval_failed = 1;
      return;
    }
  if (! sn_expr_error)
    {
      as_bad (op == O_divide ? _("Division by zero")
	      : _("Remainder by zero"));
      sn_end_statement ();
    }
  sn_expr_error = 1;
}

/* A = A * B, of 128 bits (see sn_words).  */

static void
sn_mul_words (a, b)
     unsigned int *a;
     const unsigned int *b;
{
  unsigned int t[4];
  valueT c;
  int i, j;

  memset (t, 0, sizeof t);
  for (i = 0; i < 4; i++)
    for (j = 0, c = 0; i + j < 4; j++)
      {
	c += (valueT) a[i] * b[j] + t[i + j];
	t[i + j] = (unsigned int) c;
	c >>= 32;
      }
  memcpy (a, t, sizeof t);
}

/* ps2eeas: L OP R, constants one of which at least is big, into L, a
   big constant.  An addition, a multiplication and the bitwise
   operations are those of 128-bit integers.  A subtraction borrows
   from a word whenever adding the same words would carry into it.  A
   quotient is 1 when L and R differ in sign, else 0xffffffff, and a
   remainder is L - (L / R) * R by these rules.  A shift of a big L by
   a count (the low word of R) of 0 or less leaves it, of 128 or more
   gives 0; a right shift brings in zeros.  L is below R when it is
   negative and R is not, or when both are positive and L is less, or
   both negative and L is not less; a comparison gives an int.  */

static void
sn_fold_big (op, l, r)
     operatorT op;
     expressionS *l;
     const expressionS *r;
{
  unsigned int a[4], b[4], t[4];
  valueT c = 0;
  int i, j, below, n;

  sn_words (l, a);
  sn_words (r, b);
  switch (op)
    {
    case O_add:
      c = 0;
      for (i = 0; i < 4; i++)
	{
	  c += (valueT) a[i] + b[i];
	  a[i] = (unsigned int) c;
	  c >>= 32;
	}
      break;

    case O_subtract:
    sub:
      for (i = 0, n = 0; i < 4; i++)
	{
	  unsigned int d = a[i] - b[i] - n;

	  n = n ? d <= a[i] : d < a[i];
	  a[i] = d;
	}
      break;

    case O_multiply:
      sn_mul_words (a, b);
      break;

    case O_divide:
    case O_modulus:
      if ((b[0] | b[1] | b[2] | b[3]) == 0)
	{
	  sn_zero_divisor (op);
	  memset (a, 0, sizeof a);
	  break;
	}
      t[0] = ((a[3] ^ b[3]) & 0x80000000) != 0 ? 1 : 0xffffffff;
      t[1] = t[2] = t[3] = 0;
      if (op == O_divide)
	{
	  memcpy (a, t, sizeof t);
	  break;
	}
      /* L - Q * R.  */
      sn_mul_words (b, t);
      goto sub;

    case O_left_shift:
    case O_right_shift:
      n = (int) b[0];
      if (n <= 0)
	break;
      if (n >= 128)
	{
	  memset (a, 0, sizeof a);
	  break;
	}
      for (; n > 0; n -= 32)
	{
	  int k = n > 32 ? 32 : n;

	  if (op == O_left_shift)
	    for (i = 3; i >= 0; i--)
	      a[i] = (unsigned int) ((((valueT) a[i] << 32)
				      | (i > 0 ? a[i - 1] : 0)) >> (32 - k));
	  else
	    for (i = 0; i < 4; i++)
	      a[i] = (unsigned int) ((((valueT) (i < 3 ? a[i + 1] : 0) << 32)
				      | a[i]) >> k);
	}
      break;

    case O_bit_inclusive_or:
    case O_bit_exclusive_or:
    case O_bit_and:
      for (i = 0; i < 4; i++)
	a[i] = (op == O_bit_inclusive_or ? a[i] | b[i]
		: op == O_bit_exclusive_or ? a[i] ^ b[i] : a[i] & b[i]);
      break;

    default:
      for (i = 3, below = 0; i >= 0; i--)
	if (a[i] != b[i])
	  {
	    below = a[i] < b[i];
	    break;
	  }
      n = (a[3] >> 31) != (b[3] >> 31) ? (int) (a[3] >> 31)
	  : (a[3] >> 31) ? ! below : below;
      j = i < 0;
      switch (op)
	{
	case O_eq: c = j; break;
	case O_ne: c = ! j; break;
	case O_lt: c = n; break;
	case O_le: c = n || j; break;
	case O_ge: c = ! n; break;
	case O_gt: c = ! (n || j); break;
	default: abort ();
	}
      l->X_op = O_constant;
      l->X_add_number = (offsetT) c;
      l->X_sn_type = SN_INT;
      l->X_sn_wide = 0;
      return;
    }
  sn_set_words (l, a);
}

/* L = L OP R, both constants.  A floating point value makes the result
   one; integers are added and so on as in C, in the larger type of the
   two (an int, a long long), or as big constants (see sn_fold_big).  */

void
sn_fold (op, l, r)
     operatorT op;
     expressionS *l;
     const expressionS *r;
{
  int type;

  /* A product with a floating point value of 0 and anything is the 0
     (the left one first), of 1 and anything the other operand, either
     of whichever type it is: "0 * 1.5" is the int 0, "0.0 * 0" the
     floating point 0, "1.0 * 3" the int 3.  */
  if (op == O_multiply && (l->X_op == O_sn_float || r->X_op == O_sn_float))
    {
      if (sn_const_is (l, 0))
	return;
      if (sn_const_is (r, 0) || sn_const_is (l, 1))
	{
	  *l = *r;
	  return;
	}
      if (sn_const_is (r, 1))
	return;
    }

  if (l->X_op == O_sn_float || r->X_op == O_sn_float)
    {
      volatile double a = sn_float_value (l);
      volatile double b = sn_float_value (r);
      volatile double v = 0;
      int cmp = -1;

      switch (op)
	{
	case O_multiply: v = a * b; break;
	case O_add: v = a + b; break;
	case O_subtract: v = a - b; break;
	case O_divide:
	  if (b == 0)
	    sn_zero_divisor (op);
	  else
	    v = a / b;
	  break;
	case O_eq: cmp = a == b; break;
	case O_ne: cmp = a != b; break;
	case O_lt: cmp = a < b; break;
	case O_le: cmp = a <= b; break;
	case O_ge: cmp = a >= b; break;
	case O_gt: cmp = a > b; break;
	case O_modulus:
	  /* (A remainder by zero is that first.)  */
	  if (b == 0)
	    sn_zero_divisor (op);
	  else
	    sn_eval_bad (_("Can't use remainder operator with floating \
point operands"), 1);
	  cmp = 0;
	  break;
	case O_left_shift:
	case O_right_shift:
	  /* ps2eeas looks at the count first.  */
	  sn_eval_bad (r->X_op == O_sn_float
		       ? _("Shift count must be an integer")
		       : _("Can only shift integer values"), 1);
	  cmp = 0;
	  break;
	default:
	  sn_eval_bad (_("Cannot perform bitwise operation on a floating \
point value"), 1);
	  cmp = 0;
	  break;
	}
      if (cmp < 0)
	sn_make_float (l, v);
      else
	{
	  l->X_op = O_constant;
	  l->X_add_number = cmp;
	  l->X_sn_type = SN_INT;
	}
      return;
    }

  /* A big X / 1 is X, and X * 0 or 0 * X the int 0.  */
  if (op == O_multiply
      && (sn_type (l) == SN_BIG) != (sn_type (r) == SN_BIG)
      && (sn_type (l) == SN_BIG ? r : l)->X_add_number == 0)
    {
      l->X_add_number = 0;
      l->X_sn_type = SN_INT;
      l->X_sn_wide = 0;
      return;
    }
  if (sn_type (l) == SN_BIG)
    {
      if (! (op == O_divide && r->X_add_number == 1
	     && (sn_type (r) != SN_BIG || r->X_sn_high == 0)))
	sn_fold_big (op, l, r);
      return;
    }
  if (sn_type (r) == SN_BIG
      && op != O_left_shift && op != O_right_shift)
    {
      sn_fold_big (op, l, r);
      return;
    }
  /* A shift is of the type of what is shifted.  */
  if (op == O_left_shift || op == O_right_shift)
    type = sn_type (l);
  else
    type = sn_type (l) > sn_type (r) ? sn_type (l) : sn_type (r);
  if (type == SN_INT)
    {
      unsigned int a = (unsigned int) l->X_add_number;
      unsigned int b = (unsigned int) r->X_add_number;
      int sa = (int) a, sb = (int) b;
      unsigned int v = 0;

      switch (op)
	{
	case O_multiply: v = a * b; break;
	case O_add: v = a + b; break;
	case O_subtract: v = a - b; break;
	case O_divide:
	case O_modulus:
	  if (b == 0)
	    sn_zero_divisor (op);
	  else if (sb == -1)
	    v = op == O_divide ? 0 - a : 0;
	  else
	    v = op == O_divide ? (unsigned int) (sa / sb)
	      : (unsigned int) (sa % sb);
	  break;
	case O_left_shift: v = a << (b & 31); break;
	case O_right_shift:
	  v = sa < 0 ? ~(~a >> (b & 31)) : a >> (b & 31);
	  break;
	case O_bit_inclusive_or: v = a | b; break;
	case O_bit_exclusive_or: v = a ^ b; break;
	case O_bit_and: v = a & b; break;
	case O_eq: v = sa == sb; break;
	case O_ne: v = sa != sb; break;
	case O_lt: v = sa < sb; break;
	case O_le: v = sa <= sb; break;
	case O_ge: v = sa >= sb; break;
	case O_gt: v = sa > sb; break;
	default: abort ();
	}
      l->X_add_number = (offsetT) (int) v;
    }
  else
    {
      valueT a = (valueT) l->X_add_number;
      valueT b = (valueT) r->X_add_number;
      offsetT sa = (offsetT) a, sb = (offsetT) b;
      /* The count of a shift is a byte.  */
      unsigned int c = (unsigned int) (b & 0xff);
      valueT v = 0;

      switch (op)
	{
	case O_multiply: v = a * b; break;
	case O_add: v = a + b; break;
	case O_subtract: v = a - b; break;
	case O_divide:
	case O_modulus:
	  if (b == 0)
	    sn_zero_divisor (op);
	  else if (sb == -1)
	    v = op == O_divide ? 0 - a : 0;
	  else
	    v = op == O_divide ? (valueT) (sa / sb) : (valueT) (sa % sb);
	  break;
	case O_left_shift: v = c >= 64 ? 0 : a << c; break;
	case O_right_shift:
	  if (sa >= 0)
	    v = c >= 64 ? 0 : a >> c;
	  else
	    v = c >= 64 ? ~(valueT) 0 : ~(~a >> c);
	  break;
	case O_bit_inclusive_or: v = a | b; break;
	case O_bit_exclusive_or: v = a ^ b; break;
	case O_bit_and: v = a & b; break;
	case O_eq: v = a == b; type = SN_INT; break;
	case O_ne: v = a != b; type = SN_INT; break;
	case O_lt: v = sa < sb; type = SN_INT; break;
	case O_le: v = sa <= sb; type = SN_INT; break;
	case O_ge: v = sa >= sb; type = SN_INT; break;
	case O_gt: v = sa > sb; type = SN_INT; break;
	default: abort ();
	}
      l->X_add_number = (offsetT) v;
    }
  l->X_op = O_constant;
  l->X_sn_type = type;
  l->X_unsigned = 0;
}

/* The value of the symbol S for sn_eval: 0 if it is not a constant
   (an undefined symbol, a label).  */

int
sn_eval_symbol (s, v)
     symbolS *s;
     expressionS *v;
{
  static int depth;
  int ok;

  if (depth == 0)
    sn_eval_too_deep = 0;
  /* A symbol set to one defined only later ("x=y;y=3") is still
     undefined.  */
  if (S_GET_SEGMENT (s) != absolute_section
      && S_GET_SEGMENT (s) != expr_section
      && ! (S_GET_SEGMENT (s) == undefined_section
	    && s->sy_value.X_op != O_constant))
    return 0;
  if (depth > 64)
    {
      sn_eval_too_deep = 1;
      return 0;
    }
  depth++;
  ok = sn_eval (&s->sy_value, v);
  depth--;
  /* "x = %lo(y)" or "x = %hi(y)", or a symbol for %lo(y) or %hi(y) in
     an expression.  */
  if (ok && s->sn_reloc_op != 0)
    {
      if (s->sn_reloc_op != SN_RELOC_LO && s->sn_reloc_op != SN_RELOC_HI)
	return 0;
      sn_eval_reloc (s->sn_reloc_op, v);
    }
  /* Used in the first pass, a symbol set to symbols defined since
     keeps the value it has now ("x = y; y = 5; .word x; y = 6" gives
     x 5).  */
  if (ok && sn_eval_early && S_GET_SEGMENT (s) == undefined_section)
    sn_freeze (s, v);
  return ok;
}

/* Make S, set to an expression whose value V is now known, a symbol
   set to that constant.  */

static void
sn_freeze (s, v)
     symbolS *s;
     const expressionS *v;
{
  /* And so is what stood for it where it was used before.  */
  if (s->sn_def != NULL)
    sn_freeze (s->sn_def, v);
  S_SET_SEGMENT (s, absolute_section);
  s->sy_frag = &zero_address_frag;
  s->sn_reloc_op = 0;
  if (v->X_op == O_sn_float)
    {
      s->sy_value = *v;
      s->sn_float = 1;
      return;
    }
  S_SET_VALUE (s, (valueT) v->X_add_number);
  if (v->X_sn_type == SN_BIG)
    {
      s->sy_value.X_sn_type = SN_BIG;
      s->sy_value.X_sn_high = v->X_sn_high;
      s->sy_value.X_sn_wide = v->X_sn_wide;
    }
  else
    {
      s->sy_value.X_sn_type = 0;
      s->sy_value.X_sn_wide = 0;
    }
}

/* Whether S was set to a symbol plus a constant ("x = y", "x = y + 4",
   but not to %lo or %hi of it), which was defined only since, or was a
   label (S has its value then).  */

static int
sn_set_to_symbol (s)
     symbolS *s;
{
  if (s->sn_alias == NULL || s->sn_reloc_op != 0)
    return 0;
  if (S_GET_SEGMENT (s) == undefined_section)
    return s->sy_value.X_op == O_symbol;
  return (! s->sn_alias_add && S_GET_SEGMENT (s) != absolute_section
	  && S_GET_SEGMENT (s) != reg_section
	  && S_GET_SEGMENT (s) != expr_section);
}

/* The symbol S was set to, and the constant added (see
   sn_set_to_symbol).  */

static symbolS *
sn_set_target (s, add)
     symbolS *s;
     offsetT *add;
{
  if (S_GET_SEGMENT (s) != undefined_section)
    return s->sn_alias;
  *add += s->sy_value.X_add_number;
  return s->sy_value.X_add_symbol;
}

/* For S, set to a symbol Y ("x = y", "x = y + 4") that is not a
   constant yet, make E what S stands for where it is used: the symbol
   at the end of the symbols set to symbols in turn ("y = a", "y = a +
   4", and so on), which was not set to another (a label, an undefined
   symbol), plus the constants added on the way, whatever S is set to
   later ("x = y; .word x; x = 3" is y).  For S set to Y plus a
   constant and Y to a label defined by now, that is what S stands for
   from here on ("x = y + 4; y = a; a: .word x; y = 5; .word x" is a +
   4 twice, and x cannot be evaluated).  Return 0 if S is not set so.  */

int
sn_equate_target (s, e)
     symbolS *s;
     expressionS *e;
{
  symbolS *t, *last;
  offsetT add = 0, last_add = 0;
  int depth = 0, added = 0;

  if (S_GET_SEGMENT (s) != undefined_section || ! sn_set_to_symbol (s))
    return 0;
  t = last = s;
  while (sn_set_to_symbol (t))
    {
      if (++depth > 64)
	return 0;
      if (t != s && t->sn_alias_add)
	added = 1;
      last = t;
      last_add = add;
      t = sn_set_target (t, &add);
    }
  /* Not an expression ("y = a * 2"); while a symbol is set, only one
     set to another symbol ("z = x; x = y; y = a"), or to a label plus
     a constant ("z = x; x = a + 4").  */
  if ((S_GET_SEGMENT (t) == undefined_section
       && t->sy_value.X_op != O_constant)
      || (sn_equating && depth < 2
	  && ! (s->sn_alias_add && S_IS_DEFINED (t)
		&& SEG_NORMAL (S_GET_SEGMENT (t)))))
    return 0;
  e->X_op = O_symbol;
  e->X_add_symbol = t;
  e->X_add_number = add;
  e->X_sn_add = s->sn_alias_add || added;
  if (S_IS_DEFINED (t) && SEG_NORMAL (S_GET_SEGMENT (t)))
    {
      if (s->sn_alias_add && ! added)
	{
	  s->sy_value.X_op = O_symbol;
	  s->sy_value.X_add_symbol = t;
	  s->sy_value.X_op_symbol = NULL;
	  s->sy_value.X_add_number = add;
	  s->sn_alias = t;
	  if (s->sn_def != NULL)
	    {
	      s->sn_def->sy_value = s->sy_value;
	      s->sn_def->sn_alias = t;
	    }
	}
    }
  /* What the last symbol set to a symbol stood for then.  */
  else if (! sn_equating)
    {
      e->X_add_symbol = sn_def_node (last);
      e->X_add_number = last_add;
    }
  return 1;
}

/* The expression symbol standing for the value S is set to (see
   sn_def), made where it is first used.  */

symbolS *
sn_def_node (s)
     symbolS *s;
{
  if (s->sn_def == NULL)
    {
      symbolS *n = sn_new_expr_symbol (&s->sy_value);

      /* (One for an expression, "x = y * 2", is an expression
	 symbol like any.)  */
      n->sn_node = s->sy_value.X_op == O_symbol;
      n->sn_alias = s->sn_alias;
      n->sn_alias_add = s->sn_alias_add;
      s->sn_def = n;
    }
  return s->sn_def;
}

/* The register S stands for: S itself if it is one ("$3", or a symbol
   set to it), or the symbol it was set to stands for one, with no
   constant added ("x = y; y = $3"), in which case S is made that
   register, as when used in the first pass.  NULL otherwise.  */

symbolS *
sn_register_alias (s)
     symbolS *s;
{
  static int depth;
  symbolS *r;

  if (S_GET_SEGMENT (s) == reg_section)
    return s;
  if (S_GET_SEGMENT (s) != undefined_section || s->sn_alias == NULL
      || s->sn_alias_add || s->sn_reloc_op != 0
      || s->sy_value.X_op != O_symbol || depth > 64)
    return NULL;
  depth++;
  r = sn_register_alias (s->sy_value.X_add_symbol);
  depth--;
  if (r == NULL)
    return NULL;
  S_SET_SEGMENT (s, reg_section);
  S_SET_VALUE (s, S_GET_VALUE (r));
  s->sn_fpr = r->sn_fpr;
  s->sy_frag = &zero_address_frag;
  return s;
}

/* A symbol NAME for the general register (floating point if FPR)
   number REGNO, which is not in the symbol table.  */

symbolS *
sn_register_symbol (name, fpr, regno)
     const char *name;
     int fpr;
     valueT regno;
{
  symbolS *s = symbol_create (name, reg_section, regno,
			      &zero_address_frag);

  s->sn_fpr = fpr;
  s->sy_resolved = 1;
  return s;
}

/* %lo (RELOC SN_RELOC_LO) or %hi (SN_RELOC_HI) of the integer constant
   V, in place, as ps2eeas works them out: %hi the high 16 bits with
   the sign of the low ones carried in, sign extended; %lo the low 16
   bits, sign extended for a long long, 0 for a 128-bit integer.  */

void
sn_reloc_value (reloc, v)
     int reloc;
     expressionS *v;
{
  valueT x = (valueT) v->X_add_number;
  int sext;

  if (reloc == SN_RELOC_HI)
    {
      x = ((x + 0x8000) >> 16) & 0xffff;
      sext = 1;
    }
  else
    {
      x = sn_type (v) == SN_BIG ? 0 : x & 0xffff;
      sext = sn_type (v) == SN_LONG;
    }
  v->X_add_number = (sext && (x & 0x8000) != 0
		     ? (offsetT) x - 0x10000 : (offsetT) x);
  v->X_unsigned = 0;
  v->X_sn_type = SN_INT;
  v->X_sn_wide = 0;
  v->X_sn_high = 0;
}

/* sn_reloc_value of the value VALUE of a symbol.  */

valueT
sn_reloc_apply (reloc, value)
     int reloc;
     valueT value;
{
  expressionS v;

  memset (&v, 0, sizeof v);
  v.X_op = O_constant;
  v.X_add_number = (offsetT) value;
  sn_reloc_value (reloc, &v);
  return (valueT) v.X_add_number;
}

/* E, an expression which is not a constant, with %lo or %hi at its top
   (X_sn_reloc), made a symbol for it: an expression symbol of E's
   operand, which is given the operator; else E is left alone.  */

void
sn_wrap_reloc (e)
     expressionS *e;
{
  symbolS *s;
  int reloc = e->X_sn_reloc;

  if (reloc != SN_RELOC_LO && reloc != SN_RELOC_HI)
    return;
  e->X_sn_reloc = 0;
  s = sn_new_expr_symbol (e);
  s->sn_reloc_op = reloc;
  e->X_op = O_symbol;
  e->X_add_symbol = s;
  e->X_op_symbol = NULL;
  e->X_add_number = 0;
  e->X_sn_add = 0;
  e->X_sn_fadd = 0;
  e->X_unsigned = 0;
}

/* Whether E is the constant V, an integer or a floating point value.  */

int
sn_const_is (e, v)
     const expressionS *e;
     int v;
{
  if (e->X_op == O_constant)
    return sn_type (e) != SN_BIG && e->X_add_number == v;
  return e->X_op == O_sn_float && sn_float_value (e) == (double) v;
}

/* How E, an expression which is not a constant, was made by adding or
   subtracting a constant (X_sn_add): not for "." or a register, a
   symbol plus a constant whatever is added to it (". + 1 - 1").  */

int
sn_add_kind (e)
     const expressionS *e;
{
  if (e->X_op == O_symbol
      && (S_GET_SEGMENT (e->X_add_symbol) == reg_section
	  || (strcmp (S_GET_NAME (e->X_add_symbol), FAKE_LABEL_NAME) == 0
	      && e->X_add_symbol->sy_frag != &zero_address_frag)))
    return 0;
  return e->X_sn_add;
}

/* Whether adding a constant to E (MINUS zero) or subtracting one from
   it, E not a constant, leaves no symbol plus a constant: ps2eeas adds
   one to a symbol, or to a symbol plus a constant, and subtracts one
   from a symbol alone ("y + 1 + 1" and "y - 1" are a symbol plus a
   constant, "y + 1 - 1", "y - 1 + 1" and "(y + x) - 1" are not); nor
   is "." with a floating point value FL (". + 1.5").  */

int
sn_add_bad (e, minus, fl)
     const expressionS *e;
     int minus;
     int fl;
{
  int kind = sn_add_kind (e);

  if (e->X_sn_reloc != 0 || kind == SN_ADD_BAD)
    return 0;
  switch (e->X_op)
    {
    case O_symbol:
      if (fl && S_GET_SEGMENT (e->X_add_symbol) != reg_section
	  && strcmp (S_GET_NAME (e->X_add_symbol), FAKE_LABEL_NAME) == 0
	  && e->X_add_symbol->sy_frag != &zero_address_frag)
	return 1;
      return minus ? kind != 0 : kind == SN_ADD_MINUS;
    case O_add:
      return minus;
    case O_subtract:
      return 1;
    default:
      return 0;
    }
}

/* Whether adding a constant to the value of S, an expression symbol,
   or subtracting one from it (MINUS) leaves no symbol plus a constant
   (see sn_add_bad), as the value was made: in the second pass, for a
   value known only then ("(y + x) - 1" with x = 1 is not one); 0 for
   another symbol.  */

int
sn_symbol_add_bad (s, minus)
     symbolS *s;
     int minus;
{
  if (strcmp (S_GET_NAME (s), FAKE_LABEL_NAME) != 0
      || s->sy_frag != &zero_address_frag)
    return 0;
  return (s->sn_add_bad >> (minus ? 1 : 0)) & 1;
}

/* Whether the symbol S is the constant V (0 or 1, an integer or a
   floating point value) now, for sn_note_units.  */

static int
sn_symbol_is (s, v)
     symbolS *s;
     int v;
{
  expressionS e;
  int ok;

  sn_eval_quiet = 1;
  sn_eval_failed = 0;
  ok = sn_eval_symbol (s, &e);
  sn_eval_quiet = 0;
  return ok && ! sn_eval_failed && sn_const_is (&e, v);
}

/* In the second pass, before the symbols are resolved: mark in S and
   the symbols of its value (a fixup's), expression symbols and symbols
   set to an expression, the operands of a product or quotient that are
   1 or 0 then, for resolve_symbol_value (".word bar * x; x = 1" is bar,
   "x = 0" gives 0; so is ".word t; t = bar * x; x = 1").  */

void
sn_note_units (s, depth)
     symbolS *s;
     int depth;
{
  expressionS *e;

  /* (A named symbol only first: each is noted in turn, see
     sn_fixup_values, and one may have itself in its value.)  */
  if (s == NULL || depth > 64 || s->sy_frag != &zero_address_frag
      || (strcmp (S_GET_NAME (s), FAKE_LABEL_NAME) != 0
	  && (depth > 0 || S_GET_SEGMENT (s) != undefined_section)))
    return;
  e = &s->sy_value;
  if (e->X_op == O_multiply || e->X_op == O_divide)
    s->sn_unit = ((sn_symbol_is (e->X_add_symbol, 1) ? 1 : 0)
		  | (sn_symbol_is (e->X_op_symbol, 1) ? 2 : 0)
		  | (sn_symbol_is (e->X_add_symbol, 0) ? 4 : 0)
		  | (sn_symbol_is (e->X_op_symbol, 0) ? 8 : 0));
  if (e->X_op == O_symbol || e->X_op == O_uminus || e->X_op == O_bit_not
      || e->X_op == O_logical_not
      || (e->X_op >= O_multiply && e->X_op <= O_logical_or))
    sn_note_units (e->X_add_symbol, depth + 1);
  if (e->X_op >= O_multiply && e->X_op <= O_logical_or)
    sn_note_units (e->X_op_symbol, depth + 1);
}

/* Whether S, a fixup's expression symbol, was worked out in the second
   pass as a symbol alone: through products and quotients by 1 only
   ("c * x; x = 1", not "c + x; x = 0").  */

int
sn_late_bare (s)
     symbolS *s;
{
  int depth;

  for (depth = 0; depth < 64; depth++)
    {
      expressionS *e;

      if (strcmp (S_GET_NAME (s), FAKE_LABEL_NAME) != 0
	  || s->sy_frag != &zero_address_frag)
	return 1;
      e = &s->sy_value;
      if (e->X_add_number != 0 || e->X_sn_fadd)
	return 0;
      if (e->X_op == O_symbol)
	s = e->X_add_symbol;
      else if ((e->X_op == O_multiply || e->X_op == O_divide)
	       && (s->sn_unit & 2))
	s = e->X_add_symbol;
      else if (e->X_op == O_multiply && (s->sn_unit & 1))
	s = e->X_op_symbol;
      else
	return 0;
    }
  return 0;
}

/* For S, a fixup's expression symbol: the number of the symbols for
   %lo or %hi of an expression in its value (see sn_wrap_reloc), all
   constants in the second pass, or -1 if one is not (but in a product
   with 0).  */

int
sn_reloc_nodes (s, depth)
     symbolS *s;
     int depth;
{
  expressionS *e, v;
  int n = 0, k;

  if (s == NULL || depth > 64
      || strcmp (S_GET_NAME (s), FAKE_LABEL_NAME) != 0
      || s->sy_frag != &zero_address_frag)
    return 0;
  if (s->sn_reloc_op == SN_RELOC_LO || s->sn_reloc_op == SN_RELOC_HI)
    {
      int ok;

      sn_eval_quiet = 1;
      sn_eval_failed = 0;
      ok = sn_eval_symbol (s, &v);
      sn_eval_quiet = 0;
      return ok ? 1 : -1;
    }
  e = &s->sy_value;
  if (e->X_op == O_multiply
      && (sn_symbol_is (e->X_add_symbol, 0)
	  || sn_symbol_is (e->X_op_symbol, 0)))
    return 0;
  if (e->X_op == O_symbol || e->X_op == O_uminus || e->X_op == O_bit_not
      || e->X_op == O_logical_not
      || (e->X_op >= O_multiply && e->X_op <= O_logical_or))
    {
      k = sn_reloc_nodes (e->X_add_symbol, depth + 1);
      if (k < 0)
	return -1;
      n += k;
    }
  if (e->X_op >= O_multiply && e->X_op <= O_logical_or)
    {
      k = sn_reloc_nodes (e->X_op_symbol, depth + 1);
      if (k < 0)
	return -1;
      n += k;
    }
  return n;
}

/* Whether S, a fixup's expression symbol, adds a symbol known only in
   the second pass to be a big constant out of the range of a word to a
   symbol (".word bar + x; x = 0xffffffffffffffff"): an addend out of
   range.  */

int
sn_late_big_addend (s, depth)
     symbolS *s;
     int depth;
{
  expressionS *e, v;
  int i;

  if (s == NULL || depth > 64
      || strcmp (S_GET_NAME (s), FAKE_LABEL_NAME) != 0
      || s->sy_frag != &zero_address_frag)
    return 0;
  e = &s->sy_value;
  if (e->X_op != O_add && e->X_op != O_subtract)
    return 0;
  for (i = 0; i < 2; i++)
    {
      symbolS *k = i ? e->X_op_symbol : e->X_add_symbol;
      symbolS *o = i ? e->X_add_symbol : e->X_op_symbol;
      int ok;

      sn_eval_quiet = 1;
      sn_eval_failed = 0;
      ok = sn_eval_symbol (k, &v);
      sn_eval_quiet = 0;
      if (ok && ! sn_eval_failed && v.X_op == O_constant
	  && sn_type (&v) == SN_BIG && ! sn_big_in_word (&v))
	{
	  sn_eval_quiet = 1;
	  ok = sn_eval_symbol (o, &v);
	  sn_eval_quiet = 0;
	  if (! ok)
	    return 1;
	}
    }
  return (sn_late_big_addend (e->X_add_symbol, depth + 1)
	  || sn_late_big_addend (e->X_op_symbol, depth + 1));
}

/* E OP C (O_add or O_subtract of the constant C), where sn_add_bad: an
   expression ps2eeas puts in place if it is a constant in its second
   pass, else a relocation it cannot represent.  */

void
sn_add_node (e, op, c)
     expressionS *e;
     operatorT op;
     const expressionS *c;
{
  if (e->X_op == O_symbol)
    {
      expressionS k;

      k = *c;
      e->X_op_symbol = make_expr_symbol (&k);
      e->X_op = op;
    }
  else
    sn_add_const (e, op, c);
  e->X_sn_add = SN_ADD_BAD;
}

/* The constant added to E, an expression which is not a constant (or
   the constant E): as a floating point value if it is one.  */

double
sn_addend (e)
     const expressionS *e;
{
  double rest;

  if (e->X_op == O_constant || e->X_op == O_sn_float)
    return sn_float_value (e);
  if (! e->X_sn_fadd)
    return (double) e->X_add_number;
  memcpy (&rest, &e->X_sn_high, sizeof rest);
  return (double) e->X_add_number + rest;
}

/* Add to the constant added to E, an expression which is not a
   constant, (OP O_add) or subtract from it (O_subtract) C, a constant
   or the constant added to an expression.  ps2eeas adds a floating
   point value as one, then the symbol's value to it once that is known
   (".word x - 1.5; x = 2" is 0); a relocation gets its integer part
   (".word bar - 1.5" is bar - 1, ".word bar + 1.5 + 1.5" bar + 3).  */

void
sn_add_const (e, op, c)
     expressionS *e;
     operatorT op;
     const expressionS *c;
{
  if (e->X_sn_fadd || c->X_op == O_sn_float
      || (c->X_op != O_constant && c->X_sn_fadd))
    {
      double d = sn_addend (e), k = sn_addend (c), rest;

      d = op == O_add ? d + k : d - k;
      e->X_add_number = sn_integer_part (d);
      rest = d - (double) e->X_add_number;
      memcpy (&e->X_sn_high, &rest, sizeof rest);
      e->X_sn_fadd = 1;
    }
  else
    {
      if (op == O_add)
	e->X_add_number += c->X_add_number;
      else
	e->X_add_number -= c->X_add_number;
      /* A big constant added to a symbol, out of the range of a word,
	 makes an addend out of range (".word x + 0xffffffffffffffff");
	 see fix_new_exp.  */
      if (e->X_op != O_constant && c->X_op == O_constant
	  && sn_type (c) == SN_BIG && ! sn_big_in_word (c))
	e->X_sn_wide = 1;
    }
}

/* Whether C, a big constant, is from -2**31 to 2**32 - 1.  */

static int
sn_big_in_word (c)
     const expressionS *c;
{
  offsetT lo = c->X_add_number;

  if (c->X_sn_high == 0)
    return (valueT) lo <= 0xffffffff;
  return c->X_sn_high == -1 && lo < 0 && lo >= - (offsetT) 0x80000000;
}

/* The operator of the first division or remainder by zero in the
   value of E, an expression of the first pass, or 0: ps2eeas's second
   pass reports it whatever the rest of the value is (".word x/y; y=0;
   x:").  DEPTH counts the symbols gone through.  */

int
sn_div_zero_expr (e, depth)
     const expressionS *e;
     int depth;
{
  int op;

  if (depth > 64)
    return 0;
  switch (e->X_op)
    {
    case O_symbol:
    case O_uminus:
    case O_bit_not:
    case O_logical_not:
      return sn_div_zero (e->X_add_symbol, depth + 1);

    default:
      if (e->X_op < O_multiply || e->X_op > O_logical_or)
	return 0;
      op = sn_div_zero (e->X_add_symbol, depth + 1);
      if (op == 0)
	op = sn_div_zero (e->X_op_symbol, depth + 1);
      if (op == 0 && (e->X_op == O_divide || e->X_op == O_modulus))
	{
	  expressionS r;
	  int ok;

	  sn_eval_quiet = 1;
	  sn_eval_failed = 0;
	  ok = sn_eval_symbol (e->X_op_symbol, &r);
	  sn_eval_quiet = 0;
	  if (ok && ! sn_eval_failed
	      && (r.X_op == O_sn_float
		  ? sn_float_value (&r) == 0
		  : (r.X_add_number == 0
		     && (sn_type (&r) != SN_BIG || r.X_sn_high == 0))))
	    op = e->X_op;
	}
      return op;
    }
}

/* The same for the symbol S: once it is resolved, as marked then (see
   resolve_symbol_value).  */

int
sn_div_zero (s, depth)
     symbolS *s;
     int depth;
{
  if (s == NULL)
    return 0;
  if (s->sy_resolved || s->sn_self_ref_seen)
    return s->sn_div_zero;
  return sn_div_zero_expr (&s->sy_value, depth);
}

/* The value of E, a fixup's (see sn_fixup_values), worked out as
   ps2eeas does in its second pass, before the symbols are resolved: 1
   with it in *VP, an integer constant (a big one keeps its 128 bits),
   *FL set if it was a floating point value; 0 if it is not a constant;
   -1 if its operations find an error (which resolving reports).  */

int
sn_fixup_value (e, vp, fl)
     const expressionS *e;
     expressionS *vp;
     int *fl;
{
  expressionS v;
  int ok;

  sn_eval_quiet = 1;
  sn_eval_failed = 0;
  ok = sn_eval (e, &v);
  sn_eval_quiet = 0;
  if (sn_eval_failed)
    return -1;
  if (! ok)
    return 0;
  /* A floating point value is put in place as an integer (".word x * 2;
     x = 1.5" gives 3).  */
  *fl = v.X_op == O_sn_float;
  if (v.X_op == O_sn_float)
    sn_to_integer (&v);
  if (v.X_op != O_constant)
    return -1;
  *vp = v;
  return 1;
}

/* The error an operation finds in working out the value of E in the
   second pass (".word 2 << x; x = 1.5"), or NULL.  */

const char *
sn_eval_error (e)
     const expressionS *e;
{
  expressionS v;

  sn_eval_quiet = 1;
  sn_eval_failed = 0;
  sn_eval_msg = NULL;
  (void) sn_eval (e, &v);
  sn_eval_quiet = 0;
  return sn_eval_failed ? sn_eval_msg : NULL;
}

/* The value of E, an expression of the first pass, now that its
   symbols are known: into V (an O_constant or O_sn_float); 0 if it is
   not a constant.  %lo or %hi at its top is applied.  */

int
sn_eval (e, v)
     const expressionS *e;
     expressionS *v;
{
  int reloc = e->X_sn_reloc;

  if (! sn_eval_1 (e, v))
    return 0;
  if (reloc == SN_RELOC_LO || reloc == SN_RELOC_HI)
    sn_eval_reloc (reloc, v);
  return 1;
}

/* Apply %lo or %hi (RELOC) to V, a value sn_eval worked out; of a
   floating point value, an error (".word %lo(x); x = 1.5").  */

static void
sn_eval_reloc (reloc, v)
     int reloc;
     expressionS *v;
{
  if (v->X_op == O_sn_float)
    {
      sn_eval_bad (_("Cannot perform operation on a floating point value"), 0);
      sn_to_integer (v);
    }
  sn_reloc_value (reloc, v);
}

static int
sn_eval_1 (e, v)
     const expressionS *e;
     expressionS *v;
{
  expressionS l, r;

  switch (e->X_op)
    {
    case O_constant:
    case O_sn_float:
      *v = *e;
      return 1;

    case O_symbol:
      if (! sn_eval_symbol (e->X_add_symbol, v))
	return 0;
      break;

    case O_uminus:
    case O_bit_not:
    case O_logical_not:
      if (! sn_eval_symbol (e->X_add_symbol, v))
	return 0;
      if (v->X_op == O_sn_float)
	{
	  double d = sn_float_value (v);

	  if (e->X_op == O_uminus)
	    sn_make_float (v, -d);
	  else
	    {
	      if (e->X_op == O_bit_not)
		sn_eval_bad (_("Cannot perform bitwise operation on a \
floating point value"), 1);
	      v->X_op = O_constant;
	      v->X_add_number = e->X_op == O_logical_not && d == 0;
	      v->X_sn_type = SN_INT;
	    }
	}
      else if (sn_type (v) == SN_BIG)
	sn_unary_big (e->X_op == O_uminus ? '-'
		      : e->X_op == O_bit_not ? '~' : '!', v);
      else
	{
	  int type = sn_type (v);

	  if (e->X_op == O_uminus)
	    v->X_add_number = - v->X_add_number;
	  else if (e->X_op == O_bit_not)
	    v->X_add_number = ~ v->X_add_number;
	  else
	    {
	      v->X_add_number = ! v->X_add_number;
	      type = SN_INT;
	    }
	  if (type == SN_INT)
	    v->X_add_number = (offsetT) (int) (unsigned int) v->X_add_number;
	  v->X_sn_type = type;
	}
      break;

    default:
      if (e->X_op < O_multiply || e->X_op > O_gt)
	return 0;
      /* The difference of two labels of a section.  */
      if (e->X_op == O_subtract
	  && e->X_add_symbol->sy_value.X_op == O_constant
	  && e->X_op_symbol->sy_value.X_op == O_constant
	  && S_IS_DEFINED (e->X_add_symbol)
	  && S_IS_DEFINED (e->X_op_symbol)
	  && S_GET_SEGMENT (e->X_add_symbol) == S_GET_SEGMENT (e->X_op_symbol)
	  && S_GET_SEGMENT (e->X_add_symbol) != absolute_section
	  && S_GET_SEGMENT (e->X_add_symbol) != expr_section
	  && ! bfd_is_com_section (S_GET_SEGMENT (e->X_add_symbol)))
	{
	  symbolS *a = e->X_add_symbol, *b = e->X_op_symbol;

	  /* (Nor of two registers, "$1 - $1".)  */
	  if (S_GET_SEGMENT (a) == reg_section)
	    return 0;
	  memset (v, 0, sizeof *v);
	  v->X_op = O_constant;
	  /* In the first pass, from where the frags are then.  */
	  if (sn_eval_early && a->sy_frag != b->sy_frag)
	    {
	      long oa = sn_label_offset (a), ob = sn_label_offset (b);

	      if (oa < 0 || ob < 0)
		return 0;
	      v->X_add_number = oa - ob;
	      break;
	    }
	  v->X_add_number = ((S_GET_VALUE (a)
			      + (a->sy_resolved ? 0 : a->sy_frag->fr_address))
			     - (S_GET_VALUE (b)
				+ (b->sy_resolved
				   ? 0 : b->sy_frag->fr_address)));
	  break;
	}
      if (! sn_eval_symbol (e->X_add_symbol, &l))
	{
	  /* In the second pass the right operand is worked out all the
	     same, for its errors (".word bar + (2 << x); x = 1.5"); a
	     product with 0 is that 0, of its type (".word bar * x; x =
	     0").  */
	  if (! sn_eval_early && ! sn_eval_too_deep
	      && sn_eval_symbol (e->X_op_symbol, &r)
	      && e->X_op == O_multiply && sn_const_is (&r, 0))
	    {
	      *v = r;
	      break;
	    }
	  return 0;
	}
      if (! sn_eval_symbol (e->X_op_symbol, &r))
	{
	  if (e->X_op == O_multiply && ! sn_eval_early && sn_const_is (&l, 0))
	    {
	      *v = l;
	      break;
	    }
	  return 0;
	}
      sn_fold (e->X_op, &l, &r);
      *v = l;
      break;
    }
  /* The constant added, a floating point value as one.  */
  if (e->X_sn_fadd)
    {
      sn_make_float (&r, sn_addend (e));
      sn_fold (O_add, v, &r);
    }
  else if (e->X_add_number != 0 && e->X_op == O_symbol
	   && e->X_sn_add == SN_ADD_MINUS
	   && v->X_op == O_constant && sn_type (v) == SN_BIG)
    {
      valueT sub = - (valueT) e->X_add_number;
      valueT lo = (valueT) v->X_add_number;

      /* ps2eeas subtracts a constant from a big constant word by word
	 of the low 64 bits, without a borrow (".octa x - 1; x =
	 0x10000000000000000" is 0x100000000ffffffff).  */
      lo = (((lo >> 32) - (sub >> 32)) & 0xffffffff) << 32
	   | ((lo - sub) & 0xffffffff);
      v->X_add_number = (offsetT) lo;
    }
  else if (e->X_add_number != 0)
    {
      r.X_op = O_constant;
      r.X_add_number = e->X_add_number;
      r.X_sn_type = 0;
      sn_fold (O_add, v, &r);
    }
  return 1;
}
