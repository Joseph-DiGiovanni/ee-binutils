	.section .init,"ax"
	nop
	.section .fini,"ax"
	nop
	.section .ctors,"aw"
	.word	d1
	.section .ctors.00100,"aw"
	.word	d2
	.section .ctors.00050,"aw"
	.word	d3
	.section .dtors,"aw"
	.word	d1
	.section .dtors.00100,"aw"
	.word	d2
	.section .text.d1,"ax"
	.globl d1
	.ent d1
d1:	j	$31
	.end d1
	.section .text.d2,"ax"
	.globl d2
	.ent d2
d2:	jal	d3
	.end d2
	.section .text.d3,"ax"
	.globl d3
	.ent d3
d3:	la	$2,ee
	j	$31
	.end d3
	.section .text.unused2,"ax"
	.globl unused2
	.ent unused2
unused2:	la	$2,eu
	j	$31
	.end unused2
	.section .data.ee,"aw"
	.globl ee
ee:	.word	1,2,3
	.section .data.eu,"aw"
	.globl eu
eu:	.word	4,5,6
	.section .rodata.x,"a"
	.word	0x12345678
	.section .gnu.linkonce.t.lo1,"ax"
	.globl lo1
lo1:	li	$2,2
	.section .gnu.linkonce.d.lo2,"aw"
	.globl lo2
lo2:	.word 99
	.section .gnu.linkonce.r.lo3,"a"
	.globl lo3
lo3:	.word 98
	.section .eh_frame,"aw"
	.word	0,1,2,d1
	.section .gcc_except_table,"aw"
	.word	d2
	.section .lit4,"aw"
	.word	0x3f800000
	.section .lit8,"aw"
	.word	0,0x3ff00000
	.section mysec,"aw"
	.word	d1,d2
	.section .comment
	.asciz	"my comment"
	.section .sbss.zz,"aw",@nobits
	.space 8
	.section .rdata1,"a"
	.word 1
	.sdata
	.word 9
