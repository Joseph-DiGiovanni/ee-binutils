vdiv.xy Q,$vf1x,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv.xy Q,$vf1x,$vf2y"
  exit 3
vdiv.x Q,$vf1x,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv.x Q,$vf1x,$vf2y"
  exit 3
vdiv.x R,$vf1x,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv.x R,$vf1x,$vf2y"
  exit 3
vsqrt.x Q,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vsqrt.x Q,$vf1x"
  exit 3
vsqrt.x R,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vsqrt.x R,$vf1x"
  exit 3
vrinit.x R,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vrinit.x R,$vf1x"
  exit 3
vrinit.x Q,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vrinit.x Q,$vf1x"
  exit 3
vrxor.x R,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vrxor.x R,$vf1x"
  exit 3
vrxor.x Q,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vrxor.x Q,$vf1x"
  exit 3
vmtir.x $vi1,$vf1x
  exit 0
  object 420
vmtir.x $3,$vf1x
  msg p.s(2) : error: Illegal register usage, "vmtir.x"
  exit 3
vmtir.q $3,$vf1x
  msg p.s(2) : error: Illegal field specified, "vmtir.q"
  exit 3
vmtir.q $vi1,$vf1x
  msg p.s(2) : error: Illegal field specified, "vmtir.q"
  exit 3
vmtir.q $3,($vi2++)
  msg p.s(2) : error: Illegal field specified, "vmtir.q"
  exit 3
vmtir $3,($vi2++)
  msg p.s(2) : error: Illegal register usage, "vmtir $3,($vi2++)"
  exit 3
vmtir $vi1,($vi2++)
  msg p.s(2) : error: Illegal addressing mode, "vmtir $vi1,($vi2++)"
  exit 3
vmtir.xyzw ACCx,x
  msg p.s(2) : error: Illegal addressing mode, "vmtir.xyzw"
  exit 3
vmtir.xyzw $vi1,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmtir.xyzw"
  exit 3
vmtir.xy R,4
  msg p.s(2) : error: Illegal addressing mode, "vmtir.xy"
  exit 3
vmtir.xy $vi1,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmtir.xy"
  exit 3
vmtir.y $vi1,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmtir.y"
  exit 3
vmtir.y $vi1,$vf1y
  exit 0
  object 420
vmtir.xyzw $vi1,$vf1
  msg p.s(2) : error: Only one field may be specified, "vmtir.xyzw"
  exit 3
vmtir.w $vi1,$vf1w
  exit 0
  object 420
vmtir.X $vi1,$vf1x
  exit 0
  object 420
vmtir.xx $vi1,$vf1x
  exit 0
  object 420
vmtir. $vi1,$vf1x
  exit 0
  object 420
vnop.x
  msg p.s(2) : error: Unexpected text at end of line, "vnop.x"
  exit 3
vnop.x $3
  msg p.s(2) : error: Unexpected text at end of line, "vnop.x $3"
  exit 3
vwaitq.x
  msg p.s(2) : error: Unexpected text at end of line, "vwaitq.x"
  exit 3
vwaitq.q
  msg p.s(2) : error: Unexpected text at end of line, "vwaitq.q"
  exit 3
vilwr.q $vi1,($vi2)
  msg p.s(2) : error: Illegal field specified, "vilwr.q"
  exit 3
vilwr.xy $vi1,($vi2)
  msg p.s(2) : error: Only one field may be specified, "vilwr.xy"
  exit 3
vmfir.q $vf1,$vi2
  msg p.s(2) : error: Illegal field specified, "vmfir.q"
  exit 3
vlqi.q $vf1,($vi2++)
  msg p.s(2) : error: Illegal field specified, "vlqi.q"
  exit 3
vopmsub.q $vf2x$vi15,R,$vf31w
  msg p.s(2) : error: Illegal addressing mode, "vopmsub.q"
  exit 3
vopmsub.q $vi0$vi15,$vf3xyz,(--$vi3)
  msg p.s(2) : error: Illegal addressing mode, "vopmsub.q"
  exit 3
vopmsub.q ($vi4)$vf3xyz,I,$vi15
  msg p.s(2) : error: Illegal addressing mode, "vopmsub.q"
  exit 3
vopmsub.xyz $vf2x$vi15,R,$vf31w
  msg p.s(2) : error: Illegal addressing mode, "vopmsub.xyz"
  exit 3
vopmsub.xyz $vf1,$vf2,$vf3
  exit 0
  object 420
vopmsub.q $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vopmsub.q"
  exit 3
vopmsub.x $vf1,$vf2,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmsub.x"
  exit 3
vopmsub.q $vf1x,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vopmsub.q"
  exit 3
vopmsub.xyz $vf1x,$vf2,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmsub.xyz"
  exit 3
vopmsub.q $vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vopmsub.q"
  exit 3
vopmsub.q Q,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vopmsub.q"
  exit 3
vopmula.q $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vopmula.q"
  exit 3
vopmula.q ACC,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vopmula.q"
  exit 3
vopmula.q ACC,$vf2x$vi1,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vopmula.q"
  exit 3
vadd.q $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vadd.q"
  exit 3
vadd.q $vf1x$vi1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vadd.q"
  exit 3
vadd.qx $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vadd.qx"
  exit 3
vftoi12 $vf3xyz(--$vi3),$vi0,$10
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3xyz(--$vi3),$vi0,$10"
  exit 3
vftoi12 $vf3xyz($vi3),$vf1
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3xyz($vi3),$vf1"
  exit 3
vftoi12 $vf3xyz,$vf1xyz
  exit 0
  object 420
vftoi12 $vf3xyz,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vftoi12 $vf3xyz,$vf1xy"
  exit 3
vftoi12 $vf3xyz,$vf1 x
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3xyz,$vf1 x"
  exit 3
vftoi12 $vf3xyz x,$vf1
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3xyz x,$vf1"
  exit 3
vftoi12 $vf3xyz(x),$vf1
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3xyz(x),$vf1"
  exit 3
vftoi12 $vf3xyz,$vf1(x)
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3xyz,$vf1(x)"
  exit 3
vftoi12 $vf3xyz,$vf1,$10
  msg p.s(2) : error: Illegal register usage, "vftoi12 $vf3xyz,$vf1,$10"
  exit 3
vftoi12 $vf3,$vf1,$10
  msg p.s(2) : error: Illegal register usage, "vftoi12 $vf3,$vf1,$10"
  exit 3
vftoi12.xyz $vf3xyz(--$vi3),$vi0,$10
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12.xyz"
  exit 3
vftoi0 $vf3xyz(--$vi3),$vi0,$10
  msg p.s(2) : error: Unexpected text at end of line, "vftoi0 $vf3xyz(--$vi3),$vi0,$10"
  exit 3
vadd $vf3xyz(--$vi3),$vi0,$10
  msg p.s(2) : error: Illegal addressing mode, "vadd $vf3xyz(--$vi3),$vi0,$10"
  exit 3
vadd $vf3xyz(--$vi3),$vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vadd $vf3xyz(--$vi3),$vf1,$vf2"
  exit 3
vadd $vf3xyz,$vf1,$vf2(--$vi3)
  msg p.s(2) : error: Unexpected text at end of line, "vadd $vf3xyz,$vf1,$vf2(--$vi3)"
  exit 3
vadd $vf3xyz,$vf1,$vf2xyz(x)
  msg p.s(2) : error: Unexpected text at end of line, "vadd $vf3xyz,$vf1,$vf2xyz(x)"
  exit 3
vsubaq.q 4Q,$vf2x,$vf5xyzw,$zero
  msg p.s(2) : error: Illegal field specified, "vsubaq.q"
  exit 3
vmtir.x $vi1,$vf1
  exit 0
  object 420
vmtir.xy $vi1,$vf1xy
  msg p.s(2) : error: Only one field may be specified, "vmtir.xy"
  exit 3
vmtir.xy $vi1,$vf1
  msg p.s(2) : error: Only one field may be specified, "vmtir.xy"
  exit 3
vmtir.x $vi1,$vf1xx
  exit 0
  object 420
vmtir.x $vi1,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmtir.x"
  exit 3
vmtir.xyzw $vi1,$vf1xyzw
  msg p.s(2) : error: Only one field may be specified, "vmtir.xyzw"
  exit 3
