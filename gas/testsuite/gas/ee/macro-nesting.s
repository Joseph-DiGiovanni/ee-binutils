# .irpc blocks in an .irp block, and blocks of the same kind.
	.irp	n, 1, 2
	.word	\n
	.irpc	m, 34
	.byte	\m, \m
	.endr
	.word	8
	.endr
	.irpc	c, 12
	.half	0x\c
	.irpc	d, 34
	.half	0x\d
	.endr
	.endr
