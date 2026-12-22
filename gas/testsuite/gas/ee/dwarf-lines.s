# .file and .loc without a .mdebug section.
	.file	1 "a.c"
	.file	2 "b.h"
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$sp,16,$31
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	.loc	1 3
	subu	$sp,$sp,16
	.loc	1 4
	li	$2,0x12345678
	.loc	2 9
	.loc	2 9
	addu	$2,$2,$4
	.loc	2 9
	jal	f
	.loc	1 5
	addu	$sp,$sp,16
	j	$31
	.end	f
