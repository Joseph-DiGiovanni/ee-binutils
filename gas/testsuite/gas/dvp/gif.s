; GIF tags with given and computed loop counts.
	gifpacked regs={prim}
	.endgif
	gifpacked regs={rgbaq}
	.endgif
	gifpacked regs={st}
	.endgif
	gifpacked regs={uv}
	.endgif
	gifpacked regs={xyzf2}
	.endgif
	gifpacked regs={xyz2}
	.endgif
	gifpacked regs={tex0_1}
	.endgif
	gifpacked regs={tex0_2}
	.endgif
	gifpacked regs={clamp_1}
	.endgif
	gifpacked regs={clamp_2}
	.endgif
	gifpacked regs={xyzf}
	.endgif
	gifpacked regs={xyzf3}
	.endgif
	gifpacked regs={xyz3}
	.endgif
	gifpacked regs={a_d}
	.endgif
	gifpacked regs={nop}
	.endgif
	gifpacked prim=0x47,regs={rgbaq,xyzf2},nloop=1,eop
	.word 1,2,3,4
	.word 5,6,7,8
	.endgif
	GIFpacked PRIM = 6, REGS = { ST, RGBAQ, XYZ2 }, NLOOP = 1
	.space 48
	.endgif
	gifpacked prim=5,regs={a_d},eop
	.space 48
	.endgif
	gifpacked prim=0,regs={a_d}
	.space 20
	.endgif
	gifpacked regs={a_d},nloop=2,eop
	.space 32
	.endgif
	gifpacked regs={a_d},eop
	.endgif
	gifpacked regs={prim,rgbaq,st,uv,xyzf2,xyz2,tex0_1,tex0_2,clamp_1,clamp_2,xyzf,xyzf3,xyz3,a_d,nop,nop}
	.space 256
	.endgif
	gifpacked regs={a_d}
	.align 5
	.space 32
	.endgif
	gifreglist regs={rgbaq,xyzf2},nloop=2,eop
	.space 32
	.endgif
	gifreglist regs={st,uv,nop}
	.space 48
	.endgif
	gifreglist regs={st},eop
	.word 1,2
	.endgif
	gifimage
	.space 64
	.endgif
	gifimage nloop=4,eop
	.space 64
	.endgif
	gifimage nloop=1
	.space 16
	.endgif
	gifimage eop
	.space 32
	.endgif
	direct *
	gifpacked regs={a_d},eop
	.word 1,2,3,4
	.endgif
	gifimage
	.space 32
	.endgif
	.enddirect
	directhl[i] 1
	.word 1,2,3,4
	.enddirect
