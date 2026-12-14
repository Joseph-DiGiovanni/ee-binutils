# Sections named before they are made keep a symbol of that name, and get
# another one for the section.
	.text
	.word	.foo+4
	.section .foo,"ax"
x:	jal	x
	nop
	.word	.foo
	.globl	.bar
	.section .bar,"aw"
y:	.word	y,.bar,.foo
