.set nomacro;mul $2,$3,0x10000 x
  msg p.s(3) : error: Macro expansion is disabled, "mul $2,$3,0x10000 x"
  exit 3
.set nomacro;.set reorder;mul $2,$3,0x123456789 x
  msg p.s(4) : error: Macro expansion is disabled, "mul $2,$3,0x123456789 x"
  exit 3
.set nomacro;b 2f;mul $2,$3,0x8000 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "mul $2,$3,0x8000 x"
  exit 3
.set nomacro;mul $2,$3,0 x
  msg p.s(3) : error: Macro expansion is disabled, "mul $2,$3,0 x"
  exit 3
.set nomacro;.set reorder;mul $2,$3,32 x
  msg p.s(4) : error: Macro expansion is disabled, "mul $2,$3,32 x"
  exit 3
.set nomacro;b 2f;mulo $2,$3,0x10000 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "mulo $2,$3,0x10000 x"
  exit 3
.set nomacro;mulo $2,$3,4 x
  msg p.s(3) : error: Macro expansion is disabled, "mulo $2,$3,4 x"
  exit 3
.set nomacro;.set reorder;mulo $2,$3,0xffff x
  msg p.s(4) : error: Macro expansion is disabled, "mulo $2,$3,0xffff x"
  exit 3
.set nomacro;b 2f;mulo $2,$3,0 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "mulo $2,$3,0 x"
  exit 3
.set nomacro;mulo $2,$3,0x10000 $3
  msg p.s(3) : error: Macro expansion is disabled, "mulo $2,$3,0x10000 $3"
  exit 3
.set nomacro;.set reorder;sge $2,$3,-0x8001 x
  msg p.s(4) : error: Value out of range, "sge $2,$3,-0x8001 x"
  exit 3
.set nomacro;b 2f;sge $2,$3,4 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "sge $2,$3,4 x"
  exit 3
.set nomacro;sge $2,$3,1 x
  msg p.s(3) : error: Macro expansion is disabled, "sge $2,$3,1 x"
  exit 3
.set nomacro;.set reorder;sge $2,$3,-1 x
  msg p.s(4) : error: Macro expansion is disabled, "sge $2,$3,-1 x"
  exit 3
.set nomacro;b 2f;sge $2,$3,0x10000 $3;2:
  msg p.s(4) : error: Value out of range, "sge $2,$3,0x10000 $3"
  exit 3
.set nomacro;sgeu $2,$3,0x123456789 x
  msg p.s(3) : error: Value out of range, "sgeu $2,$3,0x123456789 x"
  exit 3
.set nomacro;.set reorder;sgeu $2,$3,0x8000 x
  msg p.s(4) : error: Macro expansion is disabled, "sgeu $2,$3,0x8000 x"
  exit 3
.set nomacro;b 2f;sgeu $2,$3,1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "sgeu $2,$3,1 x"
  exit 3
.set nomacro;sgeu $2,$3,32 x
  msg p.s(3) : error: Macro expansion is disabled, "sgeu $2,$3,32 x"
  exit 3
.set nomacro;.set reorder;sgt $2,$3,0x10000 x
  msg p.s(4) : error: Macro expansion is disabled, "sgt $2,$3,0x10000 x"
  exit 3
.set nomacro;b 2f;sgt $2,$3,0x123456789 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "sgt $2,$3,0x123456789 x"
  exit 3
.set nomacro;sgt $2,$3,0xffff x
  msg p.s(3) : error: Macro expansion is disabled, "sgt $2,$3,0xffff x"
  exit 3
.set nomacro;.set reorder;sgt $2,$3,0 x
  msg p.s(4) : error: Macro expansion is disabled, "sgt $2,$3,0 x"
  exit 3
.set nomacro;b 2f;sgt $2,$3,32 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "sgt $2,$3,32 x"
  exit 3
.set nomacro;sle $2,$3,-0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "sle $2,$3,-0x8001 x"
  exit 3
.set nomacro;.set reorder;sle $2,$3,4 x
  msg p.s(4) : error: Unexpected text at end of line, "sle $2,$3,4 x"
  exit 3
.set nomacro;b 2f;sle $2,$3,0xffff x;2:
  msg p.s(4) : error: Value out of range, "sle $2,$3,0xffff x"
  exit 3
.set nomacro;sle $2,$3,-1 x
  msg p.s(3) : error: Unexpected text at end of line, "sle $2,$3,-1 x"
  exit 3
.set nomacro;.set reorder;sle $2,$3,0x10000 $3
  msg p.s(4) : error: Value out of range, "sle $2,$3,0x10000 $3"
  exit 3
.set nomacro;b 2f;seq $2,$3,-0x8001 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "seq $2,$3,-0x8001 x"
  exit 3
.set nomacro;seq $2,$3,0x8000 x
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,0x8000 x"
  exit 3
.set nomacro;.set reorder;seq $2,$3,1 x
  msg p.s(4) : error: Macro expansion is disabled, "seq $2,$3,1 x"
  exit 3
.set nomacro;b 2f;seq $2,$3,-1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "seq $2,$3,-1 x"
  exit 3
.set nomacro;sne $2,$3,0x10000 x
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$3,0x10000 x"
  exit 3
.set nomacro;.set reorder;sne $2,$3,0x123456789 x
  msg p.s(4) : error: Macro expansion is disabled, "sne $2,$3,0x123456789 x"
  exit 3
.set nomacro;b 2f;sne $2,$3,0x8000 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "sne $2,$3,0x8000 x"
  exit 3
.set nomacro;sne $2,$3,0 x
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$3,0 x"
  exit 3
