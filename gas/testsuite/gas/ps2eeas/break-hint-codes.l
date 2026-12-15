break x
  msg p.s(2) : error: Operand must be a constant, "break x"
  exit 3
break 0xfffff,x
  msg p.s(2) : error: Operand must be a constant, "break 0xfffff,x"
  exit 3
break 1,x
  msg p.s(2) : error: Operand must be a constant, "break 1,x"
  exit 3
break x,1
  msg p.s(2) : error: Operand must be a constant, "break x,1"
  exit 3
break x,y
  msg p.s(2) : error: Operand must be a constant, "break x,y"
  exit 3
break 0x3ff,x
  msg p.s(2) : error: Operand must be a constant, "break 0x3ff,x"
  exit 3
break 0x400,x
  msg p.s(2) : error: Operand must be a constant, "break 0x400,x"
  exit 3
break 0x400,1
  msg p.s(2) : error: Illegal operand value, "break 0x400,1"
  exit 3
break 1,0x400
  exit 0
  object 420
break 1,0x3ff
  exit 0
  object 420
break 1,1+x
  msg p.s(2) : error: Operand must be a constant, "break 1,1+x"
  exit 3
break 0xfffff,1
  msg p.s(2) : error: Illegal operand value, "break 0xfffff,1"
  exit 3
break 0x100000
  msg p.s(2) : error: Illegal operand value, "break 0x100000"
  exit 3
break -1
  msg p.s(2) : error: Value out of range, "break -1"
  exit 3
break 1,-1
  msg p.s(2) : error: Value out of range, "break 1,-1"
  exit 3
break x+1
  msg p.s(2) : error: Operand must be a constant, "break x+1"
  exit 3
break 1,(x)
  msg p.s(2) : error: Operand must be a constant, "break 1,(x)"
  exit 3
break 1,$3
  msg p.s(2) : error: Illegal addressing mode, "break 1,$3"
  exit 3
break $3
  msg p.s(2) : error: Illegal addressing mode, "break $3"
  exit 3
break 1,
  msg p.s(2) : error: Unexpected end of line in expression, "break 1,"
  exit 3
break ,1
  msg p.s(2) : error: Syntax error in expression, "break ,1"
  exit 3
break 1,2,3
  msg p.s(2) : error: Illegal addressing mode, "break 1,2,3"
  exit 3
break 1.5
  exit 0
  object 420
break 1,1.5
  exit 0
  object 420
break 0xfffff,%hi(x)
  msg p.s(2) : error: Operand must be a constant, "break 0xfffff,%hi(x)"
  exit 3
break %lo(x)
  msg p.s(2) : error: Operand must be a constant, "break %lo(x)"
  exit 3
sdbbp x
  msg p.s(2) : error: Unrecognised opcode "sdbbp", "sdbbp x"
  exit 3
sdbbp 1,x
  msg p.s(2) : error: Unrecognised opcode "sdbbp", "sdbbp 1,x"
  exit 3
sdbbp 0xfffff,x
  msg p.s(2) : error: Unrecognised opcode "sdbbp", "sdbbp 0xfffff,x"
  exit 3
sdbbp 0x100000
  msg p.s(2) : error: Unrecognised opcode "sdbbp", "sdbbp 0x100000"
  exit 3
syscall x
  msg p.s(2) : error: Operand must be a constant, "syscall x"
  exit 3
syscall 0xfffff,x
  msg p.s(2) : error: Illegal addressing mode, "syscall 0xfffff,x"
  exit 3
syscall 1,x
  msg p.s(2) : error: Illegal addressing mode, "syscall 1,x"
  exit 3
syscall 0x100000
  msg p.s(2) : error: Illegal operand value, "syscall 0x100000"
  exit 3
break 1,x;x=1
  msg p.s(2) : error: Operand must be a constant, "break 1,x"
  exit 3
break x;x=1
  msg p.s(2) : error: Operand must be a constant, "break x"
  exit 3
x=1;break 1,x
  exit 0
  object 420
x=1;break x
  exit 0
  object 420
