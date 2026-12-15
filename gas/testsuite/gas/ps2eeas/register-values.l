.word $1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half $at
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword $sp
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word $f1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word $zero
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word $kt0
  exit 0
  object 496
.word $pc
  exit 0
  object 496
.word $1+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 4+$1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word $1-$1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
x=$1;.word x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$1+4;.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
lui $2,$1
  msg p.s(2) : warning: Use of AT register, "lui $2,$1"
  msg p.s(2) : error: Illegal addressing mode, "lui $2,$1"
  exit 3
li $2,$ra
  msg p.s(2) : error: Illegal addressing mode, "li $2,$ra"
  exit 3
li $2,$1+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$3,$sp
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$3,$sp"
  exit 3
ori $2,$3,($1)
  msg p.s(2) : warning: Use of AT register, "ori $2,$3,($1)"
  msg p.s(2) : error: Illegal addressing mode, "ori $2,$3,($1)"
  exit 3
lw $2,$1
  msg p.s(2) : warning: Use of AT register, "lw $2,$1"
  msg p.s(2) : error: Illegal addressing mode, "lw $2,$1"
  exit 3
lw $2,$1($3)
  msg p.s(2) : warning: Use of AT register, "lw $2,$1($3)"
  msg p.s(2) : error: Illegal addressing mode, "lw $2,$1($3)"
  exit 3
lw $2,$f1($3)
  msg p.s(2) : error: Illegal index register specified, "lw $2,$f1($3)"
  exit 3
lw $2,$1+4($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j $f1
  msg p.s(2) : error: Illegal addressing mode, "j $f1"
  exit 3
j $1+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b $1
  msg p.s(2) : warning: Use of AT register, "b $1"
  msg p.s(2) : error: Illegal addressing mode, "b $1"
  exit 3
beq $2,$3,$31
  msg p.s(2) : error: Illegal addressing mode, "beq $2,$3,$31"
  exit 3
vcallms $1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
vcallms $sp+8
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sll $2,$3,$1
  msg p.s(2) : warning: Use of AT register, "sll $2,$3,$1"
  exit 0
  object 420
sll $2,$3,$f1
  msg p.s(2) : error: Illegal addressing mode, "sll $2,$3,$f1"
  exit 3
sll $2,$3,($1)
  msg p.s(2) : warning: Use of AT register, "sll $2,$3,($1)"
  msg p.s(2) : error: Illegal addressing mode, "sll $2,$3,($1)"
  exit 3
syscall $1
  msg p.s(2) : warning: Use of AT register, "syscall $1"
  msg p.s(2) : error: Illegal addressing mode, "syscall $1"
  exit 3
break ($1)
  msg p.s(2) : warning: Use of AT register, "break ($1)"
  msg p.s(2) : error: Illegal addressing mode, "break ($1)"
  exit 3
cache $1,0($2)
  msg p.s(2) : warning: Use of AT register, "cache $1,0($2)"
  msg p.s(2) : error: Illegal addressing mode, "cache $1,0($2)"
  exit 3
jal $31
  msg p.s(2) : error: The source and return address registers are the same, "jal $31"
  exit 3
jalr $31
  msg p.s(2) : error: The source and return address registers are the same, "jalr $31"
  exit 3
jalr $2,$2
  msg p.s(2) : error: The source and return address registers are the same, "jalr $2,$2"
  exit 3
jal $2,$2
  msg p.s(2) : error: The source and return address registers are the same, "jal $2,$2"
  exit 3
jalr $2
  exit 0
  object 420
