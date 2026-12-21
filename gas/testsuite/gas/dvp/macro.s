; Macros and conditionals around packets and microcode.
	.macro both op,args,low
	\op \args \low
	.endm
	.macro tag n
	gifpacked regs={a_d},nloop=\n,eop
	.rept \n
	.word 1,2,3,4
	.endr
	.endgif
	.endm
	.macro loop
l\@:	nop ibne vi01,vi02,l\@
	nop nop
	.endm
	tag 2
	tag 1
	mpg 0,*
	both add.xy,"vf1,vf2,vf3","nop"
	both nop,,"iaddi vi1,vi1,-1"
	loop
	loop
	.irp r,vf1,vf2,vf3
	nop sq.xyz \r,0(vi00)
	nop lqi \r,(vi1++)!nop sqd \r,(--vi1)
	.endr
	.endmpg
	.if 0
	bad
	.else
	flush
	.endif
