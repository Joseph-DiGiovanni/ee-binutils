	.text
	.globl	_start
	.ent	_start
	.extern far,4
	.extern farabs,4
_start:	lw	$2,far
	la	$4,far+2
	lw	$3,farabs
	jal	farjump
	.end	_start
	.sdata
	.word 3