vmtir.yx $vi1,$vf1xy
  msg p.s(2) : error: Only one field may be specified, "vmtir.yx"
  exit 3
vmtir.y $vi1,$vf1Y
  exit 0
  object 420
vmtir.Y $vi1,$vf1y
  exit 0
  object 420
vmtir.q $vi1,$vf1
  msg p.s(2) : error: Illegal field specified, "vmtir.q"
  exit 3
vmtir.xq $vi1,$vf1x
  msg p.s(2) : error: Illegal field specified, "vmtir.xq"
  exit 3
vmtir.y $vi1,$vf1
  exit 0
  object 420
vmtir.w $vi1,$vf1
  exit 0
  object 420
vmtir.x $vi1
  msg p.s(2) : error: Illegal addressing mode, "vmtir.x"
  exit 3
vmtir.x
  msg p.s(2) : error: Illegal addressing mode, "vmtir.x"
  exit 3
vmtir.x $vi1,$vf1x,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vmtir.x"
  exit 3
vmtir.x $vi1,$vf1x x
  msg p.s(2) : error: Unexpected text at end of line, "vmtir.x"
  exit 3
vmtir.y $3,$vf1x
  msg p.s(2) : error: Illegal register usage, "vmtir.y"
  exit 3
vmtir.y $vi1,$3
  msg p.s(2) : error: Illegal register usage, "vmtir.y"
  exit 3
vmtir.y $vi1,Q
  msg p.s(2) : error: Illegal addressing mode, "vmtir.y"
  exit 3
vmtir.xyzw $vi1,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmtir.xyzw"
  exit 3
vmtir.zw $vi1,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmtir.zw"
  exit 3
vrinit.x R,$vf1
  msg p.s(2) : error: Illegal addressing mode, "vrinit.x R,$vf1"
  exit 3
vrxor.y R,$vf1
  msg p.s(2) : error: Illegal addressing mode, "vrxor.y R,$vf1"
  exit 3
vsqrt.x Q,$vf1
  msg p.s(2) : error: Illegal addressing mode, "vsqrt.x Q,$vf1"
  exit 3
vdiv.x Q,$vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vdiv.x Q,$vf1,$vf2"
  exit 3
vftoi12 $vf3xyz,$vf1zyx
  exit 0
  object 420
vftoi12 $vf3xyz,$vf1xyzw
  msg p.s(2) : error: Field specifiers must match, "vftoi12 $vf3xyz,$vf1xyzw"
  exit 3
vftoi12 $vf3xyz,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vftoi12 $vf3xyz,$vf1x"
  exit 3
vftoi12 $vf3,$vf1xyzw
  exit 0
  object 420
vftoi12 $vf3,$vf1xyz
  exit 0
  object 420
vftoi12 $vf3xyz,$vf1
  exit 0
  object 420
vftoi12.xyz $vf3,$vf1xyz
  exit 0
  object 420
vftoi12.xyz $vf3xyz,$vf1xyz
  exit 0
  object 420
vftoi12.xyz $vf3x,$vf1xyz
  msg p.s(2) : error: Field specifiers must match, "vftoi12.xyz"
  exit 3
vftoi12.xyz $vf3,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vftoi12.xyz"
  exit 3
vftoi0 $vf3xyz,$vf1xyz
  exit 0
  object 420
vitof0 $vf3xyz,$vf1xyz
  exit 0
  object 420
vabs $vf3xyz,$vf1xyz
  exit 0
  object 420
vmove $vf3xyz,$vf1xyz
  exit 0
  object 420
vmr32 $vf3xyz,$vf1xyz
  exit 0
  object 420
vabs $vf3xyz,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vabs $vf3xyz,$vf1xy"
  exit 3
vabs $vf3xyz,$vf1 x
  msg p.s(2) : error: Unexpected text at end of line, "vabs $vf3xyz,$vf1 x"
  exit 3
vabs.xyz $vf3,$vf1xyz
  exit 0
  object 420
vadd $vf3xyz,$vf1,$vf2
  exit 0
  object 420
vadd $vf3xyz,$vf1xyz,$vf2xyz
  exit 0
  object 420
vadd $vf3xyz,$vf1,$vf2 x
  msg p.s(2) : error: Unexpected text at end of line, "vadd $vf3xyz,$vf1,$vf2 x"
  exit 3
vadd $vf3xyz,$vf1,$vf2(x)
  msg p.s(2) : error: Unexpected text at end of line, "vadd $vf3xyz,$vf1,$vf2(x)"
  exit 3
vadd $vf3xyz,$vf1(x),$vf2
  msg p.s(2) : error: Unexpected text at end of line, "vadd $vf3xyz,$vf1(x),$vf2"
  exit 3
vadd $vf3xyz,$vf1 x,$vf2
  msg p.s(2) : error: Unexpected text at end of line, "vadd $vf3xyz,$vf1 x,$vf2"
  exit 3
vadd $vf3xyz(x),$vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vadd $vf3xyz(x),$vf1,$vf2"
  exit 3
vadd $vf3(x),$vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vadd $vf3(x),$vf1,$vf2"
  exit 3
vadd $vf3,$vf1,$vf2(x)
  msg p.s(2) : error: Unexpected text at end of line, "vadd $vf3,$vf1,$vf2(x)"
  exit 3
vadd.xyz $vf3,$vf1,$vf2(x)
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vaddx $vf3xyz,$vf1,$vf2x(x)
  msg p.s(2) : error: Unexpected text at end of line, "vaddx $vf3xyz,$vf1,$vf2x(x)"
  exit 3
vaddx $vf3xyz,$vf1,$vf2(x)
  msg p.s(2) : error: Unexpected text at end of line, "vaddx $vf3xyz,$vf1,$vf2(x)"
  exit 3
vaddq $vf3xyz,$vf1,Q(x)
  msg p.s(2) : error: Unexpected text at end of line, "vaddq $vf3xyz,$vf1,Q(x)"
  exit 3
vaddq $vf3xyz,$vf1(x),Q
  msg p.s(2) : error: Illegal addressing mode, "vaddq $vf3xyz,$vf1(x),Q"
  exit 3
vmula ACC,$vf1,$vf2(x)
  msg p.s(2) : error: Unexpected text at end of line, "vmula ACC,$vf1,$vf2(x)"
  exit 3
vmula ACCxyz,$vf1,$vf2(x)
  msg p.s(2) : error: Unexpected text at end of line, "vmula ACCxyz,$vf1,$vf2(x)"
  exit 3
vmulax ACCxyz,$vf1,$vf2x(x)
  msg p.s(2) : error: Unexpected text at end of line, "vmulax ACCxyz,$vf1,$vf2x(x)"
  exit 3
vftoi12 $vf3,$vf1(x)
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3,$vf1(x)"
  exit 3
vftoi12 $vf3x,$vf1(x)
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3x,$vf1(x)"
  exit 3
vftoi12 $vf3x,$vf1x(x)
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3x,$vf1x(x)"
  exit 3
vftoi12 $vf3(x),$vf1
  msg p.s(2) : error: Unexpected text at end of line, "vftoi12 $vf3(x),$vf1"
  exit 3
vlqi $vf1xyz,($vi2++)x
  msg p.s(2) : error: Field specifiers must match, "vlqi $vf1xyz,($vi2++)x"
  exit 3
vlqi $vf1xyz(x),($vi2++)
  msg p.s(2) : error: Illegal addressing mode, "vlqi $vf1xyz(x),($vi2++)"
  exit 3
vmfir $vf1xyz(x),$vi2
  msg p.s(2) : error: Illegal addressing mode, "vmfir $vf1xyz(x),$vi2"
  exit 3
vmfir $vf1xyz,$vi2(x)
  msg p.s(2) : error: Unexpected text at end of line, "vmfir $vf1xyz,$vi2(x)"
  exit 3
vmtir $vi1,$vf2x(x)
  msg p.s(2) : error: Unexpected text at end of line, "vmtir $vi1,$vf2x(x)"
  exit 3
vmtir $vi1(x),$vf2x
  msg p.s(2) : error: Illegal addressing mode, "vmtir $vi1(x),$vf2x"
  exit 3
.word 0*foo
  exit 0
  object 440
.word foo*0
  exit 0
  object 440
