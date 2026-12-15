vdiv Q,$vf1x,$vf2y
  exit 0
  object 420
vdiv Q,$vf1X,$vf2Y
  exit 0
  object 420
vdiv Q,$vf1xx,$vf2yY
  exit 0
  object 420
vdiv Q,$vf1xX,$vf2y
  exit 0
  object 420
vdiv Q,$vf1Xxx,$vf2y
  exit 0
  object 420
vdiv Q,$vf1xy,$vf2y
  msg p.s(2) : error: Only one field may be specified, "vdiv Q,$vf1xy,$vf2y"
  exit 3
vdiv Q,$vf1,$vf2y
  msg p.s(2) : error: Only one field may be specified, "vdiv Q,$vf1,$vf2y"
  exit 3
vdiv Q,$vf1x,$vf2
  msg p.s(2) : error: Only one field may be specified, "vdiv Q,$vf1x,$vf2"
  exit 3
vdiv Q,$vf1q,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv Q,$vf1q,$vf2y"
  exit 3
vdiv Q,$vf1xq,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv Q,$vf1xq,$vf2y"
  exit 3
vdiv Q,$vf1x1,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv Q,$vf1x1,$vf2y"
  exit 3
vdiv Q,$vf1 x,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv Q,$vf1 x,$vf2y"
  exit 3
vdiv Q,$vf1x,$vf2 y
  msg p.s(2) : error: Only one field may be specified, "vdiv Q,$vf1x,$vf2 y"
  exit 3
vdiv Q,$vf1x,$vf2y x
  msg p.s(2) : error: Unexpected text at end of line, "vdiv Q,$vf1x,$vf2y x"
  exit 3
vdiv Q,$vf1x,$vf2y,
  exit 0
  object 420
vdiv Q,$vf1x,$vf2y,$vf3
  msg p.s(2) : error: Unexpected text at end of line, "vdiv Q,$vf1x,$vf2y,$vf3"
  exit 3
vdiv Q,$vf1,$vf2,$vf3
  msg p.s(2) : error: Only one field may be specified, "vdiv Q,$vf1,$vf2,$vf3"
  exit 3
vdiv Q,$vf1xy,$vf2zw x
  msg p.s(2) : error: Only one field may be specified, "vdiv Q,$vf1xy,$vf2zw x"
  exit 3
vrsqrt Q,$vf1w,$vf2z
  exit 0
  object 420
vsqrt Q,$vf2w
  exit 0
  object 420
vsqrt Q,$vf2W
  exit 0
  object 420
vsqrt Q,$vf2wW
  exit 0
  object 420
vsqrt Q,$vf2
  msg p.s(2) : error: Only one field may be specified, "vsqrt Q,$vf2"
  exit 3
vsqrt Q,$vf2 w
  msg p.s(2) : error: Only one field may be specified, "vsqrt Q,$vf2 w"
  exit 3
vsqrt Q,$vf2 x,$vf3
  msg p.s(2) : error: Only one field may be specified, "vsqrt Q,$vf2 x,$vf3"
  exit 3
vsqrt Q,$vf2x,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vsqrt Q,$vf2x,$vf3"
  exit 3
vsqrt Q,$vf2x,
  msg p.s(2) : error: Unexpected end of line in expression, "vsqrt Q,$vf2x,"
  exit 3
vsqrt Q,$vf2xy x
  msg p.s(2) : error: Only one field may be specified, "vsqrt Q,$vf2xy x"
  exit 3
vsqrt Q,$vf21
  msg p.s(2) : error: Only one field may be specified, "vsqrt Q,$vf21"
  exit 3
vsqrt $Q,$vf2x
  exit 0
  object 420
vsqrt q,$vf2x
  exit 0
  object 420
vrinit R,$vf1x
  exit 0
  object 420
vrinit r,$vf1Z
  exit 0
  object 420
vrinit R,$vf1 x x
  msg p.s(2) : error: Only one field may be specified, "vrinit R,$vf1 x x"
  exit 3
