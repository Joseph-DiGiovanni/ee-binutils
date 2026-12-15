.lcomm x,4;.lcomm y,4;y=4
  exit 0
  object 452
.lcomm x,4;.lcomm y,4;y=4;.word y
  exit 0
  object 516
.lcomm x,4;.lcomm y,4;y=4;lw $2,y
  exit 0
  object 516
.lcomm x,8;.lcomm y,4;.lcomm z,2;z=7;y=1
  exit 0
  object 468
.lcomm x,4;.lcomm y,4;y=x
  exit 0
  object 432
.lcomm x,4;.lcomm y,4;y=x+0
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.lcomm x,4;.lcomm y,4;y=x+4
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.lcomm x,4;.lcomm y,4;y=z;z=6
  exit 0
  object 452
.lcomm x,4;.lcomm y,4;.word y;y=4
  exit 0
  object 516
.comm x,4;.comm y,4;y=4
  exit 0
  object 368
.lcomm x,4;.lcomm y,4;y=1.5
  exit 0
  object 452
.lcomm x,4;.lcomm y,4;y=-1
  exit 0
  object 452
.lcomm x,4;x=y;y=5
  exit 0
  object 432
.lcomm x,4;x=y;y=5;.word x
  exit 0
  object 496
.lcomm x,4;x=y;y=5;lw $2,x
  exit 0
  object 496
.lcomm x,4;x=y
  exit 0
  object 432
.lcomm x,4;x=y;.word x
  exit 0
  object 556
.lcomm x,4;x=y;.globl y
  exit 0
  object 432
.lcomm x,4;x=y;.extern y
  exit 0
  object 432
.lcomm x,4;y=5;x=y
  exit 0
  object 432
.lcomm x,4;x=y+1;y=5
  exit 0
  object 432
.lcomm x,4;x=y*2;y=5
  exit 0
  object 432
.lcomm x,4;x=y;y:
  exit 0
  object 432
.lcomm x,4;x=y;.word 0;y:
  exit 0
  object 496
.lcomm x,4;x=y;.data;.word 0;y:
  exit 0
  object 496
.lcomm x,4;x=y;y=z;z=5
  exit 0
  object 432
.lcomm x,4;x=y;.lcomm y,8
  exit 0
  object 432
.lcomm x,4;.lcomm y,8;x=y
  exit 0
  object 432
.lcomm x,4;x=y;.comm y,8
  exit 0
  object 432
.lcomm x,4;x=y;y=.
  exit 0
  object 432
.lcomm x,4;x=y;y=$3
  exit 0
  object 416
.lcomm x,4;x=$3
  exit 0
  object 416
.lcomm x,4;x=y;y=1.5
  exit 0
  object 432
.lcomm x,4;x=.
  exit 0
  object 432
.lcomm x,4;x=.;.word x
  exit 0
  object 556
.lcomm x,4;.word 0;x=.
  exit 0
  object 496
.lcomm x,4;.word 0;x=.;.word x
  exit 0
  object 560
.lcomm x,4;x=.+4
  exit 0
  object 432
.lcomm x,4;.data;.word 0;x=.
  exit 0
  object 496
.lcomm x,4;.data;.word 0;x=.;.word x
  exit 0
  object 560
.lcomm x,4;x=.-4
  exit 0
  object 432
.lcomm x,4;.word 0;x=.-.
  exit 0
  object 496
.lcomm x,4;x=.;.globl x
  exit 0
  object 432
.lcomm x,4;.globl x;x=.
  exit 0
  object 432
.lcomm x,4;x=1.5
  exit 0
  object 432
.lcomm x,4;x=1.5;.word x
  exit 0
  object 496
.lcomm x,4;x=1.5;.float x
  exit 0
  object 496
.lcomm x,4;x=-1.5
  exit 0
  object 432
.lcomm x,4;x=1e3
  exit 0
  object 432
.lcomm x,4;x='abcdefghi'
  exit 0
  object 432
.lcomm x,4;x='abcdefghi';.word x
  msg p.s(4) : error: Value out of range, ".word x"
  exit 3
.lcomm x,4;x='abcd'
  exit 0
  object 432
.lcomm x,4;x='abcdefgh'
  exit 0
  object 432
.lcomm x,4;x='abcdefghijklmnopq'
  exit 0
  object 432
.lcomm x,4;x=0x123456789
  exit 0
  object 432
.lcomm x,4;x=0x123456789abcdef01
  exit 0
  object 432
.lcomm x,4;x=%hi(y)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.lcomm x,4;x=%lo(y)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.size x,4;x=y;y=5
  exit 0
  object 368
.type x,@object;x=y;y=5
  exit 0
  object 368
.weak x;x=y;y=5
  exit 0
  object 368
.globl x;x=y;y=5
  exit 0
  object 368
.size x,4;x=.
  exit 0
  object 368
.size x,4;x=1.5
  exit 0
  object 368
