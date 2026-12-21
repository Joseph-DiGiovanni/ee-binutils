	.text
	.globl main
	.ent main
main:	li $2,1
	jal other
	addu $2,$2,$3
	j $31
	.end main
	.data
	.word main
	.text
other:	lw $2,main
	j $31
