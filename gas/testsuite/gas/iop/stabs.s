	.file	1 "stabs.c"
gcc2_compiled.:
__gnu_compiled_c:
.stabs "stabs.c",100,0,0,$Ltext0
	.text
$Ltext0:
.stabs "int:t1=r1;-2147483648;2147483647;",128,0,0,0
.stabs "char:t2=r2;0;127;",128,0,0,0
.stabs "long int:t3=r3;-2147483648;2147483647;",128,0,0,0
.stabs "unsigned int:t4=r4;0;-1;",128,0,0,0
.stabs "long unsigned int:t5=r5;0;-1;",128,0,0,0
.stabs "long long int:t6=r6;0;-1;",128,0,0,0
.stabs "long long unsigned int:t7=r7;0;-1;",128,0,0,0
.stabs "short int:t8=r8;-32768;32767;",128,0,0,0
.stabs "short unsigned int:t9=r9;0;65535;",128,0,0,0
.stabs "signed char:t10=r10;-128;127;",128,0,0,0
.stabs "unsigned char:t11=r11;0;255;",128,0,0,0
.stabs "float:t12=r1;4;0;",128,0,0,0
.stabs "double:t13=r1;8;0;",128,0,0,0
.stabs "long double:t14=r1;8;0;",128,0,0,0
.stabs "complex int:t15=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t16=r16;4;0;",128,0,0,0
.stabs "complex double:t17=r17;8;0;",128,0,0,0
.stabs "complex long double:t18=r18;8;0;",128,0,0,0
.stabs "void:t19=19",128,0,0,0
	.data
.stabs "tab:S20=ar0;0;3;1",38,0,0,tab
	.align	2
tab:
	.word	1
	.word	2
	.word	3
	.word	4
.stabs "node:T21=s12next:22=*21,0,32;key:1,32,32;bits:4,64,5;more:4,69,11;;",128,0,0,0
.stabs "node:t23=21",128,0,0,0
.stabs "color:T24=ered:0,green:5,blue:6,;",128,0,0,0
	.text
	.align	2
	.text
$LM1:
	.stabn 68,0,4,$LM1
.stabs "stabs.c",132,0,0,$Ltext0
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
.stabs "half:f13",36,0,0,half
.stabs "x:P13",64,0,0,50
	.align	2
	.globl	find
	.text
$LM2:
	.stabn 68,0,5,$LM2
.stabs "stabs.c",132,0,0,$Ltext0
	.ent	find
find:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$LBB2:
	move	$7,$0
$LBB3:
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
	beq	$2,$5,$L4
	lw	$4,0($4)
	sll	$2,$7,2
	lw	$3,far_away($2)
	#nop
	mult	$3,$8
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
$LBE3:
	sw	$7,near
	andi	$2,$7,0x0003
	sll	$2,$2,2
	lw	$2,tab($2)
	#nop
	sw	$2,common1
	sb	$6,common2($7)
$LBE2:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$7
	.set	macro
	.set	reorder

	.end	find
.stabs "find:F1",36,0,0,find
.stabs "n:P25=*23",64,0,0,4
.stabs "key:P1",64,0,0,5
.stabs "c:P24",64,0,0,6
.stabs "i:r1",64,0,0,7
.stabn 192,0,0,$LBB2
.stabs "inner:r1",64,0,0,5
.stabn 192,0,0,$LBB3
.stabn 224,0,0,$LBE3
.stabn 224,0,0,$LBE2
	.align	2
	.globl	pick
	.text
$LM3:
	.stabn 68,0,6,$LM3
.stabs "stabs.c",132,0,0,$Ltext0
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
	beq	$2,$0,$L9
	sw	$31,16($sp)
	.set	macro
	.set	reorder

	sll	$2,$3,2
	lw	$2,$L16($2)
	#nop
	j	$2
	.rdata
	.align	3
$L16:
	.word	$L10
	.word	$L11
	.word	$L12
	.word	$L13
	.word	$L14
	.word	$L15
	.text
$L10:
	.set	noreorder
	.set	nomacro
	j	$L18
	li	$2,5			# 0x00000005
	.set	macro
	.set	reorder

$L11:
	lw	$2,near
	j	$L18
$L12:
	.set	noreorder
	.set	nomacro
	j	$L18
	li	$2,9			# 0x00000009
	.set	macro
	.set	reorder

$L13:
	sll	$2,$4,1
	.set	noreorder
	.set	nomacro
	j	$L18
	addu	$2,$2,$4
	.set	macro
	.set	reorder

$L14:
	.set	noreorder
	.set	nomacro
	j	$L18
	li	$2,-1			# 0xffffffff
	.set	macro
	.set	reorder

$L15:
	andi	$2,$4,0x0003
	sll	$2,$2,2
	lw	$2,tab($2)
	j	$L18
$L9:
	mtc1	$4,$f0
	cvt.d.w	$f0,$f0
	li.d	$f12,1.50000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	half
	add.d	$f12,$f0,$f12
	.set	macro
	.set	reorder

	trunc.w.d $f2,$f0,$5
	mfc1	$2,$f2
$L18:
	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	pick
.stabs "pick:F1",36,0,0,pick
.stabs "x:P1",64,0,0,4
.stabs "common1:G1",32,0,0,0

	.comm	common1,4
.stabs "common2:G26=ar0;0;99;2",32,0,0,0

	.comm	common2,100

	.extern	near, 4