.set nomacro;.set reorder;sne $2,$3,32 x
  msg p.s(4) : error: Macro expansion is disabled, "sne $2,$3,32 x"
  exit 3
.set nomacro;b 2f;slt $2,$3,0x10000 x;2:
  msg p.s(4) : error: Value out of range, "slt $2,$3,0x10000 x"
  exit 3
.set nomacro;slt $2,$3,4 x
  msg p.s(3) : error: Unexpected text at end of line, "slt $2,$3,4 x"
  exit 3
.set nomacro;.set reorder;slt $2,$3,0xffff x
  msg p.s(4) : error: Value out of range, "slt $2,$3,0xffff x"
  exit 3
.set nomacro;b 2f;slt $2,$3,0 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "slt $2,$3,0 x"
  exit 3
.set nomacro;slt $2,$3,0x10000 $3
  msg p.s(3) : error: Value out of range, "slt $2,$3,0x10000 $3"
  exit 3
.set nomacro;.set reorder;sltu $2,$3,-0x8001 x
  msg p.s(4) : error: Value out of range, "sltu $2,$3,-0x8001 x"
  exit 3
.set nomacro;b 2f;sltu $2,$3,4 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "sltu $2,$3,4 x"
  exit 3
.set nomacro;sltu $2,$3,1 x
  msg p.s(3) : error: Unexpected text at end of line, "sltu $2,$3,1 x"
  exit 3
.set nomacro;.set reorder;sltu $2,$3,-1 x
  msg p.s(4) : error: Unexpected text at end of line, "sltu $2,$3,-1 x"
  exit 3
.set nomacro;b 2f;sltu $2,$3,0x10000 $3;2:
  msg p.s(4) : error: Value out of range, "sltu $2,$3,0x10000 $3"
  exit 3
.set nomacro;rol $2,$3,0x123456789 x
  msg p.s(3) : error: Macro expansion is disabled, "rol $2,$3,0x123456789 x"
  exit 3
.set nomacro;.set reorder;rol $2,$3,0x8000 x
  msg p.s(4) : error: Macro expansion is disabled, "rol $2,$3,0x8000 x"
  exit 3
.set nomacro;b 2f;rol $2,$3,1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "rol $2,$3,1 x"
  exit 3
.set nomacro;rol $2,$3,32 x
  msg p.s(3) : error: Macro expansion is disabled, "rol $2,$3,32 x"
  exit 3
.set nomacro;.set reorder;ror $2,$3,0x10000 x
  msg p.s(4) : error: Macro expansion is disabled, "ror $2,$3,0x10000 x"
  exit 3
.set nomacro;b 2f;ror $2,$3,0x123456789 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "ror $2,$3,0x123456789 x"
  exit 3
.set nomacro;ror $2,$3,0xffff x
  msg p.s(3) : error: Macro expansion is disabled, "ror $2,$3,0xffff x"
  exit 3
.set nomacro;.set reorder;ror $2,$3,0 x
  msg p.s(4) : error: Macro expansion is disabled, "ror $2,$3,0 x"
  exit 3
.set nomacro;b 2f;ror $2,$3,32 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "ror $2,$3,32 x"
  exit 3
.set nomacro;div $2,$3,-0x8001 x
  msg p.s(3) : error: Macro expansion is disabled, "div $2,$3,-0x8001 x"
  exit 3
.set nomacro;.set reorder;div $2,$3,4 x
  msg p.s(4) : error: Macro expansion is disabled, "div $2,$3,4 x"
  exit 3
.set nomacro;b 2f;div $2,$3,0xffff x;2:
  msg p.s(4) : error: Macro expansion is disabled, "div $2,$3,0xffff x"
  exit 3
.set nomacro;div $2,$3,-1 x
  msg p.s(3) : error: Unexpected text at end of line, "div $2,$3,-1 x"
  exit 3
.set nomacro;.set reorder;div $2,$3,0x10000 $3
  msg p.s(4) : error: Macro expansion is disabled, "div $2,$3,0x10000 $3"
  exit 3
.set nomacro;b 2f;divu $2,$3,-0x8001 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "divu $2,$3,-0x8001 x"
  exit 3
.set nomacro;divu $2,$3,0x8000 x
  msg p.s(3) : error: Macro expansion is disabled, "divu $2,$3,0x8000 x"
  exit 3
.set nomacro;.set reorder;divu $2,$3,1 x
  msg p.s(4) : error: Macro expansion is disabled, "divu $2,$3,1 x"
  exit 3
.set nomacro;b 2f;divu $2,$3,-1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "divu $2,$3,-1 x"
  exit 3
.set nomacro;rem $2,$3,0x10000 x
  msg p.s(3) : error: Macro expansion is disabled, "rem $2,$3,0x10000 x"
  exit 3
.set nomacro;.set reorder;rem $2,$3,0x123456789 x
  msg p.s(4) : error: Macro expansion is disabled, "rem $2,$3,0x123456789 x"
  exit 3
.set nomacro;b 2f;rem $2,$3,0x8000 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "rem $2,$3,0x8000 x"
  exit 3
.set nomacro;rem $2,$3,0 x
  msg p.s(3) : error: Macro expansion is disabled, "rem $2,$3,0 x"
  exit 3
.set nomacro;.set reorder;rem $2,$3,32 x
  msg p.s(4) : error: Macro expansion is disabled, "rem $2,$3,32 x"
  exit 3
.set nomacro;b 2f;sub $2,$3,0x10000 x;2:
  msg p.s(4) : error: Value out of range, "sub $2,$3,0x10000 x"
  exit 3