.word 0.0*foo
  exit 0
  object 440
.word foo*0.0
  exit 0
  object 440
.word 1.5*x;x=2
  exit 0
  object 420
.word x*1.5;x=2
  exit 0
  object 420
.word 1.5*foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 2.0*foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0.5*foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 1.0*foo
  exit 0
  object 496
.word 0.0+foo
  exit 0
  object 496
.word 0.0*foo+1
  exit 0
  object 440
.word 0.0/foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0.0|foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0.0&foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 2.5*x;x=3
  exit 0
  object 420
.word 2.5*x;x=1.5
  exit 0
  object 420
.word 1.5*x+1;x=2
  exit 0
  object 420
.word 1.5*(x+1);x=2
  exit 0
  object 420
.word (1.5*x);x=2
  exit 0
  object 420
.word 3/x*1.5;x=2
  exit 0
  object 420
.word x*x*1.5;x=2
  exit 0
  object 420
.word 1.5*x*x;x=2
  exit 0
  object 420
.word 1.5*x;x=-2
  exit 0
  object 420
.byte 0.0*~foo
  exit 0
  object 440
.word 1.5*x;x=y;y=2
  exit 0
  object 420
vmadd.z $vf1x,$vf0,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmadd.z"
  exit 3
vsubax ACCxy,$vf5Yz,$vf3x
  exit 0
  object 420
vmulai ACC,$vf5X,i
  exit 0
  object 420
vabs. $vf1xyz,$vf0xyz
  exit 0
  object 420
vmul $vf0X,$vf1x,$vf5w
  msg p.s(2) : error: Field specifiers must match, "vmul $vf0X,$vf1x,$vf5w"
  exit 3
vmulx $vf1xw,$vf0z,$vf3z
  msg p.s(2) : error: Field specifiers must match, "vmulx $vf1xw,$vf0z,$vf3z"
  exit 3
vmaddai.yzw ACC,$vf1y,I
  msg p.s(2) : error: Field specifiers must match, "vmaddai.yzw"
  exit 3
vaddax. ACC,$vf1xx,$vf1x
  exit 0
  object 420
vrxor R,$vf1W
  exit 0
  object 420
vmaddaz ACCx,$vf31z,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmaddaz ACCx,$vf31z,$vf3xy"
  exit 3
vmfir $vf0x,$vi1
  exit 0
  object 420
vmulaq ACCy,$vf1xy,q
  exit 0
  object 420
vadday ACCz,$vf31x,$vf1y
  exit 0
  object 420
vmsuba ACCw,$vf1,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmsuba ACCw,$vf1,Qx"
  exit 3
vilwr $vi15,($vi2)
  msg p.s(2) : error: Only one field may be specified, "vilwr $vi15,($vi2)"
  exit 3
vftoi0.q $vf1X,$vf31
  msg p.s(2) : error: Illegal field specified, "vftoi0.q"
  exit 3
vaddax.z ACCw,$vf31,$vf3
  exit 0
  object 420
vaddaw.xyz ACCYz,$vf2x,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vaddaw.xyz"
  exit 3
vmax.w $vf31,$vf5xy,$vf1yzw
  msg p.s(2) : error: Field specifiers must match, "vmax.w"
  exit 3
vftoi15.w $vf1y,$vf0xx
  msg p.s(2) : error: Field specifiers must match, "vftoi15.w"
  exit 3
vmaddx $vf5Yz,$vf0xyz,$vf3
  msg p.s(2) : error: Field specifiers must match, "vmaddx $vf5Yz,$vf0xyz,$vf3"
  exit 3
vmaxw.y $vf1x,$vf2xyz,$vf1
  msg p.s(2) : error: Field specifiers must match, "vmaxw.y"
  exit 3
vmadd $vf31y,$vf1yzw,q
  msg p.s(2) : error: Field specifiers must match, "vmadd $vf31y,$vf1yzw,q"
  exit 3
vmadd.xyzw $vf1yzw,$vf0,Q
  msg p.s(2) : error: Field specifiers must match, "vmadd.xyzw"
  exit 3
vmsuba.w ACCX,$vf5,q
  exit 0
  object 420
vmsuba.y ACCxy,$vf0xyz,i
  msg p.s(2) : error: Field specifiers must match, "vmsuba.y"
  exit 3
vmsubw.x $vf2,$vf1xx
  msg p.s(2) : error: Field specifiers must match, "vmsubw.x"
  exit 3
vitof15 $vf1x,$vf31X
  exit 0
  object 420
vmaxy $vf5w,$vf0xw,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmaxy $vf5w,$vf0xw,$vf3w"
  exit 3
vmaddy $vf2xyz,$vf31w,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmaddy $vf2xyz,$vf31w,$vf3w"
  exit 3
vrxor r
  msg p.s(2) : error: Illegal addressing mode, "vrxor r"
  exit 3
vmaxi $vf1xx,$vf5xyz,Ix
  msg p.s(2) : error: Illegal addressing mode, "vmaxi $vf1xx,$vf5xyz,Ix"
  exit 3
vmaddax.xy ACC,$vf1x,$vf3
  msg p.s(2) : error: Field specifiers must match, "vmaddax.xy"
  exit 3
vcallmsr $vi27
  exit 0
  object 420
vsub.x $vf2,$vf1z,I
  msg p.s(2) : error: Field specifiers must match, "vsub.x"
  exit 3
vsub $vf5xw,$vf2z,Qx
  msg p.s(2) : error: Illegal addressing mode, "vsub $vf5xw,$vf2z,Qx"
  exit 3
vcallmsr.w $vi26
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr.w $vi26"
  exit 3
vmulw $vf31,$vf2xw,$vf3z
  msg p.s(2) : error: Field specifiers must match, "vmulw $vf31,$vf2xw,$vf3z"
  exit 3
vmsuby $vf0y,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmsuby $vf0y,$vf3xy"
  exit 3
vmaddx.xyz $vf31y,$vf31x,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmaddx.xyz"
  exit 3
vftoi15.xw $vf31xyz,$vf5y
  msg p.s(2) : error: Field specifiers must match, "vftoi15.xw"
  exit 3
vadda.xy ACCxw,$vf31X,$vf1Yz
  msg p.s(2) : error: Field specifiers must match, "vadda.xy"
  exit 3
vadd $vf1Yz,$vf31z,Q
  msg p.s(2) : error: Field specifiers must match, "vadd $vf1Yz,$vf31z,Q"
  exit 3
vsuba.xyzw ACCw,$vf5xyz,I
  msg p.s(2) : error: Field specifiers must match, "vsuba.xyzw"
  exit 3
vmaddx $vf31Yz,$vf1x,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmaddx $vf31Yz,$vf1x,$vf1y"
  exit 3
vmula ACCX,I
  msg p.s(2) : error: Illegal addressing mode, "vmula ACCX,I"
  exit 3
vsub.xy $vf5xyzw,$vf31xw,Ix
  msg p.s(2) : error: Illegal addressing mode, "vsub.xy"
  exit 3
vsubaz.xyz ACCz,$vf2xx,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vsubaz.xyz"
  exit 3
vftoi15 $vf2Yz
  exit 0
  object 420
vmsubax ACCyzw,$vf31w,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmsubax ACCyzw,$vf31w,$vf1xy"
  exit 3
vmini.xw $vf5xx,$vf0xw,Ix
  msg p.s(2) : error: Illegal addressing mode, "vmini.xw"
  exit 3
vmulax ACC,$vf1yzw,$vf3z
  msg p.s(2) : error: Field specifiers must match, "vmulax ACC,$vf1yzw,$vf3z"
  exit 3
vminix.xy $vf5,$vf1,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vminix.xy"
  exit 3
vmaddaw ACCy,$vf2X,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmaddaw ACCy,$vf2X,$vf3xy"
  exit 3
vwaitq
  exit 0
  object 420
vsubi $vf0xyz,$vf2w,i
  msg p.s(2) : error: Field specifiers must match, "vsubi $vf0xyz,$vf2w,i"
  exit 3
vmulaq.y ACCxx,$vf0xw,q
  msg p.s(2) : error: Field specifiers must match, "vmulaq.y"
  exit 3