x=1;break x,x
  exit 0
  object 420
break 1,x-x
  msg p.s(2) : error: Operand must be a constant, "break 1,x-x"
  exit 3
break 1f;1:
  msg p.s(2) : error: Operand must be a constant, "break 1f"
  exit 3
break 1,1f;1:
  msg p.s(2) : error: Operand must be a constant, "break 1,1f"
  exit 3
break 0xfffff,'a'
  msg p.s(2) : error: Illegal operand value, "break 0xfffff,'a'"
  exit 3
break 'abcdefghi'
  msg p.s(2) : error: Value out of range, "break 'abcdefghi'"
  exit 3
teq $2,$3,x
  msg p.s(2) : error: Code must be a constant, "teq $2,$3,x"
  exit 3
teq $2,$3,0x400
  msg p.s(2) : error: Illegal operand value, "teq $2,$3,0x400"
  exit 3
tge $2,$3,x
  msg p.s(2) : error: Code must be a constant, "tge $2,$3,x"
  exit 3
break -1,x
  msg p.s(2) : error: Operand must be a constant, "break -1,x"
  exit 3
break 0x100000000,x
  msg p.s(2) : error: Operand must be a constant, "break 0x100000000,x"
  exit 3
break 0x400,0x100000
  msg p.s(2) : error: Illegal operand value, "break 0x400,0x100000"
  exit 3
break 0x400,-1
  msg p.s(2) : error: Value out of range, "break 0x400,-1"
  exit 3
break 0x400,$3
  msg p.s(2) : error: Illegal addressing mode, "break 0x400,$3"
  exit 3
break 0x400,
  msg p.s(2) : error: Unexpected end of line in expression, "break 0x400,"
  exit 3
break 0x400,1,2
  msg p.s(2) : error: Illegal addressing mode, "break 0x400,1,2"
  exit 3
break 0x400,0x100000000
  msg p.s(2) : error: Value out of range, "break 0x400,0x100000000"
  exit 3
break -1,0x100000
  msg p.s(2) : error: Value out of range, "break -1,0x100000"
  exit 3
break -1,-1
  msg p.s(2) : error: Value out of range, "break -1,-1"
  exit 3
break x,-1
  msg p.s(2) : error: Operand must be a constant, "break x,-1"
  exit 3
break x,0x100000
  msg p.s(2) : error: Operand must be a constant, "break x,0x100000"
  exit 3
break 0x100000,x
  msg p.s(2) : error: Operand must be a constant, "break 0x100000,x"
  exit 3
break 0x100000,1
  msg p.s(2) : error: Illegal operand value, "break 0x100000,1"
  exit 3
break 0x400 ,x
  msg p.s(2) : error: Operand must be a constant, "break 0x400 ,x"
  exit 3
break 0x400,x+
  msg p.s(2) : error: Unexpected end of line in expression, "break 0x400,x+"
  exit 3
break 0x400,1x
  msg p.s(2) : error: Illegal operand value, "break 0x400,1x"
  exit 3
break 0x400,'abcdefghi'
  msg p.s(2) : error: Value out of range, "break 0x400,'abcdefghi'"
  exit 3
break 0x400,1.5
  msg p.s(2) : error: Illegal operand value, "break 0x400,1.5"
  exit 3
break 0x400,%lo(x)
  msg p.s(2) : error: Operand must be a constant, "break 0x400,%lo(x)"
  exit 3
break 1.5e10,x
  msg p.s(2) : error: Operand must be a constant, "break 1.5e10,x"
  exit 3
break 0x400,x;x=1
  msg p.s(2) : error: Operand must be a constant, "break 0x400,x"
  exit 3