.size x,4;x='abcdefghi'
  exit 0
  object 368
.weak x;x=1.5
  exit 0
  object 368
.type x,@object;x=1.5
  exit 0
  object 368
x=1.5
  exit 0
  object 352
x='abcdefghi'
  exit 0
  object 352
x=1.5;.size x,4
  exit 0
  object 368
x=y;y=5;.size x,4
  exit 0
  object 368
x=y;.size x,4;y=5
  exit 0
  object 368
x=.;.size x,4
  exit 0
  object 368
.size x,4;.word 0;x=.
  exit 0
  object 436
.size y,4;.word 0;.word 0;y=4
  exit 0
  object 440
.word 0;y:;y=4
  exit 0
  object 420
.word 0;.size y,8;y:;.word 0
  exit 0
  object 440
.data;.word 0;.word 0;.size y,4;y=4
  exit 0
  object 440
.size y,4;.data;.word 0;y:;y=5
  exit 0
  object 436
.word 0;x:;x=3;.word x
  exit 0
  object 424
.word 0;x:;.word x;x=3
  exit 0
  object 424
.word 0;x:;x=3
  exit 0
  object 420
.globl x;.word 0;x:;x=3
  exit 0
  object 436
.data;.word 0;.word 0;x:;x=3;.word x
  exit 0
  object 428
.word 0;x=.;x=3;.word x
  exit 0
  object 424
.word 0;x=.;.word x;x=3
  exit 0
  object 424
.globl x;y=5;x=y
  exit 0
  object 368
.globl x;x=y;y=5;.word x
  exit 0
  object 436
.globl x;x=y;y:
  exit 0
  object 368
.globl x;x=y;.word 0;y:
  exit 0
  object 436
.globl x;x=y;.word 0;y:;.word x
  exit 0
  object 496
.globl x;.word 0;y:;x=y
  exit 0
  object 436
.globl x;.word 0;y:;x=y;.word x
  exit 0
  object 496
.globl x;x=y;.globl y;y:
  exit 0
  object 368
.globl x;x=y
  exit 0
  object 368
.globl x;x=y;.word x
  exit 0
  object 492
.globl x;x=y;.extern y
  exit 0
  object 368
.globl x;x=y;.globl y
  exit 0
  object 368
.globl x;x=y;.comm y,4
  exit 0
  object 368
.globl x;x=y;.lcomm y,4
  exit 0
  object 432
.globl x;x=y;.lcomm y,4;.word x
  exit 0
  object 556
.globl x;x=y;y=z;z=5
  exit 0
  object 368
.globl x;x=y;y=z;z:
  exit 0
  object 368
.globl x;x=y+1;y=5
  exit 0
  object 368
.globl x;x=y+1;y:
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=y+0;y:
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=y-y
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
.globl x;x=y;y=1.5
  exit 0
  object 368
.globl x;x=y;y='abcdefghi'
  exit 0
  object 368
.globl x;x=y;y=$3
  exit 0
  object 352
.globl x;x=y;y=x
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.globl x;x=x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.weak x;x=y;y:
  exit 0
  object 368
.weak x;x=y
  exit 0
  object 368
.size x,4;x=y;y:
  exit 0
  object 368
.size x,4;x=y;.word 0;y:
  exit 0
  object 436
.size x,4;x=y;.size y,8;y:
  exit 0
  object 368
.type x,@object;x=y;y:
  exit 0
  object 368
.type x,@function;x=y;y=5
  exit 0
  object 368
.size x,4;x=y
  exit 0
  object 368
.lcomm x,4;x=y;.data;y:;.word 0
  exit 0
  object 496
.lcomm x,4;.lcomm y,8;x=y;.word x
  exit 0
  object 556
.lcomm x,4;.lcomm y,8;y=x
  exit 0
  object 432
.lcomm x,4;x=y;.size y,8;y:
  exit 0
  object 432
.lcomm x,4;.size y,8;y:;x=y
  exit 0
  object 432
.lcomm x,4;x=y;y=5;la $2,x
  exit 0
  object 496
.lcomm x,4;x=y;y=5;li $2,x
  exit 0
  object 496
.lcomm x,4;x=y;y=5;addiu $2,$3,x
  exit 0
  object 496
.lcomm x,4;x=y;y=5;lw $2,x+4
  exit 0
  object 496
.lcomm x,4;x=5;lw $2,x
  exit 0
  object 496
.lcomm x,4;x=5;la $2,x
  exit 0
  object 496
.lcomm x,4;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;lw $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;.word x;x=3
  exit 0
  object 496
.lcomm x,4;lw $2,x;x=y;y=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;la $2,x;x=y;y=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;.word x;x=y;y=3
  exit 0
  object 496
.size x,4;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 440
.globl x;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 440
.globl x;lw $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 440
la $2,x;x=3
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lw $2,x;x=3
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
.word x;x=3
  exit 0
  object 420
.globl x;x=3;la $2,x
  exit 0
  object 436
