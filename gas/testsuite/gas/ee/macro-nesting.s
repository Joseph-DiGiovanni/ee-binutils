# A block ends at the .endr of its own: words that only begin with the
# name of a directive do not count.
	.irp	n, 1, 2
.irpword\n:	.word	\n
	.irp	m, 3, 4
	.byte	\m, \m
	.endr
.endrword\n:	.word	8
	.endr
	.rept	2
	.macro	reptx
	.word	9
	.endm
	.endr
	reptx
	.irpc	c, 12
	.half	0x\c
	.irpc	d, 34
	.half	0x\d
	.endr
	.endr
