; Errors in the operands of variable length instructions, which are parsed
; once for `*' as the length and once for any other length.
	mpg	1*,1
	nop	nop
	.endmpg
	unpack	v4_32,%1,1
	unpack	v4_32,%1,*
	unpack	1,$1,v4_32,0,1
	unpack	1,2,v4_32,0,a$b
	.word	1,2,3,4
	.endunpack
	.vu
	addx	vf1,vf2,vf3f	nop
	add	vf1,vf2,vf-1	nop
