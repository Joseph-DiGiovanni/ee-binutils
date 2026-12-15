add $2,$3,%lo(x)
  exit 0
  object 516
add $2,$3,%hi(0x12345678)
  exit 0
  object 440
add $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
add $2,$3,%lo(y)
  exit 0
  object 496
addi $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
addi $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
addi $2,$3,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
addi $2,$3,%lo (x)
  msg p.s(4) : error: Error in binary constant, "addi $2,$3,%lo (x)"
  exit 3
addiu $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
addiu $2,$3,%lo(0x12348000)
  exit 0
  object 444
addiu $2,$3,%HI(4)
  msg p.s(4) : error: Error in binary constant, "addiu $2,$3,%HI(4)"
  exit 3
addiu $2,$3,%hi(0xffff8000)
  exit 0
  object 440
slti $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
slti $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
slti $2,$3,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
slti $2,$3,%lo (x)
  msg p.s(4) : error: Error in binary constant, "slti $2,$3,%lo (x)"
  exit 3
sltiu $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
sltiu $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
sltiu $2,$3,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
sltiu $2,$3,%lo (x)
  msg p.s(4) : error: Error in binary constant, "sltiu $2,$3,%lo (x)"
  exit 3
andi $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
andi $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
andi $2,$3,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
andi $2,$3,%lo (x)
  msg p.s(4) : error: Error in binary constant, "andi $2,$3,%lo (x)"
  exit 3
ori $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
ori $2,$3,%hi(0x12348000)
  exit 0
  object 440
ori $2,$3,%hi (4)
  msg p.s(4) : error: Error in binary constant, "ori $2,$3,%hi (4)"
  exit 3
ori $2,$3,%hi(0xffff8000)
  exit 0
  object 440
xori $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
xori $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
xori $2,$3,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
xori $2,$3,%lo (x)
  msg p.s(4) : error: Error in binary constant, "xori $2,$3,%lo (x)"
  exit 3
lui $2,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,%lo (x)
  msg p.s(4) : error: Error in binary constant, "lui $2,%lo (x)"
  exit 3
lui $2,-%lo(4)
  exit 0
  object 440
lui $2,%lo(1)(2)
  msg p.s(4) : error: Error in base register specification, "lui $2,%lo(1)(2)"
  exit 3
li $2,-%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,%hi(0x1234ffff)
  exit 0
  object 440
li $2,%HI(4)
  msg p.s(4) : error: Error in binary constant, "li $2,%HI(4)"
  exit 3
li $2,%lo(1)(2)
  msg p.s(4) : error: Error in base register specification, "li $2,%lo(1)(2)"
  exit 3
daddi $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
daddi $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
daddi $2,$3,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
daddi $2,$3,%lo (x)
  msg p.s(4) : error: Error in binary constant, "daddi $2,$3,%lo (x)"
  exit 3
daddiu $2,$3,%lo(x)+4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
daddiu $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
daddiu $2,$3,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
daddiu $2,$3,%lo (x)
  msg p.s(4) : error: Error in binary constant, "daddiu $2,$3,%lo (x)"
  exit 3
teqi $2,%lo(x)
  exit 0
  object 460
teqi $2,%lo(x)+4
  exit 0
  object 460
teqi $2,-%lo(x)
  exit 0
  object 460
teqi $2,%lo(y)
  exit 0
  object 440
tgei $2,%lo(x)
  exit 0
  object 460
tgei $2,%lo(x)+4
  exit 0
  object 460
tgei $2,-%lo(x)
  exit 0
  object 460
tgei $2,%lo(y)
  exit 0
  object 440
teq $2,$3,%lo(x)
  msg p.s(4) : error: Code must be a constant, "teq $2,$3,%lo(x)"
  exit 3
teq $2,$3,%lo(0x12345678)
  msg p.s(4) : error: Illegal operand value, "teq $2,$3,%lo(0x12345678)"
  exit 3
teq $2,$3,-%lo(x)
  msg p.s(4) : error: Code must be a constant, "teq $2,$3,-%lo(x)"
  exit 3
teq $2,$3,%hi(y)
  msg p.s(4) : error: Code must be a constant, "teq $2,$3,%hi(y)"
  exit 3
