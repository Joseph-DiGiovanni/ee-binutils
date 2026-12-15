.word %lo(z)+bar;z=1
  exit 0
  object 496
.word %lo(z)+bar;z=L;L:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(z)+bar;z=y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(z)+bar
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(z)+bar;z=0x18000
  exit 0
  object 496
.half %lo(z)+bar;z=1
  exit 0
  object 496
.half %lo(z)+bar;z=0xffff
  exit 0
  object 496
.dword %lo(z)+bar;z=1
  exit 0
  object 500
.byte %lo(z)+bar;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar-%lo(z);z=1
  exit 0
  object 496
.word %lo(z)-bar;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+%lo(z)+1;z=1
  exit 0
  object 496
.word bar+1+%lo(z);z=1
  exit 0
  object 496
.word (bar+1)-%lo(z);z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar-1+%lo(z);z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+%lo(z)*2;z=1
  exit 0
  object 496
.word bar*%lo(z);z=1
  exit 0
  object 496
.word bar+%lo(z)+%hi(z);z=0x18000
  exit 0
  object 496
.word bar+z+%lo(z);z=1
  exit 0
  object 496
.word L+%lo(z);L:;z=1
  exit 0
  object 492
.word %lo(z)+L;z=1;L:
  exit 0
  object 492
L:;.word %lo(z)+L;z=1
  exit 0
  object 492
.word bar+%lo(L2-L1);L1:;nop;L2:
  exit 0
  object 536
.word bar+%lo(z);z=L2-L1;L1:;nop;L2:
  exit 0
  object 536
