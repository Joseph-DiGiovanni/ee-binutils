nop,
  msg p.s(2) : error: Unexpected text at end of line, "nop,"
  exit 3
nop ,
  msg p.s(2) : error: Unexpected text at end of line, "nop ,"
  exit 3
nop, 
  msg p.s(2) : error: Unexpected text at end of line, "nop,"
  exit 3
nop,x
  msg p.s(2) : error: Unexpected text at end of line, "nop,x"
  exit 3
nop,,
  msg p.s(2) : error: Unexpected text at end of line, "nop,,"
  exit 3
vnop ,
  msg p.s(2) : error: Unexpected text at end of line, "vnop ,"
  exit 3
vnop,
  msg p.s(2) : error: Unexpected text at end of line, "vnop,"
  exit 3
vwaitq ,
  msg p.s(2) : error: Unexpected text at end of line, "vwaitq ,"
  exit 3
eret,$5
  msg p.s(2) : error: Unexpected text at end of line, "eret,$5"
  exit 3
sync,
  msg p.s(2) : error: Unexpected text at end of line, "sync,"
  exit 3
sync.l ,x
  msg p.s(2) : error: Unexpected text at end of line, "sync.l"
  exit 3
sync.l,
  msg p.s(2) : error: Sync type not recognised, "sync.l,"
  exit 3
sync.p,x
  msg p.s(2) : error: Sync type not recognised, "sync.p,x"
  exit 3
sync.
  msg p.s(2) : error: Sync type not recognised, "sync."
  exit 3
sync.x
  msg p.s(2) : error: Sync type not recognised, "sync.x"
  exit 3
ssnop,x
  msg p.s(2) : error: Unrecognised opcode "ssnop", "ssnop,x"
  exit 3
foo,x
  msg p.s(2) : error: Unrecognised opcode "foo", "foo,x"
  exit 3
syscall,
  msg p.s(2) : error: Syntax error in expression, "syscall,"
  exit 3
syscall ,
  msg p.s(2) : error: Syntax error in expression, "syscall ,"
  exit 3
syscall 1,
  msg p.s(2) : error: Unexpected end of line in expression, "syscall 1,"
  exit 3
break 1,,
  msg p.s(2) : error: Syntax error in expression, "break 1,,"
  exit 3
addu $2,$3,$4,
  msg p.s(2) : error: Unexpected end of line in expression, "addu $2,$3,$4,"
  exit 3
addu $2,$3,$4 ,
  msg p.s(2) : error: Unexpected end of line in expression, "addu $2,$3,$4 ,"
  exit 3
addu $2,$3,$4, ,
  msg p.s(2) : error: Syntax error in expression, "addu $2,$3,$4, ,"
  exit 3
addu $2,$3,$4,,
  msg p.s(2) : error: Syntax error in expression, "addu $2,$3,$4,,"
  exit 3
addu $2,$3,$4,x
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$3,$4,x"
  exit 3
addu $2,,$4
  msg p.s(2) : error: Syntax error in expression, "addu $2,,$4"
  exit 3
addu ,$2,$3,$4
  msg p.s(2) : error: Syntax error in expression, "addu ,$2,$3,$4"
  exit 3
addu,$2,$3,$4
  msg p.s(2) : error: Syntax error in expression, "addu,$2,$3,$4"
  exit 3
addu
  msg p.s(2) : error: Unexpected end of line in expression, "addu"
  exit 3
addu 
  msg p.s(2) : error: Unexpected end of line in expression, "addu"
  exit 3
lw
  msg p.s(2) : error: Unexpected end of line in expression, "lw"
  exit 3
lw $2,0($3),
  msg p.s(2) : error: Unexpected end of line in expression, "lw $2,0($3),"
  exit 3
lw $2,(,$3)
  msg p.s(2) : error: Syntax error in expression, "lw $2,(,$3)"
  exit 3
jr $31,
  msg p.s(2) : error: Unexpected end of line in expression, "jr $31,"
  exit 3
jr $31,,
  msg p.s(2) : error: Syntax error in expression, "jr $31,,"
  exit 3
mfhi $2,
  msg p.s(2) : error: Unexpected end of line in expression, "mfhi $2,"
  exit 3
mult $2,
  msg p.s(2) : error: Unexpected end of line in expression, "mult $2,"
  exit 3
j 1f,;1:
  msg p.s(2) : error: Unexpected end of line in expression, "j 1f,"
  exit 3
beq $2,$3,1f,,;1:
  msg p.s(2) : error: Syntax error in expression, "beq $2,$3,1f,,"
  exit 3
add.s $f0,$f1,$f2,
  msg p.s(2) : error: Unexpected end of line in expression, "add.s"
  exit 3
mfc0 $2,$12,
  msg p.s(2) : error: Unexpected end of line in expression, "mfc0 $2,$12,"
  exit 3
mfc1 $2,$f1,
  msg p.s(2) : error: Unexpected end of line in expression, "mfc1 $2,$f1,"
  exit 3
neg $2,$3,
  msg p.s(2) : error: Unexpected end of line in expression, "neg $2,$3,"
  exit 3
neg $2,$3,x
  msg p.s(2) : error: Illegal addressing mode, "neg $2,$3,x"
  exit 3
neg $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "neg $2,$3,$4"
  exit 3
teq $2,$3,
  msg p.s(2) : error: Unexpected end of line in expression, "teq $2,$3,"
  exit 3
teq $2,$3,,
  msg p.s(2) : error: Syntax error in expression, "teq $2,$3,,"
  exit 3
qmtc2 $2,$vf1,
  msg p.s(2) : error: Unexpected text at end of line, "qmtc2 $2,$vf1,"
  exit 3
qmfc2.i $2,$vf1,x
  msg p.s(2) : error: Unexpected text at end of line, "qmfc2.i"
  exit 3
cfc2 $2,$vi1,$3
  msg p.s(2) : error: Unexpected text at end of line, "cfc2 $2,$vi1,$3"
  exit 3
cfc2 $2,$1,
  msg p.s(2) : error: Unexpected end of line in expression, "cfc2 $2,$1,"
  exit 3
lqc2 $vf1,0($2),
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,0($2),"
  exit 3
sqc2 $vf1,0($2),,
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,0($2),,"
  exit 3
bc2f 1f,;1:
  msg p.s(2) : error: Unexpected end of line in expression, "bc2f 1f,"
  exit 3
c.eq.s $f0,$f1,x
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
c.eq.s $f0,$f1 x
  msg p.s(2) : error: Unexpected text at end of line, "c.eq.s"
  exit 3
