	.section .init,"ax"
	nop
	.section .fini,"ax"
	nop
	.section .ctors,"aw"
	.word	c1
	.section .ctors.00100,"aw"
	.word	c2
	.section .ctors.00050,"aw"
	.word	c3
	.section .dtors,"aw"
	.word	c1
	.section .dtors.00100,"aw"
	.word	c2
	.section .text.c1,"ax"
	.globl c1
	.ent c1
c1:	j	$31
	.end c1
	.section .text.c2,"ax"
	.globl c2
	.ent c2
c2:	jal	c3
	.end c2
	.section .text.c3,"ax"
	.globl c3
	.ent c3
c3:	la	$2,dd
	j	$31
	.end c3
	.section .text.unused,"ax"
	.globl unused
	.ent unused
unused:	la	$2,du
	j	$31
	.end unused
	.section .data.dd,"aw"
	.globl dd
dd:	.word	1,2,3
	.section .data.du,"aw"
	.globl du
du:	.word	4,5,6
	.section .rodata.x,"a"
	.word	0x12345678
	.section .gnu.linkonce.t.lo1,"ax"
	.globl lo1
lo1:	li	$2,1
	.section .gnu.linkonce.d.lo2,"aw"
	.globl lo2
lo2:	.word 99
	.section .gnu.linkonce.r.lo3,"a"
	.globl lo3
lo3:	.word 98
	.section .eh_frame,"aw"
	.word	0,1,2,c1
	.section .gcc_except_table,"aw"
	.word	c2
	.section .lit4,"aw"
	.word	0x3f800000
	.section .lit8,"aw"
	.word	0,0x3ff00000
	.section mysec,"aw"
	.word	c1,c2
	.section .comment
	.asciz	"my comment"
	.section .sbss.zz,"aw",@nobits
	.space 8
	.section .rdata1,"a"
	.word 1
	.sdata
	.word 9
