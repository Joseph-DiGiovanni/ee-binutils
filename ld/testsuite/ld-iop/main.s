	.set noreorder
	.weak foo
	.globl __start
__start:
	jal foo
	nop
	nop
	la $4,foo
	lb $5,%lo(foo)($28)
	j local
	nop
	.extern sm,4
	lw $4,sm
	lui $4,%hi(und+0x8000)
	addiu $4,%lo(und+0x8000)
local: nop
	.sdata
	.word foo, und, local
	.byte 3
	.comm c1,4
	.comm c2,400
	.lcomm l1,8
