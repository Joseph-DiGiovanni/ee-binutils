	.text
	.globl	start
	.ent	start
start:	.set	noreorder
	lui	$2,%hi(data)
	lq	$3,%lo(data)($2)
	beq	$2,$3,near
	paddw	$3,$3,$3
	jal	extern
	vadd.xyz $vf1,$vf2,$vf3
	b	start+8
	nop
near:	vcallms	micro
	vwaitq
	nop
	nop
	nop
	j	near
	sq	$3,%lo(data+16)($2)
	.word	0,0,0
	.end	start
	.data
	.align	4
	.globl	data
data:	.word	0x11223344,start,near,0
	.ascii	"some text here"
