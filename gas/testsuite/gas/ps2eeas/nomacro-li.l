li $2,5
  exit 0
  object 420
li $2,0x10000
  exit 0
  object 420
li $2,-5
  exit 0
  object 420
li $2,0x8000
  exit 0
  object 420
la $2,4
  msg p.s(3) : error: Macro expansion is disabled, "la $2,4"
  exit 3
la $2,0x12345
  msg p.s(3) : error: Macro expansion is disabled, "la $2,0x12345"
  exit 3
la $2,4($3)
  msg p.s(3) : error: Macro expansion is disabled, "la $2,4($3)"
  exit 3
lw $2,4
  exit 0
  object 420
lw $2,0x12345
  msg p.s(3) : error: Value out of range, "lw $2,0x12345"
  exit 3
lw $2,r+4
  exit 0
  object 492
.data;r: .word 0;.text;lw $2,r
  exit 0
  object 560
.data;.globl r;r: .word 0;.text;lw $2,r
  exit 0
  object 560
.sdata;r: .word 0;.text;lw $2,r
  exit 0
  object 560
lw $2,r;.data;r: .word 0
  exit 0
  object 560
lw $2,r;.data;.globl r;r: .word 0
  exit 0
  object 560
.comm r,4;lw $2,r
  exit 0
  object 492
.comm r,40;lw $2,r
  exit 0
  object 492
ld $2,r
  exit 0
  object 492
sd $2,r
  exit 0
  object 492
lwc1 $f2,r
  exit 0
  object 492
swc1 $f2,r
  exit 0
  object 492
lq $2,r
  exit 0
  object 492
sq $2,r
  exit 0
  object 492
lb $2,r
  exit 0
  object 492
lbu $2,r
  exit 0
  object 492
lh $2,r
  exit 0
  object 492
lhu $2,r
  exit 0
  object 492
lwl $2,r
  exit 0
  object 492
sb $2,r
  exit 0
  object 492
ulw $2,0($3)
  msg p.s(3) : error: Macro expansion is disabled, "ulw $2,0($3)"
  exit 3
ulw $2,r
  msg p.s(3) : error: Macro expansion is disabled, "ulw $2,r"
  exit 3
div $3,$4
  msg p.s(3) : error: Macro expansion is disabled, "div $3,$4"
  exit 3
divu $3,$4
  msg p.s(3) : error: Macro expansion is disabled, "divu $3,$4"
  exit 3
div $0,$3,$4
  exit 0
  object 420
rem $2,$3,$4
  msg p.s(3) : error: Macro expansion is disabled, "rem $2,$3,$4"
  exit 3
addu $2,$3,5
  exit 0
  object 420
addu $2,$3,0x12345
  msg p.s(3) : error: Value out of range, "addu $2,$3,0x12345"
  exit 3
subu $2,$3,5
  exit 0
  object 420
and $2,$3,5
  exit 0
  object 420
and $2,$3,0x12345
  msg p.s(3) : error: Value out of range, "and $2,$3,0x12345"
  exit 3
beq $2,5,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "beq $2,5,f"
  exit 3
beq $2,$0,f;f:
  exit 0
  object 440
bgt $2,$3,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "bgt $2,$3,f"
  exit 3
blt $2,$0,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "blt $2,$0,f"
  exit 3
beqz $2,f;f:
  exit 0
  object 440
b f;f:
  exit 0
  object 440
bal f;f:
  exit 0
  object 440
neg $2,$3
  exit 0
  object 420
not $2,$3
  exit 0
  object 420
move $2,$3
  exit 0
  object 420
abs $2,$3
  msg p.s(3) : error: Macro expansion is disabled, "abs $2,$3"
  exit 3
mfc0 $2,$3
  exit 0
  object 420
sll $2,$3,40
  msg p.s(3) : error: Illegal operand value, "sll $2,$3,40"
  exit 3
dsll $2,$3,40
  exit 0
  object 420
seq $2,$3,$4
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,$4"
  exit 3
sne $2,$3,$4
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$3,$4"
  exit 3
slt $2,$3,5
  exit 0
  object 420
sltu $2,$3,0x12345
  msg p.s(3) : error: Value out of range, "sltu $2,$3,0x12345"
  exit 3
jal f;f:
  exit 0
  object 496
jal $3
  exit 0
  object 424
j $3
  exit 0
  object 424
jalr $3
  exit 0
  object 424
dli $2,0x123456789
  msg p.s(3) : error: Macro expansion is disabled, "dli $2,0x123456789"
  exit 3
li.s $f2,1.0
  msg p.s(3) : error: Macro expansion is disabled, "li.s"
  exit 3
li.d $f2,1.0
  msg p.s(3) : error: Macro expansion is disabled, "li.d"
  exit 3
l.s $f2,r
  exit 0
  object 492
s.s $f2,r
  exit 0
  object 492
lw $2,%lo(r)($3)
  exit 0
  object 492
lui $2,%hi(r)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
lw $2,%gp_rel(r)($28)
  msg p.s(3) : error: Error in binary constant, "lw $2,%gp_rel(r)($28)"
  exit 3
mtc1 $2,$f3;add.s $f3,$f3,$f4
  msg p.s(4) : error: Macro expansion is disabled, "add.s"
  exit 3
ld $2,0($3)
  exit 0
  object 420
sd $2,0x12345($3)
  msg p.s(3) : error: Value out of range, "sd $2,0x12345($3)"
  exit 3
nop
  exit 0
  object 420
lw $2,r($3)
  exit 0
  object 492
lw $2,r+4($3)
  exit 0
  object 492
.data;r: .word 0;.text;lw $2,r($3)
  exit 0
  object 560
lw $2,-0x8000($3)
  exit 0
  object 420
lw $2,0x7fff($3)
  exit 0
  object 420
lw $2,0x8000($3)
  msg p.s(3) : error: Value out of range, "lw $2,0x8000($3)"
  exit 3