vmadd $vf2xx,$vf0y,I
  msg p.s(2) : error: Field specifiers must match, "vmadd $vf2xx,$vf0y,I"
  exit 3
vmuli $vf2,$vf0xx,i
  exit 0
  object 420
vminix.x $vf31,$vf31,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vminix.x"
  exit 3
vitof12 $vf0z,$vf5z
  exit 0
  object 420
vsubaz ACCz,$vf0xy,$vf1
  exit 0
  object 420
vmadda ACCw,$vf0xx,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmadda ACCw,$vf0xx,Qx"
  exit 3
vitof15.w $vf5w
  exit 0
  object 420
vmaddi $vf2xyzw,i
  exit 0
  object 420
vmaddaz.q ACCxx,$vf3y
  msg p.s(2) : error: Illegal field specified, "vmaddaz.q"
  exit 3
vmaddz $vf1xyzw,$vf5
  exit 0
  object 420
vmini. $vf5,$vf31X,$vf31
  exit 0
  object 420
vlqd.w $vf31xy,(--$vi2)
  msg p.s(2) : error: Field specifiers must match, "vlqd.w"
  exit 3
vsubw.q $vf2X,$vf0z,$vf3
  msg p.s(2) : error: Illegal field specified, "vsubw.q"
  exit 3
vmsubaw.q ACC,$vf2xx,$vf1y
  msg p.s(2) : error: Illegal field specified, "vmsubaw.q"
  exit 3
vcallms.xyzw 262136
  msg p.s(2) : error: Unexpected text at end of line, "vcallms.xyzw 262136"
  exit 3
vmaddx.z $vf0xyz,$vf31xy,$vf3y
  msg p.s(2) : error: Field specifiers must match, "vmaddx.z"
  exit 3
vmsubaz.z ACCX,$vf0Yz,$vf3x
  msg p.s(2) : error: Field specifiers must match, "vmsubaz.z"
  exit 3
vitof4.y $vf2xyz
  msg p.s(2) : error: Field specifiers must match, "vitof4.y"
  exit 3
vaddaw ACCz,$vf31xw,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vaddaw ACCz,$vf31xw,$vf1xy"
  exit 3
vmulay.xyz ACCxw,$vf0w,$vf1
  msg p.s(2) : error: Field specifiers must match, "vmulay.xyz"
  exit 3
vmulay ACCYz,$vf1xy,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmulay ACCYz,$vf1xy,$vf1w"
  exit 3
vadd.yzw $vf31X,$vf2xw,q
  msg p.s(2) : error: Field specifiers must match, "vadd.yzw"
  exit 3
vftoi15 $vf0,$vf31z
  exit 0
  object 420
vadd.xyz $vf2xyzw,$vf31xyzw,$vf5xyz
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vmaddz. $vf2X,$vf31,$vf3x
  msg p.s(2) : error: Field specifiers must match, "vmaddz."
  exit 3
vmax $vf31,$vf5xx,Ix
  msg p.s(2) : error: Illegal addressing mode, "vmax $vf31,$vf5xx,Ix"
  exit 3
vmadd.xyz $vf2z,$vf31xyz,$vf1xx
  msg p.s(2) : error: Field specifiers must match, "vmadd.xyz"
  exit 3
vaddz.xyz $vf31xyzw,$vf5,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vaddz.xyz"
  exit 3
vaddai.xyzw ACC,I
  msg p.s(2) : error: Illegal addressing mode, "vaddai.xyzw"
  exit 3
vmsubaz ACCxy,$vf1,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmsubaz ACCxy,$vf1,$vf3xy"
  exit 3
vmaddy.xyz $vf31Yz,$vf31X,$vf3
  msg p.s(2) : error: Field specifiers must match, "vmaddy.xyz"
  exit 3
vmaxy $vf0,$vf1,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmaxy $vf0,$vf1,$vf3w"
  exit 3
vaddai.q $vf5X,Ix
  msg p.s(2) : error: Illegal field specified, "vaddai.q"
  exit 3
viand $vi1,$vi1,$vi0
  exit 0
  object 420
vaddi $vf31xyz,$vf0x,Ix
  msg p.s(2) : error: Illegal addressing mode, "vaddi $vf31xyz,$vf0x,Ix"
  exit 3
vmsuba ACCYz,$vf2xw,$vf2w
  msg p.s(2) : error: Field specifiers must match, "vmsuba ACCYz,$vf2xw,$vf2w"
  exit 3
vmsubq $vf1xx,$vf31xyzw,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmsubq $vf1xx,$vf31xyzw,Qx"
  exit 3
vminiy $vf31xx,$vf5y,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vminiy $vf31xx,$vf5y,$vf1x"
  exit 3
vmsuba ACC,$vf2X,$vf2yzw
  msg p.s(2) : error: Field specifiers must match, "vmsuba ACC,$vf2X,$vf2yzw"
  exit 3
vmaddaw.w ACCw,$vf2xyzw,$vf3
  msg p.s(2) : error: Field specifiers must match, "vmaddaw.w"
  exit 3
vsubaz.xyz ACCYz,$vf1z,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vsubaz.xyz"
  exit 3
viand $vi0,$vi2,$vi0
  exit 0
  object 420
vcallms. 262144
  msg p.s(2) : error: Unexpected text at end of line, "vcallms. 262144"
  exit 3
vftoi4 $vf2,$vf5y
  exit 0
  object 420
vmadda.xy ACCxw,$vf5,Q
  exit 0
  object 420
vmulw $vf31,$vf2x,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmulw $vf31,$vf2x,$vf3xy"
  exit 3
vmaddw $vf1w,$vf1w
  exit 0
  object 420
vsub.xy $vf5xy,$vf0z,$vf2X
  msg p.s(2) : error: Field specifiers must match, "vsub.xy"
  exit 3
vadday. ACCxyz,$vf1,$vf1z
  msg p.s(2) : error: Field specifiers must match, "vadday."
  exit 3
vmsubaz.w ACCw,$vf5z,$vf3z
  msg p.s(2) : error: Field specifiers must match, "vmsubaz.w"
  exit 3
vadd.z $vf0w,$vf31xy,Ix
  msg p.s(2) : error: Illegal addressing mode, "vadd.z"
  exit 3
vaddaw ACC,$vf0xy,$vf3
  exit 0
  object 420
vmaddy.xyz $vf5,$vf1xy,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmaddy.xyz"
  exit 3
vaddx.xyzw $vf1y,$vf31,$vf3x
  msg p.s(2) : error: Field specifiers must match, "vaddx.xyzw"
  exit 3
vaddx.xw $vf31,$vf5y
  msg p.s(2) : error: Field specifiers must match, "vaddx.xw"
  exit 3
vlqd.y $vf5w,(--$vi2)x
  msg p.s(2) : error: Field specifiers must match, "vlqd.y"
  exit 3
vsubai ACCxw,$vf31xw,i
  exit 0
  object 420
vaddq.xyz $vf31y,$vf31xw,q
  msg p.s(2) : error: Field specifiers must match, "vaddq.xyz"
  exit 3
vmaxw $vf0w,$vf31,$vf3w
  exit 0
  object 420
vmul.xyzw $vf31x,$vf2z,$vf5Yz
  msg p.s(2) : error: Field specifiers must match, "vmul.xyzw"
  exit 3
visub.q $vi1,$vi15
  msg p.s(2) : error: Illegal addressing mode, "visub.q $vi1,$vi15"
  exit 3
vmadd $vf31xyz,$vf5w,i
  msg p.s(2) : error: Field specifiers must match, "vmadd $vf31xyz,$vf5w,i"
  exit 3
vdiv.x Q,$vf1xy,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv.x Q,$vf1xy,$vf2y"
  exit 3
vmaddw.xw $vf1yzw,$vf31xw,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmaddw.xw"
  exit 3
vabs $vf31,$vf0xx
  exit 0
  object 420
vmsubaq. $vf2xy,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmsubaq."
  exit 3
vitof12 $vf0
  exit 0
  object 420
vmaddq.xyzw $vf2xw,$vf31z,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmaddq.xyzw"
  exit 3
vmulaz ACCxyz,$vf31,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmulaz ACCxyz,$vf31,$vf3w"
  exit 3
vmsuba.x ACCxy,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmsuba.x"
  exit 3
