	.text
	.globl	libf2
	.ent	libf2
libf2:	lw	$2,libd
	j	$31
	.end	libf2
	.comm	libcom,32
