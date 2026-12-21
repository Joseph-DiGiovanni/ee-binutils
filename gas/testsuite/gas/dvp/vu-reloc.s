; Branches to labels before and after, and to symbols of other files.
	.vu
foo:
	nop nop
	nop	b foo
	nop	b bar
	nop	b foo+8
	nop	b bar-8
	nop	b .
	nop	b .+8
	nop	b .-16
	nop	b ext
	nop	b ext+16
	nop	bal vi3,foo
	nop	bal vi3,bar
	nop	bal vi3,foo+8
	nop	bal vi3,bar-8
	nop	bal vi3,.
	nop	bal vi3,.+8
	nop	bal vi3,.-16
	nop	bal vi3,ext
	nop	bal vi3,ext+16
	nop	ibeq vi3,vi4,foo
	nop	ibeq vi3,vi4,bar
	nop	ibeq vi3,vi4,foo+8
	nop	ibeq vi3,vi4,bar-8
	nop	ibeq vi3,vi4,.
	nop	ibeq vi3,vi4,.+8
	nop	ibeq vi3,vi4,.-16
	nop	ibeq vi3,vi4,ext
	nop	ibeq vi3,vi4,ext+16
	nop	ibne vi3,vi4,foo
	nop	ibne vi3,vi4,bar
	nop	ibne vi3,vi4,foo+8
	nop	ibne vi3,vi4,bar-8
	nop	ibne vi3,vi4,.
	nop	ibne vi3,vi4,.+8
	nop	ibne vi3,vi4,.-16
	nop	ibne vi3,vi4,ext
	nop	ibne vi3,vi4,ext+16
	nop	ibgez vi4,foo
	nop	ibgez vi4,bar
	nop	ibgez vi4,foo+8
	nop	ibgez vi4,bar-8
	nop	ibgez vi4,.
	nop	ibgez vi4,.+8
	nop	ibgez vi4,.-16
	nop	ibgez vi4,ext
	nop	ibgez vi4,ext+16
	nop	ibgtz vi4,foo
	nop	ibgtz vi4,bar
	nop	ibgtz vi4,foo+8
	nop	ibgtz vi4,bar-8
	nop	ibgtz vi4,.
	nop	ibgtz vi4,.+8
	nop	ibgtz vi4,.-16
	nop	ibgtz vi4,ext
	nop	ibgtz vi4,ext+16
	nop	iblez vi4,foo
	nop	iblez vi4,bar
	nop	iblez vi4,foo+8
	nop	iblez vi4,bar-8
	nop	iblez vi4,.
	nop	iblez vi4,.+8
	nop	iblez vi4,.-16
	nop	iblez vi4,ext
	nop	iblez vi4,ext+16
	nop	ibltz vi4,foo
	nop	ibltz vi4,bar
	nop	ibltz vi4,foo+8
	nop	ibltz vi4,bar-8
	nop	ibltz vi4,.
	nop	ibltz vi4,.+8
	nop	ibltz vi4,.-16
	nop	ibltz vi4,ext
	nop	ibltz vi4,ext+16
	nop iaddiu vi1,vi0,ext
	nop iaddiu vi1,vi0,ext+16
	nop isubiu vi1,vi0,bar
	nop iaddiu vi1,vi0,foo
	nop lq vf1,off(vi1)
	nop ilw.x vi2,off+1(vi1)
bar:
	nop nop
	off=16
	.word foo,ext,bar-foo
