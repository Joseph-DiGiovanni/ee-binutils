; Microprograms: load address, alignment, labels in both address spaces.
	mpg 0,*
	nop nop
start:
	add.xyz vf1,vf2,vf3 b start
	nop b next
next:
	nop iaddiu vi1,vi0,start
	nop iaddiu vi1,vi0,next
	.endmpg
	vifnop
	mpg *,*
back:
	nop b start
	nop b fwd
	nop nop
fwd:
	nop[e] nop
	nop nop
	.endmpg
	mpg[i] 0x100,1
	.globl third
third:
	nop nop
	.endmpg
	mpg sym,*
fourth:
	nop b fourth
	nop nop
	.endmpg
	sym=0x800
	mscal 0
	mscal sym/8
	mpg 5,*
	.endmpg
	.word start,_$start,back,_$back,third
