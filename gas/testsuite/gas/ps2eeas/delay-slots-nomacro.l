b 1f;la $2,4;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "la $2,4"
  exit 3
b 1f;la $2;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "la $2"
  exit 3
b 1f;la $2,x;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "la $2,x"
  exit 3
b 1f;la $2,x,y;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "la $2,x,y"
  exit 3
b 1f;dla $2,4;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "dla $2,4"
  exit 3
b 1f;li $2,0x12345;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "li $2,0x12345"
  exit 3
b 1f;li $2,4;1:nop
  exit 0
  object 428
b 1f;sge $2,$3,4;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "sge $2,$3,4"
  exit 3
b 1f;sge $2,$3,0x8000;1:nop
  msg p.s(4) : error: Value out of range, "sge $2,$3,0x8000"
  exit 3
b 1f;lw $2,x;1:nop
  exit 0
  object 500
b 1f;lw $2,0x12345;1:nop
  msg p.s(4) : error: Value out of range, "lw $2,0x12345"
  exit 3
b 1f;lw $2,x($3);1:nop
  exit 0
  object 500
b 1f;addiu $2,$3,x;1:nop
  exit 0
  object 500
b 1f;addiu $2,$3,0x12345;1:nop
  msg p.s(4) : error: Value out of range, "addiu $2,$3,0x12345"
  exit 3
b 1f;li.d $2,1.5;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "li.d"
  exit 3
b 1f;li.d $f2,1.5;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "li.d"
  exit 3
b 1f;li.s $f2,1.5;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "li.s"
  exit 3
b 1f;dli $2,0x123456789;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "dli $2,0x123456789"
  exit 3
b 1f;mul $2,$3,$4;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "mul $2,$3,$4"
  exit 3
b 1f;div $2,$3;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "div $2,$3"
  exit 3
b 1f;rol $2,$3,x;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "rol $2,$3,x"
  exit 3
b 1f;rol $2,$3,4;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "rol $2,$3,4"
  exit 3
b 1f;b 1f;1:nop
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 1f"
  exit 3
b 1f;j 1f;1:nop
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 1f"
  exit 3
b 1f;beq $3,0,1f;1:nop
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $3,0,1f"
  exit 3
b 1f;beq $3,4,1f;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "beq $3,4,1f"
  exit 3
b 1f;bge $3,$4,1f;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "bge $3,$4,1f"
  exit 3
bge $3,$4,1f;nop;1:nop
  msg p.s(3) : error: Macro expansion is disabled, "bge $3,$4,1f"
  exit 3
b 1f;l.s $f0,x;1:nop
  exit 0
  object 500
b 1f;ulw $2,4($3);1:nop
  msg p.s(4) : error: Macro expansion is disabled, "ulw $2,4($3)"
  exit 3
b 1f;seq $2,$3,$4;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "seq $2,$3,$4"
  exit 3
b 1f;abs $2,$3;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "abs $2,$3"
  exit 3
b 1f;li $2,x;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "li $2,x"
  exit 3
b 1f;lw $2,4;1:nop
  exit 0
  object 428
b 1f;lw $2,%lo(x)($3);1:nop
  exit 0
  object 500
b 1f;ror $2,$4,3;1:nop
  msg p.s(4) : error: Macro expansion is disabled, "ror $2,$4,3"
  exit 3