.set nomacro;sub $2,$3,4 x
  msg p.s(3) : error: Unexpected text at end of line, "sub $2,$3,4 x"
  exit 3
.set nomacro;.set reorder;sub $2,$3,0xffff x
  msg p.s(4) : error: Value out of range, "sub $2,$3,0xffff x"
  exit 3
.set nomacro;b 2f;sub $2,$3,0 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "sub $2,$3,0 x"
  exit 3
.set nomacro;sub $2,$3,0x10000 $3
  msg p.s(3) : error: Value out of range, "sub $2,$3,0x10000 $3"
  exit 3
.set nomacro;.set reorder;subu $2,$3,-0x8001 x
  msg p.s(4) : error: Value out of range, "subu $2,$3,-0x8001 x"
  exit 3
.set nomacro;b 2f;subu $2,$3,4 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "subu $2,$3,4 x"
  exit 3
.set nomacro;subu $2,$3,1 x
  msg p.s(3) : error: Unexpected text at end of line, "subu $2,$3,1 x"
  exit 3
.set nomacro;.set reorder;subu $2,$3,-1 x
  msg p.s(4) : error: Unexpected text at end of line, "subu $2,$3,-1 x"
  exit 3
.set nomacro;b 2f;subu $2,$3,0x10000 $3;2:
  msg p.s(4) : error: Value out of range, "subu $2,$3,0x10000 $3"
  exit 3
.set nomacro;dsub $2,$3,0x123456789 x
  msg p.s(3) : error: Value out of range, "dsub $2,$3,0x123456789 x"
  exit 3
.set nomacro;.set reorder;dsub $2,$3,0x8000 x
  msg p.s(4) : error: Unexpected text at end of line, "dsub $2,$3,0x8000 x"
  exit 3
.set nomacro;b 2f;dsub $2,$3,1 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "dsub $2,$3,1 x"
  exit 3
.set nomacro;dsub $2,$3,32 x
  msg p.s(3) : error: Unexpected text at end of line, "dsub $2,$3,32 x"
  exit 3
.set nomacro;.set reorder;dsubu $2,$3,0x10000 x
  msg p.s(4) : error: Value out of range, "dsubu $2,$3,0x10000 x"
  exit 3
.set nomacro;b 2f;dsubu $2,$3,0x123456789 x;2:
  msg p.s(4) : error: Value out of range, "dsubu $2,$3,0x123456789 x"
  exit 3
.set nomacro;dsubu $2,$3,0xffff x
  msg p.s(3) : error: Value out of range, "dsubu $2,$3,0xffff x"
  exit 3
.set nomacro;.set reorder;dsubu $2,$3,0 x
  msg p.s(4) : error: Unexpected text at end of line, "dsubu $2,$3,0 x"
  exit 3
.set nomacro;b 2f;dsubu $2,$3,32 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "dsubu $2,$3,32 x"
  exit 3
.set nomacro;nor $2,$3,-0x8001 x
  msg p.s(3) : error: Macro expansion is disabled, "nor $2,$3,-0x8001 x"
  exit 3
.set nomacro;.set reorder;nor $2,$3,4 x
  msg p.s(4) : error: Macro expansion is disabled, "nor $2,$3,4 x"
  exit 3
.set nomacro;b 2f;nor $2,$3,0xffff x;2:
  msg p.s(4) : error: Macro expansion is disabled, "nor $2,$3,0xffff x"
  exit 3
.set nomacro;nor $2,$3,-1 x
  msg p.s(3) : error: Macro expansion is disabled, "nor $2,$3,-1 x"
  exit 3
.set nomacro;.set reorder;nor $2,$3,0x10000 $3
  msg p.s(4) : error: Macro expansion is disabled, "nor $2,$3,0x10000 $3"
  exit 3
.set nomacro;b 2f;or $2,$3,-0x8001 x;2:
  msg p.s(4) : error: Value out of range, "or $2,$3,-0x8001 x"
  exit 3
.set nomacro;or $2,$3,0x8000 x
  msg p.s(3) : error: Unexpected text at end of line, "or $2,$3,0x8000 x"
  exit 3
.set nomacro;.set reorder;or $2,$3,1 x
  msg p.s(4) : error: Unexpected text at end of line, "or $2,$3,1 x"
  exit 3
.set nomacro;b 2f;or $2,$3,-1 x;2:
  msg p.s(4) : error: Value out of range, "or $2,$3,-1 x"
  exit 3
.set nomacro;xor $2,$3,0x10000 x
  msg p.s(3) : error: Value out of range, "xor $2,$3,0x10000 x"
  exit 3
.set nomacro;.set reorder;xor $2,$3,0x123456789 x
  msg p.s(4) : error: Value out of range, "xor $2,$3,0x123456789 x"
  exit 3
.set nomacro;b 2f;xor $2,$3,0x8000 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "xor $2,$3,0x8000 x"
  exit 3
.set nomacro;xor $2,$3,0 x
  msg p.s(3) : error: Unexpected text at end of line, "xor $2,$3,0 x"
  exit 3
.set nomacro;.set reorder;xor $2,$3,32 x
  msg p.s(4) : error: Unexpected text at end of line, "xor $2,$3,32 x"
  exit 3
.set nomacro;b 2f;dadd $2,$3,0x10000 x;2:
  msg p.s(4) : error: Value out of range, "dadd $2,$3,0x10000 x"
  exit 3
.set nomacro;dadd $2,$3,4 x
  msg p.s(3) : error: Unexpected text at end of line, "dadd $2,$3,4 x"
  exit 3
