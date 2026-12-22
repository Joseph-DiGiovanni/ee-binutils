	.file	1 "func.c"
	.text
	.align	3
	.globl	func1
	.ent	func1
func1:
	.frame	$sp,0,$31
	.loc	1 10
	lw	$2,smallcom
	.loc	1 11
	addu	$2,$2,1
	sw	$2,smallcom
	lw	$3,static1
	la	$4,static2
$Lloc:	addiu	$3,$3,-1
	bne	$3,$0,$Lloc
	.loc	1 13
	j	$31
	.end	func1
	.globl	func2
	.ent	func2
func2:
	la	$2,bigcom
	la	$3,bigcom+0x18004
	lq	$8,0($2)
	paddw	$8,$8,$8
	sq	$8,16($2)
	vadd.xyz	$vf1,$vf2,$vf3
	jal	weakdef
	j	$31
	.end	func2
	.data
static1:	.word	5
	.word	func1,static2
	.bss
	.align	4
static2:	.space	64
	.comm	bigcom,64,8
	.comm	smallcom,4