.word bar+%lo(z)-%lo(z);z=5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+(%lo(z)-%lo(z))
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+%lo(z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word bar+%lo(z);z='abcde'
  exit 0
  object 496
.word bar+%lo(z);z=0x123456789
  exit 0
  object 496
.word bar+%hi(z);z=0x123456789
  exit 0
  object 496
.word bar+%lo(z)+0xffff0000;z=0xffff
  exit 0
  object 496
.word bar+%lo(z)+0xffff0001;z=0xffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word -%lo(z)+bar;z=1
  exit 0
  object 496
.word ~%lo(z)+bar;z=1
  exit 0
  object 496
.word (%lo(z))+bar;z=1
  exit 0
  object 496
.word bar+(%lo(z));z=1
  exit 0
  object 496
.word bar+%lo(z+1);z=1
  exit 0
  object 496
.word bar+%lo(z*2);z=1
  exit 0
  object 496
.word bar+%lo(%hi(z));z=0x10000
  exit 0
  object 496
.word %lo(z)+%lo(y)+bar;z=1;y=2
  exit 0
  object 496
.word bar+%lo(z);.globl bar;z=1
  exit 0
  object 496
.word bar+%lo(z);bar=4;z=1
  exit 0
  object 420
.word bar+%lo(z);bar=y;z=1
  exit 0
  object 492
.word bar+%lo(z);.comm bar,4;z=1
  exit 0
  object 496
.word .+%lo(z);z=1
  exit 0
  object 476
.word %lo(z)+.;z=1
  exit 0
  object 476
li $2,bar+%lo(z);z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar+%lo(z);z=1
  exit 0
  object 508
.word (bar+1)-z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word (bar+1)-(z);z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+z-z;z=5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar*z;z=1
  exit 0
  object 496
.word bar*z;z=2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar*1
  exit 0
  object 496
.word L+z;L:;z=1
  exit 0
  object 492
.word z+L;z=1;L:
  exit 0
  object 492
.word L+1;L:
  exit 0
  object 492
.word bar+z;z=1.5
  exit 0
  object 496
.word %lo(z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word bar+%hi(z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
lw $2,bar+z;z=1
  exit 0
  object 508
lw $2,%lo(z)+bar;z=1
  exit 0
  object 508
la $2,bar+%lo(z);z=1
  exit 0
  object 508
sw $2,bar+%hi(z);z=0x18000
  exit 0
  object 508
lw $2,bar+%lo(z)($3);z=1
  exit 0
  object 512
.word t;t=bar+%lo(z)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=%lo(z)+1;z=1
  exit 0
  object 420
.word z*bar;z=1
  exit 0
  object 496
.word bar/z;z=1
  exit 0
  object 496
.word bar*z;z=1.0
  exit 0
  object 496
.word bar*z;z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar*z;z=0
  exit 0
  object 440
.word z*bar;z=0
  exit 0
  object 440
.word bar*z;z=0.0
  exit 0
  object 440
.word 0*bar
  exit 0
  object 440
.word bar/z;z=1.0
  exit 0
  object 496
.word bar%z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar<<z;z=0
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar>>z;z=0
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar|z;z=0
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar&z;z=-1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar^z;z=0
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar*z+1;z=1
  exit 0
  object 496
.word (bar*z)+1;z=1
  exit 0
  object 496
.word 1+bar*z;z=1
  exit 0
  object 496
.word bar*z-1;z=1
  exit 0
  object 496
.word bar+1*z;z=1
  exit 0
  object 496
.word (bar+1)*z;z=1
  exit 0
  object 496
.word (bar-1)*z;z=1
  exit 0
  object 496
.word bar*z*y;z=1;y=1
  exit 0
  object 496
.word bar*z;z=y;y=1
  exit 0
  object 496
.word bar*(z);z=1
  exit 0
  object 496
.word bar*%lo(z);z=0x10001
  exit 0
  object 496
.half bar*z;z=1
  exit 0
  object 496
.dword bar*z;z=1
  exit 0
  object 500
.word bar*z;z=1;.globl bar
  exit 0
  object 496
L:;.word L*z;z=1
  exit 0
  object 492
.word -bar*z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar*-z;z=-1
  exit 0
  object 496
.word bar+(2<<z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word (2<<z)+bar;z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word %lo(z)+bar;z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word bar*(2<<z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word bar|%lo(z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word y+(2<<z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word bar+(~z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word bar+(z|1);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word bar+(z%2);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.word bar+(z/0);z=1
  msg p.s(2) : error: Division by zero, ".word bar+(z/0)"
  exit 3
.word bar+(z%0);z=1
  msg p.s(2) : error: Remainder by zero, ".word bar+(z%0)"
  exit 3
.word (z/0)+bar;z=1
  msg p.s(2) : error: Division by zero, ".word (z/0)+bar"
  exit 3
.half bar+%lo(z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.dword bar+%hi(z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word bar+%lo(z)+%hi(y);z=1.5;y=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform operation on a floating point value
  exit 3
.word %lo(z)-65536+bar+0x123456789abcdef
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+0x123456789abcdef
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0xffffffff
  exit 0
  object 496
.word bar-0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar-0x80000001
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar-65536+0x123456789abcdef
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(z)+bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(z)-65536+bar
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word z+bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word z+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word 0x123456789+bar
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word 0x123456789+z+bar
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(z)-65536+bar+0x123456789abcdef;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x123456789;bar=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.half bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.half bar+0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte bar+0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword bar+0x123456789abcdef01
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar*2+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word (bar+0x123456789)*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+0x123456789-0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0x123456789abcdef+bar
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word z+bar;z=1
  exit 0
  object 496
.word z+bar+0x123456789;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word z+bar+0x123456789;z=-0x23456789
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word z+bar+0x123456789;z=-0x123456789
  exit 0
  object 496
.word z*2+bar;z=1
  exit 0
  object 496
.word z*2+bar+0x100000000;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word %lo(z)+bar+0x123456789;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+%lo(z);z=0x12345678
  exit 0
  object 496
.word bar+%lo(z)+0xffffffff;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+%hi(z)+0xffffffff;z=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar-z;z=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+z;z=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word z+bar;z=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+(z+0x100000000);z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+z+0x100000000;z=0
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+z+0x100000000;z=-1
  exit 0
  object 496
.half bar+z;z=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.half z+bar+0x10000;z=-1
  exit 0
  object 496
.half z+bar+0x10000;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte z+bar;z=0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword z+bar+0x123456789abcdef01;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0x12345678abcdef01
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword 0x123456789abcdef01
  msg p.s(2) : error: Value out of range, ".dword 0x123456789abcdef01"
  exit 3
.dword bar-0x123456789abcdef01
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0x10000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0xffffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+z;z=0x123456789abcdef01
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword z+bar;z=0x123456789abcdef01
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa bar+0x123456789abcdef01
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+0x123456789abcdef01
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword 0x123456789abcdef01+bar
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+(0x123456789abcdef01)
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0x80000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0xfffffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar
  exit 0
  object 500
.dword bar+0x7fffffff
  exit 0
  object 500
.dword bar+0x80000000
  exit 0
  object 500
.dword bar+0xffffffff
  exit 0
  object 500
.dword bar+0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar-0x80000000
  exit 0
  object 500
.dword bar-0x80000001
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar-0xffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar-0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0x7fffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar-0x8000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+z;z=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+z;z=0xffffffff
  exit 0
  object 500
.dword L+0x100000000;L:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
L:;.dword L+0x100000000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.dword .+0x100000000
  exit 0
  object 484
.dword bar+1.5e10
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+'abcdefghi'
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+'abcdefgh'
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+'abcde'
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+'abcde'
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0x100000000-0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword (bar+0x100000000)-0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word .+0x100000000
  exit 0
  object 476
.word .-0x80000001
  exit 0
  object 476
.half .+0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword .+0x7fffffffffffffff
  exit 0
  object 484
.dword .-0x100000000
  exit 0
  object 484
.data;.dword .+0x100000000
  exit 0
  object 484
.word 0;.dword .+0x100000000
  exit 0
  object 492
.dword .+z;z=0x100000000
  exit 0
  object 484
.word bar+0xffffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0xffffffff00000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+0xffffffff80000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+(-1)
  exit 0
  object 500
.dword bar-1
  exit 0
  object 500
.dword bar+0x8000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x8000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x10000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar-0x10000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+z;z=0xffffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+z;z=0xffffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+z;z=0x10000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword bar+z;z=-1
  exit 0
  object 500
.half bar+0xffffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.half bar-1
  exit 0
  object 496
.word 2*3|4
  exit 0
  object 420
.word 0*x|'a'
  exit 0
  object 436
.word 0*%hi(x)
  exit 0
  object 436
.word 0*%hi(x)|1
  exit 0
  object 436
.word %hi(0)*%hi(x)
  exit 0
  object 436
.word %hi(!0x1f)*%hi(x)
  exit 0
  object 436
.word %hi(x)*0
  exit 0
  object 436
.word 0*%lo(x)
  exit 0
  object 436
.word 0.0*%hi(x)
  exit 0
  object 436
.word 1*%hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(x)*1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0*(%hi(x)+1)
  exit 0
  object 436
.word 0*%hi(x+1)
  exit 0
  object 436
.half 0*%hi(x)|'a'
  exit 0
  object 436
.half 1.5,%hi(!0x1f) * %hi(x)|'a',+255
  exit 0
  object 440
.word 0*%hi(x);x=0x12345678
  exit 0
  object 420
.word 1*%hi(x);x=0x12345678
  exit 0
  object 420
.word 0&%hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0/%hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x*0
  exit 0
  object 436
lw $2,z+bar;z=1
  exit 0
  object 508
lw $2,bar-z;z=1
  exit 0
  object 508
lw $2,(bar+1)-z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar+z-z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar*z;z=1
  exit 0
  object 508
lw $2,bar*z;z=0
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 444
lw $2,bar*z;z=2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar+z;z=y
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar+z
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar+z;z=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Value out of range
  exit 3
lw $2,bar+z;z=0x12345678
  exit 0
  object 508
lw $2,bar+z;z=0xffffffffffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Value out of range
  exit 3
lw $2,bar+z($3);z=1
  exit 0
  object 512
lw $2,bar+z($0);z=1
  exit 0
  object 512
lw $2,L+z;L:;z=1
  exit 0
  object 504
L:;lw $2,L+z;z=1
  exit 0
  object 504
lw $2,L+z;L:;z=-4
  exit 0
  object 504
lw $2,.+z;z=1
  exit 0
  object 488
sw $2,bar+z;z=1
  exit 0
  object 508
lb $2,bar+z;z=1
  exit 0
  object 508
sd $2,bar+z;z=1
  exit 0
  object 508
ld $2,bar+z;z=1
  exit 0
  object 508
lq $2,bar+z;z=1
  exit 0
  object 508
lwc1 $f2,bar+z;z=1
  exit 0
  object 508
ulw $2,bar+z;z=1
  exit 0
  object 516
la $2,bar+z;z=1
  exit 0
  object 508
la $2,bar+z($3);z=1
  exit 0
  object 512
dla $2,bar+z;z=1
  exit 0
  object 628
li $2,bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar+%lo(y);z=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,bar+%hi(z);z=0x18000
  exit 0
  object 508
lw $2,bar+(2<<z);z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  msg p.s(2) : error: Shift count must be an integer
  exit 3
lw $2,bar+z;z=1.5
  exit 0
  object 508
la $2,bar+z;z=1.5
  exit 0
  object 508
lw $2,bar|z;z=0
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$3,bar+z;z=1
  exit 0
  object 512
addiu $2,$3,z;z=1
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lui $2,bar+z;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar+z;z=1
  exit 0
  object 496
lw $2,bar+z;.globl bar;z=1
  exit 0
  object 508
lw $2,bar+z;.comm bar,4;z=1
  exit 0
  object 508
.comm bar,4;lw $2,bar+z;z=1
  exit 0
  object 508
.lcomm bar,4;lw $2,bar+z;z=1
  exit 0
  object 572
lw $2,bar+z;.lcomm bar,4;z=1
  exit 0
  object 572
.sdata;bar:.word 0;.text;lw $2,bar+z;z=1
  exit 0
  object 576
j bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
jal bar+z;z=4
  exit 0
  object 496
b bar+z;z=4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,bar+z;z=4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lw $2,bar+z($3);z=1
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=2
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lw $2,L+z;L:;z=1
  exit 0
  object 492
.set nomacro;lw $2,bar+z;.globl bar;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar+z;.comm bar,4;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar+z;.extern bar;z=1
  exit 0
  object 496
.set nomacro;la $2,bar+z;z=1
  msg p.s(3) : error: Macro expansion is disabled, "la $2,bar+z"
  exit 3
.set nomacro;sw $2,bar+z;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar+z;z=0x10000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.sdata;bar:.word 0;.text;.set nomacro;lw $2,bar+z;z=1
  exit 0
  object 564
dla $2,bar+z;z=2
  exit 0
  object 628
dla $2,bar*z;z=2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dla $2,L+z;L:;z=2
  exit 0
  object 620
dla $2,bar+z;z=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
dla $2,bar+z($3);z=1
  exit 0
  object 512
.set nomacro;dla $2,bar+z;z=1
  msg p.s(3) : error: Macro expansion is disabled, "dla $2,bar+z"
  exit 3
lw $2,bar+z;z=0x8000
  exit 0
  object 508
lw $2,bar+z;z=-0x80000000
  exit 0
  object 508
lw $2,bar+z;z=0xffffffff
  exit 0
  object 508
la $2,bar+z;z=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Value out of range
  exit 3
.set nomacro;lw $2,bar+z;z=0
  exit 0
  object 496
.set nomacro;lw $2,bar+0
  exit 0
  object 496
.set nomacro;lw $2,bar*1
  exit 0
  object 496
.set nomacro;lw $2,(bar)
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.extern bar
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.comm bar,4
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;lw $2,bar*z;bar:;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar*z;.data;bar:;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar*z($3);z=1
  exit 0
  object 496
.set nomacro;lw $2,bar+z($3);z=0x10000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.set nomacro;lw $2,bar+z($3);z=0x8000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.set nomacro;lw $2,bar+z($3);z=-0x8001
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.set nomacro;lw $2,bar*z($3);z=2
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lw $2,L+z($3);L:;z=4
  exit 0
  object 492
.set nomacro;sw $2,bar+z($0);z=4
  exit 0
  object 496