pref x,0($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,0($3)"
  exit 3
pref x,0xffff($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,0xffff($3)"
  exit 3
pref x,0x8000($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,0x8000($3)"
  exit 3
pref x,0x7fff($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,0x7fff($3)"
  exit 3
pref x,-32769($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,-32769($3)"
  exit 3
pref x,0x10000($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,0x10000($3)"
  exit 3
pref x,0x100000000($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,0x100000000($3)"
  exit 3
pref 32,0xffff($3)
  msg p.s(2) : error: Hint code out of range, "pref 32,0xffff($3)"
  exit 3
pref -1,0xffff($3)
  msg p.s(2) : error: Value out of range, "pref -1,0xffff($3)"
  exit 3
pref 0x100000000,0xffff($3)
  msg p.s(2) : error: Value out of range, "pref 0x100000000,0xffff($3)"
  exit 3
pref 31,0xffff($3)
  msg p.s(2) : error: Value out of range, "pref 31,0xffff($3)"
  exit 3
pref x,y($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,y($3)"
  exit 3
pref 32,y($3)
  msg p.s(2) : error: Hint code out of range, "pref 32,y($3)"
  exit 3
pref x,y
  msg p.s(2) : error: Illegal addressing mode, "pref x,y"
  exit 3
pref 32,0xffff
  msg p.s(2) : error: Illegal addressing mode, "pref 32,0xffff"
  exit 3
pref x,0xffff
  msg p.s(2) : error: Illegal addressing mode, "pref x,0xffff"
  exit 3
pref x,($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,($3)"
  exit 3
pref x,%lo(y)($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,%lo(y)($3)"
  exit 3
pref x,%hi(y)($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,%hi(y)($3)"
  exit 3
pref x,1.5e10($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,1.5e10($3)"
  exit 3
pref x,'abcdefghi'($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,'abcdefghi'($3)"
  exit 3
pref x,0xffff($3)x
  msg p.s(2) : error: Hint code must be a constant, "pref x,0xffff($3)x"
  exit 3
pref x,0xffff($33)
  msg p.s(2) : error: Error in base register specification, "pref x,0xffff($33)"
  exit 3
pref x,0xffff(x)
  msg p.s(2) : error: Error in base register specification, "pref x,0xffff(x)"
  exit 3
cache x,0xffff($3)
  msg p.s(2) : error: Operand must be a constant, "cache x,0xffff($3)"
  exit 3
cache 32,0xffff($3)
  msg p.s(2) : error: Value out of range, "cache 32,0xffff($3)"
  exit 3
cache x,0($3)
  msg p.s(2) : error: Operand must be a constant, "cache x,0($3)"
  exit 3
cache x,y($3)
  msg p.s(2) : error: Operand must be a constant, "cache x,y($3)"
  exit 3
cache -1,0xffff($3)
  msg p.s(2) : error: Value out of range, "cache -1,0xffff($3)"
  exit 3
cache 32,0x8000($3)
  msg p.s(2) : error: Value out of range, "cache 32,0x8000($3)"
  exit 3
cache 0x100000000,0x8000($3)
  msg p.s(2) : error: Value out of range, "cache 0x100000000,0x8000($3)"
  exit 3
pref 32,0x8000($3)
  msg p.s(2) : error: Hint code out of range, "pref 32,0x8000($3)"
  exit 3
pref 0x100000000,0x8000($3)
  msg p.s(2) : error: Value out of range, "pref 0x100000000,0x8000($3)"
  exit 3
pref -1,0x8000($3)
  msg p.s(2) : error: Value out of range, "pref -1,0x8000($3)"
  exit 3
pref 1.5,0x8000($3)
  msg p.s(2) : error: Value out of range, "pref 1.5,0x8000($3)"
  exit 3
pref x,0x8000($3);x=1
  msg p.s(2) : error: Hint code must be a constant, "pref x,0x8000($3)"
  exit 3
pref 1,0x8000($3)
  msg p.s(2) : error: Value out of range, "pref 1,0x8000($3)"
  exit 3
cache 1,0x8000($3)
  msg p.s(2) : error: Value out of range, "cache 1,0x8000($3)"
  exit 3
pref 1,%hi(y)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 32,%hi(y)($3)
  msg p.s(2) : error: Hint code out of range, "pref 32,%hi(y)($3)"
  exit 3
pref -1,%hi(y)($3)
  msg p.s(2) : error: Value out of range, "pref -1,%hi(y)($3)"
  exit 3
pref 1,%hi(0x12345678)($3)
  exit 0
  object 420
pref x,%hi(0x12345678)($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,%hi(0x12345678)($3)"
  exit 3
pref 1,%hi(y)
  msg p.s(2) : error: Illegal addressing mode, "pref 1,%hi(y)"
  exit 3
pref 1,%lo(y)
  msg p.s(2) : error: Illegal addressing mode, "pref 1,%lo(y)"
  exit 3
pref 1,0xffff($3)x
  msg p.s(2) : error: Value out of range, "pref 1,0xffff($3)x"
  exit 3
pref 32,0xffff($3)x
  msg p.s(2) : error: Hint code out of range, "pref 32,0xffff($3)x"
  exit 3
cache 1,0xffff($3)x
  msg p.s(2) : error: Value out of range, "cache 1,0xffff($3)x"
  exit 3
cache x,0xffff($3)x
  msg p.s(2) : error: Operand must be a constant, "cache x,0xffff($3)x"
  exit 3
cache 1,%hi(y)($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,%hi(y)($3)"
  exit 3
cache x,%hi(y)($3)
  msg p.s(2) : error: Operand must be a constant, "cache x,%hi(y)($3)"
  exit 3
cache 1,%lo(y)($3)
  msg p.s(2) : error: Operand must be a constant, "cache 1,%lo(y)($3)"
  exit 3
cache 32,y($3)
  msg p.s(2) : error: Operand must be a constant, "cache 32,y($3)"
  exit 3
cache x,1($3)x
  msg p.s(2) : error: Operand must be a constant, "cache x,1($3)x"
  exit 3
pref x,1($3)x
  msg p.s(2) : error: Hint code must be a constant, "pref x,1($3)x"
  exit 3
pref 1,%hi(y)+1($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(y)($3);y=4
  exit 0
  object 420
pref 1,-0x8000($3)
  exit 0
  object 420
pref 1,-0x8001($3)
  exit 0
  object 420
pref 1,-0x18000($3)
  msg p.s(2) : error: Value out of range, "pref 1,-0x18000($3)"
  exit 3
pref x,-0x18000($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x,-0x18000($3)"
  exit 3
pref 32,0x18000($3)
  msg p.s(2) : error: Hint code out of range, "pref 32,0x18000($3)"
  exit 3
pref 1,0x18000($3)
  msg p.s(2) : error: Value out of range, "pref 1,0x18000($3)"
  exit 3
.set nomacro;pref 1,%hi(y)($3)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;pref x,%hi(y)($3)
  msg p.s(3) : error: Hint code must be a constant, "pref x,%hi(y)($3)"
  exit 3
pref 1,%hi(y)($3);y=0x12348678
  exit 0
  object 420
pref 1,%hi(y)($3);y=0x8000
  exit 0
  object 420
pref 1,%hi(y)($3);y=L;L:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(L)($3);L:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
L:;pref 1,%hi(L)($3)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(y+1)($3);y=0x12348678
  exit 0
  object 420
pref 1,%hi(y*2)($3);y=0x12348678
  exit 0
  object 420
pref 1,%hi(y*2)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(%lo(y))($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(y)($3);.globl y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(y)($3);.comm y,4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm y,4;pref 1,%hi(y)($3)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%lo(y)($3);y=0x12348678
  exit 0
  object 420
pref 1,%lo(y)($3)
  exit 0
  object 492
pref 1,%lo(L)($3);L:
  exit 0
  object 492
pref 1,%hi(y)($3);y=0x123456789
  exit 0
  object 420
pref 1,%hi(y)($3);y=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
pref 1,%hi(y)($3);y=$3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 31,%hi(y)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(y)($3)x
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,%hi(y)($3)x"
  exit 3
pref 1,%hi(y) ($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
pref 1,%hi(y),($3)
  msg p.s(2) : error: Illegal addressing mode, "pref 1,%hi(y),($3)"
  exit 3
cache 1,%hi(0x12348678)($3)
  exit 0
  object 420
