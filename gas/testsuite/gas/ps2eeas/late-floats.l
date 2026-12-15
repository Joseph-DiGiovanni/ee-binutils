.word 2.5+x;x=-3
  exit 0
  object 420
.word 1.5-x;x=2
  exit 0
  object 420
.word x-1.5;x=2
  exit 0
  object 420
.word x-2.5;x=7
  exit 0
  object 420
.word 1.5-x;x=y;y=3
  exit 0
  object 420
.word 0.5-x+1;x=2
  exit 0
  object 420
.word x/1.5;x=2
  exit 0
  object 420
.word x/2.5;x=7
  exit 0
  object 420
.word 1.5%x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word x%1.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word 2.5%x;x=-3
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word x%2.5;x=7
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word 1.5%x;x=y;y=3
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word 0.5%x+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word (1.5%x)+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word 1.5<<x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word x<<1.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 2.5<<x;x=-3
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word x<<2.5;x=7
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 1.5<<x;x=y;y=3
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word 0.5<<x+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1.5<<x)+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word 1.5>>x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word x>>1.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 2.5>>x;x=-3
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word x>>2.5;x=7
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 1.5>>x;x=y;y=3
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word 0.5>>x+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1.5>>x)+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word 1.5&x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word x&1.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 2.5&x;x=-3
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word x&2.5;x=7
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 1.5&x;x=y;y=3
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 0.5&x+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word (1.5&x)+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 1.5|x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word x|1.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 2.5|x;x=-3
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word x|2.5;x=7
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 1.5|x;x=y;y=3
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 0.5|x+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word (1.5|x)+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 1.5^x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word x^1.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 2.5^x;x=-3
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word x^2.5;x=7
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 1.5^x;x=y;y=3
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word 0.5^x+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word (1.5^x)+1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word -1.5+x;x=2
  exit 0
  object 420
.word -x+1.5;x=2
  exit 0
  object 420
.word 1.5-x-1;x=2
  exit 0
  object 420
.word 1.5-(x);x=2
  exit 0
  object 420
.word (1.5)-x;x=2
  exit 0
  object 420
.word 1.5e0-x;x=2
  exit 0
  object 420
.word 1.5-x*2;x=2
  exit 0
  object 420
.word 1.5-2*x;x=2
  exit 0
  object 420
.word 1.5-x+0.5;x=2
  exit 0
  object 420
.byte 1.5-x;x=2
  exit 0
  object 420
.byte 1.5<<x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.half 1.5-x;x=2
  exit 0
  object 420
.half 1.5<<x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.dword 1.5-x;x=2
  exit 0
  object 428
.dword 1.5<<x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
li $2,1.5-x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
addiu $2,$3,1.5-x;x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
lw $2,1.5-x($3);x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
li $2,1.5<<x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Can only shift integer values
  exit 3
li $2,1.5+x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word x+1.5+1.5;x=2
  exit 0
  object 420
.word x+1.5+1.5;x=-2
  exit 0
  object 420
.word bar+1.5+1.5
  exit 0
  object 496
.word x-1.5+1;x=2
  exit 0
  object 420
.word 0.5+x+0.5;x=0
  exit 0
  object 420
.word 0.5+x+0.5;x=-1
  exit 0
  object 420
.word 0.5+bar+0.5
  exit 0
  object 496
.word x-0.5;x=1
  exit 0
  object 420
.word x+0.5;x=-1
  exit 0
  object 420
.word x+-0.5;x=1
  exit 0
  object 420
.word x-(-0.5);x=-1
  exit 0
  object 420
.word (x-1.5)*2;x=2
  exit 0
  object 420
.word 2*(x-1.5);x=2
  exit 0
  object 420
.word (x-1.5)/1;x=2
  exit 0
  object 420
.word -(x-1.5);x=2
  exit 0
  object 420
.word ~(x-1.5);x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word (x-1.5)<<1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (x-1.5)&1;x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word (x-1.5)!=0;x=1.5
  exit 0
  object 420
