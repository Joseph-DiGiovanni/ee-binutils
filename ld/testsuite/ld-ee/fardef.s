	.data
	.space	0x20000
	.globl	far
far:	.word	1
	.globl farabs
farabs = 0x12345678
	.globl farjump
farjump = 0x20000000
	.space 0x20
