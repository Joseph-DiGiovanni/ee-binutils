ldc1 $f2,0($3)
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,0($3)"
  exit 3
l.d $f2,r
  exit 0
  object 504
l.d $f2,0($3)
  exit 0
  object 420
l.d $f2,4
  exit 0
  object 420
s.d $f2,r
  exit 0
  object 504
s.d $f2,r($3)
  exit 0
  object 508
.set nomacro;l.d $f2,r($3)
  exit 0
  object 492
.set nomacro;l.d $f2,4($3)
  exit 0
  object 420
.set nomacro;ldc1 $f2,4($3)
  msg p.s(3) : error: Opcode not available for this processor, "ldc1 $f2,4($3)"
  exit 3
blt $2,$0,f;f:
  exit 0
  object 444
bgt $2,$0,f;f:
  exit 0
  object 444
blt $2,$3,f;f:
  exit 0
  object 444
.set nomacro;bgt $2,$0,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "bgt $2,$0,f"
  exit 3
.set nomacro;bge $2,$0,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "bge $2,$0,f"
  exit 3
.set nomacro;ble $2,$0,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "ble $2,$0,f"
  exit 3
.set nomacro;bltu $2,$0,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "bltu $2,$0,f"
  exit 3
.set nomacro;bltz $2,f;f:
  exit 0
  object 440
.set nomacro;bnez $2,f;f:
  exit 0
  object 440
.set nomacro;beql $2,$0,f;f:
  exit 0
  object 440
.set nomacro;bltl $2,$0,f;f:
  msg p.s(3) : error: Macro expansion is disabled, "bltl $2,$0,f"
  exit 3
.set nomacro;bne $2,0,f;f:
  exit 0
  object 440
.set nomacro;addu $2,$3,0x8000
  msg p.s(3) : error: Value out of range, "addu $2,$3,0x8000"
  exit 3
.set nomacro;addu $2,$3,-0x8000
  exit 0
  object 420
.set nomacro;addu $2,$3,0x7fff
  exit 0
  object 420
.set nomacro;and $2,$3,0xffff
  exit 0
  object 420
.set nomacro;and $2,$3,-1
  msg p.s(3) : error: Value out of range, "and $2,$3,-1"
  exit 3
.set nomacro;or $2,$3,0x8000
  exit 0
  object 420
.set nomacro;xor $2,$3,0x10000
  msg p.s(3) : error: Value out of range, "xor $2,$3,0x10000"
  exit 3
.set nomacro;sltu $2,$3,0x8000
  msg p.s(3) : error: Value out of range, "sltu $2,$3,0x8000"
  exit 3
.set nomacro;slt $2,$3,0x8000
  msg p.s(3) : error: Value out of range, "slt $2,$3,0x8000"
  exit 3
.set nomacro;slt $2,$3,-0x8000
  exit 0
  object 420
.set nomacro;subu $2,$3,0x8000
  exit 0
  object 420
.set nomacro;subu $2,$3,-0x8000
  msg p.s(3) : error: Value out of range, "subu $2,$3,-0x8000"
  exit 3
.set nomacro;subu $2,$3,0x8001
  msg p.s(3) : error: Value out of range, "subu $2,$3,0x8001"
  exit 3
.set nomacro;daddu $2,$3,0x8000
  msg p.s(3) : error: Value out of range, "daddu $2,$3,0x8000"
  exit 3
.set nomacro;addiu $2,$3,-0x8001
  msg p.s(3) : error: Value out of range, "addiu $2,$3,-0x8001"
  exit 3
.set nomacro;andi $2,$3,0x10000
  msg p.s(3) : error: Value out of range, "andi $2,$3,0x10000"
  exit 3
.set nomacro;andi $2,$3,-1
  msg p.s(3) : error: Value out of range, "andi $2,$3,-1"
  exit 3
.set nomacro;dsubu $2,$3,5
  exit 0
  object 420
.set nomacro;add $2,$3,0x8000
  msg p.s(3) : error: Value out of range, "add $2,$3,0x8000"
  exit 3
.set nomacro;li $2,r
  msg p.s(3) : error: Macro expansion is disabled, "li $2,r"
  exit 3
.set nomacro;li $2,%lo(r)
  msg p.s(3) : error: Macro expansion is disabled, "li $2,%lo(r)"
  exit 3
.set nomacro;li $2,0xffff8000
  exit 0
  object 420
.set nomacro;li $2,0x80000000
  exit 0
  object 420
.set nomacro;li $2,-0x8001
  msg p.s(3) : error: Macro expansion is disabled, "li $2,-0x8001"
  exit 3
addiu $2,$3,0x8000
  exit 0
  object 424
sltiu $2,$3,0x8000
  exit 0
  object 424
ori $2,$3,0x10000
  exit 0
  object 424
andi $2,$3,0x10000
  exit 0
  object 424
xori $2,$3,-1
  exit 0
  object 424
daddiu $2,$3,0x8000
  exit 0
  object 424
slti $2,$3,0x8000
  exit 0
  object 424
addi $2,$3,0x8000
  exit 0
  object 424
addiu $2,$3,-0x8001
  exit 0
  object 428
addiu $2,$2,0x8000
  exit 0
  object 424
addiu $2,$3,0x12345
  exit 0
  object 428
andi $2,$3,-1
  exit 0
  object 424
lui $2,r
  exit 0
  object 492
lui $2,r+4
  exit 0
  object 492
lui $2,0x12345
  msg p.s(2) : error: Value out of range, "lui $2,0x12345"
  exit 3
lui $2,-1
  exit 0
  object 420
sll $2,$3,40
  msg p.s(2) : error: Illegal operand value, "sll $2,$3,40"
  exit 3
sll $2,$3,32
  msg p.s(2) : error: Illegal operand value, "sll $2,$3,32"
  exit 3
sll $2,$3,-1
  msg p.s(2) : error: Value out of range, "sll $2,$3,-1"
  exit 3
dsll $2,$3,64
  msg p.s(2) : error: Illegal operand value, "dsll $2,$3,64"
  exit 3
srl $2,$3,32
  msg p.s(2) : error: Illegal operand value, "srl $2,$3,32"
  exit 3
mul $2,$3,$4
  exit 0
  object 424
mul $2,$3,5
  exit 0
  object 428
trunc.w.s $f2,$f3,$2
  msg p.s(2) : error: Opcode not available for this processor, "trunc.w.s"
  exit 3
add.s $f3,$f3,$f40
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
add.s $f3,$f3,$40
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
add $2,$3,$40
  exit 0
  object 512
