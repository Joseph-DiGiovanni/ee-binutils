j 0
  exit 0
  object 424
j 1
  exit 0
  object 424
j 2
  exit 0
  object 424
j 3
  exit 0
  object 424
j 4
  exit 0
  object 424
j 5
  exit 0
  object 424
j 8
  exit 0
  object 424
j 1.5
  msg p.s(2) : error: Operand out of range, "j 1.5"
  exit 3
j 4.0
  msg p.s(2) : error: Operand out of range, "j 4.0"
  exit 3
j "a"
  exit 0
  object 424
j -1
  exit 0
  object 444
j -2
  exit 0
  object 440
j -3
  exit 0
  object 436
j -4
  exit 0
  object 432
j -5
  exit 0
  object 428
j -6
  exit 0
  object 424
j -7
  exit 0
  object 424
j -8
  exit 0
  object 424
j -9
  exit 0
  object 424
j -12
  exit 0
  object 424
j -13
  exit 0
  object 424
j -17
  exit 0
  object 424
j 0x4000
  exit 0
  object 424
j 0x7ffc
  exit 0
  object 424
j 0x7fff
  exit 0
  object 424
j 0x8000
  msg p.s(2) : error: Value out of range, "j 0x8000"
  exit 3
j -0x7ffc
  exit 0
  object 424
j -0x8000
  exit 0
  object 424
j -0x8004
  msg p.s(2) : error: Value out of range, "j -0x8004"
  exit 3
j 0x10000000
  msg p.s(2) : error: Value out of range, "j 0x10000000"
  exit 3
j 0xfffffff
  msg p.s(2) : error: Value out of range, "j 0xfffffff"
  exit 3
j 0x7fffffc
  msg p.s(2) : error: Value out of range, "j 0x7fffffc"
  exit 3
j 0x100000000
  msg p.s(2) : error: Value out of range, "j 0x100000000"
  exit 3
jal 1
  exit 0
  object 424
jal -4
  exit 0
  object 432
jal 1.5
  msg p.s(2) : error: Operand out of range, "jal 1.5"
  exit 3
jal 0x10000000
  msg p.s(2) : error: Value out of range, "jal 0x10000000"
  exit 3
nop;j -4
  exit 0
  object 436
nop;j -1
  exit 0
  object 448
nop;nop;j -8
  exit 0
  object 432
nop;nop;j 4
  exit 0
  object 432
.set noreorder;j -1;nop
  exit 0
  object 444
.set nomacro;j -4
  exit 0
  object 432
j -4;j -4
  exit 0
  object 448
j r
  exit 0
  object 496
j r+4
  exit 0
  object 496
j r+1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
j r+2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
j r-4
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
j r-8
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
j r+0x8000
  exit 0
  object 496
f:;j f+1
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
f:;j f+4
  exit 0
  object 496
j f+1;f:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.data;r:;.text;j r+1
  msg Second pass... patching
  msg p.s(5) : error: Value out of range
  exit 3
y=4;j y
  exit 0
  object 424
j y;y=4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j y;y=r
  exit 0
  object 496
j y;y=r+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
j y;y=1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j .+1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
j .
  exit 0
  object 480
j r-r
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j %hi(r)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
jal r+1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,$3,1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b 1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bal 1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgez $2,1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,y;y=1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
f:;b f+2
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