.set nomacro;.set reorder;dadd $2,$3,0xffff x
  msg p.s(4) : error: Value out of range, "dadd $2,$3,0xffff x"
  exit 3
.set nomacro;b 2f;dadd $2,$3,0 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "dadd $2,$3,0 x"
  exit 3
.set nomacro;dadd $2,$3,0x10000 $3
  msg p.s(3) : error: Value out of range, "dadd $2,$3,0x10000 $3"
  exit 3
.set nomacro;.set reorder;daddu $2,$3,-0x8001 x
  msg p.s(4) : error: Value out of range, "daddu $2,$3,-0x8001 x"
  exit 3
.set nomacro;b 2f;daddu $2,$3,4 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "daddu $2,$3,4 x"
  exit 3
.set nomacro;daddu $2,$3,1 x
  msg p.s(3) : error: Unexpected text at end of line, "daddu $2,$3,1 x"
  exit 3
.set nomacro;.set reorder;daddu $2,$3,-1 x
  msg p.s(4) : error: Unexpected text at end of line, "daddu $2,$3,-1 x"
  exit 3
.set nomacro;b 2f;daddu $2,$3,0x10000 $3;2:
  msg p.s(4) : error: Value out of range, "daddu $2,$3,0x10000 $3"
  exit 3
.set nomacro;add $2,$3,0x123456789 x
  msg p.s(3) : error: Value out of range, "add $2,$3,0x123456789 x"
  exit 3
.set nomacro;.set reorder;add $2,$3,0x8000 x
  msg p.s(4) : error: Value out of range, "add $2,$3,0x8000 x"
  exit 3
.set nomacro;b 2f;add $2,$3,1 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "add $2,$3,1 x"
  exit 3
.set nomacro;add $2,$3,32 x
  msg p.s(3) : error: Unexpected text at end of line, "add $2,$3,32 x"
  exit 3
.set nomacro;.set reorder;beq $2,0x10000 x,1f
  msg p.s(4) : error: Illegal addressing mode, "beq $2,0x10000 x,1f"
  exit 3
.set nomacro;b 2f;beq $2,0x123456789 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "beq $2,0x123456789 x,1f"
  exit 3
.set nomacro;beq $2,0xffff x,1f
  msg p.s(3) : error: Illegal addressing mode, "beq $2,0xffff x,1f"
  exit 3
.set nomacro;.set reorder;beq $2,0 x,1f
  msg p.s(4) : error: Illegal addressing mode, "beq $2,0 x,1f"
  exit 3
.set nomacro;b 2f;beq $2,32 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "beq $2,32 x,1f"
  exit 3
.set nomacro;bne $2,-0x8001 x,1f
  msg p.s(3) : error: Illegal addressing mode, "bne $2,-0x8001 x,1f"
  exit 3
.set nomacro;.set reorder;bne $2,4 x,1f
  msg p.s(4) : error: Illegal addressing mode, "bne $2,4 x,1f"
  exit 3
.set nomacro;b 2f;bne $2,0xffff x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "bne $2,0xffff x,1f"
  exit 3
.set nomacro;bne $2,-1 x,1f
  msg p.s(3) : error: Illegal addressing mode, "bne $2,-1 x,1f"
  exit 3
.set nomacro;.set reorder;bne $2,0x10000 $3,1f
  msg p.s(4) : error: Illegal addressing mode, "bne $2,0x10000 $3,1f"
  exit 3
.set nomacro;b 2f;bge $2,-0x8001 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "bge $2,-0x8001 x,1f"
  exit 3
.set nomacro;bge $2,0x8000 x,1f
  msg p.s(3) : error: Illegal addressing mode, "bge $2,0x8000 x,1f"
  exit 3
.set nomacro;.set reorder;bge $2,1 x,1f
  msg p.s(4) : error: Illegal addressing mode, "bge $2,1 x,1f"
  exit 3
.set nomacro;b 2f;bge $2,-1 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "bge $2,-1 x,1f"
  exit 3
.set nomacro;blt $2,0x10000 x,1f
  msg p.s(3) : error: Illegal addressing mode, "blt $2,0x10000 x,1f"
  exit 3
.set nomacro;.set reorder;blt $2,0x123456789 x,1f
  msg p.s(4) : error: Illegal addressing mode, "blt $2,0x123456789 x,1f"
  exit 3
.set nomacro;b 2f;blt $2,0x8000 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "blt $2,0x8000 x,1f"
  exit 3
.set nomacro;blt $2,0 x,1f
  msg p.s(3) : error: Illegal addressing mode, "blt $2,0 x,1f"
  exit 3
.set nomacro;.set reorder;blt $2,32 x,1f
  msg p.s(4) : error: Illegal addressing mode, "blt $2,32 x,1f"
  exit 3
.set nomacro;b 2f;bgeu $2,0x10000 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "bgeu $2,0x10000 x,1f"
  exit 3
.set nomacro;bgeu $2,4 x,1f
  msg p.s(3) : error: Illegal addressing mode, "bgeu $2,4 x,1f"
  exit 3
.set nomacro;.set reorder;bgeu $2,0xffff x,1f
  msg p.s(4) : error: Illegal addressing mode, "bgeu $2,0xffff x,1f"
  exit 3
.set nomacro;b 2f;bgeu $2,0 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "bgeu $2,0 x,1f"
  exit 3
.set nomacro;bgeu $2,0x10000 $3,1f
  msg p.s(3) : error: Illegal addressing mode, "bgeu $2,0x10000 $3,1f"
  exit 3
.set nomacro;.set reorder;beql $2,-0x8001 x,1f
  msg p.s(4) : error: Illegal addressing mode, "beql $2,-0x8001 x,1f"
  exit 3
