mtsah $14,bar x
  msg p.s(2) : error: Operand must be a constant, "mtsah $14,bar x"
  exit 3
mtsah $14,(bar) x
  msg p.s(2) : error: Operand must be a constant, "mtsah $14,(bar) x"
  exit 3
mtsah $14,1f x
  msg p.s(2) : error: Operand must be a constant, "mtsah $14,1f x"
  exit 3
mtsah $14,bar 4
  msg p.s(2) : error: Operand must be a constant, "mtsah $14,bar 4"
  exit 3
mtsab $14,bar+1 x
  msg p.s(2) : error: Operand must be a constant, "mtsab $14,bar+1 x"
  exit 3
mtsab $14,x=1
  msg p.s(2) : error: Operand must be a constant, "mtsab $14,x=1"
  exit 3
mtsab $14,4,5
  msg p.s(2) : error: Illegal addressing mode, "mtsab $14,4,5"
  exit 3
sll $2,$3,4 x
  msg p.s(2) : error: Unexpected text at end of line, "sll $2,$3,4 x"
  exit 3
sll $2,$3,bar x y
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,bar x y"
  exit 3
sll $2,$3,bar$3
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,bar$3"
  exit 3
dsll $2,$3,bar,
  msg p.s(2) : error: Unexpected end of line in expression, "dsll $2,$3,bar,"
  exit 3
break bar x
  msg p.s(2) : error: Operand must be a constant, "break bar x"
  exit 3
break (bar) x
  msg p.s(2) : error: Operand must be a constant, "break (bar) x"
  exit 3
break 1f x
  msg p.s(2) : error: Operand must be a constant, "break 1f x"
  exit 3
break bar 4
  msg p.s(2) : error: Operand must be a constant, "break bar 4"
  exit 3
syscall bar+1 x
  msg p.s(2) : error: Operand must be a constant, "syscall bar+1 x"
  exit 3
syscall x=1
  msg p.s(2) : error: Operand must be a constant, "syscall x=1"
  exit 3
syscall 4,5
  msg p.s(2) : error: Illegal addressing mode, "syscall 4,5"
  exit 3
mfps $2,4 x
  msg p.s(2) : error: Illegal operand value, "mfps $2,4 x"
  exit 3
mtpc $2,bar,
  msg p.s(2) : error: Unexpected end of line in expression, "mtpc $2,bar,"
  exit 3
teqi $2,bar x
  msg p.s(2) : error: Unexpected text at end of line, "teqi $2,bar x"
  exit 3
teqi $2,(bar) x
  msg p.s(2) : error: Unexpected text at end of line, "teqi $2,(bar) x"
  exit 3
teqi $2,1f x
  msg p.s(2) : error: Unexpected text at end of line, "teqi $2,1f x"
  exit 3
teqi $2,bar 4
  msg p.s(2) : error: Unexpected text at end of line, "teqi $2,bar 4"
  exit 3
tgei $2,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "tgei $2,bar+1 x"
  exit 3
tgei $2,x=1
  exit 0
  object 436
tgei $2,4,5
  exit 0
  object 420
andi $2,$3,4 x
  msg p.s(2) : error: Unexpected text at end of line, "andi $2,$3,4 x"
  exit 3
andi $2,$3,bar x y
  msg p.s(2) : error: Unexpected text at end of line, "andi $2,$3,bar x y"
  exit 3
andi $2,$3,bar$3
  exit 0
  object 512
ori $2,$3,bar
  exit 0
  object 512
ori $2,$3,bar,
  msg p.s(2) : error: Unexpected end of line in expression, "ori $2,$3,bar,"
  exit 3
ori $2,$3,.+4 x
  msg p.s(2) : error: Unexpected text at end of line, "ori $2,$3,.+4 x"
  exit 3
addiu $2,$3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "addiu $2,$3,bar x"
  exit 3
addiu $2,$3,(bar) x
  msg p.s(2) : error: Unexpected text at end of line, "addiu $2,$3,(bar) x"
  exit 3
addiu $2,$3,1f x
  msg p.s(2) : error: Unexpected text at end of line, "addiu $2,$3,1f x"
  exit 3
addiu $2,$3,bar 4
  msg p.s(2) : error: Unexpected text at end of line, "addiu $2,$3,bar 4"
  exit 3
lui $2,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "lui $2,bar+1 x"
  exit 3
lui $2,x=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,4,5
  msg p.s(2) : error: Illegal addressing mode, "lui $2,4,5"
  exit 3
li $2,4 x
  msg p.s(2) : error: Unexpected text at end of line, "li $2,4 x"
  exit 3
li $2,bar x y
  msg p.s(2) : error: Unexpected text at end of line, "li $2,bar x y"
  exit 3
li $2,bar$3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sync.p bar
  msg p.s(2) : error: Unexpected text at end of line, "sync.p"
  exit 3
sync.p bar,
  msg p.s(2) : error: Unexpected text at end of line, "sync.p"
  exit 3
sync.p .+4 x
  msg p.s(2) : error: Unexpected text at end of line, "sync.p"
  exit 3
cache bar x,0($2)
  msg p.s(2) : error: Illegal addressing mode, "cache bar x,0($2)"
  exit 3
cache (bar) x,0($2)
  msg p.s(2) : error: Illegal addressing mode, "cache (bar) x,0($2)"
  exit 3
cache 1f x,0($2)
  msg p.s(2) : error: Illegal addressing mode, "cache 1f x,0($2)"
  exit 3
cache bar 4,0($2)
  msg p.s(2) : error: Illegal addressing mode, "cache bar 4,0($2)"
  exit 3
pref bar+1 x,0($3)
  msg p.s(2) : error: Illegal addressing mode, "pref bar+1 x,0($3)"
  exit 3
pref x=1,0($3)
  msg p.s(2) : error: Hint code must be a constant, "pref x=1,0($3)"
  exit 3
pref 4,5,0($3)
  msg p.s(2) : error: Illegal addressing mode, "pref 4,5,0($3)"
  exit 3
viaddi $vi1,$vi2,4 x
  msg p.s(2) : error: Unexpected text at end of line, "viaddi $vi1,$vi2,4 x"
  exit 3
viaddi $vi1,$vi2,bar x y
  msg p.s(2) : error: Constant operand required, "viaddi $vi1,$vi2,bar x y"
  exit 3
viaddi $vi1,$vi2,bar$3
  msg p.s(2) : error: Constant operand required, "viaddi $vi1,$vi2,bar$3"
  exit 3
vilwr.x $vi1,(bar)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
vilwr.x $vi1,(bar,)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "vilwr.x"
  exit 3
vilwr.x $vi1,(.+4 x)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "vilwr.x"
  exit 3