viadd $vi2,$vi1,-17
  msg p.s(2) : error: Value out of range, "viadd $vi2,$vi1,-17"
  exit 3
vsqrt q,$vf2y
  exit 0
  object 420
vmsuby. $vf5xw,$vf1yzw,$vf1
  msg p.s(2) : error: Field specifiers must match, "vmsuby."
  exit 3
vadda. ACC,$vf0X
  exit 0
  object 420
vnop.yzw
  msg p.s(2) : error: Unexpected text at end of line, "vnop.yzw"
  exit 3
vmsubi.xyz $vf2w,$vf0,Ix
  msg p.s(2) : error: Illegal addressing mode, "vmsubi.xyz"
  exit 3
vmulaw ACCyzw,$vf5Yz,$vf3w
  exit 0
  object 420
vmax $vf5,$vf5xw,I
  exit 0
  object 420
vmr32.xyz $vf5w,$vf2x
  msg p.s(2) : error: Field specifiers must match, "vmr32.xyz"
  exit 3
vmulx $vf2w,$vf31,$vf3
  exit 0
  object 420
vmaddaw ACCxw,$vf31xy,$vf3z
  msg p.s(2) : error: Field specifiers must match, "vmaddaw ACCxw,$vf31xy,$vf3z"
  exit 3
vmini.yzw $vf31,$vf31w
  msg p.s(2) : error: Field specifiers must match, "vmini.yzw"
  exit 3
vmulz.q $vf31z,$vf5x,$vf3y
  msg p.s(2) : error: Illegal field specified, "vmulz.q"
  exit 3
vlqi $vf2x,($vi2++)
  exit 0
  object 420
vmsubz $vf5w,$vf0w
  msg p.s(2) : error: Field specifiers must match, "vmsubz $vf5w,$vf0w"
  exit 3
viaddi $vi2,15
  exit 0
  object 420
vsqrt.xy $vf1
  msg p.s(2) : error: Illegal addressing mode, "vsqrt.xy $vf1"
  exit 3
vmove $vf5w,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmove $vf5w,$vf1y"
  exit 3
vmsub $vf5xy,$vf0xx,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmsub $vf5xy,$vf0xx,Qx"
  exit 3
vmadday ACCy,$vf1xyz,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmadday ACCy,$vf1xyz,$vf1w"
  exit 3
vmadd $vf0xyzw,$vf2,Ix
  msg p.s(2) : error: Illegal addressing mode, "vmadd $vf0xyzw,$vf2,Ix"
  exit 3
vmaddw. $vf31z,$vf31X,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmaddw."
  exit 3
vmaxz.xy $vf31,$vf1yzw,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmaxz.xy"
  exit 3
vsqi.yzw $vf2xyzw,($vi2++)x
  msg p.s(2) : error: Field specifiers must match, "vsqi.yzw"
  exit 3
vsuba.xw ACCxyzw,$vf31x,i
  msg p.s(2) : error: Field specifiers must match, "vsuba.xw"
  exit 3
vilwr $vi15,($vi1)
  msg p.s(2) : error: Only one field may be specified, "vilwr $vi15,($vi1)"
  exit 3
vmini $vf1xx,$vf31Yz
  msg p.s(2) : error: Field specifiers must match, "vmini $vf1xx,$vf31Yz"
  exit 3
vmulz $vf31Yz,$vf2w
  msg p.s(2) : error: Field specifiers must match, "vmulz $vf31Yz,$vf2w"
  exit 3
vmuly.q $vf1yzw,$vf0y,$vf3x
  msg p.s(2) : error: Illegal field specified, "vmuly.q"
  exit 3
vmulq $vf1,$vf2xx,q
  exit 0
  object 420
vdiv Qx,$vf2xy,$vf1y
  msg p.s(2) : error: Illegal addressing mode, "vdiv Qx,$vf2xy,$vf1y"
  exit 3
vsubi $vf2xyzw,i
  exit 0
  object 420
vsqd. $vf1yzw,(--$vi2)
  exit 0
  object 420
vmaxz $vf1w,$vf2yzw,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmaxz $vf1w,$vf2yzw,$vf3w"
  exit 3
vminix $vf2y,$vf2Yz,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vminix $vf2y,$vf2Yz,$vf1xy"
  exit 3
vmulay ACCy,$vf2,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmulay ACCy,$vf2,$vf3xy"
  exit 3
vsubx $vf5w,$vf5xyz,$vf3y
  msg p.s(2) : error: Field specifiers must match, "vsubx $vf5w,$vf5xyz,$vf3y"
  exit 3
vmula ACCX,$vf2xyzw,$vf0X
  msg p.s(2) : error: Field specifiers must match, "vmula ACCX,$vf2xyzw,$vf0X"
  exit 3
vsub. $vf31Yz,$vf0yzw,q
  msg p.s(2) : error: Field specifiers must match, "vsub."
  exit 3
vmsub.y $vf31z,$vf1xx,q
  msg p.s(2) : error: Field specifiers must match, "vmsub.y"
  exit 3
vmaddw.y $vf5Yz,$vf1z,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmaddw.y"
  exit 3
vmaxx $vf5w,$vf31xyz
  msg p.s(2) : error: Field specifiers must match, "vmaxx $vf5w,$vf31xyz"
  exit 3
vftoi15 $vf0z
  exit 0
  object 420
vmaddq $vf31y,$vf0Yz,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmaddq $vf31y,$vf0Yz,Qx"
  exit 3
vmsub $vf1,$vf1xx,$vf2xyzw
  msg p.s(2) : error: Field specifiers must match, "vmsub $vf1,$vf1xx,$vf2xyzw"
  exit 3
vadd $vf0xyz,$vf31Yz,I
  msg p.s(2) : error: Field specifiers must match, "vadd $vf0xyz,$vf31Yz,I"
  exit 3
viadd $vi1,$vi0,$vi2
  exit 0
  object 420
vcallmsr $vi26
  msg p.s(2) : error: Operand must be VI27, "vcallmsr $vi26"
  exit 3
vmaddq. $vf2X,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vmaddq."
  exit 3
vmaxi.w $vf31X,$vf5,I
  msg p.s(2) : error: Field specifiers must match, "vmaxi.w"
  exit 3
viadd $vi2,$vi15
  exit 0
  object 420
vmsub. $vf5xw,$vf0xy
  msg p.s(2) : error: Field specifiers must match, "vmsub."
  exit 3
vsubw $vf31xy,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vsubw $vf31xy,$vf1x"
  exit 3
vmsub $vf31xw,$vf31,$vf2xyzw
  msg p.s(2) : error: Field specifiers must match, "vmsub $vf31xw,$vf31,$vf2xyzw"
  exit 3
vmuly $vf31,$vf5x,$vf1y
  exit 0
  object 420
viaddi.w $vi2,$vi1,-17
  msg p.s(2) : error: Illegal addressing mode, "viaddi.w $vi2,$vi1,-17"
  exit 3
vadda.xy ACCx,$vf1x,I
  msg p.s(2) : error: Field specifiers must match, "vadda.xy"
  exit 3
vmaddi $vf2xyzw,$vf2xyzw,Ix
  msg p.s(2) : error: Illegal addressing mode, "vmaddi $vf2xyzw,$vf2xyzw,Ix"
  exit 3
vadda.xyzw ACCxy,$vf5X
  msg p.s(2) : error: Field specifiers must match, "vadda.xyzw"
  exit 3
vlqi $vf5,($vi2++)xyz
  exit 0
  object 420
vsub $vf2,$vf2xw,$vf1
  exit 0
  object 420
vadda ACCw,$vf5xw,$vf0xy
  msg p.s(2) : error: Field specifiers must match, "vadda ACCw,$vf5xw,$vf0xy"
  exit 3
vsuba ACCx,$vf2y,$vf31xyz
  msg p.s(2) : error: Field specifiers must match, "vsuba ACCx,$vf2y,$vf31xyz"
  exit 3
vmulaz ACC,$vf1w,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmulaz ACC,$vf1w,$vf1y"
  exit 3
vmulz.yzw $vf31z,$vf2,$vf3x
  msg p.s(2) : error: Field specifiers must match, "vmulz.yzw"
  exit 3
vitof12.yzw $vf5yzw
  exit 0
  object 420
