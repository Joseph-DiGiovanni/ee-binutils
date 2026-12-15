li.d $f4,0x1p-1022
  msg p.s(2) : error: Unexpected text at end of line, "li.d"
  exit 3
li.d $f4,0x10
  exit 0
  object 424
li.s $f4,0x10
  exit 0
  object 424
li.s $f4,0x1p3
  msg p.s(2) : error: Unexpected text at end of line, "li.s"
  exit 3
li.d $f4,1e-320
  exit 0
  object 420
li.d $f4,1.0e-310
  exit 0
  object 420
li.d $f4,1e400
  exit 0
  object 424
li.d $f4,-1e400
  exit 0
  object 424
li.s $f4,1e40
  exit 0
  object 424
li.s $f4,1e-50
  exit 0
  object 420
li.s $f4,1e-40
  exit 0
  object 428
li.s $f4,1.5e
  msg p.s(2) : error: Unexpected text at end of line, "li.s"
  exit 3
li.d $f4,1.5x
  msg p.s(2) : error: Unexpected text at end of line, "li.d"
  exit 3
li.s $f4,1.5 x
  msg p.s(2) : error: Unexpected text at end of line, "li.s"
  exit 3
li.s $f4,.5
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.d $f4,-.5
  msg p.s(2) : error: Operand must be a constant, "li.d"
  exit 3
li.s $f4,inf
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.s $f4,'a'
  exit 0
  object 424
li.s $f2,1+1
  exit 0
  object 424
li.d $f2,1+1
  exit 0
  object 424
li.d $f2,1.5*2
  exit 0
  object 424
li.s $f2,y;y=2
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.s $f2,x
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.d $f4,x
  msg p.s(2) : error: Operand must be a constant, "li.d"
  exit 3
y=1.5;li.s $f2,y
  exit 0
  object 424
li.s $f2,
  msg p.s(2) : error: Unexpected end of line in expression, "li.s"
  exit 3
li $2,5x
  msg p.s(2) : error: Unexpected text at end of line, "li $2,5x"
  exit 3
addiu $2,$3,5x
  msg p.s(2) : error: Unexpected text at end of line, "addiu $2,$3,5x"
  exit 3
lw $2,4x
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4x"
  exit 3
lw $2,4($3)x
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4($3)x"
  exit 3
lw $2,x y
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,x y"
  exit 3
li $2,5 6
  msg p.s(2) : error: Unexpected text at end of line, "li $2,5 6"
  exit 3
nop x
  msg p.s(2) : error: Unexpected text at end of line, "nop x"
  exit 3
j 5x
  msg p.s(2) : error: Unexpected text at end of line, "j 5x"
  exit 3
beq $2,$3,5x
  msg p.s(2) : error: Unexpected text at end of line, "beq $2,$3,5x"
  exit 3
sll $2,$3,4x
  msg p.s(2) : error: Unexpected text at end of line, "sll $2,$3,4x"
  exit 3
syscall 5x
  msg p.s(2) : error: Unexpected text at end of line, "syscall 5x"
  exit 3
addu $2,$3,$4 x
  msg p.s(2) : error: Unexpected text at end of line, "addu $2,$3,$4 x"
  exit 3
addu $2,$3,$4x
  exit 0
  object 512
add.s $f1,$f2,$f3x
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
mtc1 $2,$f3x
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $2,$f3x"
  exit 3
addu $2,$3x,$4
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$3x,$4"
  exit 3
lw $2,4,5
  msg p.s(2) : error: Illegal addressing mode, "lw $2,4,5"
  exit 3
addu $2 $3
  msg p.s(2) : error: Illegal addressing mode, "addu $2 $3"
  exit 3
lw $2,
  msg p.s(2) : error: Unexpected end of line in expression, "lw $2,"
  exit 3
li $2,
  msg p.s(2) : error: Unexpected end of line in expression, "li $2,"
  exit 3
addiu $2,$3,
  msg p.s(2) : error: Unexpected end of line in expression, "addiu $2,$3,"
  exit 3
.word
  msg p.s(2) : error: Unexpected end of line in expression, ".word"
  exit 3
.word 1,
  msg p.s(2) : error: Unexpected end of line in expression, ".word 1,"
  exit 3
