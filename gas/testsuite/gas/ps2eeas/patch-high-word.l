la $2,x;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=50000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=0x8000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=0x7fff
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=0xffff
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=0x10000
  exit 0
  object 424
la $2,x;x=0x18000
  exit 0
  object 424
la $2,x;x=0xffff8000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Value out of range
  exit 3
la $2,x;x=-1
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=-0x8000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=-0x8001
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=0x7fff8000
  exit 0
  object 424
la $2,x;x=0xffff0000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=0
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lw $2,x;x=50000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lw $2,x;x=-1
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
sw $2,x($3);x=0xc000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$3,x;x=50000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$3,x;x=0x10000
  exit 0
  object 428
la $2,x+0x8000;x=0
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lui $2,%hi(x);addiu $2,$2,%lo(x);x=50000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=0x17fff8000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Value out of range
  exit 3
la $2,x;x=-0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Value out of range
  exit 3
la $2,x;x=0xffffffff
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Value out of range
  exit 3
la $2,x;x=0x80000000
  exit 0
  object 424
la $2,x;x=-0x80000000
  exit 0
  object 424
la $2,x;x=0xffff7fff
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=-0x10000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x;x=-0x10001
  exit 0
  object 424
la $2,x;x=-0x18000
  exit 0
  object 424
la $2,x;x=-0x18001
  exit 0
  object 424
lw $2,x;x=0xffff8000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  msg p.s(2) : error: Value out of range
  exit 3
.lcomm x,4;addiu $2,$gp,%gp_rel(x);x=3
  msg p.s(3) : error: Error in binary constant, "addiu $2,$gp,%gp_rel(x)"
  exit 3
.lcomm x,4;lw $2,%gp_rel(x)($gp);x=3
  msg p.s(3) : error: Error in binary constant, "lw $2,%gp_rel(x)($gp)"
  exit 3
