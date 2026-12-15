viadd $vi1,$vi2,$vi3
  exit 0
  object 420
viadd VI1,vi02,$Vi31
  exit 0
  object 420
viadd $vi1,$vi2,$vi3+1
  msg p.s(2) : error: Unexpected text at end of line, "viadd $vi1,$vi2,$vi3+1"
  exit 3
viadd $vi1,$vi2,$vi3 x
  msg p.s(2) : error: Unexpected text at end of line, "viadd $vi1,$vi2,$vi3 x"
  exit 3
viadd $vi1,$vi2,$vi3,
  exit 0
  object 420
viadd $vi1,$vi2,$vi3,$vi4
  msg p.s(2) : error: Unexpected text at end of line, "viadd $vi1,$vi2,$vi3,$vi4"
  exit 3
viadd vi32,$vi2,$vi3
  msg p.s(2) : error: Illegal addressing mode, "viadd vi32,$vi2,$vi3"
  exit 3
viadd $vi3,vi32
  msg p.s(2) : error: Constant operand required, "viadd $vi3,vi32"
  exit 3
viadd $vi3,$vi2,vi1x
  msg p.s(2) : error: Constant operand required, "viadd $vi3,$vi2,vi1x"
  exit 3
viadd $vi3,$vi2,$vi3.
  msg p.s(2) : error: Constant operand required, "viadd $vi3,$vi2,$vi3."
  exit 3
viadd $vi3,$ vi1,$vi2
  msg p.s(2) : error: Constant operand required, "viadd $vi3,$ vi1,$vi2"
  exit 3
viadd $vi3,$vi2,$1
  msg p.s(2) : error: Illegal register usage, "viadd $vi3,$vi2,$1"
  exit 3
viadd $vi3,$vi2,$f3
  msg p.s(2) : error: Illegal register usage, "viadd $vi3,$vi2,$f3"
  exit 3
viadd $vi1,$vi2,5
  exit 0
  object 420
viadd $vi1,$vi2,-16
  exit 0
  object 420
viadd $vi1,$vi2,16
  msg p.s(2) : error: Value out of range, "viadd $vi1,$vi2,16"
  exit 3
viadd $vi1,$vi2,sym
  msg p.s(2) : error: Constant operand required, "viadd $vi1,$vi2,sym"
  exit 3
viadd $vi1,$vi2,$1+1
  msg p.s(2) : error: Constant operand required, "viadd $vi1,$vi2,$1+1"
  exit 3
viadd $vi1,5
  exit 0
  object 420
viadd $vi1,$vi2,16 x
  msg p.s(2) : error: Value out of range, "viadd $vi1,$vi2,16 x"
  exit 3
visub $vi1,$vi2,5
  exit 0
  object 420
visub $vi1,$vi2,16
  exit 0
  object 420
visub $vi1,$vi2,-16
  msg p.s(2) : error: Value out of range, "visub $vi1,$vi2,-16"
  exit 3
visub $vi1,$vi2,-15 x
  msg p.s(2) : error: Unexpected text at end of line, "visub $vi1,$vi2,-15 x"
  exit 3
visub $vi1,16
  exit 0
  object 420
viand $vi1,5
  msg p.s(2) : error: Illegal addressing mode, "viand $vi1,5"
  exit 3
vior $vi1,$vi2,5
  msg p.s(2) : error: Illegal addressing mode, "vior $vi1,$vi2,5"
  exit 3
viaddi $vi1,$vi2,-16
  exit 0
  object 420
viaddi $vi1,$vi2,15
  exit 0
  object 420
viaddi $vi1,$vi2,16
  msg p.s(2) : error: Value out of range, "viaddi $vi1,$vi2,16"
  exit 3
viaddi $vi1,$vi2,0x10-1
  exit 0
  object 420
viaddi $vi1,$vi2,sym
  msg p.s(2) : error: Constant operand required, "viaddi $vi1,$vi2,sym"
  exit 3
viaddi $vi1,$vi2,$vi4
  msg p.s(2) : error: Illegal addressing mode, "viaddi $vi1,$vi2,$vi4"
  exit 3
viaddi $vi1,$vi2,$1
  msg p.s(2) : error: Illegal register usage, "viaddi $vi1,$vi2,$1"
  exit 3
viaddi $vi1,$vi2,5x
  msg p.s(2) : error: Unexpected text at end of line, "viaddi $vi1,$vi2,5x"
  exit 3
viaddi $vi1,5
  exit 0
  object 420
viaddi $vi1,16
  msg p.s(2) : error: Value out of range, "viaddi $vi1,16"
  exit 3
vmfir.xyz $vf1,$vi2x
  msg p.s(2) : error: Illegal addressing mode, "vmfir.xyz"
  exit 3
vmfir.xyz $vf1,$vi2 x
  msg p.s(2) : error: Unexpected text at end of line, "vmfir.xyz"
  exit 3
vmfir.xyz $vf1,$1
  msg p.s(2) : error: Illegal register usage, "vmfir.xyz"
  exit 3
vilwr.x $1,($vi2)
  msg p.s(2) : error: Illegal register usage, "vilwr.x"
  exit 3
viswr.y $vi2,($1)
  msg p.s(2) : error: Illegal register usage, "viswr.y"
  exit 3
viswr.y $vi2,($vf1)
  msg p.s(2) : error: Illegal addressing mode, "viswr.y"
  exit 3