vmulw $vf5y,$vf31Yz
  msg p.s(2) : error: Field specifiers must match, "vmulw $vf5y,$vf31Yz"
  exit 3
vrget.q $vf1Yz,Rx
  msg p.s(2) : error: Illegal field specified, "vrget.q"
  exit 3
vminii $vf5xyz,$vf0y,Ix
  msg p.s(2) : error: Illegal addressing mode, "vminii $vf5xyz,$vf0y,Ix"
  exit 3
vmadda ACCxyz,$vf1xw,I
  exit 0
  object 420
vlqi $vf5,($vi2++)x
  exit 0
  object 420
vlqd $vf31Yz,(--$vi1)x
  msg p.s(2) : error: Field specifiers must match, "vlqd $vf31Yz,(--$vi1)x"
  exit 3
vmax $vf0,$vf0y,I
  exit 0
  object 420
vlqi ($vi1++)
  msg p.s(2) : error: Illegal addressing mode, "vlqi ($vi1++)"
  exit 3
vmaddx. $vf2xyzw,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmaddx."
  exit 3
viadd.z $vi15,$vi2,-16
  msg p.s(2) : error: Illegal addressing mode, "viadd.z $vi15,$vi2,-16"
  exit 3
vcallmsr. $vi27
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr. $vi27"
  exit 3
vsubaw ACCxyz,$vf0Yz,$vf3y
  msg p.s(2) : error: Field specifiers must match, "vsubaw ACCxyz,$vf0Yz,$vf3y"
  exit 3
vftoi4 $vf1w,$vf2
  exit 0
  object 420
vmula ACCxw,$vf0,Ix
  msg p.s(2) : error: Illegal addressing mode, "vmula ACCxw,$vf0,Ix"
  exit 3
vftoi15 $vf0w,$vf2
  exit 0
  object 420
vmtir.z $vf1
  msg p.s(2) : error: Illegal addressing mode, "vmtir.z"
  exit 3
vmaddy $vf31xy,$vf31,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmaddy $vf31xy,$vf31,$vf1xy"
  exit 3
vmaddz.xy $vf2xx,$vf31xyzw,$vf3
  msg p.s(2) : error: Field specifiers must match, "vmaddz.xy"
  exit 3
vmsubaz ACCX,$vf5xy,$vf3
  exit 0
  object 420
vmula $vf5xyzw,i
  msg p.s(2) : error: Illegal addressing mode, "vmula $vf5xyzw,i"
  exit 3
vmadda. ACC,$vf31X,$vf5xyzw
  msg p.s(2) : error: Field specifiers must match, "vmadda."
  exit 3
vmulax ACCyzw,$vf3z
  msg p.s(2) : error: Illegal addressing mode, "vmulax ACCyzw,$vf3z"
  exit 3
vmsubaz.xw ACCxw,$vf1xy
  msg p.s(2) : error: Illegal addressing mode, "vmsubaz.xw"
  exit 3
vsqi $vf0x,($vi2++)
  exit 0
  object 420
vadda.xy ACCz,$vf2,i
  exit 0
  object 420
vsubai ACCw,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vsubai ACCw,$vf2"
  exit 3
vmfir.xy $vf2,$vi0
  exit 0
  object 420
vitof4 $vf1,$vf1w
  exit 0
  object 420
vopmula.z ACCy,$vf5x,$vf1yzw
  msg p.s(2) : error: Destination fields must be xyz, "vopmula.z"
  exit 3
vrget.y $vf2xw,R
  msg p.s(2) : error: Field specifiers must match, "vrget.y"
  exit 3
vmsubay ACCxyz,$vf2xx,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmsubay ACCxyz,$vf2xx,$vf1xy"
  exit 3
vmsubaz ACCxy,$vf1,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmsubaz ACCxy,$vf1,$vf1y"
  exit 3
vftoi15 $vf5y
  exit 0
  object 420
vmsubaq.yzw ACCxyz,$vf5,Q
  exit 0
  object 420
vmuli $vf0,$vf1xy,i
  exit 0
  object 420
vmsubax.xy ACCxw,$vf2yzw,$vf1z
  msg p.s(2) : error: Field specifiers must match, "vmsubax.xy"
  exit 3
vadda ACCxy,$vf0,Q
  exit 0
  object 420
viswr $vi15,($vi1)x
  msg p.s(2) : error: Only one field may be specified, "viswr $vi15,($vi1)x"
  exit 3
vmsubax ACCX,$vf1,$vf3
  exit 0
  object 420
vdiv q,$vf2y,$vf2z
  exit 0
  object 420
vmr32 $vf0w,$vf2y
  msg p.s(2) : error: Field specifiers must match, "vmr32 $vf0w,$vf2y"
  exit 3
vmfir $vf31xy
  msg p.s(2) : error: Illegal addressing mode, "vmfir $vf31xy"
  exit 3
vmsubw $vf2xx,$vf1w,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmsubw $vf2xx,$vf1w,$vf1y"
  exit 3
vmulaw ACCyzw,$vf0
  msg p.s(2) : error: Illegal addressing mode, "vmulaw ACCyzw,$vf0"
  exit 3
vmaddw $vf0z,$vf2,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmaddw $vf0z,$vf2,$vf3xy"
  exit 3
vminix $vf0xyz,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vminix $vf0xyz,$vf3xy"
  exit 3
vitof12 $vf1Yz,$vf0xyz
  msg p.s(2) : error: Field specifiers must match, "vitof12 $vf1Yz,$vf0xyz"
  exit 3
vmuli.q $vf2xx,$vf0y,i
  msg p.s(2) : error: Illegal field specified, "vmuli.q"
  exit 3
viswr $vi2,($vi2)y
  msg p.s(2) : error: Only one field may be specified, "viswr $vi2,($vi2)y"
  exit 3
vmaxi $vf0X,$vf1,I
  exit 0
  object 420
vminii.xy $vf31z,$vf1,Ix
  msg p.s(2) : error: Illegal addressing mode, "vminii.xy"
  exit 3
visub $vi0,$vi0,$vi15
  exit 0
  object 420
vsubq. $vf0w,$vf5w,Qx
  msg p.s(2) : error: Illegal addressing mode, "vsubq."
  exit 3
vmsubi. $vf2y,$vf31xx,I
  msg p.s(2) : error: Field specifiers must match, "vmsubi."
  exit 3
vmsubz $vf5X,$vf31X,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmsubz $vf5X,$vf31X,$vf1w"
  exit 3
vsubaw.xy ACCxy,$vf0xx,$vf3y
  msg p.s(2) : error: Field specifiers must match, "vsubaw.xy"
  exit 3
vftoi0 $vf5
  exit 0
  object 420
vadday ACCx,$vf31xy,$vf3
  exit 0
  object 420
vmaddax.xyz ACC,$vf31Yz,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmaddax.xyz"
  exit 3
vaddw $vf1X,$vf0,$vf3
  exit 0
  object 420
vmadday.y ACCw,$vf1,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmadday.y"
  exit 3
vdiv Qx,$vf2xy,$vf1w
  msg p.s(2) : error: Illegal addressing mode, "vdiv Qx,$vf2xy,$vf1w"
  exit 3
vcallms x
  exit 0
  object 492
vmaddw.xw $vf31z,$vf2xw,$vf3z
  msg p.s(2) : error: Field specifiers must match, "vmaddw.xw"
  exit 3
vftoi4 $vf2,$vf2Yz
  exit 0
  object 420
vmulw.z $vf2x,$vf2,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmulw.z"
  exit 3
vmadda.xy ACC,$vf1X,q
  msg p.s(2) : error: Field specifiers must match, "vmadda.xy"
  exit 3
vmsubw.q $vf2,$vf2,$vf3z
  msg p.s(2) : error: Illegal field specified, "vmsubw.q"
  exit 3
vmaddq $vf0w,$vf1xyz,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmaddq $vf0w,$vf1xyz,Qx"
  exit 3
vmsubax. ACCxyz,$vf5xyzw,$vf3x
  exit 0
  object 420
vaddaq.xyzw ACC,$vf0w,q
  msg p.s(2) : error: Field specifiers must match, "vaddaq.xyzw"
  exit 3
vadda ACCy,$vf5xyz,Ix
  msg p.s(2) : error: Illegal addressing mode, "vadda ACCy,$vf5xyz,Ix"
  exit 3
