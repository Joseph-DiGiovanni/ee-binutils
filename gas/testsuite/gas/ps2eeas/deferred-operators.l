.word x;x=5
  exit 0
  object 420
.word x+1;x=0x80008000
  exit 0
  object 420
.word x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(x);x=0x18000
  exit 0
  object 420
.word %lo(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(x)+1;x=5
  exit 0
  object 420
.word (%hi(x));x=0x80008000
  exit 0
  object 420
.word -%lo(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(%lo(x));x=0x18000
  exit 0
  object 420
.half x;x:
  exit 0
  object 492
.half x*2;x=5
  exit 0
  object 420
.half -x;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.half %hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half %hi(x)+1;x=0x18000
  exit 0
  object 420
.half %lo(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half -%lo(x);x=5
  exit 0
  object 420
.half %hi(x+1);x=0x80008000
  exit 0
  object 420
.half %hi(%lo(x))
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte x+1;x=0x18000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte x*2;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte %hi(x);x=5
  exit 0
  object 420
.byte %lo(x);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte %hi(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte (%hi(x));x=0x18000
  exit 0
  object 420
.byte -%lo(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte %hi(%lo(x));x=5
  exit 0
  object 420
.dword x;x=0x80008000
  exit 0
  object 428
.dword x+1
  exit 0
  object 500
.dword -x;x=0x18000
  exit 0
  object 428
.dword %hi(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword %hi(x)+1;x=5
  exit 0
  object 428
.dword %lo(x)+1;x=0x80008000
  exit 0
  object 428
.dword (%hi(x))
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword %hi(x+1);x=0x18000
  exit 0
  object 428
.dword %hi(%lo(x));x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,x+1;x=5
  exit 0
  object 420
lui $2,x*2;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,-x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,%lo(x);x=0x18000
  exit 0
  object 420
lui $2,%hi(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,(%hi(x));x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
lui $2,-%lo(x);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,%hi(x+1)
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
addiu $2,$3,x;x=0x18000
  exit 0
  object 428
addiu $2,$3,x+1;x:
  exit 0
  object 508
addiu $2,$3,-x;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$3,%hi(x);x=0x80008000
  exit 0
  object 420
addiu $2,$3,%lo(x)
  exit 0
  object 492
addiu $2,$3,%lo(x)+1;x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$3,(%hi(x));x:
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
addiu $2,$3,%hi(x+1);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
addiu $2,$3,%hi(%lo(x));x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
ori $2,$3,x
  exit 0
  object 508
ori $2,$3,x*2;x=0x18000
  exit 0
  object 428
ori $2,$3,-x;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ori $2,$3,%lo(x);x=5
  exit 0
  object 420
ori $2,$3,%hi(x)+1;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
ori $2,$3,%lo(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ori $2,$3,-%lo(x);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
ori $2,$3,%hi(x+1);x:
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
andi $2,$3,x;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
andi $2,$3,x+1;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
andi $2,$3,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
andi $2,$3,%hi(x);x=0x18000
  exit 0
  object 420
andi $2,$3,%lo(x);x:
  exit 0
  object 492
andi $2,$3,%lo(x)+1;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
andi $2,$3,(%hi(x));x=0x80008000
  exit 0
  object 420
andi $2,$3,-%lo(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
andi $2,$3,%hi(%lo(x));x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
slti $2,$3,x;x:
  exit 0
  object 508
slti $2,$3,x*2;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
slti $2,$3,-x;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Value out of range
  exit 3
slti $2,$3,%hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
slti $2,$3,%hi(x)+1;x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
slti $2,$3,%lo(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
slti $2,$3,-%lo(x);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
slti $2,$3,%hi(x+1);x=0x80008000
  exit 0
  object 420
slti $2,$3,%hi(%lo(x))
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,x+1($3);x=0x18000
  exit 0
  object 428
lw $2,x*2($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,%hi(x)($3);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lw $2,%lo(x)($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lw $2,%hi(x)+1($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,(%hi(x))($3);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lw $2,-%lo(x)($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,%hi(%lo(x))($3);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lw $2,x;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lw $2,x+1
  exit 0
  object 504
lw $2,-x;x=0x18000
  exit 0
  object 424
lw $2,%hi(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,%hi(x)+1;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lw $2,%lo(x)+1;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lw $2,(%hi(x))
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,%hi(x+1);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
lw $2,%hi(%lo(x));x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sw $2,x+1($3);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
sw $2,x*2($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
sw $2,-x($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sw $2,%lo(x)($3);x=0x18000
  exit 0
  object 420
sw $2,%hi(x)+1($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sw $2,(%hi(x))($3);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
sw $2,-%lo(x)($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
sw $2,%hi(x+1)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ld $2,x($3);x=0x18000
  exit 0
  object 428
ld $2,x+1($3);x:
  exit 0
  object 508
ld $2,-x($3);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
ld $2,%hi(x)($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
ld $2,%lo(x)($3)
  exit 0
  object 492
ld $2,%lo(x)+1($3);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
ld $2,(%hi(x))($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ld $2,%hi(x+1)($3);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
ld $2,%hi(%lo(x))($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lwc1 $f0,x($3)
  exit 0
  object 508
lwc1 $f0,x*2($3);x=0x18000
  exit 0
  object 428
lwc1 $f0,-x($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lwc1 $f0,%lo(x)($3);x=5
  exit 0
  object 420
lwc1 $f0,%hi(x)+1($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lwc1 $f0,%lo(x)+1($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lwc1 $f0,-%lo(x)($3);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lwc1 $f0,%hi(x+1)($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,x;x=5
  exit 0
  object 424
li $2,x+1;x=0x80008000
  exit 0
  object 424
li $2,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,%hi(x);x=0x18000
  exit 0
  object 424
li $2,%lo(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,%lo(x)+1;x=5
  exit 0
  object 424
li $2,(%hi(x));x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,-%lo(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,%hi(%lo(x));x=0x18000
  exit 0
  object 424
dli $2,x;x:
  exit 0
  object 620
dli $2,x*2;x=5
  exit 0
  object 548
dli $2,-x;x=0x80008000
  exit 0
  object 548
dli $2,%hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dli $2,%hi(x)+1;x=0x18000
  exit 0
  object 548
dli $2,%lo(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dli $2,-%lo(x);x=5
  exit 0
  object 548
dli $2,%hi(x+1);x=0x80008000
  exit 0
  object 548
dli $2,%hi(%lo(x))
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,x+1;x=0x18000
  exit 0
  object 424
la $2,x*2;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,%hi(x);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,%lo(x);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,%hi(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,(%hi(x));x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,-%lo(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,%hi(%lo(x));x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,x($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
la $2,x+1($3)
  exit 0
  object 508
la $2,-x($3);x=0x18000
  exit 0
  object 428
la $2,%hi(x)($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
la $2,%hi(x)+1($3);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
la $2,%lo(x)+1($3);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
la $2,(%hi(x))($3)
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
la $2,%hi(x+1)($3);x=0x18000
  exit 0
  object 420
la $2,%hi(%lo(x))($3);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dla $2,x+1;x=5
  exit 0
  object 548
dla $2,x*2;x=0x80008000
  exit 0
  object 548
dla $2,-x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dla $2,%lo(x);x=0x18000
  exit 0
  object 548
dla $2,%hi(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dla $2,(%hi(x));x=5
  exit 0
  object 548
dla $2,-%lo(x);x=0x80008000
  exit 0
  object 548
dla $2,%hi(x+1)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addu $2,$3,x;x=0x18000
  exit 0
  object 428
addu $2,$3,x+1;x:
  exit 0
  object 508
addu $2,$3,-x;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addu $2,$3,%hi(x);x=0x80008000
  exit 0
  object 420
addu $2,$3,%lo(x)
  exit 0
  object 492
addu $2,$3,%lo(x)+1;x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addu $2,$3,(%hi(x));x:
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
addu $2,$3,%hi(x+1);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
addu $2,$3,%hi(%lo(x));x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
sub $2,$3,x
  exit 0
  object 508
sub $2,$3,x*2;x=0x18000
  exit 0
  object 428
sub $2,$3,-x;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sub $2,$3,%lo(x);x=5
  exit 0
  object 420
sub $2,$3,%hi(x)+1;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
sub $2,$3,%lo(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sub $2,$3,-%lo(x);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
sub $2,$3,%hi(x+1);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
and $2,$3,x;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
and $2,$3,x+1;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
and $2,$3,x*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
and $2,$3,%hi(x);x=0x18000
  exit 0
  object 420
and $2,$3,%lo(x);x:
  exit 0
  object 492
and $2,$3,%lo(x)+1;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
and $2,$3,(%hi(x));x=0x80008000
  exit 0
  object 420
and $2,$3,-%lo(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
and $2,$3,%hi(%lo(x));x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
slt $2,$3,x;x:
  exit 0
  object 508
slt $2,$3,x*2;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
slt $2,$3,-x;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Value out of range
  exit 3
slt $2,$3,%hi(x)
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
slt $2,$3,%hi(x)+1;x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
slt $2,$3,%lo(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
slt $2,$3,-%lo(x);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
slt $2,$3,%hi(x+1);x=0x80008000
  exit 0
  object 420
slt $2,$3,%hi(%lo(x))
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
seq $2,$3,x+1;x=0x18000
  exit 0
  object 432
seq $2,$3,x*2;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
seq $2,$3,%hi(x);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
seq $2,$3,%lo(x);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
seq $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
seq $2,$3,(%hi(x));x=0x18000
  exit 0
  object 424
seq $2,$3,-%lo(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
seq $2,$3,%hi(%lo(x));x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
beq $2,x,.+8;x=0x80008000
  exit 0
  object 448
beq $2,x+1,.+8
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,-x,.+8;x=0x18000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,%hi(x),.+8;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,%hi(x)+1,.+8;x=5
  exit 0
  object 448
beq $2,%lo(x)+1,.+8;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,(%hi(x)),.+8
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,%hi(x+1),.+8;x=0x18000
  exit 0
  object 448
beq $2,%hi(%lo(x)),.+8;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
teq $2,x+1;x=5
  exit 0
  object 420
teq $2,x*2;x=0x80008000
  exit 0
  object 420
teq $2,-x
  exit 0
  object 436
teq $2,%lo(x);x=0x18000
  exit 0
  object 420
teq $2,%hi(x)+1;x:
  exit 0
  object 436
teq $2,(%hi(x));x=5
  exit 0
  object 420
teq $2,-%lo(x);x=0x80008000
  exit 0
  object 420
teq $2,%hi(x+1)
  exit 0
  object 436
t=x;lui $2,t;x=0x18000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
t=x+1;lui $2,t;x:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=-x;lui $2,t;x=5
  exit 0
  object 420
t=%hi(x);lui $2,t;x=0x80008000
  exit 0
  object 420
t=%lo(x);lui $2,t
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%lo(x)+1;lui $2,t;x=0x18000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
t=(%hi(x));lui $2,t;x:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%hi(x+1);lui $2,t;x=5
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
t=%hi(%lo(x));lui $2,t;x=0x80008000
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 420
t=x;addiu $2,$3,t
  exit 0
  object 508
t=x*2;addiu $2,$3,t;x=0x18000
  exit 0
  object 428
t=-x;addiu $2,$3,t;x:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%lo(x);addiu $2,$3,t;x=5
  exit 0
  object 420
t=%hi(x)+1;addiu $2,$3,t;x=0x80008000
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
t=%lo(x)+1;addiu $2,$3,t
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=-%lo(x);addiu $2,$3,t;x=0x18000
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
t=%hi(x+1);addiu $2,$3,t;x:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=x;li $2,t;x=5
  exit 0
  object 424
t=x+1;li $2,t;x=0x80008000
  exit 0
  object 424
t=x*2;li $2,t
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%hi(x);li $2,t;x=0x18000
  exit 0
  object 424
t=%lo(x);li $2,t;x:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%lo(x)+1;li $2,t;x=5
  exit 0
  object 424
t=(%hi(x));li $2,t;x=0x80008000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
t=-%lo(x);li $2,t
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%hi(%lo(x));li $2,t;x=0x18000
  exit 0
  object 424
t=x;.word t;x:
  exit 0
  object 492
t=x*2;.word t;x=5
  exit 0
  object 420
t=-x;.word t;x=0x80008000
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
t=%hi(x);.word t
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%hi(x)+1;.word t;x=0x18000
  exit 0
  object 420
t=%lo(x)+1;.word t;x:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=-%lo(x);.word t;x=5
  exit 0
  object 420
t=%hi(x+1);.word t;x=0x80008000
  exit 0
  object 420
t=%hi(%lo(x));.word t
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
.fill 1,4,x+1;x=0x18000
  exit 0
  object 420
.fill 1,4,x*2;x:
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 1,4,%hi(x);x=5
  exit 0
  object 420
.fill 1,4,%lo(x);x=0x80008000
  exit 0
  object 420
.fill 1,4,%hi(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 1,4,(%hi(x));x=0x18000
  exit 0
  object 420
.fill 1,4,-%lo(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 1,4,%hi(%lo(x));x=5
  exit 0
  object 420
sll $2,$3,x;x=0x80008000
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,x"
  exit 3
sll $2,$3,x+1
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,x+1"
  exit 3
sll $2,$3,-x;x=0x18000
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,-x"
  exit 3
sll $2,$3,%hi(x);x:
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,%hi(x)"
  exit 3
sll $2,$3,%hi(x)+1;x=5
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,%hi(x)+1"
  exit 3
sll $2,$3,%lo(x)+1;x=0x80008000
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,%lo(x)+1"
  exit 3
sll $2,$3,(%hi(x))
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,(%hi(x))"
  exit 3
sll $2,$3,%hi(x+1);x=0x18000
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,%hi(x+1)"
  exit 3
sll $2,$3,%hi(%lo(x));x:
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,%hi(%lo(x))"
  exit 3
j x+1;x=5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j x*2;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j -x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j %lo(x);x=0x18000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j %hi(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j (%hi(x));x=5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j -%lo(x);x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j %hi(x+1)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$2,x*2;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$2,-x;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$2,x+1;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$2,1+x;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$2,x-y;x=5;y=2
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$2,(x);x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lui $2,x>>16;x=0x50000
  exit 0
  object 420
lui $2,x;x=5
  exit 0
  object 420
li $2,x*2;x=5
  exit 0
  object 424
li $2,x+1;x=5
  exit 0
  object 424
li $2,-x;x=5
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word x*2;x=5
  exit 0
  object 420
.word -x;x=5
  exit 0
  object 420
.word %lo(x);x=0x18000
  exit 0
  object 420
.word %hi(x)+1;x=0x18000
  exit 0
  object 420
.word %lo(x)+1;x=0x18000
  exit 0
  object 420
.half %hi(x);x=0x18000
  exit 0
  object 420
.half %lo(x);x=0x18000
  exit 0
  object 420
.byte %lo(x);x=0x18000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word %hi(x)*2;x=0x18000
  exit 0
  object 420
.word -%hi(x);x=0x18000
  exit 0
  object 420
.word ~%lo(x);x=0x18000
  exit 0
  object 420
.word %hi(x)+%lo(x);x=0x18000
  exit 0
  object 420
.word %hi(x+1);x=0x18000
  exit 0
  object 420
.word %lo(%hi(x));x=0x18000
  exit 0
  object 420
.word %hi(x);x=0x7fff8000
  exit 0
  object 420
.word %hi(x);x=0x80000000
  exit 0
  object 420
.word %hi(x);x=0xffff8000
  exit 0
  object 420
.word %lo(x);x=0xffff8000
  exit 0
  object 420
.word %lo(x);x=0x80008000
  exit 0
  object 420
.word %lo(x);x=0x7fff8000
  exit 0
  object 420
.word %hi(x);x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,%hi(x)+1;x=5
  exit 0
  object 420
lui $2,%hi(x)+1;x=0x18000
  exit 0
  object 420
addiu $2,$2,%lo(x)+1;x=5
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$2,%lo(x)+1;x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
addiu $2,$2,%lo(x)*2;x=0x18000
  exit 0
  object 428
lw $2,%lo(x)+1($3);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lw $2,%lo(x)($3);x=0x18000
  exit 0
  object 420
lw $2,%hi(x)($3);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
lw $2,%hi(x)+1($3);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 428
li $2,%lo(x);x=0x18000
  exit 0
  object 424
li $2,%hi(x)+1;x=0x18000
  exit 0
  object 424
li $2,%lo(x)+1;x=0x18000
  exit 0
  object 424
la $2,%hi(x);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,%lo(x);x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
la $2,%lo(x)+1;x=0x18000
  msg Second pass... patching
  msg p.s(2) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
t=%hi(x);.word t;x=0x18000
  exit 0
  object 420
t=%lo(x);.word t;x=0x18000
  exit 0
  object 420
t=%hi(x);lui $2,t;x=0x18000
  exit 0
  object 420
t=%lo(x);addiu $2,$2,t;x=0x18000
  exit 0
  object 420
t=%hi(x)+1;lui $2,t;x=0x18000
  exit 0
  object 420
.word %hi(x);x=y+1;y=0x18000
  exit 0
  object 420
addiu $2,$2,%lo(x)+1;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$2,%lo(x)+1;.data;x:
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,%hi(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$2,%lo(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword x*2;x=0x40000000
  exit 0
  object 428
t=x*2;.dword t;x=0x40000000
  exit 0
  object 428
.dword x+1;x=0x7fffffff
  exit 0
  object 428
.dword x+0;x=0x7fffffff
  exit 0
  object 428
.dword 0x7fffffff+1
  exit 0
  object 428
dli $2,x*2;x=0x40000000
  exit 0
  object 548
.dword -x;x=0x80000000
  exit 0
  object 428
.dword x<<1;x=0x40000000
  exit 0
  object 428
.dword x>>1;x=0xffffffff
  exit 0
  object 428
.dword x>>1;x=-1
  exit 0
  object 428
.dword x/2;x=0xfffffffe
  exit 0
  object 428
.dword x/2;x=-2
  exit 0
  object 428
.word x/2;x=0xfffffffe
  exit 0
  object 420
.dword ~x;x=0
  exit 0
  object 428
.dword ~x;x=0xffffffff
  exit 0
  object 428
.dword x*x;x=0x10000
  exit 0
  object 428
.dword x*y;x=0x10000;y=0x10000
  exit 0
  object 428
.dword x+y;x=0x7fffffff;y=1
  exit 0
  object 428
.dword x-y;x=0x80000000;y=1
  exit 0
  object 428
.dword x;x=0x40000000*2
  exit 0
  object 428
.dword x;x=y*2;y=0x40000000
  exit 0
  object 428
.dword x;x=y*2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.dword %hi(x);x=y*2;y=0x40000000
  exit 0
  object 428
.dword x==y;x=1;y=1
  exit 0
  object 428
.dword x<y;x=1;y=2
  exit 0
  object 428
.dword !x;x=0
  exit 0
  object 428
li $2,x;x=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x;x=-1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x;x=0x80000000
  exit 0
  object 424
li $2,x;x=0xffffffff
  exit 0
  object 424
li $2,x;x=0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x;x=-0x80000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x;x=-0x80000001
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x+1;x=0xffffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x*2;x=0x7fffffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x*2;x=0x40000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
li $2,x*4;x=0x40000000
  exit 0
  object 424
beq $2,x,.+8;x=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,x,.+8;x=-1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,x;x=0x8000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,x;x=0x7fff
  exit 0
  object 420
lui $2,x;x=-0x8000
  exit 0
  object 420
lui $2,x;x=-0x8001
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,x;x=0xffff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,x+1;x=0x7fff
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,x*2;x=0x4000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,-x;x=0x8000
  exit 0
  object 420
lui $2,-x;x=0x8001
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,x;x=0xffff8000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
lui $2,x;x=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
j x;x=0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j x*2;x=5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
jal x*2;x=0x80008000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
t=%hi(x)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%hi(x);x:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "t"
  exit 3
t=%hi(x)+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%hi(%lo(x))
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%lo(x)*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=%lo(x)*2;x=5;.word t
  exit 0
  object 420
