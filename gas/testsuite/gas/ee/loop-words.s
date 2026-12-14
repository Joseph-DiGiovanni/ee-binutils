# Short loops with words that are branches when their bytes are read in the
# other order, or that only look like branches.
	.section .t1,"ax"
1:	addu	$6,$6,1
	li.s	$f2,1.5
	bne	$2,$3,1b
	.section .t2,"ax"
1:	addu	$6,$6,1
	mtc1	$3,$f2
	mfc1	$4,$f2
	bne	$2,$3,1b
	.section .t3,"ax"
1:	addiu	$4,$4,0x10
	addiu	$4,$4,0x14
	sltiu	$2,$3,4
	bne	$2,$3,1b
	.section .t4,"ax"
1:	andi	$4,$4,8
	ori	$4,$4,9
	bne	$2,$3,1b
