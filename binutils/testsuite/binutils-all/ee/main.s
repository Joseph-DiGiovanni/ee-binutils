	.file	1 "main.c"
	.text
	.align	3
	.globl	_start
	.ent	_start
_start:
	.frame	$sp,16,$31
	.mask	0x80000000,-16
	.set	noreorder
	lui	$2,%hi(__bss_start)
	addiu	$2,$2,%lo(__bss_start)
	lui	$28,%hi(_gp)
	addiu	$28,$28,%lo(_gp)
	.set	reorder
	addiu	$sp,$sp,-16
	sd	$31,0($sp)
	jal	func1
	jal	func2
	la	$4,table
	lw	$5,table+8
	lw	$6,small1
	lw	$7,smallcom
	sw	$7,bigcom+20
	.extern small2,4
	lw	$8,small2
	la	$9,weakundef
	beq	$9,$0,$L1
	jal	weakundef
$L1:
	li.s	$f1,3.25
	li.s	$f2,1.1
	bne	$5,$6,$L2
	j	func1
$L2:
	ld	$31,0($sp)
	addiu	$sp,$sp,16
	j	$31
	.end	_start
	.weak	weakundef
	.weak	weakdef
	.globl	weakdef
	.ent	weakdef
weakdef:
	j	$31
	.end	weakdef
	.rdata
str1:	.ascii	"hello world\000"
	.align	2
jump:	.word	$L1,$L2,func1,func2+4
	.data
	.globl	table
	.align	2
table:	.word	str1,jump,_start,func2,table+100
	.half	1,2
	.byte	3
	.sdata
	.align	2
	.globl	small1
small1:	.word	7
small2:	.word	table
	.globl	small2
	.comm	smallcom,4
	.comm	bigcom,100,16
	.lcomm	localbss,12
	.lcomm	localbig,200