y=x-1.5;x=2;.word y
  exit 0
  object 420
y=x-1.5;.word y;x=2
  exit 0
  object 420
.word y;y=x-1.5;x=2
  exit 0
  object 420
.word y-0.5;y=x+1;x=2
  exit 0
  object 420
.half x-1.5;x=2
  exit 0
  object 420
.byte x-1.5;x=2
  exit 0
  object 420
.dword x-1.5;x=2
  exit 0
  object 428
.word x-1.5;x=0x7fffffff
  exit 0
  object 420
.word x-1.5;x=0x100000000
  exit 0
  object 420
.dword x+0.5;x=0x7fffffffffffffff
  exit 0
  object 428
lw $2,x-1.5($3);x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
la $2,x-1.5;x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
li $2,x-1.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
addiu $2,$3,x-1.5;x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
addiu $2,$3,%lo(x-1.5);x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
lui $2,%hi(x-1.5);x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word x-1.5;.globl x;x=2
  exit 0
  object 436
li $2,x+0.0;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
li $2,x+0.5+0.5;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
li $2,1.5*x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
li $2,2.0*x;x=2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
la $2,1.5*x;x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
addiu $2,$3,1.5+x;x=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word %lo(x);x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word %lo(x-1.5);x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word %hi(x+1.5);x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word %lo(1.5-x);x=2
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.globl y;y=x-1.5;x=2
  exit 0
  object 368
.globl y;y=x+1.5;x=2
  exit 0
  object 368
.globl y;y=1.5-x;x=2
  exit 0
  object 368
.fill 2,1,x-1.5;x=3
  exit 0
  object 420
.fill 2,4,1.5-x;x=3
  exit 0
  object 424
.half x+0.5,1;x=-1
  exit 0
  object 420
.word -x+0.5;x=1
  exit 0
  object 420
.word -x-0.5;x=-1
  exit 0
  object 420
.word ~x+1.5;x=2
  exit 0
  object 420
.word (x+0.5)+(y+0.5);x=2;y=1
  exit 0
  object 420
.word (x-0.5)-(y+0.5);x=2;y=1
  exit 0
  object 420
.word (x+0.5)*(y+0.5);x=2;y=1
  exit 0
  object 420
.word x+0.5;x=y+0.5;y=1
  exit 0
  object 420
y=x+0.5;.word y+0.5;x=1
  exit 0
  object 420
y=x+0.5;.word y*2;x=1
  exit 0
  object 420
y=x+0.5;.word y<<1;x=1
  msg Second pass... patching
  msg p.s(3) : error: Can only shift integer values
  exit 3
a:;.word b-a-1.5;nop;b:
  exit 0
  object 460
.word b-a-1.5;a:;nop;b:
  exit 0
  object 460
lw $2,x+0.5;x=8
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
sw $2,x-0.5($3);x=8
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
lw $2,x+0.5($0);x=8
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
lw $2,%lo(x+0.5)($3);x=8
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.equ y,x-0.5;.word y;x=1
  exit 0
  object 420
.octa x-0.5;x=5
  exit 0
  object 436
x = 1f
  exit 0
  object 372
x = 1b
  exit 0
  object 372
.globl x;x = 1f
  exit 0
  object 372
.word 0f
  exit 0
  object 496
.fill 0,4,!1b
  exit 0
  object 372
.word 0.0*(1f)
  exit 0
  object 440
.word 0*(1f)
  exit 0
  object 440
x=1f;y=x
  exit 0
  object 372
.equ x,1f
  exit 0
  object 372
.equiv x,1f
  exit 0
  object 372
.word 0b
  exit 0
  object 496
0:;.word 0b;.word 0f
  exit 0
  object 508
x=0b
  exit 0
  object 372
.word 00f
  exit 0
  object 496
.word 1f*0;.word 2b*0
  exit 0
  object 468
