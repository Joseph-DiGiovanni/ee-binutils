# Symbols defined in the small data sections are addressed from $gp
# whatever -G says.
	.sdata
s1:	.word	1
	.globl	s2
s2:	.word	2,3
	.section .sbss
b1:	.space	8
	.data
d1:	.word	4
	.text
	lw	$2,s1
	la	$2,s2+4
	sw	$2,b1($3)
	ld	$2,b1
	lw	$2,d1
	lw	$2,undef
	la	$2,s1
	.extern	tiny,4
	lw	$2,tiny
