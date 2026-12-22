# Fixups against symbols in a .linkonce section and elsewhere.
	.section .gnu.linkonce.t.foo,"ax",@progbits
	nop
	.globl foo
foo:	nop
	.section .gnu.linkonce.d.bar,"aw",@progbits
	.word	0
bar:	.word	0
	.data
	.word	foo
	.word	foo+8
	.word	bar
	.word	bar-4
	.globl	g
	.word	0
g:	.word	g
	.word	g+4
