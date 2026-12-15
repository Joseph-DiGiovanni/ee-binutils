lwc1 $5,(3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,(3)"
  exit 3
lwc1 $f5,(3)
  exit 0
  object 420
lw $5,(3)
  exit 0
  object 420
sw $5,(3)
  exit 0
  object 420
lwc1 $5,($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,($3)"
  exit 3
lwc1 $5,4($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,4($3)"
  exit 3
lwc1 $5,(3)($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,(3)($3)"
  exit 3
swc1 $5,(3)
  msg p.s(2) : error: Illegal addressing mode, "swc1 $5,(3)"
  exit 3
ldc1 $5,(3)
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $5,(3)"
  exit 3
sdc1 $f5,(3)
  msg p.s(2) : error: Opcode not available for this processor, "sdc1 $f5,(3)"
  exit 3
lwc2 $5,(3)
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $5,(3)"
  exit 3
lqc2 $vf5,(3)
  exit 0
  object 420
lq $5,(3)
  exit 0
  object 420
lwc1 $5,3
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,3"
  exit 3
lwc1 $5,(3+4)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,(3+4)"
  exit 3
lwc1 $5,(x)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,(x)"
  exit 3
lwc1 $5,x
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,x"
  exit 3
lwc1 $5,(3)+4
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,(3)+4"
  exit 3
lwc1 $5,4+(3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,4+(3)"
  exit 3
lwc1 $5,((3))
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,((3))"
  exit 3
lw $5,(x)
  exit 0
  object 504
lb $5,(3)
  exit 0
  object 420
cache 1,(3)
  msg p.s(2) : error: Illegal addressing mode, "cache 1,(3)"
  exit 3
pref 1,(3)
  msg p.s(2) : error: Illegal addressing mode, "pref 1,(3)"
  exit 3
ld $5,(3)
  exit 0
  object 420
lwc1 $5
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5"
  exit 3
lwc1 $5,
  msg p.s(2) : error: Unexpected end of line in expression, "lwc1 $5,"
  exit 3
lwc1 5,(3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 5,(3)"
  exit 3
lwc1 $f5,($3)
  exit 0
  object 420
l.s $f5,(3)
  exit 0
  object 420
s.s $f5,(3)
  exit 0
  object 420
l.d $f4,(3)
  exit 0
  object 420
l.s $5,(3)
  msg p.s(2) : error: Illegal addressing mode, "l.s"
  exit 3
l.s $5,($3)
  msg p.s(2) : error: Illegal addressing mode, "l.s"
  exit 3
l.s $5,x
  msg p.s(2) : error: Illegal addressing mode, "l.s"
  exit 3
s.s $5,(3)
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $5,x
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
add.s $5,$6,$7
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
mov.s $5,$6
  msg p.s(2) : error: Illegal addressing mode, "mov.s"
  exit 3
mtc1 $5,$6
  exit 0
  object 420
lwc1 $5,x($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,x($3)"
  exit 3
lwc1 $5,4($0)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,4($0)"
  exit 3
lwc1 $5,0x12345
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,0x12345"
  exit 3
lwc1 $5,0x12345($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,0x12345($3)"
  exit 3
swc1 $5,0x12345
  msg p.s(2) : error: Illegal addressing mode, "swc1 $5,0x12345"
  exit 3
lwc1 $5,(3) junk
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,(3) junk"
  exit 3
lwc1 $5,x junk
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,x junk"
  exit 3
lwc1 $5,%lo(x)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,%lo(x)"
  exit 3
lwc1 $5,%lo(x)($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,%lo(x)($3)"
  exit 3
lwc1 $5,%hi(x)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,%hi(x)"
  exit 3
lwc1 $at,x
  msg p.s(2) : warning: Use of AT register, "lwc1 $at,x"
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $at,x"
  exit 3
lwc1 $zero,x
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $zero,x"
  exit 3
lwc1 $sp,x
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $sp,x"
  exit 3
lwc1 $5,4(x)
  msg p.s(2) : error: Error in base register specification, "lwc1 $5,4(x)"
  exit 3
lwc1 $5,4($3) junk
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,4($3) junk"
  exit 3
psravw $2,$3,$4
  exit 0
  object 420
psravw $2,$3
  exit 0
  object 420
psravw $2
  msg p.s(2) : error: Illegal addressing mode, "psravw $2"
  exit 3
psravw $2,$3 junk
  msg p.s(2) : error: Unexpected text at end of line, "psravw $2,$3 junk"
  exit 3
psravw $2,$3,
  msg p.s(2) : error: Unexpected end of line in expression, "psravw $2,$3,"
  exit 3
psravw $2,3
  msg p.s(2) : error: Illegal addressing mode, "psravw $2,3"
  exit 3
psravw $0,$31
  exit 0
  object 420
psravw $at,$2
  msg p.s(2) : warning: Use of AT register, "psravw $at,$2"
  exit 0
  object 420
psravw $2,$at
  msg p.s(2) : warning: Use of AT register, "psravw $2,$at"
  exit 0
  object 420
psravw $2 ,$3
  exit 0
  object 420
psravw $2, $3
  exit 0
  object 420
psrlvw $2,$3
  exit 0
  object 420
psllvw $2,$3
  exit 0
  object 420
dsrav $2,$3
  exit 0
  object 420
srav $2,$3
  exit 0
  object 420
psravw $2,$vf3
  msg p.s(2) : error: Illegal addressing mode, "psravw $2,$vf3"
  exit 3
psravw $2,$3x
  msg p.s(2) : error: Illegal addressing mode, "psravw $2,$3x"
  exit 3
psravw $28,$28
  exit 0
  object 420
psllvw $28,$28
  exit 0
  object 420
psrlvw $28,$28
  exit 0
  object 420
paddw $28,$28
  exit 0
  object 420
psubw $28,$28
  exit 0
  object 420
pand $28,$28
  exit 0
  object 420
por $28,$28
  exit 0
  object 420
pxor $28,$28
  exit 0
  object 420
pmaxw $28,$28
  exit 0
  object 420
pcgtw $28,$28
  exit 0
  object 420
paddsw $28,$28
  exit 0
  object 420
pextlw $28,$28
  exit 0
  object 420
ppacw $28,$28
  exit 0
  object 420
pmultw $28,$28
  exit 0
  object 420
pmaddw $28,$28
  exit 0
  object 420
pdivw $28,$28
  exit 0
  object 420
pinth $28,$28
  exit 0
  object 420
pcpyld $28,$28
  exit 0
  object 420
pexeh $28,$28
  exit 0
  object 420
pmfhi $28,$28
  msg p.s(2) : error: Illegal addressing mode, "pmfhi $28,$28"
  exit 3
pabsw $28,$28
  exit 0
  object 420
prot3w $28,$28
  exit 0
  object 420
pcpyh $28,$28
  exit 0
  object 420
psllh $28,$28
  msg p.s(2) : error: Illegal addressing mode, "psllh $28,$28"
  exit 3
psllw $28,$28
  msg p.s(2) : error: Illegal addressing mode, "psllw $28,$28"
  exit 3
psraw $28,$28
  msg p.s(2) : error: Illegal addressing mode, "psraw $28,$28"
  exit 3
qfsrv $28,$28
  exit 0
  object 420
pmthi $28,$28
  msg p.s(2) : error: Illegal addressing mode, "pmthi $28,$28"
  exit 3
paddub $28,$28
  exit 0
  object 420
pmulth $28,$28
  exit 0
  object 420
phmadh $28,$28
  exit 0
  object 420
sllv $28,$28
  exit 0
  object 420
srav $28,$28
  exit 0
  object 420
dsllv $28,$28
  exit 0
  object 420
addu $28,$28
  exit 0
  object 420
and $28,$28
  exit 0
  object 420
mult $28,$28
  exit 0
  object 420
madd $28,$28
  exit 0
  object 420
mult1 $28,$28
  exit 0
  object 420
madd1 $28,$28
  exit 0
  object 420
paddw $2,$3
  exit 0
  object 420
psubw $2,$3
  exit 0
  object 420
pand $2,$3
  exit 0
  object 420
por $2,$3
  exit 0
  object 420
pxor $2,$3
  exit 0
  object 420
psllh $2,3
  exit 0
  object 420
psllh $at,3
  msg p.s(2) : warning: Use of AT register, "psllh $at,3"
  exit 0
  object 420
psllh $2,$3,3
  exit 0
  object 420
psllh $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "psllh $2,$vi2"
  exit 3
psllh $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "psllh $2,$3,$vi2"
  exit 3
psllh $2,x
  msg p.s(2) : error: Operand must be a constant, "psllh $2,x"
  exit 3
psllh $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "psllh $2,$3,x"
  exit 3
psllh $2,$3
  msg p.s(2) : error: Illegal addressing mode, "psllh $2,$3"
  exit 3
psllh $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "psllh $2,3 junk"
  exit 3
psllh $2,32
  msg p.s(2) : error: Illegal operand value, "psllh $2,32"
  exit 3
psllh $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "psllh $2,$vf2"
  exit 3
psllh $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "psllh $2,$f2"
  exit 3
psllh $2,-1
  msg p.s(2) : error: Value out of range, "psllh $2,-1"
  exit 3
psllh $2,$3,32
  msg p.s(2) : error: Illegal operand value, "psllh $2,$3,32"
  exit 3
psllh $2,16
  exit 0
  object 420
psllh $2,(3)
  exit 0
  object 420
psllh $2
  msg p.s(2) : error: Illegal addressing mode, "psllh $2"
  exit 3
psllh $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "psllh $2,$3,$4"
  exit 3
psrlh $2,3
  exit 0
  object 420
psrlh $at,3
  msg p.s(2) : warning: Use of AT register, "psrlh $at,3"
  exit 0
  object 420
psrlh $2,$3,3
  exit 0
  object 420
psrlh $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "psrlh $2,$vi2"
  exit 3
psrlh $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "psrlh $2,$3,$vi2"
  exit 3
psrlh $2,x
  msg p.s(2) : error: Operand must be a constant, "psrlh $2,x"
  exit 3
psrlh $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "psrlh $2,$3,x"
  exit 3
psrlh $2,$3
  msg p.s(2) : error: Illegal addressing mode, "psrlh $2,$3"
  exit 3
psrlh $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "psrlh $2,3 junk"
  exit 3
psrlh $2,32
  msg p.s(2) : error: Illegal operand value, "psrlh $2,32"
  exit 3
psrlh $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "psrlh $2,$vf2"
  exit 3
psrlh $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "psrlh $2,$f2"
  exit 3
psrlh $2,-1
  msg p.s(2) : error: Value out of range, "psrlh $2,-1"
  exit 3
psrlh $2,$3,32
  msg p.s(2) : error: Illegal operand value, "psrlh $2,$3,32"
  exit 3
psrlh $2,16
  exit 0
  object 420
psrlh $2,(3)
  exit 0
  object 420
psrlh $2
  msg p.s(2) : error: Illegal addressing mode, "psrlh $2"
  exit 3
psrlh $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "psrlh $2,$3,$4"
  exit 3
psrah $2,3
  exit 0
  object 420
psrah $at,3
  msg p.s(2) : warning: Use of AT register, "psrah $at,3"
  exit 0
  object 420
psrah $2,$3,3
  exit 0
  object 420
psrah $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "psrah $2,$vi2"
  exit 3
psrah $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "psrah $2,$3,$vi2"
  exit 3
psrah $2,x
  msg p.s(2) : error: Operand must be a constant, "psrah $2,x"
  exit 3
psrah $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "psrah $2,$3,x"
  exit 3
psrah $2,$3
  msg p.s(2) : error: Illegal addressing mode, "psrah $2,$3"
  exit 3
psrah $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "psrah $2,3 junk"
  exit 3
psrah $2,32
  msg p.s(2) : error: Illegal operand value, "psrah $2,32"
  exit 3
psrah $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "psrah $2,$vf2"
  exit 3
psrah $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "psrah $2,$f2"
  exit 3
psrah $2,-1
  msg p.s(2) : error: Value out of range, "psrah $2,-1"
  exit 3
psrah $2,$3,32
  msg p.s(2) : error: Illegal operand value, "psrah $2,$3,32"
  exit 3
psrah $2,16
  exit 0
  object 420
psrah $2,(3)
  exit 0
  object 420
psrah $2
  msg p.s(2) : error: Illegal addressing mode, "psrah $2"
  exit 3
psrah $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "psrah $2,$3,$4"
  exit 3
psllw $2,3
  exit 0
  object 420
psllw $at,3
  msg p.s(2) : warning: Use of AT register, "psllw $at,3"
  exit 0
  object 420
psllw $2,$3,3
  exit 0
  object 420
psllw $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "psllw $2,$vi2"
  exit 3
psllw $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "psllw $2,$3,$vi2"
  exit 3
psllw $2,x
  msg p.s(2) : error: Operand must be a constant, "psllw $2,x"
  exit 3
psllw $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "psllw $2,$3,x"
  exit 3
psllw $2,$3
  msg p.s(2) : error: Illegal addressing mode, "psllw $2,$3"
  exit 3
psllw $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "psllw $2,3 junk"
  exit 3
psllw $2,32
  msg p.s(2) : error: Illegal operand value, "psllw $2,32"
  exit 3
psllw $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "psllw $2,$vf2"
  exit 3
psllw $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "psllw $2,$f2"
  exit 3
psllw $2,-1
  msg p.s(2) : error: Value out of range, "psllw $2,-1"
  exit 3
psllw $2,$3,32
  msg p.s(2) : error: Illegal operand value, "psllw $2,$3,32"
  exit 3
psllw $2,16
  exit 0
  object 420
psllw $2,(3)
  exit 0
  object 420
psllw $2
  msg p.s(2) : error: Illegal addressing mode, "psllw $2"
  exit 3
psllw $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "psllw $2,$3,$4"
  exit 3
psrlw $2,3
  exit 0
  object 420
psrlw $at,3
  msg p.s(2) : warning: Use of AT register, "psrlw $at,3"
  exit 0
  object 420
psrlw $2,$3,3
  exit 0
  object 420
psrlw $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "psrlw $2,$vi2"
  exit 3
psrlw $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "psrlw $2,$3,$vi2"
  exit 3
psrlw $2,x
  msg p.s(2) : error: Operand must be a constant, "psrlw $2,x"
  exit 3
psrlw $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "psrlw $2,$3,x"
  exit 3
psrlw $2,$3
  msg p.s(2) : error: Illegal addressing mode, "psrlw $2,$3"
  exit 3
psrlw $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "psrlw $2,3 junk"
  exit 3
psrlw $2,32
  msg p.s(2) : error: Illegal operand value, "psrlw $2,32"
  exit 3
psrlw $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "psrlw $2,$vf2"
  exit 3
psrlw $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "psrlw $2,$f2"
  exit 3
psrlw $2,-1
  msg p.s(2) : error: Value out of range, "psrlw $2,-1"
  exit 3
psrlw $2,$3,32
  msg p.s(2) : error: Illegal operand value, "psrlw $2,$3,32"
  exit 3
psrlw $2,16
  exit 0
  object 420
psrlw $2,(3)
  exit 0
  object 420
psrlw $2
  msg p.s(2) : error: Illegal addressing mode, "psrlw $2"
  exit 3
psrlw $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "psrlw $2,$3,$4"
  exit 3
psraw $2,3
  exit 0
  object 420
psraw $at,3
  msg p.s(2) : warning: Use of AT register, "psraw $at,3"
  exit 0
  object 420
psraw $2,$3,3
  exit 0
  object 420
psraw $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "psraw $2,$vi2"
  exit 3
psraw $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "psraw $2,$3,$vi2"
  exit 3
psraw $2,x
  msg p.s(2) : error: Operand must be a constant, "psraw $2,x"
  exit 3
psraw $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "psraw $2,$3,x"
  exit 3
psraw $2,$3
  msg p.s(2) : error: Illegal addressing mode, "psraw $2,$3"
  exit 3
psraw $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "psraw $2,3 junk"
  exit 3
psraw $2,32
  msg p.s(2) : error: Illegal operand value, "psraw $2,32"
  exit 3
psraw $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "psraw $2,$vf2"
  exit 3
psraw $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "psraw $2,$f2"
  exit 3
psraw $2,-1
  msg p.s(2) : error: Value out of range, "psraw $2,-1"
  exit 3
psraw $2,$3,32
  msg p.s(2) : error: Illegal operand value, "psraw $2,$3,32"
  exit 3
psraw $2,16
  exit 0
  object 420
psraw $2,(3)
  exit 0
  object 420
psraw $2
  msg p.s(2) : error: Illegal addressing mode, "psraw $2"
  exit 3
psraw $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "psraw $2,$3,$4"
  exit 3
sll $2,3
  exit 0
  object 420
sll $at,3
  msg p.s(2) : warning: Use of AT register, "sll $at,3"
  exit 0
  object 420
sll $2,$3,3
  exit 0
  object 420
sll $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "sll $2,$vi2"
  exit 3
sll $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,$vi2"
  exit 3
sll $2,x
  msg p.s(2) : error: Operand must be a constant, "sll $2,x"
  exit 3
sll $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,x"
  exit 3
sll $2,$3
  exit 0
  object 420
sll $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "sll $2,3 junk"
  exit 3
sll $2,32
  msg p.s(2) : error: Illegal operand value, "sll $2,32"
  exit 3
sll $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "sll $2,$vf2"
  exit 3
sll $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "sll $2,$f2"
  exit 3
sll $2,-1
  msg p.s(2) : error: Value out of range, "sll $2,-1"
  exit 3
sll $2,$3,32
  msg p.s(2) : error: Illegal operand value, "sll $2,$3,32"
  exit 3
sll $2,16
  exit 0
  object 420
sll $2,(3)
  exit 0
  object 420
sll $2
  msg p.s(2) : error: Illegal addressing mode, "sll $2"
  exit 3
sll $2,$3,$4
  exit 0
  object 420
dsll $2,3
  exit 0
  object 420
dsll $at,3
  msg p.s(2) : warning: Use of AT register, "dsll $at,3"
  exit 0
  object 420
dsll $2,$3,3
  exit 0
  object 420
dsll $2,$3
  exit 0
  object 420
dsll $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "dsll $2,3 junk"
  exit 3
dsll $2,32
  exit 0
  object 420
dsll $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "dsll $2,$f2"
  exit 3
dsll $2,-1
  msg p.s(2) : error: Value out of range, "dsll $2,-1"
  exit 3
dsll $2,$3,32
  exit 0
  object 420
dsll $2,16
  exit 0
  object 420
dsll $2,(3)
  exit 0
  object 420
dsll $2
  msg p.s(2) : error: Illegal addressing mode, "dsll $2"
  exit 3
dsll $2,$3,$4
  exit 0
  object 420
dsll32 $2,3
  exit 0
  object 420
dsll32 $at,3
  msg p.s(2) : warning: Use of AT register, "dsll32 $at,3"
  exit 0
  object 420
dsll32 $2,$3,3
  exit 0
  object 420
dsll32 $2,$3
  msg p.s(2) : error: Illegal addressing mode, "dsll32 $2,$3"
  exit 3
dsll32 $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "dsll32 $2,3 junk"
  exit 3
dsll32 $2,32
  msg p.s(2) : error: Illegal operand value, "dsll32 $2,32"
  exit 3
dsll32 $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "dsll32 $2,$f2"
  exit 3
dsll32 $2,-1
  msg p.s(2) : error: Value out of range, "dsll32 $2,-1"
  exit 3
dsll32 $2,$3,32
  msg p.s(2) : error: Illegal operand value, "dsll32 $2,$3,32"
  exit 3
dsll32 $2,16
  exit 0
  object 420
dsll32 $2,(3)
  exit 0
  object 420
dsll32 $2
  msg p.s(2) : error: Illegal addressing mode, "dsll32 $2"
  exit 3
dsll32 $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "dsll32 $2,$3,$4"
  exit 3
sra $2,3
  exit 0
  object 420
sra $at,3
  msg p.s(2) : warning: Use of AT register, "sra $at,3"
  exit 0
  object 420
sra $2,$3,3
  exit 0
  object 420
sra $2,$vi2
  msg p.s(2) : error: Operand must be a constant, "sra $2,$vi2"
  exit 3
sra $2,$3,$vi2
  msg p.s(2) : error: Operand must be a constant, "sra $2,$3,$vi2"
  exit 3
sra $2,x
  msg p.s(2) : error: Operand must be a constant, "sra $2,x"
  exit 3
sra $2,$3,x
  msg p.s(2) : error: Operand must be a constant, "sra $2,$3,x"
  exit 3
sra $2,$3
  exit 0
  object 420
sra $2,3 junk
  msg p.s(2) : error: Unexpected text at end of line, "sra $2,3 junk"
  exit 3
sra $2,32
  msg p.s(2) : error: Illegal operand value, "sra $2,32"
  exit 3
sra $2,$vf2
  msg p.s(2) : error: Operand must be a constant, "sra $2,$vf2"
  exit 3
sra $2,$f2
  msg p.s(2) : error: Illegal addressing mode, "sra $2,$f2"
  exit 3
sra $2,-1
  msg p.s(2) : error: Value out of range, "sra $2,-1"
  exit 3
sra $2,$3,32
  msg p.s(2) : error: Illegal operand value, "sra $2,$3,32"
  exit 3
sra $2,16
  exit 0
  object 420
sra $2,(3)
  exit 0
  object 420
sra $2
  msg p.s(2) : error: Illegal addressing mode, "sra $2"
  exit 3
sra $2,$3,$4
  exit 0
  object 420
rol $2,$3,$4 x
  msg p.s(2) : error: Unexpected text at end of line, "rol $2,$3,$4 x"
  exit 3
rol $2,$3,$4
  exit 0
  object 432
rol $2,$3,4 x
  msg p.s(2) : error: Unexpected text at end of line, "rol $2,$3,4 x"
  exit 3
rol $2,$3,4
  exit 0
  object 428
rol $2,$3 x
  msg p.s(2) : error: Unexpected text at end of line, "rol $2,$3 x"
  exit 3
rol $2,$3,x
  msg p.s(2) : error: Operand must be constant, "rol $2,$3,x"
  exit 3
rol $2,$3,x y
  msg p.s(2) : error: Operand must be constant, "rol $2,$3,x y"
  exit 3
rol $2,$3,$4,
  msg p.s(2) : error: Unexpected end of line in expression, "rol $2,$3,$4,"
  exit 3
rol $2,$3,$4,5
  msg p.s(2) : error: Illegal addressing mode, "rol $2,$3,$4,5"
  exit 3
rol $2,$3,($4)
  msg p.s(2) : error: Illegal addressing mode, "rol $2,$3,($4)"
  exit 3
rol $2,$3,$4 ,
  msg p.s(2) : error: Unexpected end of line in expression, "rol $2,$3,$4 ,"
  exit 3
rol $2,$3,$vi4
  msg p.s(2) : error: Operand must be constant, "rol $2,$3,$vi4"
  exit 3
rol $2,$3,$4x
  msg p.s(2) : error: Operand must be constant, "rol $2,$3,$4x"
  exit 3
rol $2,$3,40
  msg p.s(2) : error: Illegal operand value, "rol $2,$3,40"
  exit 3
rol $2,$3,-1
  msg p.s(2) : error: Value out of range, "rol $2,$3,-1"
  exit 3
rol $2,$3,$4 $5
  msg p.s(2) : error: Unexpected text at end of line, "rol $2,$3,$4 $5"
  exit 3
rol $2,4
  exit 0
  object 428
rol $2,$4
  exit 0
  object 432
ror $2,$3,$4 x
  msg p.s(2) : error: Unexpected text at end of line, "ror $2,$3,$4 x"
  exit 3
ror $2,$3,$4
  exit 0
  object 432
ror $2,$3,4 x
  msg p.s(2) : error: Unexpected text at end of line, "ror $2,$3,4 x"
  exit 3
ror $2,$3,4
  exit 0
  object 428
ror $2,$3 x
  msg p.s(2) : error: Unexpected text at end of line, "ror $2,$3 x"
  exit 3
ror $2,$3,x
  msg p.s(2) : error: Operand must be constant, "ror $2,$3,x"
  exit 3
ror $2,$3,x y
  msg p.s(2) : error: Operand must be constant, "ror $2,$3,x y"
  exit 3
ror $2,$3,$4,
  msg p.s(2) : error: Unexpected end of line in expression, "ror $2,$3,$4,"
  exit 3
ror $2,$3,$4,5
  msg p.s(2) : error: Illegal addressing mode, "ror $2,$3,$4,5"
  exit 3
ror $2,$3,($4)
  msg p.s(2) : error: Illegal addressing mode, "ror $2,$3,($4)"
  exit 3
ror $2,$3,$4 ,
  msg p.s(2) : error: Unexpected end of line in expression, "ror $2,$3,$4 ,"
  exit 3
ror $2,$3,$vi4
  msg p.s(2) : error: Operand must be constant, "ror $2,$3,$vi4"
  exit 3
ror $2,$3,$4x
  msg p.s(2) : error: Operand must be constant, "ror $2,$3,$4x"
  exit 3
ror $2,$3,40
  msg p.s(2) : error: Illegal operand value, "ror $2,$3,40"
  exit 3
ror $2,$3,-1
  msg p.s(2) : error: Value out of range, "ror $2,$3,-1"
  exit 3
ror $2,$3,$4 $5
  msg p.s(2) : error: Unexpected text at end of line, "ror $2,$3,$4 $5"
  exit 3
ror $2,4
  exit 0
  object 428
ror $2,$4
  exit 0
  object 432
drol $2,$3,$4 x
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$4 x"
  exit 3
drol $2,$3,$4
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$4"
  exit 3
drol $2,$3,4 x
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,4 x"
  exit 3
drol $2,$3,4
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,4"
  exit 3
drol $2,$3 x
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3 x"
  exit 3
drol $2,$3,x
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,x"
  exit 3
drol $2,$3,x y
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,x y"
  exit 3
drol $2,$3,$4,
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$4,"
  exit 3
drol $2,$3,$4,5
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$4,5"
  exit 3
drol $2,$3,($4)
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,($4)"
  exit 3
drol $2,$3,$4 ,
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$4 ,"
  exit 3
drol $2,$3,$vi4
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$vi4"
  exit 3
drol $2,$3,$4x
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$4x"
  exit 3
drol $2,$3,40
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,40"
  exit 3
drol $2,$3,-1
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,-1"
  exit 3
drol $2,$3,$4 $5
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$3,$4 $5"
  exit 3
drol $2,4
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,4"
  exit 3
drol $2,$4
  msg p.s(2) : error: Unrecognised opcode "drol", "drol $2,$4"
  exit 3
dror $2,$3,$4 x
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$4 x"
  exit 3
dror $2,$3,$4
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$4"
  exit 3
dror $2,$3,4 x
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,4 x"
  exit 3
dror $2,$3,4
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,4"
  exit 3
dror $2,$3 x
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3 x"
  exit 3
dror $2,$3,x
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,x"
  exit 3
dror $2,$3,x y
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,x y"
  exit 3
dror $2,$3,$4,
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$4,"
  exit 3
dror $2,$3,$4,5
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$4,5"
  exit 3
dror $2,$3,($4)
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,($4)"
  exit 3
dror $2,$3,$4 ,
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$4 ,"
  exit 3
dror $2,$3,$vi4
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$vi4"
  exit 3
dror $2,$3,$4x
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$4x"
  exit 3
dror $2,$3,40
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,40"
  exit 3
dror $2,$3,-1
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,-1"
  exit 3
dror $2,$3,$4 $5
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$3,$4 $5"
  exit 3
dror $2,4
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,4"
  exit 3
dror $2,$4
  msg p.s(2) : error: Unrecognised opcode "dror", "dror $2,$4"
  exit 3
cop0 y != -0x8001,$2
  msg p.s(2) : error: Illegal addressing mode, "cop0 y != -0x8001,$2"
  exit 3
cop0 y,$2
  msg p.s(2) : error: Illegal addressing mode, "cop0 y,$2"
  exit 3
cop0 y
  msg p.s(2) : error: Operand must be a constant, "cop0 y"
  exit 3
cop0 1,$2
  msg p.s(2) : error: Illegal addressing mode, "cop0 1,$2"
  exit 3
cop0 x+1
  msg p.s(2) : error: Operand must be a constant, "cop0 x+1"
  exit 3
cop0 0x1ffffff
  exit 0
  object 420
cop0 0x2000000
  msg p.s(2) : error: Illegal operand value, "cop0 0x2000000"
  exit 3
cop0 1 junk
  msg p.s(2) : error: Unexpected text at end of line, "cop0 1 junk"
  exit 3
cop0 y junk
  msg p.s(2) : error: Operand must be a constant, "cop0 y junk"
  exit 3
cop0 $2
  msg p.s(2) : error: Illegal addressing mode, "cop0 $2"
  exit 3
cop0 -1
  msg p.s(2) : error: Illegal operand value, "cop0 -1"
  exit 3
cop0 (1)
  exit 0
  object 420
cop0 y != 1
  msg p.s(2) : error: Operand must be a constant, "cop0 y != 1"
  exit 3
cop0 1,2
  msg p.s(2) : error: Illegal addressing mode, "cop0 1,2"
  exit 3
cop0 y,2
  msg p.s(2) : error: Illegal addressing mode, "cop0 y,2"
  exit 3
cop1 y != -0x8001,$2
  msg p.s(2) : error: Illegal addressing mode, "cop1 y != -0x8001,$2"
  exit 3
cop1 y,$2
  msg p.s(2) : error: Illegal addressing mode, "cop1 y,$2"
  exit 3
cop1 y
  msg p.s(2) : error: Operand must be a constant, "cop1 y"
  exit 3
cop1 1,$2
  msg p.s(2) : error: Illegal addressing mode, "cop1 1,$2"
  exit 3
cop1 x+1
  msg p.s(2) : error: Operand must be a constant, "cop1 x+1"
  exit 3
cop1 0x1ffffff
  exit 0
  object 420
cop1 0x2000000
  msg p.s(2) : error: Illegal operand value, "cop1 0x2000000"
  exit 3
cop1 1 junk
  msg p.s(2) : error: Unexpected text at end of line, "cop1 1 junk"
  exit 3
cop1 y junk
  msg p.s(2) : error: Operand must be a constant, "cop1 y junk"
  exit 3
cop1 $2
  msg p.s(2) : error: Illegal addressing mode, "cop1 $2"
  exit 3
cop1 -1
  msg p.s(2) : error: Illegal operand value, "cop1 -1"
  exit 3
cop1 (1)
  exit 0
  object 420
cop1 y != 1
  msg p.s(2) : error: Operand must be a constant, "cop1 y != 1"
  exit 3
cop1 1,2
  msg p.s(2) : error: Illegal addressing mode, "cop1 1,2"
  exit 3
cop1 y,2
  msg p.s(2) : error: Illegal addressing mode, "cop1 y,2"
  exit 3
cop2 y != -0x8001,$2
  msg p.s(2) : error: Illegal addressing mode, "cop2 y != -0x8001,$2"
  exit 3
cop2 y,$2
  msg p.s(2) : error: Illegal addressing mode, "cop2 y,$2"
  exit 3
cop2 y
  msg p.s(2) : error: Operand must be a constant, "cop2 y"
  exit 3
cop2 1,$2
  msg p.s(2) : error: Illegal addressing mode, "cop2 1,$2"
  exit 3
cop2 x+1
  msg p.s(2) : error: Operand must be a constant, "cop2 x+1"
  exit 3
cop2 0x1ffffff
  exit 0
  object 420
cop2 0x2000000
  msg p.s(2) : error: Illegal operand value, "cop2 0x2000000"
  exit 3
cop2 1 junk
  msg p.s(2) : error: Unexpected text at end of line, "cop2 1 junk"
  exit 3
cop2 y junk
  msg p.s(2) : error: Operand must be a constant, "cop2 y junk"
  exit 3
cop2 $2
  msg p.s(2) : error: Illegal addressing mode, "cop2 $2"
  exit 3
cop2 -1
  msg p.s(2) : error: Illegal operand value, "cop2 -1"
  exit 3
cop2 (1)
  exit 0
  object 420
cop2 y != 1
  msg p.s(2) : error: Operand must be a constant, "cop2 y != 1"
  exit 3
cop2 1,2
  msg p.s(2) : error: Illegal addressing mode, "cop2 1,2"
  exit 3
cop2 y,2
  msg p.s(2) : error: Illegal addressing mode, "cop2 y,2"
  exit 3
c0 y != -0x8001,$2
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 y != -0x8001,$2"
  exit 3
c0 y,$2
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 y,$2"
  exit 3
c0 y
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 y"
  exit 3
c0 1,$2
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 1,$2"
  exit 3
c0 x+1
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 x+1"
  exit 3
c0 0x1ffffff
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 0x1ffffff"
  exit 3
c0 0x2000000
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 0x2000000"
  exit 3
c0 1 junk
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 1 junk"
  exit 3
c0 y junk
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 y junk"
  exit 3
c0 $2
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 $2"
  exit 3
c0 -1
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 -1"
  exit 3
c0 (1)
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 (1)"
  exit 3
c0 y != 1
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 y != 1"
  exit 3
c0 1,2
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 1,2"
  exit 3
c0 y,2
  msg p.s(2) : error: Unrecognised opcode "c0", "c0 y,2"
  exit 3
c2 y != -0x8001,$2
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 y != -0x8001,$2"
  exit 3
c2 y,$2
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 y,$2"
  exit 3
c2 y
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 y"
  exit 3
c2 1,$2
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 1,$2"
  exit 3
c2 x+1
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 x+1"
  exit 3
c2 0x1ffffff
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 0x1ffffff"
  exit 3
c2 0x2000000
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 0x2000000"
  exit 3
c2 1 junk
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 1 junk"
  exit 3
c2 y junk
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 y junk"
  exit 3
c2 $2
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 $2"
  exit 3
c2 -1
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 -1"
  exit 3
c2 (1)
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 (1)"
  exit 3
c2 y != 1
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 y != 1"
  exit 3
c2 1,2
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 1,2"
  exit 3
c2 y,2
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 y,2"
  exit 3
mfpc $2,y,$3
  msg p.s(2) : error: Illegal addressing mode, "mfpc $2,y,$3"
  exit 3
mfpc $2,1,$3
  msg p.s(2) : error: Illegal addressing mode, "mfpc $2,1,$3"
  exit 3
mfpc $2,y != 1,$3
  msg p.s(2) : error: Illegal addressing mode, "mfpc $2,y != 1,$3"
  exit 3
mfpc $2,2
  msg p.s(2) : error: Illegal operand value, "mfpc $2,2"
  exit 3
mtpc $2,y,$3
  msg p.s(2) : error: Illegal addressing mode, "mtpc $2,y,$3"
  exit 3
mtpc $2,1,$3
  msg p.s(2) : error: Illegal addressing mode, "mtpc $2,1,$3"
  exit 3
mtpc $2,y != 1,$3
  msg p.s(2) : error: Illegal addressing mode, "mtpc $2,y != 1,$3"
  exit 3
mtpc $2,2
  msg p.s(2) : error: Illegal operand value, "mtpc $2,2"
  exit 3
mfps $2,y,$3
  msg p.s(2) : error: Illegal addressing mode, "mfps $2,y,$3"
  exit 3
mfps $2,1,$3
  msg p.s(2) : error: Illegal addressing mode, "mfps $2,1,$3"
  exit 3
mfps $2,y != 1,$3
  msg p.s(2) : error: Illegal addressing mode, "mfps $2,y != 1,$3"
  exit 3
mfps $2,2
  msg p.s(2) : error: Illegal operand value, "mfps $2,2"
  exit 3
mtps $2,y,$3
  msg p.s(2) : error: Illegal addressing mode, "mtps $2,y,$3"
  exit 3
mtps $2,1,$3
  msg p.s(2) : error: Illegal addressing mode, "mtps $2,1,$3"
  exit 3
mtps $2,y != 1,$3
  msg p.s(2) : error: Illegal addressing mode, "mtps $2,y != 1,$3"
  exit 3
mtps $2,2
  msg p.s(2) : error: Illegal operand value, "mtps $2,2"
  exit 3
.set noat;tgei $16,foo,0
  exit 0
  object 440
.set noat;tgei $16,foo
  exit 0
  object 440
.set noat;tgei $16,0x12345
  exit 0
  object 420
.set noat;tgei $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tgei $16,foo junk"
  exit 3
.set noat;tgei $16,1
  exit 0
  object 420
.set noat;teqi $16,foo,0
  exit 0
  object 440
.set noat;teqi $16,foo
  exit 0
  object 440
.set noat;teqi $16,0x12345
  exit 0
  object 420
.set noat;teqi $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "teqi $16,foo junk"
  exit 3
.set noat;teqi $16,1
  exit 0
  object 420
.set noat;tlti $16,foo,0
  exit 0
  object 440
.set noat;tlti $16,foo
  exit 0
  object 440
.set noat;tlti $16,0x12345
  exit 0
  object 420
.set noat;tlti $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tlti $16,foo junk"
  exit 3
.set noat;tlti $16,1
  exit 0
  object 420
.set noat;tgeiu $16,foo,0
  exit 0
  object 440
.set noat;tgeiu $16,foo
  exit 0
  object 440
.set noat;tgeiu $16,0x12345
  exit 0
  object 420
.set noat;tgeiu $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tgeiu $16,foo junk"
  exit 3
.set noat;tgeiu $16,1
  exit 0
  object 420
.set noat;tltiu $16,foo,0
  exit 0
  object 440
.set noat;tltiu $16,foo
  exit 0
  object 440
.set noat;tltiu $16,0x12345
  exit 0
  object 420
.set noat;tltiu $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tltiu $16,foo junk"
  exit 3
.set noat;tltiu $16,1
  exit 0
  object 420
.set noat;tnei $16,foo,0
  exit 0
  object 440
.set noat;tnei $16,foo
  exit 0
  object 440
.set noat;tnei $16,0x12345
  exit 0
  object 420
.set noat;tnei $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tnei $16,foo junk"
  exit 3
.set noat;tnei $16,1
  exit 0
  object 420
.set noat;teq $16,foo,0
  exit 0
  object 440
.set noat;teq $16,foo
  exit 0
  object 440
.set noat;teq $16,0x12345
  exit 0
  object 420
.set noat;teq $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "teq $16,foo junk"
  exit 3
.set noat;teq $16,1
  exit 0
  object 420
.set noat;tge $16,foo,0
  exit 0
  object 440
.set noat;tge $16,foo
  exit 0
  object 440
.set noat;tge $16,0x12345
  exit 0
  object 420
.set noat;tge $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tge $16,foo junk"
  exit 3
.set noat;tge $16,1
  exit 0
  object 420
.set noat;tne $16,foo,0
  exit 0
  object 440
.set noat;tne $16,foo
  exit 0
  object 440
.set noat;tne $16,0x12345
  exit 0
  object 420
.set noat;tne $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tne $16,foo junk"
  exit 3
.set noat;tne $16,1
  exit 0
  object 420
.set noat;tlt $16,foo,0
  exit 0
  object 440
.set noat;tlt $16,foo
  exit 0
  object 440
.set noat;tlt $16,0x12345
  exit 0
  object 420
.set noat;tlt $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tlt $16,foo junk"
  exit 3
.set noat;tlt $16,1
  exit 0
  object 420
.set noat;tgeu $16,foo,0
  exit 0
  object 440
.set noat;tgeu $16,foo
  exit 0
  object 440
.set noat;tgeu $16,0x12345
  exit 0
  object 420
.set noat;tgeu $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tgeu $16,foo junk"
  exit 3
.set noat;tgeu $16,1
  exit 0
  object 420
.set noat;tltu $16,foo,0
  exit 0
  object 440
.set noat;tltu $16,foo
  exit 0
  object 440
.set noat;tltu $16,0x12345
  exit 0
  object 420
.set noat;tltu $16,foo junk
  msg p.s(3) : error: Unexpected text at end of line, "tltu $16,foo junk"
  exit 3
.set noat;tltu $16,1
  exit 0
  object 420
.set noat;li $2,foo
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set noat;la $2,foo
  exit 0
  object 508
.set noat;lw $2,foo
  exit 0
  object 508
.set noat;addiu $2,$3,foo
  exit 0
  object 512
.set noat;slti $2,$3,foo
  exit 0
  object 512
.set noat;beq $2,foo,x
  msg p.s(3) : error: Assembler does not have AT register available, "beq $2,foo,x"
  exit 3
.set noat;sw $2,foo
  msg p.s(3) : error: Assembler does not have AT register available, "sw $2,foo"
  exit 3
.set noat;li $2,0x12345
  exit 0
  object 424
.set noat;addu $2,$3,0x12345
  exit 0
  object 428
.set noat;andi $2,$3,foo
  exit 0
  object 512
.set noat;ulw $2,0($3)
  exit 0
  object 424
.set noat;bgt $2,3,x
  msg p.s(3) : error: Assembler does not have AT register available, "bgt $2,3,x"
  exit 3
.set noat;mul $2,$3,4
  msg p.s(3) : error: Assembler does not have AT register available, "mul $2,$3,4"
  exit 3
swc1 $f3,z||1+*2($at) junk
  msg p.s(2) : error: Syntax error in expression, "swc1 $f3,z||1+*2($at) junk"
  exit 3
swc1 $f3,z||1+*2($at)
  msg p.s(2) : error: Syntax error in expression, "swc1 $f3,z||1+*2($at)"
  exit 3
swc1 $f3,1+*2($at)
  msg p.s(2) : error: Unexpected text at end of line, "swc1 $f3,1+*2($at)"
  exit 3
swc1 $f3,1+($at)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
swc1 $f3,(1($at)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "swc1 $f3,(1($at)"
  exit 3
lw $2,1+*2($at)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,1+*2($at)"
  exit 3
lw $2,1+($at)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,(1($at)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,(1($at)"
  exit 3
lw $2,1/0($at)
  msg p.s(2) : error: Division by zero, "lw $2,1/0($at)"
  exit 3
lw $at,1+*2($3)
  msg p.s(2) : warning: Use of AT register, "lw $at,1+*2($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lw $at,1+*2($3)"
  exit 3
lw $at,1+($3)
  msg p.s(2) : warning: Use of AT register, "lw $at,1+($3)"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addu $at,$2,1+
  msg p.s(2) : warning: Use of AT register, "addu $at,$2,1+"
  msg p.s(2) : error: Unexpected end of line in expression, "addu $at,$2,1+"
  exit 3
addu $2,$at,1+
  msg p.s(2) : warning: Use of AT register, "addu $2,$at,1+"
  msg p.s(2) : error: Unexpected end of line in expression, "addu $2,$at,1+"
  exit 3
addiu $2,$at,1+
  msg p.s(2) : warning: Use of AT register, "addiu $2,$at,1+"
  msg p.s(2) : error: Unexpected end of line in expression, "addiu $2,$at,1+"
  exit 3
addiu $at,$2,1/0
  msg p.s(2) : warning: Use of AT register, "addiu $at,$2,1/0"
  msg p.s(2) : error: Division by zero, "addiu $at,$2,1/0"
  exit 3
add $1 x,$2,$3
  msg p.s(2) : warning: Use of AT register, "add $1 x,$2,$3"
  msg p.s(2) : error: Illegal addressing mode, "add $1 x,$2,$3"
  exit 3
lw $2,1+($at) junk
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,1+($at) junk"
  exit 3
lw $2,x||1+*2($at)
  msg p.s(2) : error: Syntax error in expression, "lw $2,x||1+*2($at)"
  exit 3
lw $2,x||1($at)
  msg p.s(2) : error: Syntax error in expression, "lw $2,x||1($at)"
  exit 3
lw $2,1 junk($at)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,1 junk($at)"
  exit 3
lw $at,4($3) junk
  msg p.s(2) : warning: Use of AT register, "lw $at,4($3) junk"
  msg p.s(2) : error: Unexpected text at end of line, "lw $at,4($3) junk"
  exit 3
lw $2,4($at) junk
  msg p.s(2) : warning: Use of AT register, "lw $2,4($at) junk"
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4($at) junk"
  exit 3
sw $at,1+($3)
  msg p.s(2) : warning: Use of AT register, "sw $at,1+($3)"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,1+*2($1)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,1+*2($1)"
  exit 3
lw $2,%lo(1+)($at)
  msg p.s(2) : error: Syntax error in expression, "lw $2,%lo(1+)($at)"
  exit 3
addiu $2,$3,($at)
  msg p.s(2) : warning: Use of AT register, "addiu $2,$3,($at)"
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$3,($at)"
  exit 3
li $2,($1)
  msg p.s(2) : warning: Use of AT register, "li $2,($1)"
  msg p.s(2) : error: Illegal addressing mode, "li $2,($1)"
  exit 3
addu $2,$3,($at)
  msg p.s(2) : warning: Use of AT register, "addu $2,$3,($at)"
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$3,($at)"
  exit 3
lw $2,($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,($at)"
  exit 0
  object 420
lw $2,(($at))
  msg p.s(2) : warning: Use of AT register, "lw $2,(($at))"
  exit 0
  object 420
lw $2,4+($at)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,4 ($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,4 ($at)"
  exit 0
  object 420
lw $2,x($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,x($at)"
  exit 0
  object 508
lw $2,x+1($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,x+1($at)"
  exit 0
  object 508
lw $2,%lo(x)($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,%lo(x)($at)"
  exit 0
  object 492
lwc1 $5,4($at)
  msg p.s(2) : warning: Use of AT register, "lwc1 $5,4($at)"
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,4($at)"
  exit 3
lwc1 $f5,4($at)
  msg p.s(2) : warning: Use of AT register, "lwc1 $f5,4($at)"
  exit 0
  object 420
lw $2,4($at
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($at"
  exit 3
lw $2,4($at,$3)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($at,$3)"
  exit 3
lw $2,4($at)($3)
  msg p.s(2) : warning: Use of AT register, "lw $2,4($at)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4($at)($3)"
  exit 3
lw $2,4($3)($at)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4($3)($at)"
  exit 3
lw $2,4($at x)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($at x)"
  exit 3
cache 1,4($at)
  msg p.s(2) : warning: Use of AT register, "cache 1,4($at)"
  exit 0
  object 420
pref 1,4($at)
  msg p.s(2) : warning: Use of AT register, "pref 1,4($at)"
  exit 0
  object 420
lw $2,0x12345($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,0x12345($at)"
  exit 0
  object 428
lw $2,x||1
  msg p.s(2) : error: Syntax error in expression, "lw $2,x||1"
  exit 3
j ($at)
  msg p.s(2) : warning: Use of AT register, "j ($at)"
  msg p.s(2) : error: Illegal addressing mode, "j ($at)"
  exit 3
jr ($at)
  msg p.s(2) : warning: Use of AT register, "jr ($at)"
  msg p.s(2) : error: Illegal addressing mode, "jr ($at)"
  exit 3
lw $at,4($at)
  msg p.s(2) : warning: Use of AT register, "lw $at,4($at)"
  msg p.s(2) : warning: Use of AT register, "lw $at,4($at)"
  exit 0
  object 420
lw $2,1-($at)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,-($at)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,~($at)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,4*(1)($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,4*(1)($at)"
  exit 0
  object 420
lw $2,(4)($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,(4)($at)"
  exit 0
  object 420
sw $2,(4)+1($at)
  msg p.s(2) : warning: Use of AT register, "sw $2,(4)+1($at)"
  exit 0
  object 420
lw $2,1+1($at) junk
  msg p.s(2) : warning: Use of AT register, "lw $2,1+1($at) junk"
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,1+1($at) junk"
  exit 3
lw $2,'a'($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,'a'($at)"
  exit 0
  object 420
lw $2,1.5($at)
  msg p.s(2) : warning: Use of AT register, "lw $2,1.5($at)"
  exit 0
  object 420
lqc2 $vf1,4($at)
  msg p.s(2) : warning: Use of AT register, "lqc2 $vf1,4($at)"
  exit 0
  object 420
sqc2 $vf1,1+($at)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lq $2,4($at)
  msg p.s(2) : warning: Use of AT register, "lq $2,4($at)"
  exit 0
  object 420
bgezl $20,x x;ble $29,$26,L1
  msg p.s(2) : error: Unexpected text at end of line, "bgezl $20,x x"
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ble $29,$26,L1"
  exit 3
bgezl $20,x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bgezl $20,x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
bgezl $20,x x;nop
  msg p.s(2) : error: Unexpected text at end of line, "bgezl $20,x x"
  exit 3
beq $2,$3,x x;la $2,y
  msg p.s(2) : error: Unexpected text at end of line, "beq $2,$3,x x"
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,y"
  exit 3
beq $2,$3;b L1
  msg p.s(2) : error: Illegal addressing mode, "beq $2,$3"
  exit 3
beq $2;b L1
  msg p.s(2) : error: Illegal addressing mode, "beq $2"
  exit 3
beq $2,$3,x,y;b L1
  msg p.s(2) : error: Illegal addressing mode, "beq $2,$3,x,y"
  exit 3
b x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
j x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "j x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
jal x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "jal x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
jr $2 x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "jr $2 x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
jalr $2 x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "jalr $2 x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
beql $2,$3,x x;li $2,0x12345
  msg p.s(2) : error: Unexpected text at end of line, "beql $2,$3,x x"
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,0x12345"
  exit 3
bgezl $20,1/0;b L1
  msg p.s(2) : error: Division by zero, "bgezl $20,1/0"
  exit 3
bgezl $20,x+;b L1
  msg p.s(2) : error: Unexpected end of line in expression, "bgezl $20,x+"
  exit 3
bgezl $40,x;b L1
  msg p.s(2) : error: Illegal addressing mode, "bgezl $40,x"
  exit 3
bgezl $20,x x;.word 1;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bgezl $20,x x"
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
blt $2,$3,x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "blt $2,$3,x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
bgt $2,3,x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bgt $2,3,x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
beqz $2,x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "beqz $2,x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
bc1t x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bc1t x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
bc0f x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bc0f x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
bgezl $20,x x;.asciiz "abc";ble $29,$26,L1;.ascii "\x41"
  msg p.s(2) : error: Unexpected text at end of line, "bgezl $20,x x"
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "ble $29,$26,L1"
  exit 3
bnel $2,$3,x x;nop;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bnel $2,$3,x x"
  exit 3
b x x;b y y;b L1
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b y y"
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
.set reorder;b x x;b L1
  msg p.s(3) : error: Unexpected text at end of line, "b x x"
  exit 3
b L1;nop x;b L2
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  exit 3
b x x;nop x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  exit 3
b x x;addu $2 x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  msg p.s(3) : error: Illegal addressing mode, "addu $2 x"
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
b L1;addu $2,$3;b L2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
b x x;x:;b L1
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
b x x;.set reorder;b L1
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
beq $2,$3,x x;syscall;b L1
  msg p.s(2) : error: Unexpected text at end of line, "beq $2,$3,x x"
  exit 3
b x x
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  exit 3
b x x;li $2,4
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  exit 3
bal x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bal x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
bgezal $2,x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bgezal $2,x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
bgezall $2,x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "bgezall $2,x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
jalr $2,$3 x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "jalr $2,$3 x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
j $2 x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "j $2 x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
beq $2,4,x x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "beq $2,4,x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
beq $2,x x;b L1
  msg p.s(2) : error: Illegal addressing mode, "beq $2,x x"
  exit 3
b	x	x;b L1
  msg p.s(2) : error: Unexpected text at end of line, "b x x"
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b L1"
  exit 3
