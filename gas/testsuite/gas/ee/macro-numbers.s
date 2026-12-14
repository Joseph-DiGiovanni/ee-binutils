# The number of a macro expansion, \@, in names of symbols.
	.macro	clear reg, count
	.globl	loop\@
	li	$8,\count
loop\@:	sw	$0,0(\reg)
	addu	\reg,\reg,4
	addu	$8,$8,-1
	nop
	nop
	nop
	bnez	$8,loop\@
	.endm
	.macro	both a, b
	clear	\a,4
	clear	\b,\@
	.endm
	clear	$4,1
	both	$5,$6
	.rept	8
	clear	$7,2
	.endr