vrinit R,$vf1x,
  msg p.s(2) : error: Unexpected end of line in expression, "vrinit R,$vf1x,"
  exit 3
vrxor R,$vf1W
  exit 0
  object 420
vrxor R,$vf1xy
  msg p.s(2) : error: Only one field may be specified, "vrxor R,$vf1xy"
  exit 3
vmtir $vi1,$vf2x
  exit 0
  object 420
vmtir $vi1,$vf2
  msg p.s(2) : error: Only one field may be specified, "vmtir $vi1,$vf2"
  exit 3
vmtir $vi1,$vf2 w
  msg p.s(2) : error: Only one field may be specified, "vmtir $vi1,$vf2 w"
  exit 3
vmtir $vi1,$vf2x,$vi3
  msg p.s(2) : error: Illegal addressing mode, "vmtir $vi1,$vf2x,$vi3"
  exit 3
vaddx.xyz $vf1,$vf2,$vf3x
  exit 0
  object 420
vaddx.xyz $vf1,$vf2,$vf3X
  exit 0
  object 420
vaddx.xyz $vf1,$vf2,$vf3xX
  exit 0
  object 420
vaddx.xyz $vf1,$vf2,$vf3y
  msg p.s(2) : error: Field specifiers must match, "vaddx.xyz"
  exit 3
vaddx.xyz $vf1,$vf2,$vf3xy
  msg p.s(2) : error: Field specifiers must match, "vaddx.xyz"
  exit 3
vaddx.xyz $vf1,$vf2,$vf3q
  msg p.s(2) : error: Illegal addressing mode, "vaddx.xyz"
  exit 3
vaddx.xyz $vf1,$vf2,$vf3 x
  msg p.s(2) : error: Unexpected text at end of line, "vaddx.xyz"
  exit 3
vaddx.xyz $vf1,$vf2,$vf3y z
  msg p.s(2) : error: Field specifiers must match, "vaddx.xyz"
  exit 3
vmulw.xyzw $vf1,$vf2,$vf3W
  exit 0
  object 420
vadday.xyzw ACC,$vf2,$vf3Y
  exit 0
  object 420
vmaddax.xyzw ACC,$vf2,$vf3x
  exit 0
  object 420
vmulaw.xyz ACC,$vf2,$vf3x
  msg p.s(2) : error: Field specifiers must match, "vmulaw.xyz"
  exit 3
vclipw.xyz $vf1,$vf2w
  exit 0
  object 420
vclipw $vf1,$vf2
  exit 0
  object 420
vclipw.zyx $vf1xyz,$vf2W
  exit 0
  object 420
vclipw.xyz $vf1,$vf2ww
  exit 0
  object 420
vclipw.xyz $vf1,$vf2x
  msg p.s(2) : error: Broadcast field must be w, "vclipw.xyz"
  exit 3
vclipw.xyz $vf1,$vf2x x
  msg p.s(2) : error: Broadcast field must be w, "vclipw.xyz"
  exit 3
vclipw.xyz $vf1xy,$vf2
  msg p.s(2) : error: Destination fields must be xyz, "vclipw.xyz"
  exit 3
vclipw.xyz $vf1xy,$vf2x
  msg p.s(2) : error: Destination fields must be xyz, "vclipw.xyz"
  exit 3
vclipw.xy $vf1,$vf2w
  msg p.s(2) : error: Destination fields must be xyz, "vclipw.xy"
  exit 3
vclipw.xyzw $vf1,$vf2w
  msg p.s(2) : error: Destination fields must be xyz, "vclipw.xyzw"
  exit 3
vclipw.xy $vf1,,
  msg p.s(2) : error: Destination fields must be xyz, "vclipw.xy"
  exit 3
vopmula.xyz ACC,$vf2,$vf3
  exit 0
  object 420
vopmula ACC,$vf2,$vf3
  exit 0
  object 420
vopmula. ACC,$vf2,$vf3
  exit 0
  object 420
