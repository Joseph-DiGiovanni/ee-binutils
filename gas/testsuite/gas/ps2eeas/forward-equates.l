x=y;y=5;la $2,x
  exit 0
  object 420
x=y;y=5;li $2,x
  exit 0
  object 420
x=y;y=5;addiu $2,$3,x
  exit 0
  object 420
x=y;y=5;lw $2,x
  exit 0
  object 420
x=y;y=5;lw $2,x($3)
  exit 0
  object 420
x=y;y=5;.space x
  exit 0
  object 424
x=y;y=5;.word x
  exit 0
  object 420
x=y;y=5;.byte x
  exit 0
  object 420
x=y;y=5;.align x
  exit 0
  object 352
x=y;y=5;sll $2,$3,x
  exit 0
  object 420
x=y;y=5;andi $2,$3,x
  exit 0
  object 420
x=y;y=50000;li $2,x
  exit 0
  object 420
x=y;y=50000;la $2,x
  exit 0
  object 420
x=y;y=50000;addiu $2,$3,x
  exit 0
  object 424
x=y;y=0x12345678;li $2,x
  exit 0
  object 424
x=y+1;y=5;la $2,x
  exit 0
  object 420
x=y+1;y=5;li $2,x
  exit 0
  object 420
x=y*2;y=5;li $2,x
  exit 0
  object 420
x=y*2;y=5;la $2,x
  exit 0
  object 420
x=y-z;y=5;z=1;li $2,x
  exit 0
  object 420
x=y;y=z;z=5;li $2,x
  exit 0
  object 420
x=y;y=z;z=5;la $2,x
  exit 0
  object 420
x=y;y=1.5;li $2,x
  exit 0
  object 420
x=y;y=1.5;li.s $f0,x
  exit 0
  object 424
x=y;y:;la $2,x
  exit 0
  object 504
x=y;y=5;beq $2,$3,x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=y;y=5;li $2,x+1
  exit 0
  object 420
x=y;y=5;li $2,x*2
  exit 0
  object 420
x=y;y=5;li $2,-x
  exit 0
  object 420
x=y;y=5;x=6;li $2,x
  exit 0
  object 420
x=y;.globl x;y=5;li $2,x
  exit 0
  object 436
.globl y;x=y;y=5;li $2,x
  exit 0
  object 436
x=y;y=5;.globl y;li $2,x
  exit 0
  object 436
x=y;y=5;li $2,%hi(x)
  exit 0
  object 420
x=y;y=5;lui $2,%hi(x)
  exit 0
  object 420
x=y;y=5;ori $2,$3,%lo(x)
  exit 0
  object 420
x=y;y=5;.word x-1
  exit 0
  object 420
x=y;y=5;.if x;.word 1;.endif
  exit 0
  object 420
x=y;y=5;.rept x;nop;.endr
  exit 0
  object 436
x=y;y=5;z=x;li $2,z
  exit 0
  object 420
x=y;y=5;.equ z,x;.word z
  exit 0
  object 420
x=b-a;a:;nop;b:;li $2,x
  exit 0
  object 460
x=b-a;a:;nop;b:;.word x
  exit 0
  object 460
x=b-a;a:;nop;.data;.word 0;.text;b:;li $2,x
  exit 0
  object 524
x=b;a:;nop;b:;li $2,x
  msg Second pass... patching
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  exit 3
x=y;y=5;x=6;.word x
  exit 0
  object 420
x=%lo(y);y=0x12345;li $2,x
  exit 0
  object 420
x=%hi(y);y=0x12345;li $2,x
  exit 0
  object 420
x=y;y=%lo(z);z=0x12345;li $2,x
  exit 0
  object 420
x=y;y=0x123456789abcdef01;li $2,x
  msg p.s(4) : error: Value out of range, "li $2,x"
  exit 3
x=y;y=0x123456789abcdef01;.dword x
  msg p.s(4) : error: Value out of range, ".dword x"
  exit 3
x=y;y='abcdefghi';li $2,x
  msg p.s(4) : error: Value out of range, "li $2,x"
  exit 3
x=y;y=x;li $2,x
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., "li $2,x"
  exit 3
x=y+1;y=x;li $2,x
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., "li $2,x"
  exit 3
x=y;y=$vf3;vadd.xyz $vf1,$vf2,x
  msg p.s(4) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
x=y;y=$3;.word x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=-y;y=5;li $2,x
  exit 0
  object 420
x=y/z;y=5;z=0;li $2,x
  msg p.s(5) : error: Division by zero, "li $2,x"
  exit 3
x=y;y=5;.space x+1
  exit 0
  object 424
x=y;y=5;.set z,x;.word z
  msg p.s(4) : error: Unrecognised option in .set directive, ".set z,x"
  exit 3
