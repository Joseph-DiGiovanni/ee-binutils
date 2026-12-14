# Short loops whose words are in several frags: gas goes no further than
# the frag which ends 24 bytes or more after the start of the first one.
	.section .t3,"ax"
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
1:	addu	$5,$5,1
	lw	$2,ext
	addu	$6,$6,1
	bne	$2,$3,1b
1:	la	$2,ext
	addu	$6,$6,1
	lw	$7,ext
	addu	$6,$6,1
	bne	$2,$3,1b
	.section .t4,"ax"
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
1:	addu	$5,$5,1
	lw	$2,ext
	addu	$6,$6,1
	bne	$2,$3,1b
1:	la	$2,ext
	addu	$6,$6,1
	lw	$7,ext
	addu	$6,$6,1
	bne	$2,$3,1b
	.section .t5,"ax"
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
1:	addu	$5,$5,1
	lw	$2,ext
	addu	$6,$6,1
	bne	$2,$3,1b
1:	la	$2,ext
	addu	$6,$6,1
	lw	$7,ext
	addu	$6,$6,1
	bne	$2,$3,1b
	.section .t9,"ax"
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
	addu	$4,$4,1
1:	addu	$5,$5,1
	lw	$2,ext
	addu	$6,$6,1
	bne	$2,$3,1b
1:	la	$2,ext
	addu	$6,$6,1
	lw	$7,ext
	addu	$6,$6,1
	bne	$2,$3,1b