vmula ACCyzw,$vf5,$vf31xyz
  exit 0
  object 420
vmsubaw ACCyzw,$vf1yzw,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmsubaw ACCyzw,$vf1yzw,$vf3xy"
  exit 3
vmaxz $vf2,$vf2
  exit 0
  object 420
vmaxx.xyz $vf5yzw,$vf0xy
  msg p.s(2) : error: Field specifiers must match, "vmaxx.xyz"
  exit 3
vmini.yzw $vf2X,$vf5xw,$vf2Yz
  msg p.s(2) : error: Field specifiers must match, "vmini.yzw"
  exit 3
vsubq $vf0x,$vf2xyz,Qx
  msg p.s(2) : error: Illegal addressing mode, "vsubq $vf0x,$vf2xyz,Qx"
  exit 3
vsubaq ACCxyzw,$vf1xx,Qx
  msg p.s(2) : error: Illegal addressing mode, "vsubaq ACCxyzw,$vf1xx,Qx"
  exit 3
vsub.z $vf5w,$vf1yzw
  msg p.s(2) : error: Field specifiers must match, "vsub.z"
  exit 3
vmulx.yzw $vf5yzw,$vf2z
  msg p.s(2) : error: Field specifiers must match, "vmulx.yzw"
  exit 3
vcallmsr.w $vi27
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr.w $vi27"
  exit 3
vsuba. ACCy,$vf0xyz,$vf1
  exit 0
  object 420
vmulaz ACCxw,$vf0,$vf3z
  exit 0
  object 420
vaddaw ACCy,$vf5,$vf3
  exit 0
  object 420
vopmula ACCxy,$vf1,$vf31xx
  msg p.s(2) : error: Destination fields must be xyz, "vopmula ACCxy,$vf1,$vf31xx"
  exit 3
vmadda.y ACCxy,$vf2xx,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmadda.y"
  exit 3
vmula.q $vf31xyz,q
  msg p.s(2) : error: Illegal field specified, "vmula.q"
  exit 3
vmul $vf0xx,$vf31X,$vf5xy
  msg p.s(2) : error: Field specifiers must match, "vmul $vf0xx,$vf31X,$vf5xy"
  exit 3
vadd $vf1xyzw,$vf0xyzw,$vf0
  exit 0
  object 420
vmulaw.q ACCz,$vf1x
  msg p.s(2) : error: Illegal field specified, "vmulaw.q"
  exit 3
vmsubz $vf5,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vmsubz $vf5,$vf3w"
  exit 3
vmsubz.xy $vf0Yz,$vf2w,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmsubz.xy"
  exit 3
vsub $vf2xx,$vf2x,i
  exit 0
  object 420
vmulw $vf5X,$vf1xw,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmulw $vf5X,$vf1xw,$vf1x"
  exit 3
vdiv Q,$vf1W,$vf2z
  exit 0
  object 420
vmsubz $vf0w,$vf1z,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmsubz $vf0w,$vf1z,$vf1w"
  exit 3
vmulaq ACCX,$vf5x,Qx
  msg p.s(2) : error: Illegal addressing mode, "vmulaq ACCX,$vf5x,Qx"
  exit 3
vlqd.xw $vf5z,(--$vi2)xyz
  msg p.s(2) : error: Field specifiers must match, "vlqd.xw"
  exit 3
vaddi $vf0xx,$vf0X,I
  exit 0
  object 420
vaddi.y $vf5w,$vf0xw,Ix
  msg p.s(2) : error: Illegal addressing mode, "vaddi.y"
  exit 3
vcallmsr.yzw $vi26
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr.yzw $vi26"
  exit 3
vftoi15 $vf0xyzw,$vf1
  exit 0
  object 420
vmsub $vf31xw,$vf0w,Q
  msg p.s(2) : error: Field specifiers must match, "vmsub $vf31xw,$vf0w,Q"
  exit 3
vmsub $vf5z,$vf2z
  exit 0
  object 420
vmadd.yzw $vf0xw,$vf31yzw
  msg p.s(2) : error: Field specifiers must match, "vmadd.yzw"
  exit 3
vsubax ACC,$vf2xy,$vf1z
  msg p.s(2) : error: Field specifiers must match, "vsubax ACC,$vf2xy,$vf1z"
  exit 3
vsubax ACCxy,$vf2Yz,$vf3x
  exit 0
  object 420
vsuba ACCX,$vf31X,Ix
  msg p.s(2) : error: Illegal addressing mode, "vsuba ACCX,$vf31X,Ix"
  exit 3
viadd. $vi1,$vi1,$vi1
  msg p.s(2) : error: Illegal addressing mode, "viadd. $vi1,$vi1,$vi1"
  exit 3
vmfir.x $vf5,$vi15
  exit 0
  object 420
vcallms.xw 262144
  msg p.s(2) : error: Unexpected text at end of line, "vcallms.xw 262144"
  exit 3
vsub. $vf31xx,$vf0,Qx
  msg p.s(2) : error: Illegal addressing mode, "vsub."
  exit 3
vaddaz ACC,$vf2z
  msg p.s(2) : error: Illegal addressing mode, "vaddaz ACC,$vf2z"
  exit 3
vmr32.q $vf0,$vf2
  msg p.s(2) : error: Illegal field specified, "vmr32.q"
  exit 3
vmaddw. $vf2xw,$vf1xy,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmaddw."
  exit 3
vadd $vf5X,$vf5xw,Qx
  msg p.s(2) : error: Illegal addressing mode, "vadd $vf5X,$vf5xw,Qx"
  exit 3
vmaddi $vf5,$vf31xy,i
  exit 0
  object 420
vmadd $vf1xyzw,$vf0z,Q
  msg p.s(2) : error: Field specifiers must match, "vmadd $vf1xyzw,$vf0z,Q"
  exit 3
vaddx.q $vf2x,$vf31y,$vf3z
  msg p.s(2) : error: Illegal field specified, "vaddx.q"
  exit 3
vrinit.yzw Rx,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vrinit.yzw Rx,$vf1x"
  exit 3
vftoi15.yzw $vf5w
  msg p.s(2) : error: Field specifiers must match, "vftoi15.yzw"
  exit 3
vsubx $vf2yzw,$vf1z,$vf3y
  msg p.s(2) : error: Field specifiers must match, "vsubx $vf2yzw,$vf1z,$vf3y"
  exit 3
vmove $vf5xw,$vf31yzw
  msg p.s(2) : error: Field specifiers must match, "vmove $vf5xw,$vf31yzw"
  exit 3
vftoi12 $vf5x,$vf31
  exit 0
  object 420
vopmula.xyzw ACCxyzw,$vf5,$vf1
  msg p.s(2) : error: Destination fields must be xyz, "vopmula.xyzw"
  exit 3
vmul $vf2x,$vf2xw,q
  msg p.s(2) : error: Field specifiers must match, "vmul $vf2x,$vf2xw,q"
  exit 3
vmaddw $vf1y,$vf1Yz,$vf3x
  msg p.s(2) : error: Field specifiers must match, "vmaddw $vf1y,$vf1Yz,$vf3x"
  exit 3
vminiy.xw $vf0y,$vf0z,$vf1
  msg p.s(2) : error: Field specifiers must match, "vminiy.xw"
  exit 3
vftoi4 $vf2xy
  exit 0
  object 420
vmsubaw.xw ACC,$vf2x,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vmsubaw.xw"
  exit 3
vadd $vf5xyzw,$vf31y,q
  msg p.s(2) : error: Field specifiers must match, "vadd $vf5xyzw,$vf31y,q"
  exit 3
vabs.yzw $vf0,$vf5Yz
  msg p.s(2) : error: Field specifiers must match, "vabs.yzw"
  exit 3
vsqd $vf1yzw,(--$vi1)xyz
  msg p.s(2) : error: Field specifiers must match, "vsqd $vf1yzw,(--$vi1)xyz"
  exit 3
vsqi.y $vf31y,($vi2++)
  exit 0
  object 420
vmaddz.w $vf2xx,$vf3y
  msg p.s(2) : error: Field specifiers must match, "vmaddz.w"
  exit 3
vopmsub.z $vf0xw,$vf0yzw,$vf0xy
  msg p.s(2) : error: Destination fields must be xyz, "vopmsub.z"
  exit 3