vopmula.xyzz ACC,$vf2,$vf3
  exit 0
  object 420
vopmula.x ACC,$vf2,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmula.x"
  exit 3
vopmula.xyzw ACC,$vf2,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmula.xyzw"
  exit 3
vopmula.xyzq ACC,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vopmula.xyzq"
  exit 3
vopmula.x ACC,,
  msg p.s(2) : error: Syntax error in expression, "vopmula.x"
  exit 3
vopmula.x $1
  msg p.s(2) : error: Illegal register usage, "vopmula.x"
  exit 3
vopmula.x ACC,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vopmula.x"
  exit 3
vopmula.xyz ACCxy,$vf2,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmula.xyz"
  exit 3
vopmula.xyz ACC x,$vf2,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmula.xyz"
  exit 3
vopmula.xyz ACC,$vf2,$vf3w
  msg p.s(2) : error: Destination fields must be xyz, "vopmula.xyz"
  exit 3
vopmula.xyz ACC,$vf2,$vf3 x
  msg p.s(2) : error: Unexpected text at end of line, "vopmula.xyz"
  exit 3
vopmsub.xyz $vf1,$vf2w,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmsub.xyz"
  exit 3
vopmsub.w $vf1,$vf2,$vf3
  msg p.s(2) : error: Destination fields must be xyz, "vopmsub.w"
  exit 3
vilwr.x $vi1,($vi2)
  exit 0
  object 420
vilwr.X $vi1,($vi2)X
  exit 0
  object 420
vilwr.xX $vi1,($vi2)
  exit 0
  object 420
viswr.zZ $vi1,($vi2)zz
  exit 0
  object 420
vilwr $vi1,($vi2)
  msg p.s(2) : error: Only one field may be specified, "vilwr $vi1,($vi2)"
  exit 3
vilwr.xy $vi1,($vi2)
  msg p.s(2) : error: Only one field may be specified, "vilwr.xy"
  exit 3
vilwr.xy $vi1,,
  msg p.s(2) : error: Only one field may be specified, "vilwr.xy"
  exit 3
vilwr. $vi1,($vi2)
  msg p.s(2) : error: Only one field may be specified, "vilwr."
  exit 3
vilwr.q $vi1,($vi2)
  msg p.s(2) : error: Illegal field specified, "vilwr.q"
  exit 3
vilwr.x $vi1,($vi2)xy
  msg p.s(2) : error: Field specifiers must match, "vilwr.x"
  exit 3
vilwr.x $vi1,($vi2) x
  exit 0
  object 420
vilwr.x $vi1,($vi2)q
  msg p.s(2) : error: Unexpected text at end of line, "vilwr.x"
  exit 3
vilwr.w $vi1,($vi2)wx
  msg p.s(2) : error: Field specifiers must match, "vilwr.w"
  exit 3
vilwr.w $vi1,($vi2++)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.w"
  exit 3
vlqi.xyz $vf1,($vi2++)xyz
  exit 0
  object 420
vlqi.xyz $vf1,($vi2++) xyz
  exit 0
  object 420
vlqi.xyz $vf1,($vi2++)x
  msg p.s(2) : error: Field specifiers must match, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2++)xq
  msg p.s(2) : error: Field specifiers must match, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2++)xyzq
  msg p.s(2) : error: Unexpected text at end of line, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1x,($vi2++)
  msg p.s(2) : error: Field specifiers must match, "vlqi.xyz"
  exit 3
vlqd.xyz $vf1,(--$vi2)	x
  msg p.s(2) : error: Field specifiers must match, "vlqd.xyz"
  exit 3
vsqd.w $vf1w,(--$vi2)W
  exit 0
  object 420
vmfir.xyz $vf1x,$vi2
  msg p.s(2) : error: Field specifiers must match, "vmfir.xyz"
  exit 3
vrget.xyz $vf1xy,R
  msg p.s(2) : error: Field specifiers must match, "vrget.xyz"
  exit 3
