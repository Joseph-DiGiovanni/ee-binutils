	.text
	.globl	_start
	.ent	_start
_start:	jal	libf1
	jal	nowhere
	lw	$2,nodata
	lw	$2,nodata+4
	j	$31
	.end	_start