viswr.y $vi2,(sym)
  msg p.s(2) : error: Illegal addressing mode, "viswr.y"
  exit 3
viswr.y $vi2,($vi1+1)
  msg p.s(2) : error: Illegal addressing mode, "viswr.y"
  exit 3
viswr.y $vi2,($vi1 x)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "viswr.y"
  exit 3
vilwr.w $vi1,($vi2
  msg p.s(2) : error: Missing / misplaced ')' in expression, "vilwr.w"
  exit 3
vilwr.w $vi1,$vi2
  msg p.s(2) : error: Illegal addressing mode, "vilwr.w"
  exit 3
vilwr.w $vi1,0($vi2)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.w"
  exit 3
vlqi.xyz $vf1,($vi2++)
  exit 0
  object 420
vlqi.xyz $vf1,( $vi2 ++ )
  exit 0
  object 420
vlqi.xyz $vf1,(VI2++)
  exit 0
  object 420
vlqi.xyz $vf1,($vi2+ +)
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2+)
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2++
  msg p.s(2) : error: Unexpected end of line in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2--)
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2+++)
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,(++$vi2)
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2)
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,(vi32++)
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($1++)
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,( ($vi2++))
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,()
  msg p.s(2) : error: Syntax error in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,(
  msg p.s(2) : error: Unexpected end of line in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2++))
  msg p.s(2) : error: Unexpected text at end of line, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2++),
  msg p.s(2) : error: Unexpected end of line in expression, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,($vi2++)x,$vf3
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyz"
  exit 3
vlqi.xyz $vf1,$vi2++
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyz"
  exit 3
vlqd.xyz $vf1,(--$vi2)
  exit 0
  object 420
vlqd.xyz $vf1,( -- $vi2 )
  exit 0
  object 420
vlqd.xyz $vf1,(- -$vi2)
  msg p.s(2) : error: Illegal addressing mode, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(-$vi2)
  msg p.s(2) : error: Illegal addressing mode, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(---$vi2)
  msg p.s(2) : error: Illegal addressing mode, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(--$vi2
  msg p.s(2) : error: Missing / misplaced ')' in expression, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(--$vi2--)
  msg p.s(2) : error: Syntax error in expression, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(--vi32)
  msg p.s(2) : error: Illegal addressing mode, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(--$1)
  msg p.s(2) : error: Illegal addressing mode, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(--)
  msg p.s(2) : error: Syntax error in expression, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(--$vi2 x)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "vlqd.xyz"
  exit 3
vlqd.xyz $vf1,(--$vi2++)
  msg p.s(2) : error: Syntax error in expression, "vlqd.xyz"
  exit 3
vsqi.xyz $vf1,($vi2++)
  exit 0
  object 420
vsqd.xyz $vf1,(--$vi2)
  exit 0
  object 420
vcallms 8
  exit 0
  object 420
vcallms 7
  exit 0
  object 420
vcallms 0x3fff8
  exit 0
  object 420
vcallms 0x3fffc
  exit 0
  object 420
vcallms 0x40000
  msg p.s(2) : error: Value out of range, "vcallms 0x40000"
  exit 3
vcallms -8
  msg p.s(2) : error: Value out of range, "vcallms -8"
  exit 3
vcallms sym
  exit 0
  object 496
vcallms sym+1
  exit 0
  object 496
vcallms sym+8
  exit 0
  object 496
vcallms sym+0x7fff
  exit 0
  object 496
vcallms sym+0x8000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
vcallms sym-8
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
vcallms sym+8;sym:
  exit 0
  object 496
vcallms 1f;1:
  exit 0
  object 476
vcallms d+16;.data;d:.word 0
  exit 0
  object 560
vcallms .
  exit 0
  object 476
vcallms (8)
  exit 0
  object 420
vcallms $vf1
  exit 0
  object 496
vcallms 8 x
  msg p.s(2) : error: Unexpected text at end of line, "vcallms 8 x"
  exit 3
vcallms 8,
  msg p.s(2) : error: Unexpected text at end of line, "vcallms 8,"
  exit 3
vcallms 8 ,x
  msg p.s(2) : error: Unexpected text at end of line, "vcallms 8 ,x"
  exit 3
vcallms
  msg p.s(2) : error: Unexpected end of line in expression, "vcallms"
  exit 3
vcallmsr $vi27
  exit 0
  object 420
vcallmsr VI27
  exit 0
  object 420
vcallmsr
  exit 0
  object 420
vcallmsr $vi26
  msg p.s(2) : error: Operand must be VI27, "vcallmsr $vi26"
  exit 3
vcallmsr $vi26 x
  msg p.s(2) : error: Operand must be VI27, "vcallmsr $vi26 x"
  exit 3
vcallmsr vi32
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr vi32"
  exit 3
vcallmsr $1
  msg p.s(2) : error: Illegal register usage, "vcallmsr $1"
  exit 3
vcallmsr $vf1
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr $vf1"
  exit 3
vcallmsr 27
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr 27"
  exit 3
vcallmsr $vi27x
  msg p.s(2) : error: Illegal addressing mode, "vcallmsr $vi27x"
  exit 3
vcallmsr $vi27,
  msg p.s(2) : error: Unexpected end of line in expression, "vcallmsr $vi27,"
  exit 3
