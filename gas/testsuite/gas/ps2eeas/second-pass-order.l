.half x;x=0x10000;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word $3;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.half x;x=0x10000;.fill 2,4,y
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.fill 2,4,y;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.half x;x=0x10000;lui $2,%hi(y)
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,%hi(y);.half x;x=0x10000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.half x;x=0x10000;.float y
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.float y;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.data;.half x;x=0x10000;.text;.word $3
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.data;.word $3;.text;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(5) : error: Value out of range
  exit 3
.word $3;.data;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(4) : error: Value out of range
  exit 3
.half x;x=0x10000;.word .bss
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word .bss;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.word x;x=y+1;y=a;a:
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.half x;x=0x10000;.word z;z=y+1;y=a;a:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word z;z=y+1;y=a;a:;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(6) : error: Value out of range
  exit 3
.word z;z=y+1;y=a;a:;.word $3
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "z"
  exit 3
.word $3;.word z;z=y+1;y=a;a:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "z"
  exit 3
.word $3;.fill 2,4,y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 2,4,y;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.float y;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.word $3;.float y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,%hi(y);.word $3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.word $3;lui $2,%hi(y)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.data;.word $3;.text;.word $3
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.data;.word $3;.rdata;.word $3;.text;.word $3
  msg Second pass... patching
  msg p.s(7) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.rdata;.word $3;.data;.word $3;.sdata;.word $3;.text;.word $3
  msg Second pass... patching
  msg p.s(9) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(7) : error: Required relocation can't be represented in ELF format
  exit 3
.section .foo;.word $3;.text;.word $3
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.section .foo;.word $3;.data;.word $3
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.data;.word $3;.section .foo;.word $3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
.section .foo;.word $3;.section .bar;.word $3;.text;.word $3
  msg Second pass... patching
  msg p.s(7) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
.data;.lui $2,%hi(y);.text;.word $3
  msg p.s(3) : error: Unrecognised opcode ".lui", ".lui $2,%hi(y)"
  exit 3
.data;lui $2,%hi(y);.text;lui $2,%hi(y)
  msg Second pass... patching
  msg p.s(5) : error: Could not pair all HI relocs with LOs
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.word $3;.half x;x=0x10000;.word $3
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.float y;.word x;x=y+1;y=a;a:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.word x;x=y+1;y=a;a:;.float y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.data;.word x;x=y+1;y=a;a:;.text;.word $3
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.data;.rdata;.text;.word 1;.rdata;.word 2;.data;.word 3
  exit 0
  object 552
.rdata;.data;.text;.word 1;.rdata;.word 2;.data;.word 3
  exit 0
  object 552
.sdata;.rdata;.data;.word 4;.text;.word 1;.rdata;.word 2;.sdata;.word 3
  exit 0
  object 620
.section .foo;.word 5;.data;.word 4;.text;.word 1
  exit 0
  object 552
.half x;x=0x10000;.word z;z=z+1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;z=z+1;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.half x;x=0x10000;b 1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(4) : error: Value out of range
  exit 3
b 1f;nop;.half x;x=0x10000;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(4) : error: Value out of range
  exit 3
.data;.half x;x=0x10000;.text;b 1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(6) : error: Value out of range
  msg p.s(3) : error: Value out of range
  exit 3
.word z;z=z+1;.data;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.data;.word z;z=z+1;.text;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(6) : error: Value out of range
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.half x;x=0x10000;.half y;y=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(4) : error: Value out of range
  exit 3
.half y;.half x;x=0x10000;y=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(3) : error: Value out of range
  exit 3
.data;.half x;x=0x10000;.text;.half y;y=0x10000
  msg Second pass... patching
  msg p.s(6) : error: Value out of range
  msg p.s(3) : error: Value out of range
  exit 3
lui $2,%hi(x);nop;.half y;y=0x10000;addiu $2,$2,%lo(x);.half z;z=0x10000
  msg Second pass... patching
  msg p.s(4) : error: Value out of range
  msg p.s(7) : error: Value out of range
  exit 3
.word z;z=y+1;y=a;a:;b 1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(6) : error: Value out of range
  exit 3
b 1f;nop;.space 0x20000;1:;.word z;z=y+1;y=a;a:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
b x;nop;x=0x40000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;nop;x=3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word $3;b x;nop;x=3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
b x;nop;x=3;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
.word $3;b x;nop;x=0x40000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
b x;nop;x=0x40000;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
.word 1/x;x=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word $3;.word 1/x;x=0
  msg Second pass... patching
  msg p.s(3) : error: Division by zero
  exit 3
.word 1/x;x=0;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.half x;x=0x10000;.word 1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(4) : error: Division by zero
  exit 3
.word 1/y;y=0;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  msg p.s(4) : error: Value out of range
  exit 3