tne $2,$3,%lo(x)
  msg p.s(4) : error: Code must be a constant, "tne $2,$3,%lo(x)"
  exit 3
tne $2,$3,%lo(0x12345678)
  msg p.s(4) : error: Illegal operand value, "tne $2,$3,%lo(0x12345678)"
  exit 3
tne $2,$3,-%lo(x)
  msg p.s(4) : error: Code must be a constant, "tne $2,$3,-%lo(x)"
  exit 3
tne $2,$3,%hi(y)
  msg p.s(4) : error: Code must be a constant, "tne $2,$3,%hi(y)"
  exit 3
break %lo(x)
  msg p.s(4) : error: Operand must be a constant, "break %lo(x)"
  exit 3
break 1,%lo(x)
  msg p.s(4) : error: Operand must be a constant, "break 1,%lo(x)"
  exit 3
break %hi(0x12348000)
  exit 0
  object 440
break %hi(0x80000000)
  msg p.s(4) : error: Value out of range, "break %hi(0x80000000)"
  exit 3
syscall %lo(x)
  msg p.s(4) : error: Operand must be a constant, "syscall %lo(x)"
  exit 3
syscall %lo(0x12345678)
  exit 0
  object 440
syscall -%lo(x)
  msg p.s(4) : error: Operand must be a constant, "syscall -%lo(x)"
  exit 3
syscall %hi(y)
  msg p.s(4) : error: Operand must be a constant, "syscall %hi(y)"
  exit 3
sll $2,$3,%lo(x)
  msg p.s(4) : error: Operand must be a constant, "sll $2,$3,%lo(x)"
  exit 3
sll $2,$3,%hi(y)
  msg p.s(4) : error: Operand must be a constant, "sll $2,$3,%hi(y)"
  exit 3
sll $2,$3,-%lo(4)
  msg p.s(4) : error: Value out of range, "sll $2,$3,-%lo(4)"
  exit 3
sll $2,$3,%lo('a')
  msg p.s(4) : error: Illegal operand value, "sll $2,$3,%lo('a')"
  exit 3
dsll32 $2,$3,%lo(4)
  exit 0
  object 440
dsll32 $2,$3,%hi(0x12345678)
  msg p.s(4) : error: Illegal operand value, "dsll32 $2,$3,%hi(0x12345678)"
  exit 3
dsll32 $2,$3,%lo(0x12345678)
  msg p.s(4) : error: Illegal operand value, "dsll32 $2,$3,%lo(0x12345678)"
  exit 3
dsll32 $2,$3,%lo(x)($2)
  msg p.s(4) : error: Illegal addressing mode, "dsll32 $2,$3,%lo(x)($2)"
  exit 3
vcallms %lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
vcallms %lo(0x12345678)
  exit 0
  object 440
vcallms -%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
vcallms %hi(y)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
viaddi $vi1,$vi2,%lo(x)
  msg p.s(4) : error: Constant operand required, "viaddi $vi1,$vi2,%lo(x)"
  exit 3
viaddi $vi1,$vi2,%lo(0x12345678)
  msg p.s(4) : error: Value out of range, "viaddi $vi1,$vi2,%lo(0x12345678)"
  exit 3
viaddi $vi1,$vi2,-%lo(x)
  msg p.s(4) : error: Constant operand required, "viaddi $vi1,$vi2,-%lo(x)"
  exit 3
viaddi $vi1,$vi2,%hi(y)
  msg p.s(4) : error: Constant operand required, "viaddi $vi1,$vi2,%hi(y)"
  exit 3
addu $2,$3,%lo(x)
  exit 0
  object 516
addu $2,$3,%hi(0x12345678)
  exit 0
  object 440
addu $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
addu $2,$3,%lo(y)
  exit 0
  object 496
sub $2,$3,%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
sub $2,$3,%lo(0x12345678)
  exit 0
  object 440
sub $2,$3,-%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
sub $2,$3,%hi(y)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
and $2,$3,%lo(x)
  exit 0
  object 516
and $2,$3,%hi(0x12345678)
  exit 0
  object 440
and $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
and $2,$3,%lo(y)
  exit 0
  object 496
or $2,$3,%lo(x)
  exit 0
  object 516
