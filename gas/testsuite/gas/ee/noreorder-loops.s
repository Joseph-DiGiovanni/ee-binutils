# Short loops whose branch is the first or second instruction after
# .set noreorder.
	.macro	loop n, back
	.section .l\@,"ax",@progbits
	.rept	\n
	nop
	.endr
1:	addu	$2,$3,$4
	.rept	\back
	addu	$2,$2,$4
	.endr
	.set	noreorder
	bne	$2,$3,1b
	nop
	.set	reorder
	.endm
	loop	0 0
	loop	1 0
	loop	0 1
	loop	0 2
	loop	3 3
	loop	0 4
	loop	0 5
	.text
	.set	noreorder
1:	bne	$2,$3,1b
	nop
	.set	reorder
	addu	$4,$4,1
	.set	noreorder
	addu	$5,$5,1
	.set	reorder
	addu	$6,$6,1
2:	addu	$6,$6,1
	.set	noreorder
	addu	$7,$7,1
	bne	$6,$7,2b
	nop
	.set	reorder
	.section .end,"ax",@progbits
	addu	$2,$3,$4
	.set	noreorder
	addu	$2,$3,$4
