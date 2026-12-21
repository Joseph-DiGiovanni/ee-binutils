; Register numbers are read as strtol reads them, and a letter that is no
; field after a broadcast register belongs to the lower instruction.
	.vu
	add	vf1,vf2,vf+3	nop
	add	vf1,vf2,vf 3	nop
	add	vf1,vf 2,vf03	nop
	nop	iadd	vi1,vi+2,vi 3
	nop	lq	vf1,4(vi+3)
	addx	vf1,vf2,vf3b	L1
L1:	nop	nop
