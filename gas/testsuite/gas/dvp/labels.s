; Labels in front of instructions that are aligned, lengths that are
; computed, and a loop count that a later stcycl does not change.
	.text
start:
	stcycl 4,2
	unpack[r] 4,2,V4_32,1,*
	.word 1,2,3,4,5,6,7,8
	.endunpack
	mpg inner,*
first:
	nop		nop
inner:
	nop		iaddiu vi1,vi0,inner
	.endmpg
	.word 5
behind:
	mpg 0,*
entry:
	nop		b entry
	nop		nop
	.endmpg
	mpg 0,256
	.rept 256
	nop		nop
	.endr
	.endmpg
