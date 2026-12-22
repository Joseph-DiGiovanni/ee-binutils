# A short loop closed by a branch whose labels precede an alignment.
	.text
	nop
	nop
	.globl	f
f:
	.p2align 4
	b	f

$L7:
	nop
	nop
	nop
	.globl	g
g:
	.p2align 4
	b	$L7

$L8:
	nop
	nop
	nop
	nop
	nop
	.globl	h
h:
	.p2align 4
	b	$L8
