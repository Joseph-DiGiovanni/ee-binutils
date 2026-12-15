add $1 x,$2,$3
  msg p.s(2) : warning: Use of AT register, "add $1 x,$2,$3"
  msg p.s(2) : error: Illegal addressing mode, "add $1 x,$2,$3"
  exit 3
add $2,$1 x,$3
  msg p.s(2) : warning: Use of AT register, "add $2,$1 x,$3"
  msg p.s(2) : error: Unexpected text at end of line, "add $2,$1 x,$3"
  exit 3
add $1,$1,$1 x
  msg p.s(2) : warning: Use of AT register, "add $1,$1,$1 x"
  msg p.s(2) : warning: Use of AT register, "add $1,$1,$1 x"
  msg p.s(2) : warning: Use of AT register, "add $1,$1,$1 x"
  msg p.s(2) : error: Unexpected text at end of line, "add $1,$1,$1 x"
  exit 3
and $1,$1,$1,$1
  msg p.s(2) : warning: Use of AT register, "and $1,$1,$1,$1"
  msg p.s(2) : warning: Use of AT register, "and $1,$1,$1,$1"
  msg p.s(2) : warning: Use of AT register, "and $1,$1,$1,$1"
  msg p.s(2) : warning: Use of AT register, "and $1,$1,$1,$1"
  msg p.s(2) : error: Illegal addressing mode, "and $1,$1,$1,$1"
  exit 3
addu $at,$2,$3,$4
  msg p.s(2) : warning: Use of AT register, "addu $at,$2,$3,$4"
  msg p.s(2) : error: Illegal addressing mode, "addu $at,$2,$3,$4"
  exit 3
add $1,,$3
  msg p.s(2) : warning: Use of AT register, "add $1,,$3"
  msg p.s(2) : error: Syntax error in expression, "add $1,,$3"
  exit 3
add ,$1,$3
  msg p.s(2) : error: Syntax error in expression, "add ,$1,$3"
  exit 3
add $1,$2,$3,
  msg p.s(2) : warning: Use of AT register, "add $1,$2,$3,"
  msg p.s(2) : error: Unexpected end of line in expression, "add $1,$2,$3,"
  exit 3
lw $2,0 ($1) x
  msg p.s(2) : warning: Use of AT register, "lw $2,0 ($1) x"
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,0 ($1) x"
  exit 3
sw $1,0($1)x
  msg p.s(2) : warning: Use of AT register, "sw $1,0($1)x"
  msg p.s(2) : warning: Use of AT register, "sw $1,0($1)x"
  msg p.s(2) : error: Unexpected text at end of line, "sw $1,0($1)x"
  exit 3
add.s $f1,$f2,$1
  msg p.s(2) : warning: Use of AT register, "add.s"
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
mfc1 $2,$1
  exit 0
  object 420
mtc1 $1,$f1 x
  msg p.s(2) : warning: Use of AT register, "mtc1 $1,$f1 x"
  msg p.s(2) : error: Unexpected text at end of line, "mtc1 $1,$f1 x"
  exit 3
mfc0 $1 x
  msg p.s(2) : warning: Use of AT register, "mfc0 $1 x"
  msg p.s(2) : error: Illegal addressing mode, "mfc0 $1 x"
  exit 3
mfc0 $2,$1 x
  msg p.s(2) : error: Unexpected text at end of line, "mfc0 $2,$1 x"
  exit 3
qmtc2 $1,$vf1 x
  msg p.s(2) : warning: Use of AT register, "qmtc2 $1,$vf1 x"
  msg p.s(2) : error: Unexpected text at end of line, "qmtc2 $1,$vf1 x"
  exit 3
sll $1,$2,40
  msg p.s(2) : warning: Use of AT register, "sll $1,$2,40"
  msg p.s(2) : error: Illegal operand value, "sll $1,$2,40"
  exit 3
sll $1,$2,x
  msg p.s(2) : warning: Use of AT register, "sll $1,$2,x"
  msg p.s(2) : error: Operand must be a constant, "sll $1,$2,x"
  exit 3
syscall $1
  msg p.s(2) : warning: Use of AT register, "syscall $1"
  msg p.s(2) : error: Illegal addressing mode, "syscall $1"
  exit 3
break $1 x
  msg p.s(2) : warning: Use of AT register, "break $1 x"
  msg p.s(2) : error: Illegal addressing mode, "break $1 x"
  exit 3
viadd $vi1,$vi2,$1
  msg p.s(2) : error: Illegal register usage, "viadd $vi1,$vi2,$1"
  exit 3
add $AT x,$2,$3
  msg p.s(2) : error: Illegal addressing mode, "add $AT x,$2,$3"
  exit 3
.set noat;add $1 x,$2,$3
  msg p.s(3) : error: Illegal addressing mode, "add $1 x,$2,$3"
  exit 3
