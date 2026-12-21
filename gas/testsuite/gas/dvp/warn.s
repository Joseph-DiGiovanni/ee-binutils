; Warnings about lengths and values that don't fit.
	mpg 0,2
	nop nop
	.endmpg
	mpg *+1,1
	nop nop
	.endmpg
	direct 2
	.word 1,2,3,4
	.enddirect
	stcycl 1,1
	unpack v4_32,0,2
	.word 1,2,3,4
	.endunpack
	gifpacked regs={a_d},nloop=3
	.word 1,2,3,4
	.endgif
	gifreglist regs={st},nloop=1
	.word 1,2,3,4
	.endgif
	.enddmadata

	itop big
	big=0x12345
