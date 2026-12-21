	.set noreorder
	jal __start
	nop
	j __start
	nop
	.globl far
far: nop
	lui $4,%hi(l)
	addiu $4,%lo(l)
	lw $5,sm
	.sdata
	.globl sm
sm: .word 3
	.word far, l, __start
	.space 0x100
	.data
l:	.word 3
