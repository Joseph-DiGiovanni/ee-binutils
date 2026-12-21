; Wrong VU instructions.
	.vu
	x nop
	vf nop
	vf1,vf2 nop
	vf32,vf1,vf1 nop
	add nop
	add vf1 nop
	add. nop
	add. vf1,vf2,vf3 nop
	add.xx vf1,vf2,vf3 nop
	add.xxy vf1,vf2,vf3 nop
	add.q vf1,vf2,vf3 nop
	add.xyzwx vf1,vf2,vf3 nop
	add.xyzwxx vf1xyzw,vf2,vf3 nop
	add..x vf1,vf2,vf3 nop
	add.x vf1xx,vf2,vf3 nop
	add.x vf1y,vf2,vf3 nop
	add.x[i] vf1,vf2,vf3 nop
	add[i vf1,vf2,vf3 nop
	add[z] vf1,vf2,vf3 nop
	add[i][e] vf1,vf2,vf3 nop
	add[ie] vf1,vf2,vf3 nop
	add[i,e] vf1,vf2,vf3 nop
	add[i e] vf1,vf2,vf3 nop
	addx.x vf1,vf2,vf3y nop
	addxx vf1,vf2,vf3 nop
	addx vf1,vf2,vf3xy nop
	addx vf1,vf2,vf3x1 nop
	add vf1,vf2 nop
	add vf1,vf2,vf3,vf4 nop
	add vf1 vf2 vf3 nop
	add vf001,vf0000000031,vf3 nop
	add vf99999999999,vf1,vf1 nop
	add vi1,vi2,vi3 nop
	add $vf1,$vf2,$vf3 nop
	add vf1,vf2,3 nop
	add vf1,vf2,i nop
	addi vf1,vf2,vf3 nop
	addi vf1,vf2,ix nop
	addi vf1,vf2,q nop
	addq vf1,vf2,i nop
	adda vf1,vf2,vf3 nop
	adda acc,vf1 nop
	adda acc1,vf1,vf2 nop
	adda accxy,vf1,vf2 nop
	adda acc.xyzw,vf1,vf2 nop
	addac acc,vf1,vf2 nop
	min vf1,vf2,vf3 nop
	sync nop
	nop.x nop
	nop[i]x nop
	opmula.xy acc,vf1,vf2 nop
	opmula acc,vf1,vf2 nop
	opmsub vf1,vf2,vf3 nop
	opmsub.xyzw vf1,vf2,vf3 nop
	clip vf1 nop
	clip vf1,vf2 nop
	clip.xyz vf1xyz,vf2w nop
	clipx vf1,vf2 nop
	abs vf1 nop
	abs.xyz vf1xyz,vf2xy nop
	ftoi1 vf1,vf2 nop
	ftoi vf1,vf2 nop
	itof16 vf1,vf2 nop
	vf1, nop
	addvf1,vf2,vf3 nop
	add	vf1,vf2,vf3 nop
	add vf1 ,vf2, vf3 nop
	mulaw[e]/w accw,vf0w,vf1w nop
	max.x vf1,vf2,vf3x nop
	maxx.x vf1,vf2,vf3x nop
	maddz vf1,vf2,vf3z nop
	maddaz acc,vf2,vf3z nop
	nop foo
	nop div q,vf1,vf2
	nop div q,vf1x
	nop div.x q,vf1x,vf2x
	nop div p,vf1x,vf2x
	nop div vf1x,vf2x
	nop esum p,vf1xyzw
	nop eleng.xyz p,vf1
	nop eleng p,vf1xyz
	nop eatanxy p,vf1xy
	nop esqrt p,vf1
	nop esqrt q,vf1x
	nop fcand vi2,1
	nop fcand 1
	nop fcand vi1,
	nop fcget
	nop fcget vi1,vi2
	nop iadd vi1,vi2
	nop iadd vi1,vi2,3
	nop iaddi vi1,vi2,vi3
	nop iaddi vi1,vi2
	nop iaddiu vi1,vi2,1.5
	nop iadd vf1,vf2,vf3
	nop iadd vi32,vi1,vi1
	nop ilw vi1,0(vi2)
	nop ilw.xy vi1,0(vi2)
	nop ilw.xx vi1,0(vi2)
	nop ilw.x vi1,0(vi2)y
	nop ilw.x vi1,0(vi2)xx
	nop ilw.x vi1,0(vi2)x
	nop ilw.x vi1,(vi2)
	nop ilw.x vi1,0 (vi2)
	nop ilw.x vi1,0(vi2
	nop ilw.x vi1,0(2)
	nop ilwr.x vi1,0(vi2)
	nop ilwr.x vi1,(vi2)q
	nop isw.xy vi1,0(vi2)xy
	nop isw.xy vi1,0(vi2)yx
	nop isw.xy vi1,0(vi2)x
	nop isw vi1,0(vi2)xyzw
	nop iswr vi1,(vi2)w
	nop iswr vi1,(vi2) w
	nop jr 5
	nop jr
	nop jalr vi1
	nop jalr vi1,5
	nop lq vf1,(vi1)
	nop lq vf1,0(vi1
	nop lq vf1,0(vf1)
	nop lq vf1,0
	nop lq vf1x,0(vi1)
	nop lq.x vf1y,0(vi1)
	nop lq.x vf1,0(vi1)x
	nop lq.x[i] vf1,0(vi1)
	nop lqi vf1,(vi1)
	nop lqi vf1,(vi1+)
	nop lqi vf1,(++vi1)
	nop lqi vf1,(vi1 ++)
	nop lqi vf1,( vi1++ )
	nop lqd vf1,(vi1--)
	nop lqd vf1,(-vi1)
	nop lqd vf1,(-- vi1)
	nop lqd vf1,( --vi1)
	nop mfir vf1x,vi1
	nop mfir vf1,1
	nop mfp vf1,q
	nop mfp p,vf1
	nop mtir vi1,vf1
	nop mtir.x vi1,vf1x
	nop mtir vi1,vf1xy
	nop mtir vi1,vf1x junk
	nop move vf1,vf2,vf3
	nop rget vf1
	nop rget vf1,q
	nop rinit vf1x
	nop rxor r,vf1
	nop waitp 1
	nop waitq[e]
	nop xgkick
	nop xgkick 1
	nop xitop
	nop xtop vf1
	nop loi
	nop loi foo
	nop loi 1 2
	nop loi "a"
	nop b
	nop b vi1,foo
	nop bal foo
	nop ibeq vi1,foo
	nop ibgtz vi1,vi2,foo
	nop nop.x
	nop lq vf1,1+(vi1)
	nop lq vf1,(1)(vi1)
	nop lq vf1,1(vi1)(vi2)
	nop lq vf1,ext(vi1)
	nop lq vf1,foo(vi1)
	nop lq vf1,foo-bar(vi1)
	nop lq vf1,abs1(vi1)
	nop iaddiu vi1,vi0,ext
	nop iaddiu vi1,vi0,ext+16
	nop iaddiu vi1,vi0,foo
	nop iaddiu vi1,vi0,bar
	nop iaddiu vi1,vi0,abs1
	nop iaddiu vi1,vi0,abs2
	nop isubiu vi1,vi0,ext
	nop iaddi vi1,vi0,ext
	nop iaddi vi1,vi0,abs1
	nop iaddi vi1,vi0,abs2
	nop fcset abs1
	nop fsset abs1
	nop fsand vi1,abs1
	nop fcand vi1,ext
	nop ilw.x vi1,abs1(vi0)
	nop isw.x vi1,ext(vi0)
	nop