.set nomacro;b 2f;beql $2,4 x,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "beql $2,4 x,1f"
  exit 3
.set nomacro;beql $2,1 x,1f
  msg p.s(3) : error: Illegal addressing mode, "beql $2,1 x,1f"
  exit 3
.set nomacro;.set reorder;beql $2,-1 x,1f
  msg p.s(4) : error: Illegal addressing mode, "beql $2,-1 x,1f"
  exit 3
.set nomacro;b 2f;beql $2,0x10000 $3,1f;2:
  msg p.s(4) : error: Illegal addressing mode, "beql $2,0x10000 $3,1f"
  exit 3
.set nomacro;ulw $2,0x123456789 x
  msg p.s(3) : error: Macro expansion is disabled, "ulw $2,0x123456789 x"
  exit 3
.set nomacro;.set reorder;ulw $2,0x8000 x
  msg p.s(4) : error: Macro expansion is disabled, "ulw $2,0x8000 x"
  exit 3
.set nomacro;b 2f;ulw $2,1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "ulw $2,1 x"
  exit 3
.set nomacro;ulw $2,32 x
  msg p.s(3) : error: Macro expansion is disabled, "ulw $2,32 x"
  exit 3
.set nomacro;.set reorder;ulh $2,0x10000 x
  msg p.s(4) : error: Macro expansion is disabled, "ulh $2,0x10000 x"
  exit 3
.set nomacro;b 2f;ulh $2,0x123456789 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "ulh $2,0x123456789 x"
  exit 3
.set nomacro;ulh $2,0xffff x
  msg p.s(3) : error: Macro expansion is disabled, "ulh $2,0xffff x"
  exit 3
.set nomacro;.set reorder;ulh $2,0 x
  msg p.s(4) : error: Macro expansion is disabled, "ulh $2,0 x"
  exit 3
.set nomacro;b 2f;ulh $2,32 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "ulh $2,32 x"
  exit 3
.set nomacro;ush $2,-0x8001 x
  msg p.s(3) : error: Macro expansion is disabled, "ush $2,-0x8001 x"
  exit 3
.set nomacro;.set reorder;ush $2,4 x
  msg p.s(4) : error: Macro expansion is disabled, "ush $2,4 x"
  exit 3
.set nomacro;b 2f;ush $2,0xffff x;2:
  msg p.s(4) : error: Macro expansion is disabled, "ush $2,0xffff x"
  exit 3
.set nomacro;ush $2,-1 x
  msg p.s(3) : error: Macro expansion is disabled, "ush $2,-1 x"
  exit 3
.set nomacro;.set reorder;ush $2,0x10000 $3
  msg p.s(4) : error: Macro expansion is disabled, "ush $2,0x10000 $3"
  exit 3
.set nomacro;b 2f;usw $2,-0x8001 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "usw $2,-0x8001 x"
  exit 3
.set nomacro;usw $2,0x8000 x
  msg p.s(3) : error: Macro expansion is disabled, "usw $2,0x8000 x"
  exit 3
.set nomacro;.set reorder;usw $2,1 x
  msg p.s(4) : error: Macro expansion is disabled, "usw $2,1 x"
  exit 3
.set nomacro;b 2f;usw $2,-1 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "usw $2,-1 x"
  exit 3
.set nomacro;ld $2,0x10000 x
  msg p.s(3) : error: Value out of range, "ld $2,0x10000 x"
  exit 3
.set nomacro;.set reorder;ld $2,0x123456789 x
  msg p.s(4) : error: Value out of range, "ld $2,0x123456789 x"
  exit 3
.set nomacro;b 2f;ld $2,0x8000 x;2:
  msg p.s(4) : error: Value out of range, "ld $2,0x8000 x"
  exit 3
.set nomacro;ld $2,0 x
  msg p.s(3) : error: Unexpected text at end of line, "ld $2,0 x"
  exit 3
.set nomacro;.set reorder;ld $2,32 x
  msg p.s(4) : error: Unexpected text at end of line, "ld $2,32 x"
  exit 3
.set nomacro;b 2f;sd $2,0x10000 x;2:
  msg p.s(4) : error: Value out of range, "sd $2,0x10000 x"
  exit 3
.set nomacro;sd $2,4 x
  msg p.s(3) : error: Unexpected text at end of line, "sd $2,4 x"
  exit 3
.set nomacro;.set reorder;sd $2,0xffff x
  msg p.s(4) : error: Value out of range, "sd $2,0xffff x"
  exit 3
.set nomacro;b 2f;sd $2,0 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "sd $2,0 x"
  exit 3
.set nomacro;sd $2,0x10000 $3
  msg p.s(3) : error: Value out of range, "sd $2,0x10000 $3"
  exit 3
.set nomacro;.set reorder;lwc1 $f2,-0x8001 x
  msg p.s(4) : error: Value out of range, "lwc1 $f2,-0x8001 x"
  exit 3
.set nomacro;b 2f;lwc1 $f2,4 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "lwc1 $f2,4 x"
  exit 3
.set nomacro;lwc1 $f2,1 x
  msg p.s(3) : error: Unexpected text at end of line, "lwc1 $f2,1 x"
  exit 3
.set nomacro;.set reorder;lwc1 $f2,-1 x
  msg p.s(4) : error: Unexpected text at end of line, "lwc1 $f2,-1 x"
  exit 3
.set nomacro;b 2f;lwc1 $f2,0x10000 $3;2:
  msg p.s(4) : error: Value out of range, "lwc1 $f2,0x10000 $3"
  exit 3
