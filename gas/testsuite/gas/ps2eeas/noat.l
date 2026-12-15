sw $2,r
  msg p.s(3) : error: Assembler does not have AT register available, "sw $2,r"
  exit 3
lw $2,r
  exit 0
  object 504
blt $2,$3,f;f:
  msg p.s(3) : error: Assembler does not have AT register available, "blt $2,$3,f"
  exit 3
li.s $f2,1.0
  exit 0
  object 544
mul $2,$3,5
  msg p.s(3) : error: Assembler does not have AT register available, "mul $2,$3,5"
  exit 3
la $2,r
  exit 0
  object 504
addu $2,$2,0x12345
  msg p.s(3) : error: Assembler does not have AT register available, "addu $2,$2,0x12345"
  exit 3
addiu $2,$3,0x12345
  exit 0
  object 428
.set noreorder;mtc1 $2,$f2;.set reorder
  exit 0
  object 420
ulw $2,0($3)
  exit 0
  object 424
bne $2,5,f;f:
  msg p.s(3) : error: Assembler does not have AT register available, "bne $2,5,f"
  exit 3
li $1,0x12345
  exit 0
  object 424
addu $1,$2,$3
  exit 0
  object 420
sd $2,r
  msg p.s(3) : error: Assembler does not have AT register available, "sd $2,r"
  exit 3
