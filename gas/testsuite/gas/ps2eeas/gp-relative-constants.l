.size x,4;la $2,x
  exit 0
  object 504
.size x,4;lw $2,x
  exit 0
  object 504
.size x,4;la $2,x;x:
  exit 0
  object 504
.size x,4;la $2,x;.data;x:;.word 0
  exit 0
  object 572
.size x,4;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 440
.size x,4;lw $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 440
.size x,4;la $2,x;x=y;y=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 440
.size x,4;x=y;y=3;la $2,x
  exit 0
  object 436
.size x,4;x=3;la $2,x
  exit 0
  object 436
.lcomm x,4;x=y;la $2,x;y=5
  msg Second pass... patching
  msg p.s(4) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 500
.lcomm x,4;x=y;y=5;la $2,x
  exit 0
  object 496
.lcomm x,4;x=y;y=5;lw $2,x
  exit 0
  object 496
.lcomm x,4;x=y;y:;la $2,x
  exit 0
  object 568
.lcomm x,4;x=y;la $2,x;y:
  exit 0
  object 568
.lcomm x,4;x=y;la $2,x
  exit 0
  object 568
.lcomm x,4;x=y;la $2,x;.data;y:;.word 0
  exit 0
  object 632
.lcomm x,4;x=y;la $2,x;.lcomm y,4
  exit 0
  object 568
.lcomm x,4;x=y;y=5;la $2,x+4
  exit 0
  object 496
.lcomm x,4;x=y+1;y=5;la $2,x
  exit 0
  object 496
.lcomm x,4;x=5;la $2,x
  exit 0
  object 496
.lcomm x,4;x=50000;la $2,x
  exit 0
  object 496
.lcomm x,4;x=y;y=50000;la $2,x
  exit 0
  object 496
.lcomm x,4;x=y;la $2,x;y=50000
  msg Second pass... patching
  msg p.s(4) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 500
.lcomm x,4;x=.;la $2,x
  exit 0
  object 568
.lcomm x,4;.data;x=.;la $2,x
  exit 0
  object 568
.comm x,4;x=y;y=5;la $2,x
  exit 0
  object 420
.comm x,4;x=5;la $2,x
  exit 0
  object 420
x=y;y=5;la $2,x
  exit 0
  object 420
x=y;la $2,x;y=5
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
.extern x,4;x=y;y=5;la $2,x
  exit 0
  object 420
.lcomm x,4;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;la $2,x+4;x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 500
.lcomm x,4;lw $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;sw $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;lw $2,x($3);x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 504
.lcomm x,4;lui $2,%hi(x);x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 496
.lcomm x,4;addiu $2,$3,%lo(x);x=3
  exit 0
  object 496
.lcomm x,4;addiu $2,$gp,%gp_rel(x);x=3
  msg p.s(3) : error: Error in binary constant, "addiu $2,$gp,%gp_rel(x)"
  exit 3
.lcomm x,4;.word x;x=3
  exit 0
  object 496
.lcomm x,4;li $2,x;x=3
  exit 0
  object 500
.lcomm x,4;la $2,x;x=.
  exit 0
  object 556
.lcomm x,4;la $2,x;.data;x=.
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;y:
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;.data;y:
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;.lcomm y,4
  exit 0
  object 556
.lcomm x,4;la $2,x;x=1.5
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,4;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,40;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 500
x=y;la $2,x;y=50000
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lui $2,%hi(x);x=3
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
lui $2,%hi(x);x=0x12345
  exit 0
  object 420
.lcomm x,4;lui $2,%hi(x);x=0x12345
  exit 0
  object 496
.lcomm x,4;lui $2,%hi(x);addiu $2,$2,%lo(x);x=0x12345
  exit 0
  object 500
.lcomm x,4;addiu $2,$2,%lo(x);x=0x12345
  exit 0
  object 496
.lcomm x,4;lui $2,%hi(x)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
lui $2,%hi(x);.lcomm x,4
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
lui $2,%hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
lui $2,%hi(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
.extern x,4;la $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.extern x,4;lw $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.extern x,4;la $2,x;x:
  msg p.s(4) : warning: Symbol x previously assumed to be in section .sbss, "x:"
  exit 0
  object 492
.extern x,4;la $2,x;.data;x:;.word 0
  msg p.s(5) : warning: Symbol x previously assumed to be in section .sbss, "x:"
  exit 0
  object 560
.extern x,4;la $2,x;.sdata;x:;.word 0
  msg p.s(5) : warning: Symbol x previously assumed to be in section .sbss, "x:"
  exit 0
  object 560
.extern x,4;la $2,x;.lcomm x,4
  exit 0
  object 556
.sdata;.word 0;x:;.text;la $2,x;x=3
  msg Second pass... patching
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;la $2,x;x=y;.data;y:;.word 0
  exit 0
  object 620
.lcomm x,4;la $2,x;x=3;la $3,x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;la $2,x;la $3,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;la $2,x;.word 0;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;nop;lw $2,x;nop;x=3
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,4;lw $2,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.comm x,4;la $2,x;x=y;y=3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.lcomm x,4;x=y*2;y=5
  exit 0
  object 432
.lcomm x,4;x=y*2;y=5;la $2,x
  exit 0
  object 496
.lcomm x,4;x=y*2;la $2,x;y=5
  msg Second pass... patching
  msg p.s(4) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 500
.lcomm x,4;x=y-z;y=5;z=1
  exit 0
  object 432
x:;x=y*2;y=5;.word x
  exit 0
  object 420
.globl x;x=y*2;y=5
  exit 0
  object 368
.word 0;x:;x=y*2;y=5;.globl x
  exit 0
  object 436
lui $2,%hi(x);x=0x18000
  exit 0
  object 420
lui $2,%hi(x);x=-1
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
lui $2,%hi(x);x=1.5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
lui $2,%hi(x);x=y;y=0x12345
  exit 0
  object 420
lui $2,%hi(x+4);x=0x12345
  exit 0
  object 420
lui $2,%hi(x);lui $3,%hi(x);x=0x12345
  exit 0
  object 424
lui $2,%hi(x);lui $3,%hi(y);x=0x12345
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
lui $2,%hi(x);addiu $2,$2,%lo(y);x=0x12345
  exit 0
  object 496
lui $2,%hi(x);.data;.word 0;x=0x12345
  exit 0
  object 484
