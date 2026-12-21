	.file	1 "mdebug.c"
gcc2_compiled.:
__gnu_compiled_c:
	.data
	.text
	.data
	.align	2
tab:
	.word	1
	.word	2
	.word	3
	.word	4
	.text
	.def	node;	.scl	10;	.etype	0x8;	.esize	12;	.endef
	.def	next;	.val	0;	.scl	8;	.tag	node;	.esize	12;	.etype	0x18;	.endef
	.def	key;	.val	4;	.scl	8;	.etype	0x4;	.endef
	.def	bits;	.val	64;	.scl	18;	.etype	0xe;	.esize	5;	.endef
	.def	more;	.val	69;	.scl	18;	.etype	0xe;	.esize	11;	.endef
	.def	.eos;	.val	12;	.scl	102;	.tag	node;	.esize	12;	.endef
	.def	node;	.scl	13;	.tag	node;	.esize	12;	.etype	0x8;	.endef
	.def	color;	.scl	15;	.etype	0xa;	.esize	4;	.endef
	.def	red;	.val	0;	.scl	16;	.etype	0xb;	.endef
	.def	green;	.val	5;	.scl	16;	.etype	0xb;	.endef
	.def	blue;	.val	6;	.scl	16;	.etype	0xb;	.endef
	.def	.eos;	.val	4;	.scl	102;	.tag	color;	.esize	4;	.endef
	.align	2
	.def	half;	.val	half;	.scl	3;	.etype	0x27;	.endef
	.text

	.loc	1 4

	.loc	1 4
	.ent	half
half:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.def	x;	.val	44;	.scl	17;	.etype	0x7;	.endef
	li.d	$f0,5.00000000000000000000e-1
	.set	noreorder
	.set	nomacro
	j	$31
	mul.d	$f0,$f12,$f0
	.set	macro
	.set	reorder


	.loc	1 4
	.end	half
	.align	2
	.def	find;	.val	find;	.scl	2;	.etype	0x24;	.endef
	.globl	find
	.text

	.loc	1 5

	.loc	1 5
	.ent	find
find:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.def	n;	.val	4;	.scl	17;	.tag	node;	.esize	12;	.etype	0x18;	.endef
	.def	key;	.val	5;	.scl	17;	.etype	0x4;	.endef
	.def	c;	.val	6;	.scl	17;	.tag	color;	.esize	4;	.etype	0xa;	.endef
$Lb0:
	.begin	$Lb0	1
	.def	i;	.val	7;	.scl	4;	.etype	0x4;	.endef
	move	$7,$0
$Lb1:
	.begin	$Lb1	1
	.def	inner;	.val	5;	.scl	4;	.etype	0x4;	.endef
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
$Le2:
	.bend	$Le2	1
	sw	$7,near
	andi	$2,$7,0x0003
	sll	$2,$2,2
	lw	$2,tab($2)
	#nop
	sw	$2,common1
	sb	$6,common2($7)
$Le3:
	.bend	$Le3	1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$7
	.set	macro
	.set	reorder


	.loc	1 5
	.end	find
	.align	2
	.def	pick;	.val	pick;	.scl	2;	.etype	0x24;	.endef
	.globl	pick
	.text

	.loc	1 6

	.loc	1 6
	.ent	pick
pick:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	.def	x;	.val	4;	.scl	17;	.etype	0x4;	.endef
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


	.loc	1 6
	.end	pick
	.def	common1;	.val	common1;	.scl	2;	.etype	0x4;	.endef

	.comm	common1,4
	.def	common2;	.val	common2;	.scl	2;	.dim	100;	.esize	100;	.etype	0x32;	.endef

	.comm	common2,100
	.def	tab;	.val	tab;	.scl	3;	.dim	4;	.esize	16;	.etype	0x34;	.endef

	.extern	near, 4