or $2,$3,%hi(0x12345678)
  exit 0
  object 440
or $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
or $2,$3,%lo(y)
  exit 0
  object 496
slt $2,$3,%lo(x)
  exit 0
  object 516
slt $2,$3,%hi(0x12345678)
  exit 0
  object 440
slt $2,$3,%hi(x)+1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
slt $2,$3,%lo(y)
  exit 0
  object 496
mul $2,$3,%lo(4)
  exit 0
  object 448
mul $2,$3,%hi(0x12345678)
  exit 0
  object 448
mul $2,$3,%lo(0x12345678)
  exit 0
  object 448
mul $2,$3,%lo(x)($2)
  msg p.s(4) : error: Illegal addressing mode, "mul $2,$3,%lo(x)($2)"
  exit 3
beq $2,%lo(4),1f;1:
  exit 0
  object 444
beq $2,%hi(0x12345678),1f;1:
  exit 0
  object 444
beq $2,%lo(x)($2),1f;1:
  msg p.s(4) : error: Illegal addressing mode, "beq $2,%lo(x)($2),1f"
  exit 3
beq $2,%lo(x,1f;1:
  msg p.s(4) : error: Missing / misplaced ')' in expression, "beq $2,%lo(x,1f"
  exit 3
lw $2,-%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,%lo($3)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,%lo(%hi(0x12345678))($3)
  exit 0
  object 440
lw $2,(%lo(4))($3)
  exit 0
  object 440
la $2,%hi(0x12345678)
  exit 0
  object 440
la $2,%lo(0x12345678)
  exit 0
  object 440
la $2,-%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.word %lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(y)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.word -%lo(4)
  exit 0
  object 440
.word %lo('a')
  exit 0
  object 440
cache %lo(x),0($2)
  msg p.s(4) : error: Operand must be a constant, "cache %lo(x),0($2)"
  exit 3
cache %lo(0x12345678),0($2)
  msg p.s(4) : error: Illegal operand value, "cache %lo(0x12345678),0($2)"
  exit 3
cache -%lo(x),0($2)
  msg p.s(4) : error: Operand must be a constant, "cache -%lo(x),0($2)"
  exit 3
cache %hi(y),0($2)
  msg p.s(4) : error: Operand must be a constant, "cache %hi(y),0($2)"
  exit 3
bltz $2,%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
bltz $2,%lo(0x12345678)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
bltz $2,-%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
bltz $2,%hi(y)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
j %hi(0x12345678)
  exit 0
  object 440
j %lo(0x12345678)
  exit 0
  object 440
j %lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
j %lo(x)($2)
  msg p.s(4) : error: Illegal addressing mode, "j %lo(x)($2)"
  exit 3
sw $2,-%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
sw $2,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
dli $2,-%lo(x)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
dli $2,%lo($1)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
dli $2,%lo(x)($2)
  msg p.s(4) : error: Illegal addressing mode, "dli $2,%lo(x)($2)"
  exit 3
dli $2,%lo (x)
  msg p.s(4) : error: Error in binary constant, "dli $2,%lo (x)"
  exit 3
seq $2,$3,%lo(4)
  exit 0
  object 444
seq $2,$3,%hi(0x12345678)
  exit 0
  object 444
seq $2,$3,%lo(x)($2)
  msg p.s(4) : error: Illegal addressing mode, "seq $2,$3,%lo(x)($2)"
  exit 3
seq $2,$3,%lo(x
  msg p.s(4) : error: Missing / misplaced ')' in expression, "seq $2,$3,%lo(x"
  exit 3
rol $2,$3,%lo(4)
  exit 0
  object 448
rol $2,$3,%lo(x)($2)
  msg p.s(4) : error: Illegal addressing mode, "rol $2,$3,%lo(x)($2)"
  exit 3
bgt $2,%lo(4),1f;1:
  exit 0
  object 444
bgt $2,%hi(0x12345678),1f;1:
  exit 0
  object 444
bgt $2,%lo(x)($2),1f;1:
  msg p.s(4) : error: Illegal addressing mode, "bgt $2,%lo(x)($2),1f"
  exit 3
bgt $2,%lo(x,1f;1:
  msg p.s(4) : error: Missing / misplaced ')' in expression, "bgt $2,%lo(x,1f"
  exit 3
mfc0 $2,%lo($1)
  msg p.s(4) : error: Illegal addressing mode, "mfc0 $2,%lo($1)"
  exit 3
mtsah $2,%lo(x)+4
  msg p.s(4) : error: Operand must be a constant, "mtsah $2,%lo(x)+4"
  exit 3
mtsah $2,%hi(x)+1
  msg p.s(4) : error: Operand must be a constant, "mtsah $2,%hi(x)+1"
  exit 3
mtsah $2,-%lo(x)
  msg p.s(4) : error: Operand must be a constant, "mtsah $2,-%lo(x)"
  exit 3
mtsah $2,%lo(x)($2)
  msg p.s(4) : error: Illegal addressing mode, "mtsah $2,%lo(x)($2)"
  exit 3
pref %lo(4),0($2)
  exit 0
  object 440
pref %lo(x)($2),0($2)
  msg p.s(4) : error: Illegal addressing mode, "pref %lo(x)($2),0($2)"
  exit 3
pref %lo(x,0($2)
  msg p.s(4) : error: Missing / misplaced ')' in expression, "pref %lo(x,0($2)"
  exit 3
pref %lo(x)x,0($2)
  msg p.s(4) : error: Illegal addressing mode, "pref %lo(x)x,0($2)"
  exit 3
.half %lo(0x12348000)
  exit 0
  object 440
.half -%lo(4)
  exit 0
  object 440
.half %hi(0xffff8000)
  exit 0
  object 440
.half %lo(1f)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.byte %lo(0x12348000)
  msg p.s(4) : error: Value out of range, ".byte %lo(0x12348000)"
  exit 3
.byte -%lo(4)
  exit 0
  object 440
.byte %hi(0xffff8000)
  exit 0
  object 440
.byte %lo(1f)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.dword %lo(0x12348000)
  exit 0
  object 452
.dword -%lo(4)
  exit 0
  object 452
.dword %hi(0xffff8000)
  exit 0
  object 452
.dword %lo(1f)
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=%lo(0x12348000);.word x
  exit 0
  object 440
x=%hi(0x12348000);.word x
  exit 0
  object 440
x=%hi(0x1234ffff);.word x
  exit 0
  object 440
x=%lo(-1);.word x
  exit 0
  object 440
x=%hi(-1);.word x
  exit 0
  object 440
x=%lo(4)+1;.word x
  exit 0
  object 440
x=1+%lo(4);.word x
  exit 0
  object 440
x=%lo(4)*2;.word x
  exit 0
  object 440
x=%lo(%hi(0x12345678));.word x
  exit 0
  object 440
x=-%lo(4);.word x
  exit 0
  object 440
x=%lo((1));.word x
  exit 0
  object 440
x=%lo();.word x
  msg p.s(4) : error: Syntax error in expression, "x=%lo()"
  exit 3
x=%lo( 4 );.word x
  exit 0
  object 440
x=%lo(4)<<16;.word x
  exit 0
  object 440
x=(%lo(4));.word x
  exit 0
  object 440
x=%hi(0x80000000);.word x
  exit 0
  object 440
x=%hi(0xffff8000);.word x
  exit 0
  object 440
x=%lo(0x10000);.word x
  exit 0
  object 440
x=%lo(1.5);.word x
  msg p.s(4) : error: Cannot perform operation on a floating point value, "x=%lo(1.5)"
  exit 3
x=%lo('a');.word x
  exit 0
  object 440
x=%lo(z);.word x
  exit 0
  object 440
x=%hi(z);.word x
  exit 0
  object 440
x=%lo(y-z);.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=~%lo(4);.word x
  exit 0
  object 440
x=%lo(4)%2;.word x
  exit 0
  object 440
x=%lo(4) + 1;.word x
  exit 0
  object 440
.space %lo(0x12348000)
  exit 0
  object 33204
.space %lo(%hi(0x12345678))
  exit 0
  object 5096
.space %hi(0xffff8000)
  exit 0
  object 436
.space %lo(1f)
  msg p.s(4) : error: Constant integer expression required, ".space %lo(1f)"
  exit 3
