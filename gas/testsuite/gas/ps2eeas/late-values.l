.lcomm x,0x80000000
  exit 0
  object 432
.lcomm x,0x7fffffff
  exit 0
  object 432
.lcomm x,0x80000000;.lcomm y,4
  exit 0
  object 452
.lcomm x,0xffffffff
  exit 0
  object 432
.lcomm x,-1
  exit 0
  object 432
.lcomm x,-4;.lcomm y,4
  exit 0
  object 452
.lcomm x,0x100000000
  exit 0
  object 432
.lcomm x,0x80000000;.word 1
  exit 0
  object 496
.lcomm x,0x80000001;.lcomm y,1
  exit 0
  object 452
.lcomm x,9;.lcomm y,0x80000000
  exit 0
  object 512
.lcomm x,0xfffffffc;.lcomm y,8
  exit 0
  object 452
.lcomm x,-8;.lcomm y,4;.lcomm z,16
  exit 0
  object 528
.lcomm x,0x80000000;.lcomm y,0x80000000;.lcomm z,4
  exit 0
  object 468
.lcomm x,0x80000000;la $2,x
  exit 0
  object 556
.lcomm x,0x80000000;.lcomm y,4;la $2,y
  exit 0
  object 576
.lcomm x,-4;.lcomm y,4;lw $2,y
  exit 0
  object 576
.lcomm x,-4,16;.lcomm y,4
  exit 0
  object 452
.lcomm x,0x80000000;.sbss;.word 1
  msg Second pass... patching
  msg p.s(2) : error: Initialised data in bss section
  exit 3
  object 123
.lcomm x,0x80000000;.sbss;.space 4;.lcomm y,4
  exit 0
  object 452
.lcomm x,-4;.lcomm y,4;.word y
  exit 0
  object 576
.lcomm x,-2;.lcomm y,1;.lcomm z,2
  exit 0
  object 468
.lcomm x,0x80000000;x=.;.word x
  exit 0
  object 556
.lcomm x,-4;.size x,4
  exit 0
  object 432
.comm x,8;.size x,y-x
  msg p.s(3) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.comm x,8;.size x,4
  exit 0
  object 368
.comm x,8;.size x,x-x
  msg p.s(3) : error: Constant integer expression required, ".size x,x-x"
  exit 3
.comm x,8;.size x,y
  msg p.s(3) : error: Constant integer expression required, ".size x,y"
  exit 3
.comm x,8;y:;.size x,y-x
  msg p.s(4) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.comm x,8;.word y-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word x-y
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word x-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word x+1
  exit 0
  object 492
.comm x,8;y:;.word y-x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word .-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,8;.size x,y-x
  msg p.s(3) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.comm x,8;.size y,y-x
  msg p.s(3) : error: Constant integer expression required, ".size y,y-x"
  exit 3
.comm x,8;.half y-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;la $2,y-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.dword y-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word x-x+4
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word (x-x)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word 4+x-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word x-4
  exit 0
  object 492
.comm x,8;.word x-x;x=4
  exit 0
  object 420
.comm x,8;.word y-x;y:
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word y-x;y=x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word x-y;y=x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.space y-x
  msg p.s(3) : error: Constant integer expression required, ".space y-x"
  exit 3
.comm x,8;.if y-x;.endif
  msg p.s(3) : error: Constant integer expression required, ".if y-x"
  msg p.s(4) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,8;addiu $2,$3,y-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;li $2,x-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;z=y-x;.word z
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "z"
  exit 3
.comm x,8;.comm y,4;.word y-x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.comm y,4;.size x,y-x
  msg p.s(4) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.comm x,8;.extern y;.word y-x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.float y-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.byte x-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word x-x,1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;lw $2,x-x($3)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.word %hi(x-x)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,8;.size x,x-x;.word 1 y
  msg p.s(3) : error: Constant integer expression required, ".size x,x-x"
  msg p.s(4) : error: Unexpected text at end of line, ".word 1 y"
  exit 3
