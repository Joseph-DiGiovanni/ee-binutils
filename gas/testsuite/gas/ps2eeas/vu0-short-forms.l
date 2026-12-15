vadd.xyz $vf1,$vf2
  exit 0
  object 420
vsub.xyz $vf1xyz,$vf2xyz
  exit 0
  object 420
vmul.xyz $vf1,$vf2
  exit 0
  object 420
vmadd.xyz $vf1,$vf2
  exit 0
  object 420
vmsub.xyz $vf1,$vf2
  exit 0
  object 420
vmax.xyz $vf1,$vf2
  exit 0
  object 420
vmini.xyz $vf1,$vf2
  exit 0
  object 420
vadd $vf1,$vf2
  exit 0
  object 420
vaddx.xyz $vf1,$vf2
  exit 0
  object 420
vsuby.xyz $vf1,$vf2y
  exit 0
  object 420
vmulz.xyz $vf1,$vf2z
  exit 0
  object 420
vmaddw.xyz $vf1,$vf2w
  exit 0
  object 420
vmaxx.xyz $vf1,$vf2
  exit 0
  object 420
vminiw.xyz $vf1,$vf2
  exit 0
  object 420
vaddx.xyz $vf1xyz,$vf2xyz
  msg p.s(2) : error: Field specifiers must match, "vaddx.xyz"
  exit 3
vadd.xyz $vf1,I
  exit 0
  object 420
vsub.xyz $vf1,Q
  exit 0
  object 420
vaddi.xyz $vf1,I
  exit 0
  object 420
vmaddq.xyz $vf1,Q
  exit 0
  object 420
vmaxi.xyz $vf1,I
  exit 0
  object 420
vmax.xyz $vf1,Q
  msg p.s(2) : error: Illegal addressing mode, "vmax.xyz"
  exit 3
vminii.xyz $vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vminii.xyz"
  exit 3
vaddi.xyz $vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vaddi.xyz"
  exit 3
vaddq.xyz $vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vaddq.xyz"
  exit 3
vadd.xyz $vf1xy,I
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1,I x
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1,Ix
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadda.xyz ACC,$vf2
  exit 0
  object 420
vsuba.xyz ACC,$vf2
  exit 0
  object 420
vmula.xyz ACC,$vf2
  exit 0
  object 420
vmadda.xyz ACC,$vf2
  exit 0
  object 420
vmsuba.xyz ACC,$vf2
  exit 0
  object 420
vadda ACC,$vf2
  exit 0
  object 420
vadda.xyz ACC xyz,$vf2
  exit 0
  object 420
vadda.xyz ACCxy,$vf2
  exit 0
  object 420
vadda.xyz ACC,$vf2x
  msg p.s(2) : error: Field specifiers must match, "vadda.xyz"
  exit 3
vmula.xyz ACC,$vf2w
  msg p.s(2) : error: Field specifiers must match, "vmula.xyz"
  exit 3
vadda.xyz ACC,$vf2 x
  msg p.s(2) : error: Unexpected text at end of line, "vadda.xyz"
  exit 3
vadda.xyz ACC,I
  msg p.s(2) : error: Illegal addressing mode, "vadda.xyz"
  exit 3
vaddai.xyz ACC,I
  msg p.s(2) : error: Illegal addressing mode, "vaddai.xyz"
  exit 3
vaddax.xyz ACC,$vf3x
  msg p.s(2) : error: Illegal addressing mode, "vaddax.xyz"
  exit 3
vaddaq.xyz ACC,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vaddaq.xyz"
  exit 3
vopmula.xyz ACC,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vopmula.xyz"
  exit 3
vopmsub.xyz $vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vopmsub.xyz"
  exit 3
vabs.xyz $vf1
  exit 0
  object 420
vabs $vf1
  exit 0
  object 420
vmove.xyz $vf1
  exit 0
  object 420
vmr32.xyz $vf1
  exit 0
  object 420
vftoi0.xyz $vf1
  exit 0
  object 420
vitof15.xyz $vf1
  exit 0
  object 420
vabs.xyz $vf1 x
  msg p.s(2) : error: Unexpected text at end of line, "vabs.xyz"
  exit 3
vabs.xyz $vf1xy x
  msg p.s(2) : error: Field specifiers must match, "vabs.xyz"
  exit 3
vmove.xyz $vf1 xy
  msg p.s(2) : error: Unexpected text at end of line, "vmove.xyz"
  exit 3
vabs.xyz $vf1,
  msg p.s(2) : error: Unexpected end of line in expression, "vabs.xyz"
  exit 3
vclipw.xyz $vf1
  msg p.s(2) : error: Illegal addressing mode, "vclipw.xyz"
  exit 3
vmfir.xyz $vf1
  msg p.s(2) : error: Illegal addressing mode, "vmfir.xyz"
  exit 3
vrget.xyz $vf1
  msg p.s(2) : error: Illegal addressing mode, "vrget.xyz"
  exit 3
vlqi.xyz $vf1
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyz"
  exit 3
viadd $vi1,$vi2
  exit 0
  object 420
visub $vi1,$vi2
  exit 0
  object 420
viand $vi1,$vi2
  exit 0
  object 420
vior $vi1,$vi2
  exit 0
  object 420
viadd $vi1
  msg p.s(2) : error: Illegal addressing mode, "viadd $vi1"
  exit 3
viadd $vi1,$vi2 x
  msg p.s(2) : error: Unexpected text at end of line, "viadd $vi1,$vi2 x"
  exit 3
viaddi $vi1,$vi2
  msg p.s(2) : error: Illegal addressing mode, "viaddi $vi1,$vi2"
  exit 3
vdiv Q,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vdiv Q,$vf1x"
  exit 3
vrsqrt Q,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vrsqrt Q,$vf1x"
  exit 3
vsqrt Q
  msg p.s(2) : error: Illegal addressing mode, "vsqrt Q"
  exit 3
vadd.xyz $vf1,$vf2 x
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vadd.xyz $vf1 x,$vf2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2 x,$vf3
  msg p.s(2) : error: Unexpected text at end of line, "vadd.xyz"
  exit 3
vabs.xyz $vf1 x,$vf2
  msg p.s(2) : error: Unexpected text at end of line, "vabs.xyz"
  exit 3
vadd.xyz $vf1xy,$vf2
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2xy
  msg p.s(2) : error: Field specifiers must match, "vadd.xyz"
  exit 3
vadd.xyz $vf1,$vf2;vadd.xyz $vf3,$vf4
  exit 0
  object 424
