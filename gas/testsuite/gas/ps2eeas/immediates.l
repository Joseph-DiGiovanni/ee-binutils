addiu $2,$3,r
  exit 0
  object 508
ori $2,$3,r
  exit 0
  object 508
addu $2,$3,r
  exit 0
  object 508
slt $2,$3,r
  exit 0
  object 508
sub $2,$3,r
  exit 0
  object 508
addiu $2,$3,4-r
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,r
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,r+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.sdata;r: .word 0;.text;addiu $2,$3,r
  exit 0
  object 564
.set nomacro;addiu $2,$3,r
  exit 0
  object 492
.set nomacro;sub $2,$3,r
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;li $2,r
  msg p.s(3) : error: Macro expansion is disabled, "li $2,r"
  exit 3
la $2,($3)
  exit 0
  object 420
la $2,%lo(r)($3)
  exit 0
  object 492
la $2,%hi(r)($3)
  msg Second pass... patching
  msg p.s(2) : error: Could not pair all HI relocs with LOs
  exit 3
lw $2,%lo(r)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lw $2,%hi(r)($3)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
lw $2,($a0)
  exit 0
  object 420
