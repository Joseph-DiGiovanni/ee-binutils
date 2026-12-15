.float x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float .5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float -.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float 1+1
  exit 0
  object 420
.float 2*3
  exit 0
  object 420
.float (1)
  exit 0
  object 420
.float 1.5+1
  exit 0
  object 420
.float 3/2
  exit 0
  object 420
.float 7/2.0
  exit 0
  object 420
.float -(1.5)
  exit 0
  object 420
.float ~1
  exit 0
  object 420
.float 1<<2
  exit 0
  object 420
.float 5%3
  exit 0
  object 420
.float 5.5%3
  msg p.s(2) : error: Can't use remainder operator with floating point operands, ".float 5.5%3"
  exit 3
.float 2.5|1
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".float 2.5|1"
  exit 3
.float 1.5&1
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".float 1.5&1"
  exit 3
.float 2.5<<1
  msg p.s(2) : error: Can only shift integer values, ".float 2.5<<1"
  exit 3
.float (1.5+1)*2
  exit 0
  object 420
.float 1<2
  exit 0
  object 420
.float 0x10
  exit 0
  object 420
.float 0xffffffff
  exit 0
  object 420
.float 1e3
  exit 0
  object 420
.float 1.e3
  exit 0
  object 420
.float 1e-3
  exit 0
  object 420
.float 1.5e
  msg p.s(2) : error: Unexpected text at end of line, ".float 1.5e"
  exit 3
.float 1.5x
  msg p.s(2) : error: Unexpected text at end of line, ".float 1.5x"
  exit 3
.float 1.5 2
  msg p.s(2) : error: Unexpected text at end of line, ".float 1.5 2"
  exit 3
.float !0
  exit 0
  object 420
.float "a"
  exit 0
  object 420
.float 'a'
  exit 0
  object 420
.float %101
  exit 0
  object 420
.float 1 + 1
  exit 0
  object 420
.float 1/0
  msg p.s(2) : error: Division by zero, ".float 1/0"
  exit 3
.float 1.0/0
  msg p.s(2) : error: Division by zero, ".float 1.0/0"
  exit 3
.float 1e40
  exit 0
  object 420
.float 1e-40
  exit 0
  object 420
.float 1e-50
  exit 0
  object 420
.float 10000000000
  exit 0
  object 420
.float 0.1+0.2
  exit 0
  object 420
.float 65536*65536
  exit 0
  object 420
.float 4294967296
  exit 0
  object 420
.float x+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float -x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float 1,x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float x,1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float y;y=3
  exit 0
  object 420
.float y+0.5;y=3
  exit 0
  object 420
.float y*2;y=1.5
  exit 0
  object 420
.float y;y=x+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
y=1.5;.float y*2
  exit 0
  object 420
y=2.5;y=y+1;.float y
  exit 0
  object 420
.equ y,1.5;.float y
  exit 0
  object 420
y=x+1.5
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.double x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.double .5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.double 1.0/3
  exit 0
  object 428
.double 0.1+0.2
  exit 0
  object 428
.double 1e400
  exit 0
  object 428
.double 1e-320
  exit 0
  object 428
.double y;y=x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.float
  msg p.s(2) : error: Unexpected end of line in expression, ".float"
  exit 3
.float 1,
  msg p.s(2) : error: Unexpected end of line in expression, ".float 1,"
  exit 3
.word 1.5
  exit 0
  object 420
.word 2.5+1
  exit 0
  object 420
.word -1.5
  exit 0
  object 420
.word 3.9
  exit 0
  object 420
.word -3.9
  exit 0
  object 420
.word 0.5
  exit 0
  object 420
.byte 1.5
  exit 0
  object 420
.half 2.7
  exit 0
  object 420
.dword 1.5
  exit 0
  object 428
.word 1e10
  msg p.s(2) : error: Value out of range, ".word 1e10"
  exit 3
.word 1.
  exit 0
  object 420
.word 1.e
  msg p.s(2) : error: Unexpected text at end of line, ".word 1.e"
  exit 3
.word 1e
  msg p.s(2) : error: Unexpected text at end of line, ".word 1e"
  exit 3
.word 0x1.5
  msg p.s(2) : error: Unexpected text at end of line, ".word 0x1.5"
  exit 3
.word 1.5.5
  msg p.s(2) : error: Unexpected text at end of line, ".word 1.5.5"
  exit 3
.word 08.5
  exit 0
  object 420
.word 07.5
  exit 0
  object 420
.word 1E-1
  exit 0
  object 420
.word x+1.5
  exit 0
  object 492
.word y;y=1.5
  exit 0
  object 420
y=1.5;.word y
  exit 0
  object 420
li $2,1.5
  exit 0
  object 420
addiu $2,$3,1.5
  exit 0
  object 420
lw $2,1.5($3)
  exit 0
  object 420
.space 1.5
  msg p.s(2) : error: Constant integer expression required, ".space 1.5"
  exit 3
.align 1.5
  msg p.s(2) : error: Constant integer expression required, ".align 1.5"
  exit 3
.lcomm x,1.5
  msg p.s(2) : error: Constant integer expression required, ".lcomm x,1.5"
  exit 3
.comm x,1.5
  msg p.s(2) : error: Constant integer expression required, ".comm x,1.5"
  exit 3
.size x,1.5
  msg p.s(2) : error: Constant integer expression required, ".size x,1.5"
  exit 3
.space 2,1.5
  exit 0
  object 420
