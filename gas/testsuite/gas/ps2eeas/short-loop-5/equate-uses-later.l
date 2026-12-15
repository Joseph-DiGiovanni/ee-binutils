x=y+4;y=a;a:;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y;y=a;a:;.word x
  exit 0
  object 492
x=y+4;y=a+0;a:;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
x=y+4;a:;y=a;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
a:;y=a;x=y+4;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
a:;x=y+4;y=a;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;.word x;a:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=5;.word x
  exit 0
  object 420
x=a+4;a:;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=a+4;.word x;a:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
a:;x=a+4;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;la $2,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;lw $2,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y*2;y=a;a:;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=z;z=a;a:;.word x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=z;z=5;.word x
  exit 0
  object 420
x=y+4;y=a;.data;a:;.text;.word x
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;.globl a;a:;.word x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;.extern a;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;.globl a;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;.lcomm a,4;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;.comm a,4;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y-4;y=a;a:;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=4+y;y=a;a:;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=.;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a=b;b:;.word x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;.word x-a
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;.word x;x=5
  exit 0
  object 492
x=y+4;y=a;a:;b=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;.word x+0
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+0;y=a;a:;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;.word 0
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;j x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;a:;b x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+4;y=a;nop;a:;.word x;x=5
  exit 0
  object 496
x=y+4;y=a;nop;a:;lw $2,x;x=5
  exit 0
  object 508
x=y+4;y=a;nop;a:;.word x;x=b;b:
  exit 0
  object 516
x=y+4;y=a;nop;a:;.word x;.word x;x=5
  exit 0
  object 508
x=y+4;y=a;.word x;a:;x=5
  exit 0
  object 492
x=a+4;a:;.word x;x=5
  exit 0
  object 492
x=a+4;a:;la $2,x;x=5
  exit 0
  object 504
x=a-4;.data;a:;.text;.word x;x=5
  exit 0
  object 492
x=a+4;.globl a;a:;.word x;x=5
  exit 0
  object 492
x=a+4;.lcomm a,4;.word x;x=5
  exit 0
  object 556
x=a+4;.comm a,4;.word x;x=5
  exit 0
  object 492
x=a+4;.extern a;.word x;x=5
  exit 0
  object 492
x=a+4;a:;.word x+1;x=5
  exit 0
  object 492
x=a+4;a:;.word -x;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;.word x*2;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;y=x;.word y;x=5
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
x=a+4;a:;j x;x=5
  exit 0
  object 492
x=a+4;a:;b x;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;li $2,x;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;addiu $2,$3,x;x=5
  exit 0
  object 508
x=a+4;a:;addiu $2,$3,%lo(x);x=5
  exit 0
  object 492
x=a+4;a:;.word %lo(x);x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=y+4;.word x;y=5
  exit 0
  object 420
x=y+4;.word x;y=a;a:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y+4;.word x;y=5;x=3
  exit 0
  object 420
x=y+4;.word x;x=3
  exit 0
  object 492
x=y+4;.word x;x=3;y=5
  exit 0
  object 420
x=y+4;.word x;y=a;a:;x=3
  exit 0
  object 492
x=y+4;y=a;.word x;x=3
  exit 0
  object 492
x=y+4;y=a;.word x;x=3;a:
  exit 0
  object 492
x=y+4;y=a;.word x;x=3;y=b;b:
  exit 0
  object 512
x=a+4;.word x;x=3;a:
  exit 0
  object 492
x=a+4;.word x;x=3
  exit 0
  object 492
x=a+4;a:;.word x-a;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;nop;a:;.word x-a;x=5
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;.word a-x;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;.word x-x;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;b x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=a;a:;b x
  exit 0
  object 452
x=y;y=a;a:;b x
  exit 0
  object 452
x=a+4;a:;jal x;x=5
  exit 0
  object 492
x=a+4;a:;lw $2,x-a;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=a+4;a:;li $2,x-a;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word a-a;x=y
  exit 0
  object 456
a:;nop;b:;.word b-a;x=y
  exit 0
  object 476
a:;x=a+4;.word x-a;x=5
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=y+4;y=a;a:;.word x-a;x=5
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word a+4-a
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word (a+4)-a
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=y+4;y=a;.word x;x=3;y=b;nop;b:
  exit 0
  object 516
x=y+4;y=a;nop;a:;.word x;x=3;y=b;nop;b:
  exit 0
  object 520
x=y+4;y=z;.word x;x=3;z=b;nop;b:
  exit 0
  object 496
x=y+4;y=z;.word x;y=c;x=3;z=b;nop;b:;c:
  exit 0
  object 516
x=y*2;.word x;x=3;y=5
  exit 0
  object 420
x=y*2;y=5;.word x;x=3
  exit 0
  object 420
x=y;.word x;x=3;y=b;nop;b:
  exit 0
  object 496
x=y;.word x;x=3
  exit 0
  object 492
x=y+4;.word x;y=5;.word x;y=6;.word x
  exit 0
  object 428
x=y+4;.word x;y=5;y=6
  exit 0
  object 420
x=y+4;.word x;x=3;y=a;a:
  exit 0
  object 492
x=y;.word x;x=3;y=a;a:
  exit 0
  object 492
x=y;.word x;y=5;.word x;y=6;.word x
  exit 0
  object 428
x=y*2;.word x;y=5;.word x;y=6;.word x
  exit 0
  object 428
x=y+4;.word x;y=a;nop;a:;.word x;x=3
  exit 0
  object 508
a:;.word a-(a+4)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word a+0-a
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word a-a+4
  exit 0
  object 436
a:;.word 4+a-a
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word (a-a)+4
  exit 0
  object 436
a:;nop;b:;.word b+4-a
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
a:;nop;b:;.word b-a+4
  exit 0
  object 460
a:;nop;b:;.word (b+4)-(a+4)
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word a-4-a
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
a:;nop;b:;li $2,(b+4)-a
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word a-b;b:
  exit 0
  object 456
a:;.word a+4-b;b:
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.word b+4-a;a:;b:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
a:;.word (a)-a
  exit 0
  object 436
a:;.word a*1-a
  exit 0
  object 436
a:;y=a;.word y-a
  exit 0
  object 436
a:;y=a+4;.word y-a
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