addiu $2,$3,x/y;y=0;x=1;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  msg p.s(2) : error: Division by zero
  exit 3
.word $3;addiu $2,$3,x/y;y=0;x=1
  msg Second pass... patching
  msg p.s(3) : error: Division by zero
  msg p.s(3) : error: Division by zero
  exit 3
.word $3;.bss;.byte 1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Initialised data in bss section
  exit 3
  object 124
.bss;.byte 1;.text;.word $3
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 124
.half x;x=0x10000;.bss;.byte 1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.bss;.byte 1;.text;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(5) : error: Value out of range
  exit 3
.bss;.byte 1;.space 4;.text;.half x;x=0x10000
  msg Second pass... patching
  msg p.s(6) : error: Value out of range
  exit 3
.bss;.space 4;.byte 1;.text;.word $3
  msg Second pass... patching
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 124
.word $3;.bss;.space 4;.byte 1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 124
.word $3;sll $2,$3,x;x=40
  msg p.s(3) : error: Operand must be a constant, "sll $2,$3,x"
  exit 3
sll $2,$3,x;x=40;.word $3
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,x"
  exit 3
.word $3;sll $2,$3,x;x=1.5
  msg p.s(3) : error: Operand must be a constant, "sll $2,$3,x"
  exit 3
sll $2,$3,x;x=1.5;.word $3
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,x"
  exit 3
.word $3;addiu $2,$3,x;x=1.5
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(3) : error: Cannot perform operation on a floating point value
  msg p.s(3) : error: Cannot perform operation on a floating point value
  exit 3
addiu $2,$3,x;x=1.5;.word $3
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word $3;j x;x=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
j x;x=1;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.word $3;j x;x=0x10000000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
j x;x=0x10000000;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,%hi(x);x=0x10;.half y;y=0x10000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(4) : error: Value out of range
  exit 3
.word $3;lui $2,%hi(x);addiu $2,$2,%lo(x);x=0x8000
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half y;y=0x10000;.word $3;.half z;z=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(5) : error: Value out of range
  exit 3
.word $3;.fill 2,1,x;x=256
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Value out of range
  exit 3
.fill 2,1,x;x=256;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.fill 2,1,x;x=256;.half y;y=0x10000
  msg Second pass... patching
  msg p.s(4) : error: Value out of range
  exit 3
.half y;y=0x10000;.fill 2,1,x;x=256
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.float x;x=y;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.word $3;.float x;x=y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.word $3;.word x-y;x:;y=4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x-y;x:;y=4;.word $3
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
.half y;y=0x10000;.word x-y;x:;y=4
  exit 0
  object 496
.word $3;.word z;z=z
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;z=z;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word $3;beq $2,$3,x;nop;.data;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,x;nop;.data;x:;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  exit 3
.word $3;.word x;x=y*2;y=x+1
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;x=y*2;y=x+1;.word $3
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.half y;y=0x10000;.word x;x=y*2;y=x+1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
x=1/y;y=0
  msg Second pass... patching
  msg p.s(4) : error: Division by zero
  exit 3
x=1/y;y=0;.word x
  msg p.s(4) : error: Division by zero, ".word x"
  exit 3
.word x;x=1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word x+1;x=1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word z;z=w+1;w=1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
li $2,1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  msg p.s(2) : error: Division by zero
  exit 3
li $2,x;x=1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  msg p.s(2) : error: Division by zero
  exit 3
lw $2,1/y($3);y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  msg p.s(2) : error: Division by zero
  exit 3
.float 1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.fill 2,4,1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word 5%y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Remainder by zero
  exit 3
.word 5%y;y=0;.word 1/y
  msg p.s(4) : error: Division by zero, ".word 1/y"
  exit 3
.word $3;.word 5%y;y=0
  msg Second pass... patching
  msg p.s(3) : error: Remainder by zero
  exit 3
.half x;x=0x10000;.word 1/y;y=0;.word 1/y
  msg p.s(6) : error: Division by zero, ".word 1/y"
  exit 3
.word 1/y;.word 1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  msg p.s(3) : error: Division by zero
  exit 3
.word 1/y;y=0;.half x;x=0x10000;.word z;z=z
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  msg p.s(4) : error: Value out of range
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;z=z;.word 1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
b x;nop;x=4/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
j 4/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
lui $2,%hi(1/y);y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word %hi(1/y);y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.dword 1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.byte 1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word 1/y+1/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word (1/y)/y;y=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word x/y;y=0;x:
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word a/y;y=0;.data;a:
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word 1/y;y=0;.word 1/y;y=0;y=1
  msg p.s(4) : error: Division by zero, ".word 1/y"
  exit 3
.word 1/y;y=0;.word 1/z;z=0;.word 1/y
  msg p.s(6) : error: Division by zero, ".word 1/y"
  exit 3
.word 1/y;y=0;.word x;x=a+1;a=b;b:
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
