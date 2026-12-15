cache 1,x($3)($4)
  msg p.s(2) : error: Operand must be a constant, "cache 1,x($3)($4)"
  exit 3
cache 1,(x)($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,(x)($3)"
  exit 3
cache 1,4($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,4($3)($4)"
  exit 3
cache 1,(4)($3)
  exit 0
  object 420
cache 1,(4)
  msg p.s(2) : error: Illegal addressing mode, "cache 1,(4)"
  exit 3
cache 1,(x)
  msg p.s(2) : error: Illegal addressing mode, "cache 1,(x)"
  exit 3
cache 1,x
  msg p.s(2) : error: Illegal addressing mode, "cache 1,x"
  exit 3
cache 1,4
  msg p.s(2) : error: Illegal addressing mode, "cache 1,4"
  exit 3
cache 1,x($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,x($3)"
  exit 3
cache 1,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,($3)($4)"
  exit 3
cache 1,x+4($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,x+4($3)"
  exit 3
cache 1,%lo(x)($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,%lo(x)($3)"
  exit 3
cache 1,(x+4)($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,(x+4)($3)"
  exit 3
cache 1,((x))($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,((x))($3)"
  exit 3
cache 1,($3)
  exit 0
  object 420
cache 1,4($3)x
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,4($3)x"
  exit 3
cache 1,x($3)x
  msg p.s(2) : error: Operand must be a constant, "cache 1,x($3)x"
  exit 3
pref 1,x($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,x($3)($4)"
  exit 3
pref 1,(x)($3)
  exit 0
  object 492
pref 1,4($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,4($3)($4)"
  exit 3
pref 1,(4)($3)
  exit 0
  object 420
pref 1,(4)
  msg p.s(2) : error: Illegal addressing mode, "pref 1,(4)"
  exit 3
pref 1,(x)
  msg p.s(2) : error: Illegal addressing mode, "pref 1,(x)"
  exit 3
pref 1,x
  msg p.s(2) : error: Illegal addressing mode, "pref 1,x"
  exit 3
pref 1,x($3)
  exit 0
  object 492
pref 1,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,($3)($4)"
  exit 3
pref 1,(x+4)($3)
  exit 0
  object 492
pref 1,((x))($3)
  exit 0
  object 492
pref 1,%lo(x)($3)
  exit 0
  object 492
pref 1,(y)($3);y=8
  exit 0
  object 420
pref 1,(x)($3);x:
  exit 0
  object 492
lw $2,x($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,x($3)($4)"
  exit 3
lw $2,(x)($3)
  exit 0
  object 508
lw $2,(4)($3)
  exit 0
  object 420
lw $2,4($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4($3)($4)"
  exit 3
sw $2,(x)($3)
  exit 0
  object 508
lq $2,(x)($3)
  exit 0
  object 508
lwc1 $f2,(x)($3)
  exit 0
  object 508
ld $2,(x)($3)
  exit 0
  object 508
cache 1,0x12345($3)
  msg p.s(2) : error: Value out of range, "cache 1,0x12345($3)"
  exit 3
cache 1,0x8000($3)
  msg p.s(2) : error: Value out of range, "cache 1,0x8000($3)"
  exit 3
cache 1,-0x8001($3)
  msg p.s(2) : error: Value out of range, "cache 1,-0x8001($3)"
  exit 3
cache 1,0xffff($3)
  msg p.s(2) : error: Value out of range, "cache 1,0xffff($3)"
  exit 3
cache 1,x-y($3);x:;y:
  msg p.s(2) : error: Operand must be a constant, "cache 1,x-y($3)"
  exit 3
cache 1,y-x($3);x:;nop;y:
  msg p.s(2) : error: Operand must be a constant, "cache 1,y-x($3)"
  exit 3
cache 1,y($3);y=4
  msg p.s(2) : error: Operand must be a constant, "cache 1,y($3)"
  exit 3
cache 1,1.5($3)
  exit 0
  object 420
cache 1,4 ($3)
  exit 0
  object 420
cache 1,x ($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,x ($3)"
  exit 3
cache 1,%hi(x)($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,%hi(x)($3)"
  exit 3
cache 1,%hi(0x12345)($3)
  exit 0
  object 420
pref 1,4 ($3)
  exit 0
  object 420
pref 1,x ($3)
  exit 0
  object 492
pref 1,-1($3)
  exit 0
  object 420
pref 1,0x8000($3)
  msg p.s(2) : error: Value out of range, "pref 1,0x8000($3)"
  exit 3
pref 1,1.5($3)
  exit 0
  object 420
pref 1,y-x($3);x:;nop;y:
  exit 0
  object 460
pref 1,%hi(0x12345)($3)
  exit 0
  object 420
pref 1,%lo(0x12345)($3)
  exit 0
  object 420
pref 1,x*2($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,($3)
  exit 0
  object 420
pref 1,x($0)
  exit 0
  object 492
pref 1,x($at)
  msg p.s(2) : warning: Use of AT register, "pref 1,x($at)"
  exit 0
  object 492
pref 1,x(4)
  msg p.s(2) : error: Error in base register specification, "pref 1,x(4)"
  exit 3
cache 1,x(4)
  msg p.s(2) : error: Error in base register specification, "cache 1,x(4)"
  exit 3
pref 1,($3)x
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,($3)x"
  exit 3
cache 1,($3)x
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,($3)x"
  exit 3
cache 1,u-v($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,u-v($3)"
  exit 3
pref 1,u-v($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,x($3);.set nomacro
  exit 0
  object 492
.set nomacro;pref 1,x($3)
  exit 0
  object 492
.set nomacro;cache 1,x($3)
  msg p.s(3) : error: Operand must be a constant, "cache 1,x($3)"
  exit 3
pref 1,0x10000($3)
  exit 0
  object 420
pref 1,0xffff($3)
  msg p.s(2) : error: Value out of range, "pref 1,0xffff($3)"
  exit 3
pref 1,0x18000($3)
  msg p.s(2) : error: Value out of range, "pref 1,0x18000($3)"
  exit 3
pref 1,0x17fff($3)
  exit 0
  object 420
pref 1,-0x8001($3)
  exit 0
  object 420
pref 1,-0x10000($3)
  exit 0
  object 420
pref 1,-0x18000($3)
  msg p.s(2) : error: Value out of range, "pref 1,-0x18000($3)"
  exit 3
pref 1,0x7fffffff($3)
  msg p.s(2) : error: Value out of range, "pref 1,0x7fffffff($3)"
  exit 3
pref 1,0x80000000($3)
  exit 0
  object 420
pref 1,0xffff8000($3)
  exit 0
  object 420
pref 1,0x12345678($3)
  exit 0
  object 420
pref 1,%lo(x*2)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%lo(y-x)($3);x:;nop;y:
  exit 0
  object 460
pref 1,%lo(u-v)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,x+0x12345($3)
  exit 0
  object 492
pref 1,%lo(x+0x12345)($3)
  exit 0
  object 492
pref 1,y($3);y=0x8000
  exit 0
  object 420
pref 1,y($3);y=0x18000
  exit 0
  object 420
lw $2,x($3)
  exit 0
  object 508
.set nomacro;lw $2,x($3)
  exit 0
  object 492
.set nomacro;lw $2,0x12345($3)
  msg p.s(3) : error: Value out of range, "lw $2,0x12345($3)"
  exit 3
.set nomacro;lw $2,0x8000($3)
  msg p.s(3) : error: Value out of range, "lw $2,0x8000($3)"
  exit 3
