# A branch to a section symbol closes no short loop.
	.text
	nop
	b	.text
	nop
	bne	$2,$3,.text+4
	bnel	$2,$3,.text
	bc1t	.text
	.section .init,"ax"
	nop
	b	.init