.comm x,8;.fill 1,4,x-x
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.comm x,8;.align x-x
  msg p.s(3) : error: Constant integer expression required, ".align x-x"
  exit 3
.comm x,8;.org x-x
  exit 0
  object 368
.comm x,8;.word x-x-y
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(y-y)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
x=5;.word %hi(x-x)
  exit 0
  object 420
a:;.word %hi(a-a)
  exit 0
  object 436
.octa x;x=-1
  exit 0
  object 436
.octa x+1;x=0x80000000
  exit 0
  object 436
.octa x;x=0x123456789
  exit 0
  object 436
.octa -x;x=1
  exit 0
  object 436
.octa x;x=1.5
  exit 0
  object 436
.octa x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.octa x;x=y;y=2
  exit 0
  object 436
.data;.octa x;x=3
  exit 0
  object 436
.octa x*2;x=3
  exit 0
  object 436
.octa x>>1;x=4
  exit 0
  object 436
.octa x;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.octa 1,x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.octa x y
  msg p.s(2) : error: Unexpected text at end of line, ".octa x y"
  exit 3
.octa x,y;x=1;y=2
  exit 0
  object 452
.octa x;x=0x7fffffff
  exit 0
  object 436
.octa x;x=0xffffffff
  exit 0
  object 436
.octa x;x=-0x80000000
  exit 0
  object 436
.octa x;.comm x,4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.octa x;.extern x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.octa x-y;x:;y:
  exit 0
  object 468
.octa %hi(x);x=0x12345678
  exit 0
  object 436
.octa x;x=$3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.octa x;x='a'
  exit 0
  object 436
.octa x;x=.
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.octa x;.equ x,5
  exit 0
  object 436
.bss;.octa x;x=1
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.octa x-.;x=.+4
  exit 0
  object 452
.word 2&x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 2%x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word 2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word x<<2;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word 2
  exit 0
  object 420
.word ~x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 2/x;x=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word 2>>x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 2<<x;x=y;y=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
y=2<<x;.word y;x=1.5
  msg Second pass... patching
  msg p.s(3) : error: Shift count must be an integer
  exit 3
.byte 2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.half 2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.dword 2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
li $2,2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 2<<x,3<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 2<<x;.word 3<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  msg p.s(3) : error: Shift count must be an integer
  exit 3
.space 2<<x;x=1.5
  msg p.s(2) : error: Constant integer expression required, ".space 2<<x"
  exit 3
.float 2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 1<<y;y=2.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 1>>y;y=0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 2<<x;x=2
  exit 0
  object 420
.word x*2;x=1.5
  exit 0
  object 420
.float x*2;x=1.5
  exit 0
  object 420
.word 2^x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word !x;x=1.5
  exit 0
  object 420
.word x&&1;x=1.5
  msg p.s(2) : error: Syntax error in expression, ".word x&&1"
  exit 3
.word 2<<x;.word 1/0;x=1.5
  msg p.s(3) : error: Division by zero, ".word 1/0"
  exit 3
.word 1<<x;.word z;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word y<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$3,2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  msg p.s(2) : error: Shift count must be an integer
  exit 3
lw $2,2<<x($3);x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 2<<x;x=1.5;.word 3 y
  msg p.s(4) : error: Unexpected text at end of line, ".word 3 y"
  exit 3
.word 2<<x;.word y<<z;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.octa 2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.fill 2,4,2<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word %lo(2<<x);x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word x<<x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
cop2 $1
  msg p.s(2) : warning: Use of AT register, "cop2 $1"
  msg p.s(2) : error: Illegal addressing mode, "cop2 $1"
  exit 3
cop2 $k1,$1
  msg p.s(2) : warning: Use of AT register, "cop2 $k1,$1"
  msg p.s(2) : error: Illegal addressing mode, "cop2 $k1,$1"
  exit 3
cop0 $29
  msg p.s(2) : error: Illegal addressing mode, "cop0 $29"
  exit 3
cop1 $10
  msg p.s(2) : error: Illegal addressing mode, "cop1 $10"
  exit 3
