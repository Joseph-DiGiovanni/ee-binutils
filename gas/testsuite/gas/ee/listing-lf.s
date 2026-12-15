# Lines that end in LF alone, and a listing that goes to other files
# and back.
.stabs "a.c",100,0,0,f
	.text
f:
	.loc	1 7
	addu	$2,$4,$5
.stabs "b.c",100,0,0,f
	.loc	1 8
	j	$31
	.loc	1 9
	nop
