li $2,0x12345
  msg p.s(3) : error: Macro expansion is disabled, "li $2,0x12345"
  exit 3
lw $2,0x12345($3)
  msg p.s(3) : error: Value out of range, "lw $2,0x12345($3)"
  exit 3
sw $3,r
  exit 0
  object 492
la $2,r
  msg p.s(3) : error: Macro expansion is disabled, "la $2,r"
  exit 3
lw $2,r
  exit 0
  object 492
.set noreorder;sw $3,r;.set reorder
  exit 0
  object 492
.set noat;lw $2,r
  exit 0
  object 492
.set noat;sw $2,0x12345($3)
  msg p.s(4) : error: Value out of range, "sw $2,0x12345($3)"
  exit 3
.set noat;lw $2,r($3)
  exit 0
  object 492
.set noat;li $1,0x12345
  msg p.s(4) : error: Macro expansion is disabled, "li $1,0x12345"
  exit 3
.set noat;addu $1,$2,$3
  exit 0
  object 420
mul $2,$3,$4
  msg p.s(3) : error: Macro expansion is disabled, "mul $2,$3,$4"
  exit 3
div $2,$3,$4
  msg p.s(3) : error: Macro expansion is disabled, "div $2,$3,$4"
  exit 3
.extern r,4;lw $2,r
  exit 0
  object 492