cop2 $14,$0
  msg p.s(2) : error: Illegal addressing mode, "cop2 $14,$0"
  exit 3
cop2 x
  msg p.s(2) : error: Operand must be a constant, "cop2 x"
  exit 3
cop2 0x2000000
  msg p.s(2) : error: Illegal operand value, "cop2 0x2000000"
  exit 3
cop2 0x123456789abcdef
  msg p.s(2) : error: Value out of range, "cop2 0x123456789abcdef"
  exit 3
cop2 0x7fffffff
  msg p.s(2) : error: Illegal operand value, "cop2 0x7fffffff"
  exit 3
cop0 0x100000000
  msg p.s(2) : error: Value out of range, "cop0 0x100000000"
  exit 3
cop2 -1
  msg p.s(2) : error: Illegal operand value, "cop2 -1"
  exit 3
cop2 0x1ffffff
  exit 0
  object 420
cop2 $vf1
  msg p.s(2) : error: Operand must be a constant, "cop2 $vf1"
  exit 3
cop3 1
  msg p.s(2) : error: Opcode not available for this processor, "cop3 1"
  exit 3
cop2 0xffffffff
  msg p.s(2) : error: Illegal operand value, "cop2 0xffffffff"
  exit 3
cop2 -0x80000000
  msg p.s(2) : error: Illegal operand value, "cop2 -0x80000000"
  exit 3
cop2 -0x80000001
  msg p.s(2) : error: Value out of range, "cop2 -0x80000001"
  exit 3
cop2 1.5
  exit 0
  object 420
cop2 $f1
  msg p.s(2) : error: Illegal addressing mode, "cop2 $f1"
  exit 3
cop2 $vi1
  msg p.s(2) : error: Operand must be a constant, "cop2 $vi1"
  exit 3
cop2 x;x=5
  msg p.s(2) : error: Operand must be a constant, "cop2 x"
  exit 3
cop2 1 2
  msg p.s(2) : error: Unexpected text at end of line, "cop2 1 2"
  exit 3
cop2 0x2000000 x
  msg p.s(2) : error: Illegal operand value, "cop2 0x2000000 x"
  exit 3
cop2
  msg p.s(2) : error: Unexpected end of line in expression, "cop2"
  exit 3
cop1 0x1ffffff
  exit 0
  object 420
cop0 -1
  msg p.s(2) : error: Illegal operand value, "cop0 -1"
  exit 3
cop2 'a'
  exit 0
  object 420
c2 1
  msg p.s(2) : error: Unrecognised opcode "c2", "c2 1"
  exit 3
cop2 $3+1
  msg p.s(2) : error: Operand must be a constant, "cop2 $3+1"
  exit 3
.section .reginfo;.word 1
  exit 0
  object 424
.section .reginfo;.word 1,2,3,4,5,6,7
  exit 0
  object 448
.section .reginfo
  exit 0
  object 352
.section .reginfo;.word 1;addu $3,$4,$5
  exit 0
  object 428
.section .reginfo,"a";.word 1
  exit 0
  object 424
.data;.word 2;.section .reginfo;.word 1;.section .foo;.word 3
  exit 0
  object 552
.section .reginfo,"ax";.word 1
  exit 0
  object 424
.section .reginfo;x:;.word x
  exit 0
  object 500
.section .reginfo;.word y
  exit 0
  object 500
.section .reginfo;.space 4;.bss;.section .reginfo;.word 2
  exit 0
  object 428
.section .reginfo,"w",@nobits;.space 8
  exit 0
  object 420
.section .REGINFO;.word 1
  exit 0
  object 424
.section .reginfo;.byte 1
  exit 0
  object 420
.section .mdebug;.word 1
  exit 0
  object 420
.section .pdr;.word 1
  exit 0
  object 420
.section .MIPS.options;.word 1
  exit 0
  object 428
.reginfo;.word 1
  msg p.s(2) : error: Unrecognised opcode ".reginfo", ".reginfo"
  exit 3
.section .reginfo;.align 4;.word 1
  exit 0
  object 440
