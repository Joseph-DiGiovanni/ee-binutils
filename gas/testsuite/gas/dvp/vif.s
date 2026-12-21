; VIF codes without data.
	vifnop
	vifnop[i]
	stcycle 1,2
	stcycl 1,2
	stcycl[i] 1,2
	stcycl[I] 1 , 2
	stcycl[ii] 1,2
	stcycl[] 1,2
	stcycl 256,300
	stcycl -1,1
	offset 0x3ff
	offset 0x12345
	offset -1
	base 5
	itop 0x3ff
	stmod 0
	stmod 1
	stmod 2
	stmod 0x1
	stmod 01
	stmod direct
	stmod add
	stmod addrow
	stmod ADD
	mskpath3 enable
	mskpath3 disable
	mskpath3 ENABLE
	mark 5
	flushe
	flush
	flusha
	flush[i]
	mscal 5
	mscalf 6
	mscnt
	mscal[i] 0x10
	stmask 0x12345678
	stmask -1
	stmask 0x123456789
	strow 1,2,3,4
	stcol 1,2,3,4
	stcol[i] 0xffffffff,2,3,4
	FLUSHE
	flushE[I]
	itop 'a
	offset 1 ; c
	offset (1+2)*3
	offset 7/2
	offset 1<<4
	offset 0b11
	offset 017
	base ~0
	base 5 == 5
	stmask 0xffffffff+1
	stcycl a,b
	itop c
	strow 1,a,b,c
	a=1
	b=2
	c=5
