; DMA tags with given and computed counts, flags and addresses.
foo:
	dmaref[] 1,16
	dmaref[i] 65535,0x7ffffff0
	dmaref[0] 2,foo
	dmaref[1] 3,ext
	dmaref[s] 4,0x100+16
	dmaref[01is] 5,foo+16
	dmarefe[] 1,16
	dmarefe[i] 65535,0x7ffffff0
	dmarefe[0] 2,foo
	dmarefe[1] 3,ext
	dmarefe[s] 4,0x100+16
	dmarefe[01is] 5,foo+16
	dmarefs[] 1,16
	dmarefs[i] 65535,0x7ffffff0
	dmarefs[0] 2,foo
	dmarefs[1] 3,ext
	dmarefs[s] 4,0x100+16
	dmarefs[01is] 5,foo+16
	dmacnt 0
	.enddmadata
	dmacnt[i] 1
	.word 1,2,3,4
	.enddmadata
	dmacnt *
	stcycl 1,1
	flush
	.word 1,2,3
	.enddmadata
	dmaret 0
	.enddmadata
	dmaret[i] 1
	.word 1,2,3,4
	.enddmadata
	dmaret *
	stcycl 1,1
	flush
	.word 1,2,3
	.enddmadata
	dmaend 0
	.enddmadata
	dmaend[i] 1
	.word 1,2,3,4
	.enddmadata
	dmaend *
	stcycl 1,1
	flush
	.word 1,2,3
	.enddmadata
	dmanext *,foo
	.word 1
	.enddmadata
	dmanext[s] 0,ext
	.enddmadata
	dmacall *,foo
	.word 1
	.enddmadata
	dmacall[s] 0,ext
	.enddmadata
	dmaend
	dmaend[i]
	dmaref *,data
	dmarefe *,ext2
	.dmadata data
	.word 1,2,3,4,5
	.enddmadata
	dmarefs[i] *,data
	.dmapackvif 0
	dmacnt *
	flush
	.enddmadata
	dmaend