.set nomacro;swc1 $f2,0x123456789 x
  msg p.s(3) : error: Value out of range, "swc1 $f2,0x123456789 x"
  exit 3
.set nomacro;.set reorder;swc1 $f2,0x8000 x
  msg p.s(4) : error: Value out of range, "swc1 $f2,0x8000 x"
  exit 3
.set nomacro;b 2f;swc1 $f2,1 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "swc1 $f2,1 x"
  exit 3
.set nomacro;swc1 $f2,32 x
  msg p.s(3) : error: Unexpected text at end of line, "swc1 $f2,32 x"
  exit 3
.set nomacro;.set reorder;lb $2,0x10000 x
  msg p.s(4) : error: Value out of range, "lb $2,0x10000 x"
  exit 3
.set nomacro;b 2f;lb $2,0x123456789 x;2:
  msg p.s(4) : error: Value out of range, "lb $2,0x123456789 x"
  exit 3
.set nomacro;lb $2,0xffff x
  msg p.s(3) : error: Value out of range, "lb $2,0xffff x"
  exit 3
.set nomacro;.set reorder;lb $2,0 x
  msg p.s(4) : error: Unexpected text at end of line, "lb $2,0 x"
  exit 3
.set nomacro;b 2f;lb $2,32 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "lb $2,32 x"
  exit 3
.set nomacro;sb $2,-0x8001 x
  msg p.s(3) : error: Value out of range, "sb $2,-0x8001 x"
  exit 3
.set nomacro;.set reorder;sb $2,4 x
  msg p.s(4) : error: Unexpected text at end of line, "sb $2,4 x"
  exit 3
.set nomacro;b 2f;sb $2,0xffff x;2:
  msg p.s(4) : error: Value out of range, "sb $2,0xffff x"
  exit 3
.set nomacro;sb $2,-1 x
  msg p.s(3) : error: Unexpected text at end of line, "sb $2,-1 x"
  exit 3
.set nomacro;.set reorder;sb $2,0x10000 $3
  msg p.s(4) : error: Value out of range, "sb $2,0x10000 $3"
  exit 3
.set nomacro;b 2f;lq $2,-0x8001 x;2:
  msg p.s(4) : error: Value out of range, "lq $2,-0x8001 x"
  exit 3
.set nomacro;lq $2,0x8000 x
  msg p.s(3) : error: Value out of range, "lq $2,0x8000 x"
  exit 3
.set nomacro;.set reorder;lq $2,1 x
  msg p.s(4) : error: Unexpected text at end of line, "lq $2,1 x"
  exit 3
.set nomacro;b 2f;lq $2,-1 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "lq $2,-1 x"
  exit 3
.set nomacro;sq $2,0x10000 x
  msg p.s(3) : error: Value out of range, "sq $2,0x10000 x"
  exit 3
.set nomacro;.set reorder;sq $2,0x123456789 x
  msg p.s(4) : error: Value out of range, "sq $2,0x123456789 x"
  exit 3
.set nomacro;b 2f;sq $2,0x8000 x;2:
  msg p.s(4) : error: Value out of range, "sq $2,0x8000 x"
  exit 3
.set nomacro;sq $2,0 x
  msg p.s(3) : error: Unexpected text at end of line, "sq $2,0 x"
  exit 3
.set nomacro;.set reorder;sq $2,32 x
  msg p.s(4) : error: Unexpected text at end of line, "sq $2,32 x"
  exit 3
.set nomacro;b 2f;lqc2 $vf1,0x10000 x;2:
  msg p.s(4) : error: Value out of range, "lqc2 $vf1,0x10000 x"
  exit 3
.set nomacro;lqc2 $vf1,4 x
  msg p.s(3) : error: Unexpected text at end of line, "lqc2 $vf1,4 x"
  exit 3
.set nomacro;.set reorder;lqc2 $vf1,0xffff x
  msg p.s(4) : error: Value out of range, "lqc2 $vf1,0xffff x"
  exit 3
.set nomacro;b 2f;lqc2 $vf1,0 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "lqc2 $vf1,0 x"
  exit 3
.set nomacro;lqc2 $vf1,0x10000 $3
  msg p.s(3) : error: Value out of range, "lqc2 $vf1,0x10000 $3"
  exit 3
.set nomacro;.set reorder;sqc2 $vf1,-0x8001 x
  msg p.s(4) : error: Value out of range, "sqc2 $vf1,-0x8001 x"
  exit 3
.set nomacro;b 2f;sqc2 $vf1,4 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "sqc2 $vf1,4 x"
  exit 3
.set nomacro;sqc2 $vf1,1 x
  msg p.s(3) : error: Unexpected text at end of line, "sqc2 $vf1,1 x"
  exit 3
.set nomacro;.set reorder;sqc2 $vf1,-1 x
  msg p.s(4) : error: Unexpected text at end of line, "sqc2 $vf1,-1 x"
  exit 3
.set nomacro;b 2f;sqc2 $vf1,0x10000 $3;2:
  msg p.s(4) : error: Value out of range, "sqc2 $vf1,0x10000 $3"
  exit 3
.set nomacro;l.s $f2,0x123456789 x
  msg p.s(3) : error: Value out of range, "l.s"
  exit 3
.set nomacro;.set reorder;l.s $f2,0x8000 x
  msg p.s(4) : error: Value out of range, "l.s"
  exit 3
.set nomacro;b 2f;l.s $f2,1 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "l.s"
  exit 3
.set nomacro;l.s $f2,32 x
  msg p.s(3) : error: Unexpected text at end of line, "l.s"
  exit 3
