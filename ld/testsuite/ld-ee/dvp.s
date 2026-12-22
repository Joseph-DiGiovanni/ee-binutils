	.text
	.globl _start
_start:
	vcallms micro
	vcallms 0x1000
	.section .DVP.overlay..0x0.1.1,"awx"
micro0:	.word 1,2
	.globl micro
micro:	.word 3,4
	.section .DVP.overlay..0x800.1.2,"awx"
	.word micro,micro0
