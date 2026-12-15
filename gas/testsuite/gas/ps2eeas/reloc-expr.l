.word x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 2-x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x*1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 1.5-x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x/2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x|1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x<<1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word -x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word ~x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word !x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x==1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x-y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word (x*2)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word -(x*2)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x*2,y*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x*2;.word y*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.half x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half 2-x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte -x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte ~x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte x,y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword -x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.data;r:;.word r*2
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.data;r:;.word 2-r
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$3,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sw $2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,x*2($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,x*2($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ld $2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
l.d $f2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,-x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,~x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dla $2,x*2($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,y;y=1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
li $2,y;y=3
  exit 0
  object 424
li $2,y;y=0x12345
  exit 0
  object 424
li $2,y;y=0x18000
  exit 0
  object 424
li $2,y;y=-1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,y+1;y=1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
addiu $2,$3,y;y=1.5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
addiu $2,$3,y;y=3
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$3,y;y=0x12345
  exit 0
  object 428
lw $2,y($3);y=1.5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
lw $2,y($3);y=0x18000
  exit 0
  object 428
lw $2,y;y=4
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,y;y=1.5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
la $2,y;y=0x12345
  exit 0
  object 424
la $2,y;y=0x18000
  exit 0
  object 424
ori $2,$3,y;y=1.5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
ori $2,$3,y;y=0x10000
  exit 0
  object 428
lui $2,y;y=1.5
  exit 0
  object 420
lui $2,y;y=0x12345
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word y;y=1.5
  exit 0
  object 420
.half y;y=1.5
  exit 0
  object 420
.half y;y=70000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte y;y=1.5
  exit 0
  object 420
.byte y;y=300
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte y;y=-1
  exit 0
  object 420
.dword y;y=1.5
  exit 0
  object 428
dli $2,y;y=1.5
  exit 0
  object 548
li.s $f2,y;y=1.5
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
sll $2,$3,y;y=1.5
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,y"
  exit 3
srl $2,$3,y
  msg p.s(2) : error: Operand must be a constant, "srl $2,$3,y"
  exit 3
break y
  msg p.s(2) : error: Operand must be a constant, "break y"
  exit 3
syscall y;y=1
  msg p.s(2) : error: Operand must be a constant, "syscall y"
  exit 3
.size x,y;y=1.5
  msg p.s(2) : error: Constant integer expression required, ".size x,y"
  exit 3
.size x,y;y=3
  msg p.s(2) : error: Constant integer expression required, ".size x,y"
  exit 3
.size x,r
  msg p.s(2) : error: Constant integer expression required, ".size x,r"
  exit 3
r:;.size x,r
  msg p.s(3) : error: Constant integer expression required, ".size x,r"
  exit 3
.space y;y=1.5
  msg p.s(2) : error: Constant integer expression required, ".space y"
  exit 3
.space r
  msg p.s(2) : error: Constant integer expression required, ".space r"
  exit 3
f:;.space f
  msg p.s(3) : error: Constant integer expression required, ".space f"
  exit 3
.align y;y=1
  msg p.s(2) : error: Constant integer expression required, ".align y"
  exit 3
.align r
  msg p.s(2) : error: Constant integer expression required, ".align r"
  exit 3
.half 70000
  msg p.s(2) : error: Value out of range, ".half 70000"
  exit 3
.byte 300
  msg p.s(2) : error: Value out of range, ".byte 300"
  exit 3
y=x*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=x*2;.word y
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=x/2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=-x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=x-z
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=x*2;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
y=~x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=x*2;.word y+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=x*2;lw $2,y
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.size x,y;y:
  msg p.s(2) : error: Constant integer expression required, ".size x,y"
  exit 3
.size x,y;.data;y:
  msg p.s(2) : error: Constant integer expression required, ".size x,y"
  exit 3