.set nomacro;.set reorder;s.d $f2,0x10000 x
  msg p.s(4) : error: Value out of range, "s.d"
  exit 3
.set nomacro;b 2f;s.d $f2,0x123456789 x;2:
  msg p.s(4) : error: Value out of range, "s.d"
  exit 3
.set nomacro;s.d $f2,0xffff x
  msg p.s(3) : error: Value out of range, "s.d"
  exit 3
.set nomacro;.set reorder;s.d $f2,0 x
  msg p.s(4) : error: Unexpected text at end of line, "s.d"
  exit 3
.set nomacro;b 2f;s.d $f2,32 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "s.d"
  exit 3
.set nomacro;teq $2,-0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "teq $2,-0x8001 x"
  exit 3
.set nomacro;.set reorder;teq $2,4 x
  msg p.s(4) : error: Unexpected text at end of line, "teq $2,4 x"
  exit 3
.set nomacro;b 2f;teq $2,0xffff x;2:
  msg p.s(4) : error: Unexpected text at end of line, "teq $2,0xffff x"
  exit 3
.set nomacro;teq $2,-1 x
  msg p.s(3) : error: Unexpected text at end of line, "teq $2,-1 x"
  exit 3
.set nomacro;.set reorder;teq $2,0x10000 $3
  msg p.s(4) : error: Unexpected text at end of line, "teq $2,0x10000 $3"
  exit 3
.set nomacro;b 2f;tge $2,-0x8001 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "tge $2,-0x8001 x"
  exit 3
.set nomacro;tge $2,0x8000 x
  msg p.s(3) : error: Unexpected text at end of line, "tge $2,0x8000 x"
  exit 3
.set nomacro;.set reorder;tge $2,1 x
  msg p.s(4) : error: Unexpected text at end of line, "tge $2,1 x"
  exit 3
.set nomacro;b 2f;tge $2,-1 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "tge $2,-1 x"
  exit 3
.set nomacro;dli $2,0x10000 x
  msg p.s(3) : error: Unexpected text at end of line, "dli $2,0x10000 x"
  exit 3
.set nomacro;.set reorder;dli $2,0x123456789 x
  msg p.s(4) : error: Macro expansion is disabled, "dli $2,0x123456789 x"
  exit 3
.set nomacro;b 2f;dli $2,0x8000 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "dli $2,0x8000 x"
  exit 3
.set nomacro;dli $2,0 x
  msg p.s(3) : error: Unexpected text at end of line, "dli $2,0 x"
  exit 3
.set nomacro;.set reorder;dli $2,32 x
  msg p.s(4) : error: Unexpected text at end of line, "dli $2,32 x"
  exit 3
.set nomacro;b 2f;li $2,0x10000 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "li $2,0x10000 x"
  exit 3
.set nomacro;li $2,4 x
  msg p.s(3) : error: Unexpected text at end of line, "li $2,4 x"
  exit 3
.set nomacro;.set reorder;li $2,0xffff x
  msg p.s(4) : error: Unexpected text at end of line, "li $2,0xffff x"
  exit 3
.set nomacro;b 2f;li $2,0 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "li $2,0 x"
  exit 3
.set nomacro;li $2,0x10000 $3
  msg p.s(3) : error: Unexpected text at end of line, "li $2,0x10000 $3"
  exit 3
.set nomacro;.set reorder;abs $2,-0x8001 x
  msg p.s(4) : error: Macro expansion is disabled, "abs $2,-0x8001 x"
  exit 3
.set nomacro;b 2f;abs $2,4 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "abs $2,4 x"
  exit 3
.set nomacro;abs $2,1 x
  msg p.s(3) : error: Macro expansion is disabled, "abs $2,1 x"
  exit 3
.set nomacro;.set reorder;abs $2,-1 x
  msg p.s(4) : error: Macro expansion is disabled, "abs $2,-1 x"
  exit 3
.set nomacro;b 2f;abs $2,0x10000 $3;2:
  msg p.s(4) : error: Macro expansion is disabled, "abs $2,0x10000 $3"
  exit 3
.set nomacro;neg $2,0x123456789 x
  msg p.s(3) : error: Illegal addressing mode, "neg $2,0x123456789 x"
  exit 3
.set nomacro;.set reorder;neg $2,0x8000 x
  msg p.s(4) : error: Illegal addressing mode, "neg $2,0x8000 x"
  exit 3
.set nomacro;b 2f;neg $2,1 x;2:
  msg p.s(4) : error: Illegal addressing mode, "neg $2,1 x"
  exit 3
.set nomacro;neg $2,32 x
  msg p.s(3) : error: Illegal addressing mode, "neg $2,32 x"
  exit 3
.set nomacro;.set reorder;dsll $2,$3,0x10000 x
  msg p.s(4) : error: Illegal operand value, "dsll $2,$3,0x10000 x"
  exit 3
.set nomacro;b 2f;dsll $2,$3,0x123456789 x;2:
  msg p.s(4) : error: Value out of range, "dsll $2,$3,0x123456789 x"
  exit 3
.set nomacro;dsll $2,$3,0xffff x
  msg p.s(3) : error: Illegal operand value, "dsll $2,$3,0xffff x"
  exit 3
.set nomacro;.set reorder;dsll $2,$3,0 x
  msg p.s(4) : error: Unexpected text at end of line, "dsll $2,$3,0 x"
  exit 3
.set nomacro;b 2f;dsll $2,$3,32 x;2:
  msg p.s(4) : error: Unexpected text at end of line, "dsll $2,$3,32 x"
  exit 3
