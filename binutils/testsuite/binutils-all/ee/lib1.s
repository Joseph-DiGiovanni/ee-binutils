	.text
	.globl	libf1
	.ent	libf1
libf1:	jal	libf2
	j	$31
	.end	libf1
