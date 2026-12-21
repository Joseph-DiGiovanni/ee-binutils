	.file	1 "function.c"
gcc2_compiled.:
__gnu_compiled_c:
	.data
	.align	2
tab:
	.word	1
	.word	2
	.word	3
	.word	4
	.text
	.align	2
	.text
	.ent	half
half:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li.d	$f0,5.00000000000000000000e-1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.d	$f0,$f12,$f0
	.set	macro
	.set	reorder

	.end	half
	.align	2
	.globl	find
	.text
	.ent	find
find:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L4
	addu	$5,$5,$6
	.set	macro
	.set	reorder

	li	$8,-1840709632			# 0x92490000
	ori	$8,$8,0x2493
$L5:
	lw	$2,4($4)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$2,$5,$L8
	andi	$2,$7,0x0003
	.set	macro
	.set	reorder

	sll	$2,$7,2
	lw	$3,far_away($2)
	#nop
	mult	$3,$8
	lw	$4,0($4)
	mfhi	$9
	#nop
	#nop
	addu	$2,$9,$3
	sra	$2,$2,2
	sra	$3,$3,31
	subu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L5
	addu	$7,$7,$2
	.set	macro
	.set	reorder

$L4:
	andi	$2,$7,0x0003
$L8:
	sll	$2,$2,2
	lw	$2,tab($2)
	sw	$7,near
	sw	$2,common1
	sb	$6,common2($7)
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$7
	.set	macro
	.set	reorder

	.end	find
	.align	2
	.globl	pick
	.text
	.ent	pick
pick:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	addu	$3,$4,-1
	sltu	$2,$3,6
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L10
	sw	$31,16($sp)
	.set	macro
	.set	reorder

	sll	$2,$3,2
	lw	$2,$L17($2)
	#nop
	j	$2
	.rdata
	.align	3
$L17:
	.word	$L11
	.word	$L12
	.word	$L13
	.word	$L14
	.word	$L15
	.word	$L16
	.text
$L11:
	.set	noreorder
	.set	nomacro
	j	$L19
	li	$2,5			# 0x00000005
	.set	macro
	.set	reorder

$L12:
	lw	$2,near
	j	$L19
$L13:
	.set	noreorder
	.set	nomacro
	j	$L19
	li	$2,9			# 0x00000009
	.set	macro
	.set	reorder

$L14:
	sll	$2,$4,1
	.set	noreorder
	.set	nomacro
	j	$L19
	addu	$2,$2,$4
	.set	macro
	.set	reorder

$L15:
	.set	noreorder
	.set	nomacro
	j	$L19
	li	$2,-1			# 0xffffffff
	.set	macro
	.set	reorder

$L16:
	andi	$2,$4,0x0003
	sll	$2,$2,2
	lw	$2,tab($2)
	j	$L19
$L10:
	li.d	$f0,1.50000000000000000000e0
	mtc1	$4,$f12
	cvt.d.w	$f12,$f12
	.set	noreorder
	.set	nomacro
	jal	half
	add.d	$f12,$f12,$f0
	.set	macro
	.set	reorder

	trunc.w.d $f2,$f0,$5
	mfc1	$2,$f2
$L19:
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	pick

	.comm	common1,4

	.comm	common2,100

	.extern	near, 4