sqc2 $vf1,bar x($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,bar x($3)"
  exit 3
sqc2 $vf1,(bar) x($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,(bar) x($3)"
  exit 3
sqc2 $vf1,1f x($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,1f x($3)"
  exit 3
sqc2 $vf1,bar 4($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,bar 4($3)"
  exit 3
lw $2,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,bar+1 x"
  exit 3
lw $2,x=1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,4,5
  msg p.s(2) : error: Illegal addressing mode, "lw $2,4,5"
  exit 3
j 4 x
  msg p.s(2) : error: Unexpected text at end of line, "j 4 x"
  exit 3
j bar x y
  msg p.s(2) : error: Unexpected text at end of line, "j bar x y"
  exit 3
j bar$3
  exit 0
  object 496
beq $2,$3,bar
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,bar,
  msg p.s(2) : error: Unexpected end of line in expression, "beq $2,$3,bar,"
  exit 3
beq $2,$3,.+4 x
  msg p.s(2) : error: Unexpected text at end of line, "beq $2,$3,.+4 x"
  exit 3
teq $2,$3,bar x
  msg p.s(2) : error: Code must be a constant, "teq $2,$3,bar x"
  exit 3
teq $2,$3,(bar) x
  msg p.s(2) : error: Code must be a constant, "teq $2,$3,(bar) x"
  exit 3
teq $2,$3,1f x
  msg p.s(2) : error: Code must be a constant, "teq $2,$3,1f x"
  exit 3
teq $2,$3,bar 4
  msg p.s(2) : error: Code must be a constant, "teq $2,$3,bar 4"
  exit 3
psllh $2,$3,bar+1 x
  msg p.s(2) : error: Operand must be a constant, "psllh $2,$3,bar+1 x"
  exit 3
psllh $2,$3,x=1
  msg p.s(2) : error: Operand must be a constant, "psllh $2,$3,x=1"
  exit 3
psllh $2,$3,4,5
  msg p.s(2) : error: Illegal addressing mode, "psllh $2,$3,4,5"
  exit 3
break 1,4 x
  msg p.s(2) : error: Unexpected text at end of line, "break 1,4 x"
  exit 3
break 1,bar x y
  msg p.s(2) : error: Operand must be a constant, "break 1,bar x y"
  exit 3
break 1,bar$3
  msg p.s(2) : error: Operand must be a constant, "break 1,bar$3"
  exit 3
qfsrv $2,$3,bar
  msg p.s(2) : error: Illegal addressing mode, "qfsrv $2,$3,bar"
  exit 3
qfsrv $2,$3,bar,
  msg p.s(2) : error: Unexpected end of line in expression, "qfsrv $2,$3,bar,"
  exit 3
qfsrv $2,$3,.+4 x
  msg p.s(2) : error: Illegal addressing mode, "qfsrv $2,$3,.+4 x"
  exit 3
vsqi $vf1,(bar+1 x)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "vsqi $vf1,(bar+1 x)"
  exit 3
vsqi $vf1,(x=1)
  msg p.s(2) : error: Illegal addressing mode, "vsqi $vf1,(x=1)"
  exit 3
vsqi $vf1,(4,5)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "vsqi $vf1,(4,5)"
  exit 3
pextlw $2,$3,4 x
  msg p.s(2) : error: Illegal addressing mode, "pextlw $2,$3,4 x"
  exit 3
pextlw $2,$3,bar x y
  msg p.s(2) : error: Illegal addressing mode, "pextlw $2,$3,bar x y"
  exit 3
pextlw $2,$3,bar$3
  msg p.s(2) : error: Illegal addressing mode, "pextlw $2,$3,bar$3"
  exit 3
ctc0 $2,bar
  msg p.s(2) : error: Opcode not available for this processor, "ctc0 $2,bar"
  exit 3
ctc0 $2,bar,
  msg p.s(2) : error: Opcode not available for this processor, "ctc0 $2,bar,"
  exit 3
ctc0 $2,.+4 x
  msg p.s(2) : error: Opcode not available for this processor, "ctc0 $2,.+4 x"
  exit 3
mtsa bar x
  msg p.s(2) : error: Illegal addressing mode, "mtsa bar x"
  exit 3
mtsa (bar) x
  msg p.s(2) : error: Illegal addressing mode, "mtsa (bar) x"
  exit 3
mtsa 1f x
  msg p.s(2) : error: Illegal addressing mode, "mtsa 1f x"
  exit 3
mtsa bar 4
  msg p.s(2) : error: Illegal addressing mode, "mtsa bar 4"
  exit 3
mtsah bar+1 x,4
  msg p.s(2) : error: Illegal addressing mode, "mtsah bar+1 x,4"
  exit 3
mtsah x=1,4
  msg p.s(2) : error: Illegal addressing mode, "mtsah x=1,4"
  exit 3
mtsah 4,5,4
  msg p.s(2) : error: Illegal addressing mode, "mtsah 4,5,4"
  exit 3
sra $2,$3,4 x
  msg p.s(2) : error: Unexpected text at end of line, "sra $2,$3,4 x"
  exit 3
sra $2,$3,bar x y
  msg p.s(2) : error: Operand must be a constant, "sra $2,$3,bar x y"
  exit 3
sra $2,$3,bar$3
  msg p.s(2) : error: Operand must be a constant, "sra $2,$3,bar$3"
  exit 3
li $4,bar x
  msg p.s(2) : error: Unexpected text at end of line, "li $4,bar x"
  exit 3
li $4,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "li $4,0x10000 x"
  exit 3
li $4,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "li $4,0x10000,1"
  exit 3
addi $4,$3,bar
  exit 0
  object 512
addi $4,$3,-0x8001 x
  msg p.s(2) : error: Unexpected text at end of line, "addi $4,$3,-0x8001 x"
  exit 3
addi $4,$3,bar x,1
  msg p.s(2) : error: Unexpected text at end of line, "addi $4,$3,bar x,1"
  exit 3
addiu $4,$3,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "addiu $4,$3,bar+1 x"
  exit 3
addiu $4,$3,bar,1
  msg p.s(2) : error: Illegal addressing mode, "addiu $4,$3,bar,1"
  exit 3
andi $4,$3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "andi $4,$3,bar x"
  exit 3
andi $4,$3,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "andi $4,$3,0x10000 x"
  exit 3
andi $4,$3,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "andi $4,$3,0x10000,1"
  exit 3
daddi $4,$3,bar
  exit 0
  object 512
daddi $4,$3,-0x8001 x
  msg p.s(2) : error: Unexpected text at end of line, "daddi $4,$3,-0x8001 x"
  exit 3
daddi $4,$3,bar x,1
  msg p.s(2) : error: Unexpected text at end of line, "daddi $4,$3,bar x,1"
  exit 3
daddiu $4,$3,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "daddiu $4,$3,bar+1 x"
  exit 3
daddiu $4,$3,bar,1
  msg p.s(2) : error: Illegal addressing mode, "daddiu $4,$3,bar,1"
  exit 3
dli $4,bar x
  msg p.s(2) : error: Unexpected text at end of line, "dli $4,bar x"
  exit 3
dli $4,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "dli $4,0x10000 x"
  exit 3
dli $4,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "dli $4,0x10000,1"
  exit 3
mtsab $3,bar
  msg p.s(2) : error: Operand must be a constant, "mtsab $3,bar"
  exit 3
mtsab $3,-0x8001 x
  msg p.s(2) : error: Value out of range, "mtsab $3,-0x8001 x"
  exit 3
mtsab $3,bar x,1
  msg p.s(2) : error: Operand must be a constant, "mtsab $3,bar x,1"
  exit 3
mtsah $3,bar+1 x
  msg p.s(2) : error: Operand must be a constant, "mtsah $3,bar+1 x"
  exit 3
mtsah $3,bar,1
  msg p.s(2) : error: Illegal addressing mode, "mtsah $3,bar,1"
  exit 3
ori $4,$3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "ori $4,$3,bar x"
  exit 3
ori $4,$3,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "ori $4,$3,0x10000 x"
  exit 3
ori $4,$3,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "ori $4,$3,0x10000,1"
  exit 3
slti $4,$3,bar
  exit 0
  object 512
slti $4,$3,-0x8001 x
  msg p.s(2) : error: Unexpected text at end of line, "slti $4,$3,-0x8001 x"
  exit 3
slti $4,$3,bar x,1
  msg p.s(2) : error: Unexpected text at end of line, "slti $4,$3,bar x,1"
  exit 3
sltiu $4,$3,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "sltiu $4,$3,bar+1 x"
  exit 3
sltiu $4,$3,bar,1
  msg p.s(2) : error: Illegal addressing mode, "sltiu $4,$3,bar,1"
  exit 3
teqi $3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "teqi $3,bar x"
  exit 3
teqi $3,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "teqi $3,0x10000 x"
  exit 3
teqi $3,0x10000,1
  exit 0
  object 420
teq $3,bar
  exit 0
  object 440
teq $3,-0x8001 x
  msg p.s(2) : error: Unexpected text at end of line, "teq $3,-0x8001 x"
  exit 3
teq $3,bar x,1
  msg p.s(2) : error: Unexpected text at end of line, "teq $3,bar x,1"
  exit 3
tgei $3,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "tgei $3,bar+1 x"
  exit 3
tgei $3,bar,1
  exit 0
  object 440
tge $3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "tge $3,bar x"
  exit 3
tge $3,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "tge $3,0x10000 x"
  exit 3
tge $3,0x10000,1
  exit 0
  object 420
tgeiu $3,bar
  exit 0
  object 440
tgeiu $3,-0x8001 x
  msg p.s(2) : error: Unexpected text at end of line, "tgeiu $3,-0x8001 x"
  exit 3
tgeiu $3,bar x,1
  msg p.s(2) : error: Unexpected text at end of line, "tgeiu $3,bar x,1"
  exit 3
tgeu $3,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "tgeu $3,bar+1 x"
  exit 3
tgeu $3,bar,1
  exit 0
  object 440
tlti $3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "tlti $3,bar x"
  exit 3
tlti $3,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "tlti $3,0x10000 x"
  exit 3
tlti $3,0x10000,1
  exit 0
  object 420
tlt $3,bar
  exit 0
  object 440
tlt $3,-0x8001 x
  msg p.s(2) : error: Unexpected text at end of line, "tlt $3,-0x8001 x"
  exit 3
tlt $3,bar x,1
  msg p.s(2) : error: Unexpected text at end of line, "tlt $3,bar x,1"
  exit 3
tltiu $3,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "tltiu $3,bar+1 x"
  exit 3
tltiu $3,bar,1
  exit 0
  object 440
tltu $3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "tltu $3,bar x"
  exit 3
tltu $3,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "tltu $3,0x10000 x"
  exit 3
tltu $3,0x10000,1
  exit 0
  object 420
tnei $3,bar
  exit 0
  object 440
tnei $3,-0x8001 x
  msg p.s(2) : error: Unexpected text at end of line, "tnei $3,-0x8001 x"
  exit 3
tnei $3,bar x,1
  msg p.s(2) : error: Unexpected text at end of line, "tnei $3,bar x,1"
  exit 3
tne $3,bar+1 x
  msg p.s(2) : error: Unexpected text at end of line, "tne $3,bar+1 x"
  exit 3
tne $3,bar,1
  exit 0
  object 440
xori $4,$3,bar x
  msg p.s(2) : error: Unexpected text at end of line, "xori $4,$3,bar x"
  exit 3
xori $4,$3,0x10000 x
  msg p.s(2) : error: Unexpected text at end of line, "xori $4,$3,0x10000 x"
  exit 3
xori $4,$3,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "xori $4,$3,0x10000,1"
  exit 3
addciu $4,$3,bar
  msg p.s(2) : error: Unrecognised opcode "addciu", "addciu $4,$3,bar"
  exit 3
addciu $4,$3,-0x8001 x
  msg p.s(2) : error: Unrecognised opcode "addciu", "addciu $4,$3,-0x8001 x"
  exit 3
addciu $4,$3,bar x,1
  msg p.s(2) : error: Unrecognised opcode "addciu", "addciu $4,$3,bar x,1"
  exit 3
mtsah $3,0x10000($4)
  msg p.s(2) : error: Illegal addressing mode, "mtsah $3,0x10000($4)"
  exit 3
mtsah $3,0x10000 x
  msg p.s(2) : error: Value out of range, "mtsah $3,0x10000 x"
  exit 3
mtsah $3,0x10000 $4
  msg p.s(2) : error: Value out of range, "mtsah $3,0x10000 $4"
  exit 3
mtsah $3,0x10000,$4
  msg p.s(2) : error: Illegal addressing mode, "mtsah $3,0x10000,$4"
  exit 3
mtsah $3,0x10000 x;b 1f;nop;1:
  msg p.s(2) : error: Value out of range, "mtsah $3,0x10000 x"
  exit 3
b 1f;mtsah $3,0x10000 x;1:
  msg p.s(3) : error: Value out of range, "mtsah $3,0x10000 x"
  exit 3
b 1f;mtsah $3,bar x;1:
  msg p.s(3) : error: Operand must be a constant, "mtsah $3,bar x"
  exit 3
b 1f;mtsah $3,0x10000;1:
  msg p.s(3) : error: Value out of range, "mtsah $3,0x10000"
  exit 3
mtsah $3,0x100000000 x
  msg p.s(2) : error: Value out of range, "mtsah $3,0x100000000 x"
  exit 3
mtsah $3,'abcdefghi' x
  msg p.s(2) : error: Value out of range, "mtsah $3,'abcdefghi' x"
  exit 3
mtsah $3,1.5 x
  msg p.s(2) : error: Unexpected text at end of line, "mtsah $3,1.5 x"
  exit 3
mtsah $3,%hi(bar) x
  msg p.s(2) : error: Operand must be a constant, "mtsah $3,%hi(bar) x"
  exit 3
mtsah $3,%lo(0x12345) x
  msg p.s(2) : error: Unexpected text at end of line, "mtsah $3,%lo(0x12345) x"
  exit 3
mtsah $3,%hi(0x123456789) x
  msg p.s(2) : error: Unexpected text at end of line, "mtsah $3,%hi(0x123456789) x"
  exit 3
mtsah $3 x,bar
  msg p.s(2) : error: Illegal addressing mode, "mtsah $3 x,bar"
  exit 3
mtsah $3,bar x,y
  msg p.s(2) : error: Operand must be a constant, "mtsah $3,bar x,y"
  exit 3
mtsah $3,bar(
  msg p.s(2) : error: Unexpected end of line in expression, "mtsah $3,bar("
  exit 3
mtsah $3,bar)
  msg p.s(2) : error: Operand must be a constant, "mtsah $3,bar)"
  exit 3
mtsah $3,(bar
  msg p.s(2) : error: Missing / misplaced ')' in expression, "mtsah $3,(bar"
  exit 3
mtsah $3,bar*
  msg p.s(2) : error: Unexpected end of line in expression, "mtsah $3,bar*"
  exit 3
mtsab $3,-0x8001 y
  msg p.s(2) : error: Value out of range, "mtsab $3,-0x8001 y"
  exit 3
mtsab $3,0x8000 y
  msg p.s(2) : error: Unexpected text at end of line, "mtsab $3,0x8000 y"
  exit 3
mtsab $3,0xffff y
  msg p.s(2) : error: Unexpected text at end of line, "mtsab $3,0xffff y"
  exit 3
.set nomacro;mtsah $3,bar x
  msg p.s(3) : error: Operand must be a constant, "mtsah $3,bar x"
  exit 3
.set nomacro;mtsah $3,bar
  msg p.s(3) : error: Operand must be a constant, "mtsah $3,bar"
  exit 3
.set nomacro;li $4,bar x
  msg p.s(3) : error: Macro expansion is disabled, "li $4,bar x"
  exit 3
.set nomacro;li $4,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "li $4,0x10000 x"
  exit 3
.set nomacro;li $4,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "li $4,0x10000,1"
  exit 3
.set nomacro;addi $4,$3,bar
  exit 0
  object 496
.set nomacro;addi $4,$3,-0x8001 x
  msg p.s(3) : error: Value out of range, "addi $4,$3,-0x8001 x"
  exit 3
.set nomacro;addi $4,$3,bar x,1
  msg p.s(3) : error: Unexpected text at end of line, "addi $4,$3,bar x,1"
  exit 3
.set nomacro;addiu $4,$3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "addiu $4,$3,bar+1 x"
  exit 3
.set nomacro;addiu $4,$3,bar,1
  msg p.s(3) : error: Illegal addressing mode, "addiu $4,$3,bar,1"
  exit 3
.set nomacro;andi $4,$3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "andi $4,$3,bar x"
  exit 3
.set nomacro;andi $4,$3,0x10000 x
  msg p.s(3) : error: Value out of range, "andi $4,$3,0x10000 x"
  exit 3
.set nomacro;andi $4,$3,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "andi $4,$3,0x10000,1"
  exit 3
.set nomacro;daddi $4,$3,bar
  exit 0
  object 496
.set nomacro;daddi $4,$3,-0x8001 x
  msg p.s(3) : error: Value out of range, "daddi $4,$3,-0x8001 x"
  exit 3
.set nomacro;daddi $4,$3,bar x,1
  msg p.s(3) : error: Unexpected text at end of line, "daddi $4,$3,bar x,1"
  exit 3
.set nomacro;daddiu $4,$3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "daddiu $4,$3,bar+1 x"
  exit 3
.set nomacro;daddiu $4,$3,bar,1
  msg p.s(3) : error: Illegal addressing mode, "daddiu $4,$3,bar,1"
  exit 3
.set nomacro;dli $4,bar x
  msg p.s(3) : error: Unexpected text at end of line, "dli $4,bar x"
  exit 3
.set nomacro;dli $4,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "dli $4,0x10000 x"
  exit 3
.set nomacro;dli $4,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "dli $4,0x10000,1"
  exit 3
.set nomacro;mtsab $3,bar
  msg p.s(3) : error: Operand must be a constant, "mtsab $3,bar"
  exit 3
.set nomacro;mtsab $3,-0x8001 x
  msg p.s(3) : error: Value out of range, "mtsab $3,-0x8001 x"
  exit 3
.set nomacro;mtsab $3,bar x,1
  msg p.s(3) : error: Operand must be a constant, "mtsab $3,bar x,1"
  exit 3
.set nomacro;mtsah $3,bar+1 x
  msg p.s(3) : error: Operand must be a constant, "mtsah $3,bar+1 x"
  exit 3
.set nomacro;mtsah $3,bar,1
  msg p.s(3) : error: Illegal addressing mode, "mtsah $3,bar,1"
  exit 3
.set nomacro;ori $4,$3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "ori $4,$3,bar x"
  exit 3
.set nomacro;ori $4,$3,0x10000 x
  msg p.s(3) : error: Value out of range, "ori $4,$3,0x10000 x"
  exit 3
.set nomacro;ori $4,$3,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "ori $4,$3,0x10000,1"
  exit 3
.set nomacro;slti $4,$3,bar
  exit 0
  object 496
.set nomacro;slti $4,$3,-0x8001 x
  msg p.s(3) : error: Value out of range, "slti $4,$3,-0x8001 x"
  exit 3
.set nomacro;slti $4,$3,bar x,1
  msg p.s(3) : error: Unexpected text at end of line, "slti $4,$3,bar x,1"
  exit 3
.set nomacro;sltiu $4,$3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "sltiu $4,$3,bar+1 x"
  exit 3
.set nomacro;sltiu $4,$3,bar,1
  msg p.s(3) : error: Illegal addressing mode, "sltiu $4,$3,bar,1"
  exit 3
.set nomacro;teqi $3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "teqi $3,bar x"
  exit 3
.set nomacro;teqi $3,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "teqi $3,0x10000 x"
  exit 3
.set nomacro;teqi $3,0x10000,1
  exit 0
  object 420
.set nomacro;teq $3,bar
  exit 0
  object 440
.set nomacro;teq $3,-0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "teq $3,-0x8001 x"
  exit 3
.set nomacro;teq $3,bar x,1
  msg p.s(3) : error: Unexpected text at end of line, "teq $3,bar x,1"
  exit 3
.set nomacro;tgei $3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "tgei $3,bar+1 x"
  exit 3
.set nomacro;tgei $3,bar,1
  exit 0
  object 440
.set nomacro;tge $3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "tge $3,bar x"
  exit 3
.set nomacro;tge $3,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "tge $3,0x10000 x"
  exit 3
.set nomacro;tge $3,0x10000,1
  exit 0
  object 420
.set nomacro;tgeiu $3,bar
  exit 0
  object 440
.set nomacro;tgeiu $3,-0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "tgeiu $3,-0x8001 x"
  exit 3
.set nomacro;tgeiu $3,bar x,1
  msg p.s(3) : error: Unexpected text at end of line, "tgeiu $3,bar x,1"
  exit 3
.set nomacro;tgeu $3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "tgeu $3,bar+1 x"
  exit 3
.set nomacro;tgeu $3,bar,1
  exit 0
  object 440
.set nomacro;tlti $3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "tlti $3,bar x"
  exit 3
.set nomacro;tlti $3,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "tlti $3,0x10000 x"
  exit 3
.set nomacro;tlti $3,0x10000,1
  exit 0
  object 420
.set nomacro;tlt $3,bar
  exit 0
  object 440
.set nomacro;tlt $3,-0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "tlt $3,-0x8001 x"
  exit 3
.set nomacro;tlt $3,bar x,1
  msg p.s(3) : error: Unexpected text at end of line, "tlt $3,bar x,1"
  exit 3
.set nomacro;tltiu $3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "tltiu $3,bar+1 x"
  exit 3
.set nomacro;tltiu $3,bar,1
  exit 0
  object 440
.set nomacro;tltu $3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "tltu $3,bar x"
  exit 3
.set nomacro;tltu $3,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "tltu $3,0x10000 x"
  exit 3
.set nomacro;tltu $3,0x10000,1
  exit 0
  object 420
.set nomacro;tnei $3,bar
  exit 0
  object 440
.set nomacro;tnei $3,-0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "tnei $3,-0x8001 x"
  exit 3
.set nomacro;tnei $3,bar x,1
  msg p.s(3) : error: Unexpected text at end of line, "tnei $3,bar x,1"
  exit 3
.set nomacro;tne $3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "tne $3,bar+1 x"
  exit 3
.set nomacro;tne $3,bar,1
  exit 0
  object 440
.set nomacro;xori $4,$3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "xori $4,$3,bar x"
  exit 3
.set nomacro;xori $4,$3,0x10000 x
  msg p.s(3) : error: Value out of range, "xori $4,$3,0x10000 x"
  exit 3
.set nomacro;xori $4,$3,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "xori $4,$3,0x10000,1"
  exit 3
.set nomacro;addciu $4,$3,bar
  msg p.s(3) : error: Unrecognised opcode "addciu", "addciu $4,$3,bar"
  exit 3
.set nomacro;addciu $4,$3,-0x8001 x
  msg p.s(3) : error: Unrecognised opcode "addciu", "addciu $4,$3,-0x8001 x"
  exit 3
.set nomacro;addciu $4,$3,bar x,1
  msg p.s(3) : error: Unrecognised opcode "addciu", "addciu $4,$3,bar x,1"
  exit 3
mtsah $3,%hi(bar)+1
  msg p.s(2) : error: Operand must be a constant, "mtsah $3,%hi(bar)+1"
  exit 3
mtsab $3,0x10000($4)
  msg p.s(2) : error: Illegal addressing mode, "mtsab $3,0x10000($4)"
  exit 3
mtsah $3,0x10000(x)
  msg p.s(2) : error: Error in base register specification, "mtsah $3,0x10000(x)"
  exit 3
mtsah $3,%hi(bar)($4)
  msg p.s(2) : error: Illegal addressing mode, "mtsah $3,%hi(bar)($4)"
  exit 3
.set nomacro;mtsah $3,%hi(bar)
  msg p.s(3) : error: Operand must be a constant, "mtsah $3,%hi(bar)"
  exit 3
.set nomacro;mtsah $3,(bar)
  msg p.s(3) : error: Operand must be a constant, "mtsah $3,(bar)"
  exit 3
.set nomacro;mtsah $3,x;x=4
  msg p.s(3) : error: Operand must be a constant, "mtsah $3,x"
  exit 3
.set nomacro;ori $2,$3,bar
  exit 0
  object 496
.set nomacro;daddiu $2,$3,bar
  exit 0
  object 496
.set nomacro;sltiu $2,$3,bar
  exit 0
  object 496
.set nomacro;li $2,bar
  msg p.s(3) : error: Macro expansion is disabled, "li $2,bar"
  exit 3
.set nomacro;addiu $4,$3,0x10000
  msg p.s(3) : error: Value out of range, "addiu $4,$3,0x10000"
  exit 3
.set nomacro;addiu $4,$3,bar
  exit 0
  object 496
.set nomacro;addiu $4,$3,0x123456789
  msg p.s(3) : error: Value out of range, "addiu $4,$3,0x123456789"
  exit 3
.set nomacro;addiu $4,$3,0x8000
  msg p.s(3) : error: Value out of range, "addiu $4,$3,0x8000"
  exit 3
.set nomacro;addiu $4,$3,%hi(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "addiu $4,$3,%hi(bar) x"
  exit 3
.set nomacro;addiu $4,$3,0x10000 ($3)
  msg p.s(3) : error: Illegal addressing mode, "addiu $4,$3,0x10000 ($3)"
  exit 3
.set nomacro;addi $4,$3,-0x8001
  msg p.s(3) : error: Value out of range, "addi $4,$3,-0x8001"
  exit 3
.set nomacro;addi $4,$3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "addi $4,$3,bar x"
  exit 3
.set nomacro;addi $4,$3,0x123456789 x
  msg p.s(3) : error: Value out of range, "addi $4,$3,0x123456789 x"
  exit 3
.set nomacro;addi $4,$3,0x8000 x
  msg p.s(3) : error: Value out of range, "addi $4,$3,0x8000 x"
  exit 3
.set nomacro;addi $4,$3,%lo(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "addi $4,$3,%lo(bar) x"
  exit 3
.set nomacro;addi $4,$3,0x10000($3)
  msg p.s(3) : error: Illegal addressing mode, "addi $4,$3,0x10000($3)"
  exit 3
.set nomacro;daddiu $4,$3,0x10000 x
  msg p.s(3) : error: Value out of range, "daddiu $4,$3,0x10000 x"
  exit 3
.set nomacro;daddiu $4,$3,bar+1
  exit 0
  object 496
.set nomacro;daddiu $4,$3,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "daddiu $4,$3,0x10000,1"
  exit 3
.set nomacro;daddiu $4,$3,0xffff x
  msg p.s(3) : error: Value out of range, "daddiu $4,$3,0xffff x"
  exit 3
.set nomacro;daddiu $4,$3,1.5 x
  msg p.s(3) : error: Unexpected text at end of line, "daddiu $4,$3,1.5 x"
  exit 3
.set nomacro;daddiu $4,$3,0x10000 $3
  msg p.s(3) : error: Value out of range, "daddiu $4,$3,0x10000 $3"
  exit 3
.set nomacro;andi $4,$3,-0x8001 x
  msg p.s(3) : error: Value out of range, "andi $4,$3,-0x8001 x"
  exit 3
.set nomacro;andi $4,$3,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "andi $4,$3,bar+1 x"
  exit 3
.set nomacro;andi $4,$3,4 x
  msg p.s(3) : error: Unexpected text at end of line, "andi $4,$3,4 x"
  exit 3
.set nomacro;andi $4,$3,%hi(bar)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;andi $4,$3,'abcdefghi' x
  msg p.s(3) : error: Value out of range, "andi $4,$3,'abcdefghi' x"
  exit 3
.set nomacro;ori $4,$3,0x10000
  msg p.s(3) : error: Value out of range, "ori $4,$3,0x10000"
  exit 3
.set nomacro;ori $4,$3,bar
  exit 0
  object 496
.set nomacro;ori $4,$3,0x123456789
  msg p.s(3) : error: Value out of range, "ori $4,$3,0x123456789"
  exit 3
.set nomacro;ori $4,$3,0x8000
  exit 0
  object 420
.set nomacro;ori $4,$3,%hi(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "ori $4,$3,%hi(bar) x"
  exit 3
.set nomacro;ori $4,$3,0x10000 ($3)
  msg p.s(3) : error: Illegal addressing mode, "ori $4,$3,0x10000 ($3)"
  exit 3
.set nomacro;xori $4,$3,-0x8001
  msg p.s(3) : error: Value out of range, "xori $4,$3,-0x8001"
  exit 3
.set nomacro;xori $4,$3,0x123456789 x
  msg p.s(3) : error: Value out of range, "xori $4,$3,0x123456789 x"
  exit 3
.set nomacro;xori $4,$3,0x8000 x
  msg p.s(3) : error: Unexpected text at end of line, "xori $4,$3,0x8000 x"
  exit 3
.set nomacro;xori $4,$3,%lo(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "xori $4,$3,%lo(bar) x"
  exit 3
.set nomacro;xori $4,$3,0x10000($3)
  msg p.s(3) : error: Illegal addressing mode, "xori $4,$3,0x10000($3)"
  exit 3
.set nomacro;slti $4,$3,0x10000 x
  msg p.s(3) : error: Value out of range, "slti $4,$3,0x10000 x"
  exit 3
.set nomacro;slti $4,$3,bar+1
  exit 0
  object 496
.set nomacro;slti $4,$3,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "slti $4,$3,0x10000,1"
  exit 3
.set nomacro;slti $4,$3,0xffff x
  msg p.s(3) : error: Value out of range, "slti $4,$3,0xffff x"
  exit 3
.set nomacro;slti $4,$3,1.5 x
  msg p.s(3) : error: Unexpected text at end of line, "slti $4,$3,1.5 x"
  exit 3
.set nomacro;slti $4,$3,0x10000 $3
  msg p.s(3) : error: Value out of range, "slti $4,$3,0x10000 $3"
  exit 3
.set nomacro;sltiu $4,$3,-0x8001 x
  msg p.s(3) : error: Value out of range, "sltiu $4,$3,-0x8001 x"
  exit 3
.set nomacro;sltiu $4,$3,4 x
  msg p.s(3) : error: Unexpected text at end of line, "sltiu $4,$3,4 x"
  exit 3
.set nomacro;sltiu $4,$3,%hi(bar)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;sltiu $4,$3,'abcdefghi' x
  msg p.s(3) : error: Value out of range, "sltiu $4,$3,'abcdefghi' x"
  exit 3
.set nomacro;li $4,0x10000
  exit 0
  object 420
.set nomacro;li $4,bar
  msg p.s(3) : error: Macro expansion is disabled, "li $4,bar"
  exit 3
.set nomacro;li $4,0x123456789
  msg p.s(3) : error: Macro expansion is disabled, "li $4,0x123456789"
  exit 3
.set nomacro;li $4,0x8000
  exit 0
  object 420
.set nomacro;li $4,%hi(bar) x
  msg p.s(3) : error: Macro expansion is disabled, "li $4,%hi(bar) x"
  exit 3
.set nomacro;li $4,0x10000 ($3)
  msg p.s(3) : error: Illegal addressing mode, "li $4,0x10000 ($3)"
  exit 3
.set nomacro;dli $4,-0x8001
  msg p.s(3) : error: Macro expansion is disabled, "dli $4,-0x8001"
  exit 3
.set nomacro;dli $4,0x123456789 x
  msg p.s(3) : error: Macro expansion is disabled, "dli $4,0x123456789 x"
  exit 3
.set nomacro;dli $4,0x8000 x
  msg p.s(3) : error: Unexpected text at end of line, "dli $4,0x8000 x"
  exit 3
.set nomacro;dli $4,%lo(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "dli $4,%lo(bar) x"
  exit 3
.set nomacro;dli $4,0x10000($3)
  msg p.s(3) : error: Illegal addressing mode, "dli $4,0x10000($3)"
  exit 3
.set nomacro;teqi $4,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "teqi $4,0x10000 x"
  exit 3
.set nomacro;teqi $4,bar+1
  exit 0
  object 440
.set nomacro;teqi $4,0x10000,1
  exit 0
  object 420
.set nomacro;teqi $4,0xffff x
  msg p.s(3) : error: Unexpected text at end of line, "teqi $4,0xffff x"
  exit 3
.set nomacro;teqi $4,1.5 x
  msg p.s(3) : error: Unexpected text at end of line, "teqi $4,1.5 x"
  exit 3
.set nomacro;teqi $4,0x10000 $3
  msg p.s(3) : error: Unexpected text at end of line, "teqi $4,0x10000 $3"
  exit 3
.set nomacro;tgei $4,-0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "tgei $4,-0x8001 x"
  exit 3
.set nomacro;tgei $4,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "tgei $4,bar+1 x"
  exit 3
.set nomacro;tgei $4,4 x
  msg p.s(3) : error: Unexpected text at end of line, "tgei $4,4 x"
  exit 3
.set nomacro;tgei $4,%hi(bar)
  exit 0
  object 440
.set nomacro;tgei $4,'abcdefghi' x
  msg p.s(3) : error: Unexpected text at end of line, "tgei $4,'abcdefghi' x"
  exit 3
.set nomacro;teq $4,0x10000
  exit 0
  object 420
.set nomacro;teq $4,bar
  exit 0
  object 440
.set nomacro;teq $4,0x123456789
  exit 0
  object 420
.set nomacro;teq $4,0x8000
  exit 0
  object 420
.set nomacro;teq $4,%hi(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "teq $4,%hi(bar) x"
  exit 3
.set nomacro;teq $4,0x10000 ($3)
  msg p.s(3) : error: Illegal addressing mode, "teq $4,0x10000 ($3)"
  exit 3
.set nomacro;addu $4,$3,-0x8001
  msg p.s(3) : error: Value out of range, "addu $4,$3,-0x8001"
  exit 3
.set nomacro;addu $4,$3,bar x
  msg p.s(3) : error: Unexpected text at end of line, "addu $4,$3,bar x"
  exit 3
.set nomacro;addu $4,$3,0x123456789 x
  msg p.s(3) : error: Value out of range, "addu $4,$3,0x123456789 x"
  exit 3
.set nomacro;addu $4,$3,0x8000 x
  msg p.s(3) : error: Value out of range, "addu $4,$3,0x8000 x"
  exit 3
.set nomacro;addu $4,$3,%lo(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "addu $4,$3,%lo(bar) x"
  exit 3
.set nomacro;addu $4,$3,0x10000($3)
  msg p.s(3) : error: Illegal addressing mode, "addu $4,$3,0x10000($3)"
  exit 3
.set nomacro;and $4,$3,0x10000 x
  msg p.s(3) : error: Value out of range, "and $4,$3,0x10000 x"
  exit 3
.set nomacro;and $4,$3,bar+1
  exit 0
  object 496
.set nomacro;and $4,$3,0x10000,1
  msg p.s(3) : error: Illegal addressing mode, "and $4,$3,0x10000,1"
  exit 3
.set nomacro;and $4,$3,0xffff x
  msg p.s(3) : error: Unexpected text at end of line, "and $4,$3,0xffff x"
  exit 3
.set nomacro;and $4,$3,1.5 x
  msg p.s(3) : error: Unexpected text at end of line, "and $4,$3,1.5 x"
  exit 3
.set nomacro;and $4,$3,0x10000 $3
  msg p.s(3) : error: Value out of range, "and $4,$3,0x10000 $3"
  exit 3
.set nomacro;lw $4,-0x8001 x
  msg p.s(3) : error: Value out of range, "lw $4,-0x8001 x"
  exit 3
.set nomacro;lw $4,bar+1 x
  msg p.s(3) : error: Unexpected text at end of line, "lw $4,bar+1 x"
  exit 3
.set nomacro;lw $4,4 x
  msg p.s(3) : error: Unexpected text at end of line, "lw $4,4 x"
  exit 3
.set nomacro;lw $4,%hi(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lw $4,'abcdefghi' x
  msg p.s(3) : error: Value out of range, "lw $4,'abcdefghi' x"
  exit 3
.set nomacro;la $4,0x10000
  msg p.s(3) : error: Macro expansion is disabled, "la $4,0x10000"
  exit 3
.set nomacro;la $4,bar
  msg p.s(3) : error: Macro expansion is disabled, "la $4,bar"
  exit 3
.set nomacro;la $4,0x123456789
  msg p.s(3) : error: Macro expansion is disabled, "la $4,0x123456789"
  exit 3
.set nomacro;la $4,0x8000
  msg p.s(3) : error: Macro expansion is disabled, "la $4,0x8000"
  exit 3
.set nomacro;la $4,%hi(bar) x
  msg p.s(3) : error: Macro expansion is disabled, "la $4,%hi(bar) x"
  exit 3
.set nomacro;la $4,0x10000 ($3)
  msg p.s(3) : error: Macro expansion is disabled, "la $4,0x10000 ($3)"
  exit 3
.set nomacro;lui $4,-0x8001
  msg p.s(3) : error: Value out of range, "lui $4,-0x8001"
  exit 3
.set nomacro;lui $4,bar x
  msg p.s(3) : error: Unexpected text at end of line, "lui $4,bar x"
  exit 3
.set nomacro;lui $4,0x123456789 x
  msg p.s(3) : error: Value out of range, "lui $4,0x123456789 x"
  exit 3
.set nomacro;lui $4,0x8000 x
  msg p.s(3) : error: Unexpected text at end of line, "lui $4,0x8000 x"
  exit 3
.set nomacro;lui $4,%lo(bar) x
  msg p.s(3) : error: Unexpected text at end of line, "lui $4,%lo(bar) x"
  exit 3
.set nomacro;lui $4,0x10000($3)
  msg p.s(3) : error: Illegal addressing mode, "lui $4,0x10000($3)"
  exit 3
.set nomacro;seq $2,$3,0x10000
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,0x10000"
  exit 3
.set nomacro;seq $2,$3,4
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,4"
  exit 3
.set nomacro;seq $2,$3,4 x
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,4 x"
  exit 3
.set nomacro;seq $2,$3,-1
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,-1"
  exit 3
.set nomacro;sne $2,$3,0x10000
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$3,0x10000"
  exit 3
.set nomacro;sne $2,$3,-1
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$3,-1"
  exit 3
.set nomacro;seq $2,$3,$4 x
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,$4 x"
  exit 3
.set nomacro;dsll $2,$3,32
  exit 0
  object 420
.set nomacro;dsll $2,$3,33
  exit 0
  object 420
.set nomacro;dsll $2,$3,33 x
  msg p.s(3) : error: Unexpected text at end of line, "dsll $2,$3,33 x"
  exit 3
.set nomacro;dsrl $2,$3,32 x
  msg p.s(3) : error: Unexpected text at end of line, "dsrl $2,$3,32 x"
  exit 3
.set nomacro;dsra $2,$3,32 x
  msg p.s(3) : error: Unexpected text at end of line, "dsra $2,$3,32 x"
  exit 3
.set nomacro;dsll $2,$3,64 x
  msg p.s(3) : error: Illegal operand value, "dsll $2,$3,64 x"
  exit 3
.set nomacro;dsll $2,$3,-1 x
  msg p.s(3) : error: Value out of range, "dsll $2,$3,-1 x"
  exit 3
dsll $2,$3,32 x
  msg p.s(2) : error: Unexpected text at end of line, "dsll $2,$3,32 x"
  exit 3
dsll $2,$3,64 x
  msg p.s(2) : error: Illegal operand value, "dsll $2,$3,64 x"
  exit 3
.set nomacro;jal 0x10000
  msg p.s(3) : error: Value out of range, "jal 0x10000"
  exit 3
.set nomacro;jal 0x10000 x
  msg p.s(3) : error: Value out of range, "jal 0x10000 x"
  exit 3
.set nomacro;jal 4 x
  msg p.s(3) : error: Unexpected text at end of line, "jal 4 x"
  exit 3
.set nomacro;jal 0x8000
  msg p.s(3) : error: Value out of range, "jal 0x8000"
  exit 3
.set nomacro;jal 0x7ffc x
  msg p.s(3) : error: Unexpected text at end of line, "jal 0x7ffc x"
  exit 3
.set nomacro;jal 0x7fff x
  msg p.s(3) : error: Unexpected text at end of line, "jal 0x7fff x"
  exit 3
.set nomacro;jal -0x8000 x
  msg p.s(3) : error: Unexpected text at end of line, "jal -0x8000 x"
  exit 3
.set nomacro;jal -4 x
  msg p.s(3) : error: Unexpected text at end of line, "jal -4 x"
  exit 3
.set nomacro;j 0x7ffc x
  msg p.s(3) : error: Unexpected text at end of line, "j 0x7ffc x"
  exit 3
.set nomacro;j 0x8000
  msg p.s(3) : error: Value out of range, "j 0x8000"
  exit 3
jal 0x10000 x
  msg p.s(2) : error: Value out of range, "jal 0x10000 x"
  exit 3
j 0x10000 x
  msg p.s(2) : error: Value out of range, "j 0x10000 x"
  exit 3
.set nomacro;jal $2 x
  msg p.s(3) : error: Unexpected text at end of line, "jal $2 x"
  exit 3
.set nomacro;jal $31,0x10000 x
  msg p.s(3) : error: Illegal addressing mode, "jal $31,0x10000 x"
  exit 3
.set nomacro;jal $31,4 x
  msg p.s(3) : error: Illegal addressing mode, "jal $31,4 x"
  exit 3
.set nomacro;jal bar x
  msg p.s(3) : error: Unexpected text at end of line, "jal bar x"
  exit 3
.set nomacro;jal bar+0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "jal bar+0x10000 x"
  exit 3
.set nomacro;b 2f;jal -1;2:
  msg p.s(4) : error: Macro expansion is disabled, "jal -1"
  exit 3
.set nomacro;b 2f;jal 4 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 4 x"
  exit 3
.set nomacro;b 2f;jal 0x10000 x;2:
  msg p.s(4) : error: Value out of range, "jal 0x10000 x"
  exit 3
.set nomacro;b 2f;jal -1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "jal -1 x"
  exit 3
.set nomacro;b 2f;j -1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "j -1 x"
  exit 3
.set nomacro;b 2f;j 4 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 4 x"
  exit 3
.set nomacro;b 2f;j -1;2:
  msg p.s(4) : error: Macro expansion is disabled, "j -1"
  exit 3
.set nomacro;b 2f;b -1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -1"
  exit 3
.set nomacro;b 2f;b -1 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -1 x"
  exit 3
.set nomacro;b 2f;b 4 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 4 x"
  exit 3
.set nomacro;b 2f;bal -1 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -1 x"
  exit 3
.set nomacro;b 2f;b 2f x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 2f x"
  exit 3
b 2f;b -1 x;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -1 x"
  exit 3
b 2f;jal -1 x;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "jal -1 x"
  exit 3
b 2f;j -1 x;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "j -1 x"
  exit 3
b 2f;b 4 x;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 4 x"
  exit 3
lqc2 $vf1,4,5($3)
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4,5($3)"
  exit 3
lqc2 $vf1,4,($3)
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4,($3)"
  exit 3
lqc2 $vf1,4,5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4,5"
  exit 3
lqc2 $vf1,4 5($3)
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4 5($3)"
  exit 3
lqc2 $vf1,4($3),5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4($3),5"
  exit 3
lqc2 $vf1,4,5(x)
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4,5(x)"
  exit 3
sqc2 $vf1,4,5($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4,5($3)"
  exit 3
sqc2 $vf1,4,($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4,($3)"
  exit 3
sqc2 $vf1,4,5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4,5"
  exit 3
sqc2 $vf1,4 5($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4 5($3)"
  exit 3
sqc2 $vf1,4($3),5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4($3),5"
  exit 3
sqc2 $vf1,4,5(x)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4,5(x)"
  exit 3
lw $2,4,5($3)
  msg p.s(2) : error: Illegal addressing mode, "lw $2,4,5($3)"
  exit 3
lw $2,4,($3)
  msg p.s(2) : error: Illegal addressing mode, "lw $2,4,($3)"
  exit 3
lw $2,4 5($3)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4 5($3)"
  exit 3
lw $2,4($3),5
  msg p.s(2) : error: Illegal addressing mode, "lw $2,4($3),5"
  exit 3
lw $2,4,5(x)
  msg p.s(2) : error: Error in base register specification, "lw $2,4,5(x)"
  exit 3
lq $2,4,5($3)
  msg p.s(2) : error: Illegal addressing mode, "lq $2,4,5($3)"
  exit 3
lq $2,4,($3)
  msg p.s(2) : error: Illegal addressing mode, "lq $2,4,($3)"
  exit 3
lq $2,4,5
  msg p.s(2) : error: Illegal addressing mode, "lq $2,4,5"
  exit 3
lq $2,4 5($3)
  msg p.s(2) : error: Unexpected text at end of line, "lq $2,4 5($3)"
  exit 3
lq $2,4($3),5
  msg p.s(2) : error: Illegal addressing mode, "lq $2,4($3),5"
  exit 3
lq $2,4,5(x)
  msg p.s(2) : error: Error in base register specification, "lq $2,4,5(x)"
  exit 3
lwc1 $f2,4,5($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f2,4,5($3)"
  exit 3
lwc1 $f2,4,($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f2,4,($3)"
  exit 3
lwc1 $f2,4,5
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f2,4,5"
  exit 3
lwc1 $f2,4 5($3)
  msg p.s(2) : error: Unexpected text at end of line, "lwc1 $f2,4 5($3)"
  exit 3
lwc1 $f2,4($3),5
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f2,4($3),5"
  exit 3
lwc1 $f2,4,5(x)
  msg p.s(2) : error: Error in base register specification, "lwc1 $f2,4,5(x)"
  exit 3
ldc1 $f2,4,5($3)
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,4,5($3)"
  exit 3
ldc1 $f2,4,($3)
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,4,($3)"
  exit 3
ldc1 $f2,4,5
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,4,5"
  exit 3
ldc1 $f2,4 5($3)
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,4 5($3)"
  exit 3
ldc1 $f2,4($3),5
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,4($3),5"
  exit 3
ldc1 $f2,4,5(x)
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,4,5(x)"
  exit 3
lwc2 $2,4,5($3)
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $2,4,5($3)"
  exit 3
lwc2 $2,4,($3)
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $2,4,($3)"
  exit 3
lwc2 $2,4,5
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $2,4,5"
  exit 3
lwc2 $2,4 5($3)
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $2,4 5($3)"
  exit 3
lwc2 $2,4($3),5
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $2,4($3),5"
  exit 3
lwc2 $2,4,5(x)
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $2,4,5(x)"
  exit 3
swc2 $2,4,5($3)
  msg p.s(2) : error: Opcode not available for this processor, "swc2 $2,4,5($3)"
  exit 3
swc2 $2,4,($3)
  msg p.s(2) : error: Opcode not available for this processor, "swc2 $2,4,($3)"
  exit 3
swc2 $2,4,5
  msg p.s(2) : error: Opcode not available for this processor, "swc2 $2,4,5"
  exit 3
swc2 $2,4 5($3)
  msg p.s(2) : error: Opcode not available for this processor, "swc2 $2,4 5($3)"
  exit 3
swc2 $2,4($3),5
  msg p.s(2) : error: Opcode not available for this processor, "swc2 $2,4($3),5"
  exit 3
swc2 $2,4,5(x)
  msg p.s(2) : error: Opcode not available for this processor, "swc2 $2,4,5(x)"
  exit 3
lqc2 $vf1x,4,5($3)
  msg p.s(2) : error: Missing / misplaced comma, "lqc2 $vf1x,4,5($3)"
  exit 3
lqc2 $vf1x,4,($3)
  msg p.s(2) : error: Missing / misplaced comma, "lqc2 $vf1x,4,($3)"
  exit 3
lqc2 $vf1x,4,5
  msg p.s(2) : error: Missing / misplaced comma, "lqc2 $vf1x,4,5"
  exit 3
lqc2 $vf1x,4 5($3)
  msg p.s(2) : error: Missing / misplaced comma, "lqc2 $vf1x,4 5($3)"
  exit 3
lqc2 $vf1x,4($3),5
  msg p.s(2) : error: Missing / misplaced comma, "lqc2 $vf1x,4($3),5"
  exit 3
lqc2 $vf1x,4,5(x)
  msg p.s(2) : error: Missing / misplaced comma, "lqc2 $vf1x,4,5(x)"
  exit 3
lqc2 $vf1,($3),4
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,($3),4"
  exit 3
lqc2 $vf1,4($3),
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4($3),"
  exit 3
lqc2 $vf1,,4($3)
  msg p.s(2) : error: Syntax error in expression, "lqc2 $vf1,,4($3)"
  exit 3
lqc2 $vf1,(4),5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,(4),5"
  exit 3
lqc2 $vf1,(4,5)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lqc2 $vf1,(4,5)"
  exit 3
lqc2 $vf1,4,5,6
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4,5,6"
  exit 3
lqc2 $vf32,4,5
  msg p.s(2) : error: Illegal addressing mode, "lqc2 $vf32,4,5"
  exit 3
lqc2 $3,4,5
  msg p.s(2) : error: Illegal addressing mode, "lqc2 $3,4,5"
  exit 3
lqc2 $vf1,4 5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4 5"
  exit 3
lqc2 $vf1,4($3) 5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4($3) 5"
  exit 3
lqc2 $vf1,4 ,5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,4 ,5"
  exit 3
lqc2 $vf1 ,4,5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1 ,4,5"
  exit 3
lqc2 $vf1,%lo(bar),4
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,%lo(bar),4"
  exit 3
lqc2 $vf1,bar,
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,bar,"
  exit 3
lqc2 $vf1,-1,2($3)
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,-1,2($3)"
  exit 3
lqc2 $vf1,'a,b'
  exit 0
  object 424
lqc2 $vf1,0x10000,5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,0x10000,5"
  exit 3
lqc2 $vf1,1.5,5
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,1.5,5"
  exit 3
lqc2 $vf1,$3,5
  msg p.s(2) : error: Illegal addressing mode, "lqc2 $vf1,$3,5"
  exit 3
sqc2 $vf1,($3),4
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,($3),4"
  exit 3
sqc2 $vf1,4($3),
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4($3),"
  exit 3
sqc2 $vf1,,4($3)
  msg p.s(2) : error: Syntax error in expression, "sqc2 $vf1,,4($3)"
  exit 3
sqc2 $vf1,(4),5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,(4),5"
  exit 3
sqc2 $vf1,(4,5)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "sqc2 $vf1,(4,5)"
  exit 3
sqc2 $vf1,4,5,6
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4,5,6"
  exit 3
sqc2 $vf32,4,5
  msg p.s(2) : error: Illegal addressing mode, "sqc2 $vf32,4,5"
  exit 3
sqc2 $3,4,5
  msg p.s(2) : error: Illegal addressing mode, "sqc2 $3,4,5"
  exit 3
sqc2 $vf1x,4,5
  msg p.s(2) : error: Missing / misplaced comma, "sqc2 $vf1x,4,5"
  exit 3
sqc2 $vf1,4 5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4 5"
  exit 3
sqc2 $vf1,4($3) 5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4($3) 5"
  exit 3
sqc2 $vf1,4 ,5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,4 ,5"
  exit 3
sqc2 $vf1 ,4,5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1 ,4,5"
  exit 3
sqc2 $vf1,%lo(bar),4
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,%lo(bar),4"
  exit 3
sqc2 $vf1,bar,
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,bar,"
  exit 3
sqc2 $vf1,-1,2($3)
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,-1,2($3)"
  exit 3
sqc2 $vf1,'a,b'
  exit 0
  object 424
sqc2 $vf1,0x10000,5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,0x10000,5"
  exit 3
sqc2 $vf1,1.5,5
  msg p.s(2) : error: Unexpected text at end of line, "sqc2 $vf1,1.5,5"
  exit 3
sqc2 $vf1,$3,5
  msg p.s(2) : error: Illegal addressing mode, "sqc2 $vf1,$3,5"
  exit 3
.set nomacro;lw $4,%lo(bar)($3)
  exit 0
  object 496
.set nomacro;lw $4,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;sw $4,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;sw $4,%hi(bar)+4
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;sw $4,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lb $4,%lo(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lb $4,%hi(4)
  exit 0
  object 420
.set nomacro;lh $4,%hi(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lh $4,%lo(bar)($3)
  exit 0
  object 496
.set nomacro;lh $4,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;ld $4,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;ld $4,%hi(bar)+4
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;ld $4,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;sd $4,%lo(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;sd $4,%hi(4)
  exit 0
  object 420
.set nomacro;lwc1 $f2,%hi(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lwc1 $f2,%lo(bar)($3)
  exit 0
  object 496
.set nomacro;lwc1 $f2,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;swc1 $f2,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;swc1 $f2,%hi(bar)+4
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;swc1 $f2,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lq $4,%lo(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lq $4,%hi(4)
  exit 0
  object 420
.set nomacro;sq $4,%hi(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;sq $4,%lo(bar)($3)
  exit 0
  object 496
.set nomacro;sq $4,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;lqc2 $vf1,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
.set nomacro;lqc2 $vf1,%hi(bar)+4
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lqc2 $vf1,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lwl $4,%lo(bar)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lwl $4,%hi(4)
  exit 0
  object 420
lw $4,%hi(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $4,%lo(bar)($3)
  exit 0
  object 496
lw $4,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sw $4,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sw $4,%hi(bar)+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sw $4,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lb $4,%lo(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lb $4,%hi(4)
  exit 0
  object 420
lh $4,%hi(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lh $4,%lo(bar)($3)
  exit 0
  object 496
lh $4,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ld $4,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ld $4,%hi(bar)+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ld $4,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sd $4,%lo(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sd $4,%hi(4)
  exit 0
  object 420
lwc1 $f2,%hi(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lwc1 $f2,%lo(bar)($3)
  exit 0
  object 496
lwc1 $f2,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
swc1 $f2,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
swc1 $f2,%hi(bar)+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
swc1 $f2,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lq $4,%lo(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lq $4,%hi(4)
  exit 0
  object 420
sq $4,%hi(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
sq $4,%lo(bar)($3)
  exit 0
  object 496
sq $4,%hi(bar)($0)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lqc2 $vf1,%hi(bar)($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lqc2 $vf1,%hi(bar)+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lqc2 $vf1,%hi(bar);lw $2,%lo(bar)($2)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lwl $4,%lo(bar)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lwl $4,%hi(4)
  exit 0
  object 420