vmaddaz.w ACCxw,$vf1
  msg p.s(2) : error: Illegal addressing mode, "vmaddaz.w"
  exit 3
vsubaq $vf31,Qx
  msg p.s(2) : error: Illegal addressing mode, "vsubaq $vf31,Qx"
  exit 3
viswr.yzw $vi1
  msg p.s(2) : error: Only one field may be specified, "viswr.yzw"
  exit 3
vnop.xy
  msg p.s(2) : error: Unexpected text at end of line, "vnop.xy"
  exit 3
vmula.z ACCyzw,i
  msg p.s(2) : error: Illegal addressing mode, "vmula.z"
  exit 3
vmfir.q $vf5z,$vi15
  msg p.s(2) : error: Illegal field specified, "vmfir.q"
  exit 3
vsubaw.xy ACC,$vf1w,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vsubaw.xy"
  exit 3
vlqi.xyz $vf5xx,($vi1++)x
  msg p.s(2) : error: Field specifiers must match, "vlqi.xyz"
  exit 3
vaddx $vf31xyzw,$vf0xyz,$vf1
  msg p.s(2) : error: Field specifiers must match, "vaddx $vf31xyzw,$vf0xyz,$vf1"
  exit 3
vmuli $vf2,i
  exit 0
  object 420
vmuly.q $vf0,$vf2,$vf1y
  msg p.s(2) : error: Illegal field specified, "vmuly.q"
  exit 3
vmaxx.xw $vf31xx,$vf1X,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmaxx.xw"
  exit 3
vwaitq.y
  msg p.s(2) : error: Unexpected text at end of line, "vwaitq.y"
  exit 3
vsqrt Qx,$vf2x
  msg p.s(2) : error: Illegal addressing mode, "vsqrt Qx,$vf2x"
  exit 3
vmsubaq ACC,$vf2xw,q
  exit 0
  object 420
vmsubi $vf5x,i
  exit 0
  object 420
vaddz $vf5X,$vf5w,$vf1
  msg p.s(2) : error: Field specifiers must match, "vaddz $vf5X,$vf5w,$vf1"
  exit 3
vmadda ACCYz,$vf2xx,$vf5
  exit 0
  object 420
vmaddy.xw $vf5Yz,$vf2,$vf1z
  msg p.s(2) : error: Field specifiers must match, "vmaddy.xw"
  exit 3
vmaxx $vf31Yz,$vf1xy,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmaxx $vf31Yz,$vf1xy,$vf1y"
  exit 3
vadda.xyz ACCxw,$vf2w,$vf0
  msg p.s(2) : error: Field specifiers must match, "vadda.xyz"
  exit 3
vaddx.xyz $vf0yzw,$vf1
  msg p.s(2) : error: Field specifiers must match, "vaddx.xyz"
  exit 3
vftoi12.yzw $vf0yzw,$vf31yzw
  exit 0
  object 420
vsubaw.xyzw ACCyzw,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vsubaw.xyzw"
  exit 3
vftoi4 $vf5xx,$vf2y
  msg p.s(2) : error: Field specifiers must match, "vftoi4 $vf5xx,$vf2y"
  exit 3
vmaddaz.w ACC,$vf0xx,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmaddaz.w"
  exit 3
vmini $vf1xw,$vf1xyzw,I
  msg p.s(2) : error: Field specifiers must match, "vmini $vf1xw,$vf1xyzw,I"
  exit 3
vmaddx $vf31xw,$vf2Yz,$vf1z
  msg p.s(2) : error: Field specifiers must match, "vmaddx $vf31xw,$vf2Yz,$vf1z"
  exit 3
vsub.xy $vf0,$vf31xx
  msg p.s(2) : error: Field specifiers must match, "vsub.xy"
  exit 3
vftoi12 $vf1X,$vf5x
  exit 0
  object 420
vopmsub.xy $vf2xy,$vf2,$vf31
  msg p.s(2) : error: Destination fields must be xyz, "vopmsub.xy"
  exit 3
vaddaq.x ACCxw,$vf1yzw,Qx
  msg p.s(2) : error: Illegal addressing mode, "vaddaq.x"
  exit 3
vsuba $vf2x,$vf2xyz
  msg p.s(2) : error: Illegal addressing mode, "vsuba $vf2x,$vf2xyz"
  exit 3
vmr32 $vf31y,$vf2
  exit 0
  object 420
vmsub $vf2,$vf0xw,$vf2Yz
  msg p.s(2) : error: Field specifiers must match, "vmsub $vf2,$vf0xw,$vf2Yz"
  exit 3
vmula.xyz ACCz,$vf0yzw,Q
  msg p.s(2) : error: Field specifiers must match, "vmula.xyz"
  exit 3
visub $vi2,$vi15,$vi2
  exit 0
  object 420
vmaxx.z $vf0xw,$vf31y,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmaxx.z"
  exit 3
vlqd $vf31Yz,(--$vi1)xyz
  msg p.s(2) : error: Field specifiers must match, "vlqd $vf31Yz,(--$vi1)xyz"
  exit 3
vsubaz ACCyzw,$vf5xw,$vf3z
  exit 0
  object 420
vminix $vf1,$vf0xyz,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vminix $vf1,$vf0xyz,$vf1xy"
  exit 3
vadd $vf0,$vf31y,q
  exit 0
  object 420
vmsub.xyzw $vf0z,$vf2x,q
  msg p.s(2) : error: Field specifiers must match, "vmsub.xyzw"
  exit 3
vmsubz.x $vf2xx,$vf1y
  msg p.s(2) : error: Field specifiers must match, "vmsubz.x"
  exit 3
vmaddax ACCYz,$vf5x,$vf1xy
  msg p.s(2) : error: Field specifiers must match, "vmaddax ACCYz,$vf5x,$vf1xy"
  exit 3
vitof4.xy $vf2
  exit 0
  object 420
vrinit.x r,$vf2xx
  msg p.s(2) : error: Illegal addressing mode, "vrinit.x r,$vf2xx"
  exit 3
vmsub $vf1,I
  exit 0
  object 420
vmsubaw ACCxyzw,$vf1z,$vf3z
  msg p.s(2) : error: Field specifiers must match, "vmsubaw ACCxyzw,$vf1z,$vf3z"
  exit 3
vadd $vf1,$vf31Yz,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vadd $vf1,$vf31Yz,$vf1x"
  exit 3
vadda ACCx,$vf0w,i
  exit 0
  object 420
vadd. $vf2xy,$vf31xw,Ix
  msg p.s(2) : error: Illegal addressing mode, "vadd."
  exit 3
vmaddaw.xw ACCxyz,$vf31w,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmaddaw.xw"
  exit 3
vmr32 $vf2
  exit 0
  object 420
vmaddaw.xy ACCYz,$vf31xyzw,$vf3
  msg p.s(2) : error: Field specifiers must match, "vmaddaw.xy"
  exit 3
vopmula ACC,$vf2,$vf0
  exit 0
  object 420
vftoi12.y $vf2X,$vf2xy
  msg p.s(2) : error: Field specifiers must match, "vftoi12.y"
  exit 3
vitof0 $vf1yzw,$vf0yzw
  exit 0
  object 420
vmaxw.w $vf2Yz,$vf31x,$vf1z
  msg p.s(2) : error: Field specifiers must match, "vmaxw.w"
  exit 3
vmaxw. $vf5X,$vf2x,$vf1x
  msg p.s(2) : error: Field specifiers must match, "vmaxw."
  exit 3
vmaxz $vf1z,$vf5Yz,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmaxz $vf1z,$vf5Yz,$vf1w"
  exit 3
vmsubw.y $vf2xx,$vf2xw,$vf1w
  msg p.s(2) : error: Field specifiers must match, "vmsubw.y"
  exit 3
vmulz.x $vf2xw,$vf2xx,$vf1
  msg p.s(2) : error: Field specifiers must match, "vmulz.x"
  exit 3
vitof15.xyzw $vf2xw
  msg p.s(2) : error: Field specifiers must match, "vitof15.xyzw"
  exit 3
vsubay ACCYz,$vf3x
  msg p.s(2) : error: Illegal addressing mode, "vsubay ACCYz,$vf3x"
  exit 3
