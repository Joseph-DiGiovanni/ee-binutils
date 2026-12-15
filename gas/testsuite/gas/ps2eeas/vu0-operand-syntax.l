vadd.xyz $vf1xyz,$vf2zyx,$vf3XYZ
  exit 0
  object 420
vadd.xyz $vf1xyzz,$vf2xXyz,$vf3Xyz
  exit 0
  object 420
vadd.x $vf1xX,$vf2Xx,$vf3XX
  exit 0
  object 420
vadd.xyz $vf1xy,$vf2,$vf3
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2xyzw,$vf3
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3w
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1xyzq,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1xyz1,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1 xyz,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2 xyz,$vf3
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3 xyz
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3	x
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1xyz ,$vf2 , $vf3
  exit 0
  object 420
vadd.xyz $vf1xy,$vf2,$vf3 q
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2xy,$vf3,$vf4
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3,
  exit 0
  object 420
vadd.xyz $vf1,$vf2,$vf3, 
  exit 0
  object 420
vadd.xyz $vf1,$vf2,$vf3,,
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3,$vf4
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3 ,x
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,
  msg p.s(2) : error: Unexpected end of line in expression, "vadd.xyz"
  exit 3
vadd.xyz $vf1,,$vf2
  msg p.s(2) : error: Syntax error in expression, "vadd.xyz"
  exit 3
vadd.xyz ,$vf1,$vf2
  msg p.s(2) : error: Syntax error in expression, "vadd.xyz"
  exit 3
vadd.xyz $vf1
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3+1
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3:
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3.
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3_
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$vf3$
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf3,$vf2,vf1.x
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1+1,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz VF1Xyz,vF2xYz,Vf3xyZ
  exit 0
  object 420
vadd.xyz $vf31,$vf00,$vf031
  exit 0
  object 420
vadd.xyz vf32,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf3,$vf2,vf99
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf 1,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf0x1,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $f1,$vf2,$vf3
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
vadd.xyz $vf3,$vf2,$1
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$31
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$sp
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,$32
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,sp
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,5,$1
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
vadd.xyz $vf1xy,$1,$vf3
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
vadd.xyz $vi1,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,5
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,sym
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,(5)
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vaddq.xyz $vf1,$vf2,$1
  msg p.s(2) : error: Illegal register usage, "vaddq.xyz"
  exit 3
vadda.xyz $1,$vf2,$vf3
  msg p.s(2) : error: Illegal register usage, "vadda.xyz"
  exit 3
vdiv $1,$vf1x,$vf2y
  msg p.s(2) : error: Illegal register usage, "vdiv $1,$vf1x,$vf2y"
  exit 3
vdiv 5,$vf1x,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv 5,$vf1x,$vf2y"
  exit 3
vrget.xyz $vf1,$1
  msg p.s(2) : error: Illegal register usage, "vrget.xyz"
  exit 3
vadda.xyz ACC,$vf2,$vf3
  exit 0
  object 420
vadda.xyz $acc,$vf2,$vf3
  exit 0
  object 420
vadda.xyz Acc,$vf2,$vf3
  exit 0
  object 420
vadda.xyz ACCxy,$vf2,$vf3
  exit 0
  object 420
vadda.xyz ACCXYZ,$vf2,$vf3
  exit 0
  object 420
vadda.xyz ACC xyz,$vf2,$vf3
  exit 0
  object 420
vadda.xyz ACC  xyz,$vf2,$vf3
  exit 0
  object 420
vadda.xyz ACC q,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz ACC xyz x,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz ACCx y,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz ACCq,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz ACC1,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz ACC.xyz,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz AC,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz ACCC,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz $ ACC,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vadda.xyz ACC,$vf2xy,$vf3
  msg p.s(2) : error: Field specifiers must match, "vadda.xyz"
  exit 3
vadda.xyz ACC,$vf2,$vf3 xyz
  msg p.s(2) : error: Unexpected text at end of line, "vadda.xyz"
  exit 3
vaddai.xyz ACCxy,$vf2,I
  exit 0
  object 420
vaddq.xyz $vf1,$vf2,q
  exit 0
  object 420
vaddq.xyz $vf1,$vf2,$Q
  exit 0
  object 420
vaddq.xyz $vf1,$vf2,QQ
  msg p.s(2) : error: Illegal addressing mode, "vaddq.xyz"
  exit 3
vaddq.xyz $vf1,$vf2,Qx
  msg p.s(2) : error: Illegal addressing mode, "vaddq.xyz"
  exit 3
vaddq.xyz $vf1,$vf2,Q0
  msg p.s(2) : error: Illegal addressing mode, "vaddq.xyz"
  exit 3
vaddq.xyz $vf1,$vf2,Q x
  msg p.s(2) : error: Unexpected text at end of line, "vaddq.xyz"
  exit 3
vaddq.xyz $vf1,$vf2,$ Q
  msg p.s(2) : error: Illegal addressing mode, "vaddq.xyz"
  exit 3
vaddi.xyz $vf1,$vf2,i
  exit 0
  object 420
vaddi.xyz $vf1,$vf2,II
  msg p.s(2) : error: Illegal addressing mode, "vaddi.xyz"
  exit 3
vaddi.xyz $vf1,$vf2,I0
  msg p.s(2) : error: Illegal addressing mode, "vaddi.xyz"
  exit 3
vaddi.xyz $vf1,$vf2,I$
  msg p.s(2) : error: Illegal addressing mode, "vaddi.xyz"
  exit 3
vaddi.xyz $vf1,$vf2,Q
  msg p.s(2) : error: Illegal addressing mode, "vaddi.xyz"
  exit 3
vadd.xyz $vf1,$vf2,Q.
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2,Q+
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vrget.xyz $vf1,r
  exit 0
  object 420
vrget.xyz $vf1,Rx
  msg p.s(2) : error: Illegal addressing mode, "vrget.xyz"
  exit 3
vrnext.xyz $vf1,Rxyz
  msg p.s(2) : error: Illegal addressing mode, "vrnext.xyz"
  exit 3
vrnext.xyz $vf1,R x
  msg p.s(2) : error: Unexpected text at end of line, "vrnext.xyz"
  exit 3
vrinit R x,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vrinit R x,$vf1x"
  exit 3
vadd.q $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vadd.q"
  exit 3
vadd.q $vf1,,
  msg p.s(2) : error: Illegal field specified, "vadd.q"
  exit 3
vadd.xyz1 $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vadd.xyz1"
  exit 3
vadd.xyz.w $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vadd.xyz.w"
  exit 3
vadd..xyz $vf1,$vf2,$vf3
  msg p.s(2) : error: Illegal field specified, "vadd..xyz"
  exit 3
vadd.XYZ $vf1,$vf2,$vf3
  exit 0
  object 420
vadd.zyx $vf1,$vf2,$vf3
  exit 0
  object 420
vadd.xx $vf1,$vf2,$vf3
  exit 0
  object 420
vadd.xyzwx $vf1,$vf2,$vf3
  exit 0
  object 420
vadd. $vf1,$vf2,$vf3
  exit 0
  object 420
vdiv.x Q,$vf1x,$vf2y
  msg p.s(2) : error: Illegal addressing mode, "vdiv.x Q,$vf1x,$vf2y"
  exit 3
viadd.x $vi1,$vi2,$vi3
  msg p.s(2) : error: Illegal addressing mode, "viadd.x $vi1,$vi2,$vi3"
  exit 3
vcallms.x 8
  msg p.s(2) : error: Unexpected text at end of line, "vcallms.x 8"
  exit 3
vnop.x
  msg p.s(2) : error: Unexpected text at end of line, "vnop.x"
  exit 3
