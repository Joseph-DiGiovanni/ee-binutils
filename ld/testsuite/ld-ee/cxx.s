	.text
	.globl	foo__3BariPc
foo__3BariPc:	jal	__3BarRC3Bar
	jal	undef__Fdf
	.globl	__3BarRC3Bar
__3BarRC3Bar:	jal	_$_3Bar
	.globl	_$_3Bar
_$_3Bar:	j	$31
	.data
	.globl	_vt.3Bar
_vt.3Bar:	.word	0,foo__3BariPc
	.globl	_GLOBAL_$I$main
_GLOBAL_$I$main:	.word 0
