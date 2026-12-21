	.macro	two reg
	addu	\reg,\reg,1
	sw	\reg,x
	.endm
	.text
f:	two	$4
	jal	g
	.rept	2
	nop
	.endr
	j	$31
	.data
x:	.word	1,2
