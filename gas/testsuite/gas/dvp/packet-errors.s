; Wrong DMA tags, VIF codes and GIF tags, and pseudo-ops out of place.
	nop
	vifnop [i]
	pkenop
	stcycl[q] 1,2
	stcycl[ i ] 1,2
	stcycl 1
	stcycl 1,2,3
	stcycl , 1
	offset
	offset 1 2
	stmod 3
	stmod 4
	stmod -1
	stmod +1
	stmod 1x
	stmod adding
	stmod foo
	stmod 1+1
	mskpath3 0
	mskpath3 1
	mskpath3 enabled
	vifmark 5
	pkemark 5
	flush 1
	vifmscal 5
	vifmscnt
	strow 1,2,3
	stcol 1,2,3,4,5
	mskpath3
	xitop
	itops 5
	stcyclx 1,2
	flushx
	flushe x
	itop 1.5
	itop 1.5e3
	itop (1
	itop 1)
	itop ()
	base !0
	itop *
	dmaret
	dmacnt
	dmatag 1
	dmacnt[x] 1
	dmanext 1
	dmaend 1,16
	dmaref 1 16
	dmaref *,
	dmacnt 1
	dmacnt 2
	dmacnt *
	.enddmadata
	.dmadata
	.dmadata 5
	.enddmadata
	gifpacked
	gifpacked nloop=2
	gifpacked regs={unknown}
	gifpacked regs={rgbaq
	gifpacked regs={rgbaq st}
	gifpacked prim=foo,regs={nop}
	gifreglist prim=3,regs={rgbaq}
	gifpacked regs={nop},eop,nloop=2
	.endgif
	gifimage
	flush
	.endgif
	.enddirect
	.endmpg
	.endunpack
	mpg 1
	mpg 0,"no such file"
	direct
	unpack v4-32,0,*
	unpack[q] v4_32,0,*
	unpack 1,2,3,v4_32,0,*
	unpack 1,2,v5_32,0,*
	unpack ,,v4_32,0,1
	.endunpack
	direct *
	mpg 0,*
	flush
	.endmpg
	.enddirect
	.dmapackvif 2
	mpg 0,*
	flush
	.endmpg
	direct 65537
	.enddirect
	mpg 0,257
	.endmpg
	mpg 0,-2
	.endmpg
	unpack v4_32,0,*