.set nomacro;sll $2,$3,-0x8001 x
  msg p.s(3) : error: Value out of range, "sll $2,$3,-0x8001 x"
  exit 3
.set nomacro;.set reorder;sll $2,$3,4 x
  msg p.s(4) : error: Unexpected text at end of line, "sll $2,$3,4 x"
  exit 3
.set nomacro;b 2f;sll $2,$3,0xffff x;2:
  msg p.s(4) : error: Illegal operand value, "sll $2,$3,0xffff x"
  exit 3
.set nomacro;sll $2,$3,-1 x
  msg p.s(3) : error: Value out of range, "sll $2,$3,-1 x"
  exit 3
.set nomacro;.set reorder;sll $2,$3,0x10000 $3
  msg p.s(4) : error: Illegal operand value, "sll $2,$3,0x10000 $3"
  exit 3
.set nomacro;b 2f;srl $2,$3,-0x8001 x;2:
  msg p.s(4) : error: Value out of range, "srl $2,$3,-0x8001 x"
  exit 3
.set nomacro;srl $2,$3,0x8000 x
  msg p.s(3) : error: Illegal operand value, "srl $2,$3,0x8000 x"
  exit 3
.set nomacro;.set reorder;srl $2,$3,1 x
  msg p.s(4) : error: Unexpected text at end of line, "srl $2,$3,1 x"
  exit 3
.set nomacro;b 2f;srl $2,$3,-1 x;2:
  msg p.s(4) : error: Value out of range, "srl $2,$3,-1 x"
  exit 3
.set nomacro;dsrl32 $2,$3,0x10000 x
  msg p.s(3) : error: Illegal operand value, "dsrl32 $2,$3,0x10000 x"
  exit 3
.set nomacro;.set reorder;dsrl32 $2,$3,0x123456789 x
  msg p.s(4) : error: Value out of range, "dsrl32 $2,$3,0x123456789 x"
  exit 3
.set nomacro;b 2f;dsrl32 $2,$3,0x8000 x;2:
  msg p.s(4) : error: Illegal operand value, "dsrl32 $2,$3,0x8000 x"
  exit 3
.set nomacro;dsrl32 $2,$3,0 x
  msg p.s(3) : error: Unexpected text at end of line, "dsrl32 $2,$3,0 x"
  exit 3
.set nomacro;.set reorder;dsrl32 $2,$3,32 x
  msg p.s(4) : error: Illegal operand value, "dsrl32 $2,$3,32 x"
  exit 3
.set nomacro;b 2f;dla $2,0x10000 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "dla $2,0x10000 x"
  exit 3
.set nomacro;dla $2,4 x
  msg p.s(3) : error: Macro expansion is disabled, "dla $2,4 x"
  exit 3
.set nomacro;.set reorder;dla $2,0xffff x
  msg p.s(4) : error: Macro expansion is disabled, "dla $2,0xffff x"
  exit 3
.set nomacro;b 2f;dla $2,0 x;2:
  msg p.s(4) : error: Macro expansion is disabled, "dla $2,0 x"
  exit 3
.set nomacro;dla $2,0x10000 $3
  msg p.s(3) : error: Macro expansion is disabled, "dla $2,0x10000 $3"
  exit 3
.set nomacro;.set reorder;jal -0x8001 x
  msg p.s(4) : error: Value out of range, "jal -0x8001 x"
  exit 3
.set nomacro;b 2f;jal 4 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 4 x"
  exit 3
.set nomacro;jal 1 x
  msg p.s(3) : error: Unexpected text at end of line, "jal 1 x"
  exit 3
.set nomacro;.set reorder;jal -1 x
  msg p.s(4) : error: Unexpected text at end of line, "jal -1 x"
  exit 3
.set nomacro;b 2f;jal 0x10000 $3;2:
  msg p.s(4) : error: Value out of range, "jal 0x10000 $3"
  exit 3
.set nomacro;j 0x123456789 x
  msg p.s(3) : error: Value out of range, "j 0x123456789 x"
  exit 3
.set nomacro;.set reorder;j 0x8000 x
  msg p.s(4) : error: Value out of range, "j 0x8000 x"
  exit 3
.set nomacro;b 2f;j 1 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 1 x"
  exit 3
.set nomacro;j 32 x
  msg p.s(3) : error: Unexpected text at end of line, "j 32 x"
  exit 3
.set nomacro;.set reorder;b 0x10000 x
  msg p.s(4) : error: Unexpected text at end of line, "b 0x10000 x"
  exit 3
.set nomacro;b 2f;b 0x123456789 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 0x123456789 x"
  exit 3
.set nomacro;b 0xffff x
  msg p.s(3) : error: Unexpected text at end of line, "b 0xffff x"
  exit 3
.set nomacro;.set reorder;b 0 x
  msg p.s(4) : error: Unexpected text at end of line, "b 0 x"
  exit 3
.set nomacro;b 2f;b 32 x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 32 x"
  exit 3
.set nomacro;bal -0x8001 x
  msg p.s(3) : error: Unexpected text at end of line, "bal -0x8001 x"
  exit 3
.set nomacro;.set reorder;bal 4 x
  msg p.s(4) : error: Unexpected text at end of line, "bal 4 x"
  exit 3
.set nomacro;b 2f;bal 0xffff x;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 0xffff x"
  exit 3
.set nomacro;bal -1 x
  msg p.s(3) : error: Unexpected text at end of line, "bal -1 x"
  exit 3
.set nomacro;.set reorder;bal 0x10000 $3
  msg p.s(4) : error: Unexpected text at end of line, "bal 0x10000 $3"
  exit 3
