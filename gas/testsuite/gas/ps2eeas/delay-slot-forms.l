b 1f;beq $2,'abcdefghi',1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,'abcdefghi',1f"
  exit 3
b 1f;bne $2,'abcdefghi',1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bne $2,'abcdefghi',1f"
  exit 3
b 1f;bge $2,'abcdefghi',1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bge $2,'abcdefghi',1f"
  exit 3
b 1f;addu $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addu $2,$3,'abcdefghi'"
  exit 3
b 1f;addiu $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addiu $2,$3,'abcdefghi'"
  exit 3
b 1f;and $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "and $2,$3,'abcdefghi'"
  exit 3
b 1f;lw $2,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,'abcdefghi'"
  exit 3
b 1f;lw $2,'abcdefghi'($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,'abcdefghi'($3)"
  exit 3
b 1f;sw $2,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sw $2,'abcdefghi'"
  exit 3
b 1f;la $2,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,'abcdefghi'"
  exit 3
b 1f;li $2,'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "li $2,'abcdefghi'"
  exit 3
b 1f;dli $2,'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "dli $2,'abcdefghi'"
  exit 3
b 1f;li.s $f0,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li.s"
  exit 3
b 1f;li.d $f0,'abcdefghi';1:nop
  exit 0
  object 556
b 1f;li.d $2,'abcdefghi';1:nop
  exit 0
  object 452
b 1f;sge $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sge $2,$3,'abcdefghi'"
  exit 3
b 1f;sle $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sle $2,$3,'abcdefghi'"
  exit 3
b 1f;slt $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "slt $2,$3,'abcdefghi'"
  exit 3
b 1f;seq $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "seq $2,$3,'abcdefghi'"
  exit 3
b 1f;teq $2,'abcdefghi';1:nop
  exit 0
  object 428
b 1f;mul $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "mul $2,$3,'abcdefghi'"
  exit 3
b 1f;div $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "div $2,$3,'abcdefghi'"
  exit 3
b 1f;sub $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sub $2,$3,'abcdefghi'"
  exit 3
b 1f;ori $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ori $2,$3,'abcdefghi'"
  exit 3
b 1f;lui $2,'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "lui $2,'abcdefghi'"
  exit 3
b 1f;sll $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "sll $2,$3,'abcdefghi'"
  exit 3
b 1f;b 'abcdefghi';1:nop
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 'abcdefghi'"
  exit 3
b 1f;j 'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "j 'abcdefghi'"
  exit 3
b 1f;syscall 'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "syscall 'abcdefghi'"
  exit 3
b 1f;dsll $2,$3,'abcdefghi';1:nop
  msg p.s(3) : error: Value out of range, "dsll $2,$3,'abcdefghi'"
  exit 3
b 1f;ld $2,'abcdefghi';1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ld $2,'abcdefghi'"
  exit 3
b 1f;div $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "div $2,$3,x"
  exit 3
b 1f;divu $2,$3,%hi(x);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "divu $2,$3,%hi(x)"
  exit 3
b 1f;rem $2,$3,x+4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "rem $2,$3,x+4"
  exit 3
b 1f;nor $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "nor $2,$3,x"
  exit 3
b 1f;sgt $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sgt $2,$3,x"
  exit 3
b 1f;sgtu $2,x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "sgtu $2,x"
  exit 3
b 1f;dsll32 $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll32 $2,$3,x"
  exit 3
b 1f;mul $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "mul $2,$3,x"
  exit 3
b 1f;dmul $2,$3,x;1:nop
  msg p.s(3) : error: Opcode not available for this processor, "dmul $2,$3,x"
  exit 3
b 1f;mulo $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "mulo $2,$3,x"
  exit 3
b 1f;rol $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "rol $2,$3,x"
  exit 3
b 1f;sll $2,$3,x;1:nop
  msg p.s(3) : error: Operand must be a constant, "sll $2,$3,x"
  exit 3
b 1f;srl $2,x;1:nop
  msg p.s(3) : error: Operand must be a constant, "srl $2,x"
  exit 3
b 1f;dsra $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra $2,$3,x"
  exit 3
b 1f;div $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "div $2,x"
  exit 3
b 1f;remu $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "remu $2,x"
  exit 3
b 1f;tge $2,x,x;1:nop
  msg p.s(3) : error: Code must be a constant, "tge $2,x,x"
  exit 3
b 1f;sll $2,x;1:nop
  msg p.s(3) : error: Operand must be a constant, "sll $2,x"
  exit 3
b 1f;sll $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Operand must be a constant, "sll $2,$3,%lo(x)"
  exit 3
b 1f;sll $2,$3,1f;1:nop
  msg p.s(3) : error: Operand must be a constant, "sll $2,$3,1f"
  exit 3
b 1f;sll $2,$3,x+1;1:nop
  msg p.s(3) : error: Operand must be a constant, "sll $2,$3,x+1"
  exit 3
b 1f;srl $2,$3,x;1:nop
  msg p.s(3) : error: Operand must be a constant, "srl $2,$3,x"
  exit 3
b 1f;srl $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Operand must be a constant, "srl $2,$3,%lo(x)"
  exit 3
b 1f;srl $2,$3,1f;1:nop
  msg p.s(3) : error: Operand must be a constant, "srl $2,$3,1f"
  exit 3
b 1f;srl $2,$3,x+1;1:nop
  msg p.s(3) : error: Operand must be a constant, "srl $2,$3,x+1"
  exit 3
b 1f;sra $2,$3,x;1:nop
  msg p.s(3) : error: Operand must be a constant, "sra $2,$3,x"
  exit 3
b 1f;sra $2,x;1:nop
  msg p.s(3) : error: Operand must be a constant, "sra $2,x"
  exit 3
b 1f;sra $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Operand must be a constant, "sra $2,$3,%lo(x)"
  exit 3
b 1f;sra $2,$3,1f;1:nop
  msg p.s(3) : error: Operand must be a constant, "sra $2,$3,1f"
  exit 3
b 1f;sra $2,$3,x+1;1:nop
  msg p.s(3) : error: Operand must be a constant, "sra $2,$3,x+1"
  exit 3
b 1f;dsll $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll $2,$3,x"
  exit 3
b 1f;dsll $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll $2,x"
  exit 3
b 1f;dsll $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll $2,$3,%lo(x)"
  exit 3
b 1f;dsll $2,$3,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll $2,$3,1f"
  exit 3
b 1f;dsll $2,$3,x+1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll $2,$3,x+1"
  exit 3
b 1f;dsrl $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl $2,$3,x"
  exit 3
b 1f;dsrl $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl $2,x"
  exit 3
b 1f;dsrl $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl $2,$3,%lo(x)"
  exit 3
b 1f;dsrl $2,$3,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl $2,$3,1f"
  exit 3
b 1f;dsrl $2,$3,x+1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl $2,$3,x+1"
  exit 3
b 1f;dsra $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra $2,x"
  exit 3
b 1f;dsra $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra $2,$3,%lo(x)"
  exit 3
b 1f;dsra $2,$3,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra $2,$3,1f"
  exit 3
b 1f;dsra $2,$3,x+1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra $2,$3,x+1"
  exit 3
b 1f;dsll32 $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll32 $2,x"
  exit 3
b 1f;dsll32 $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll32 $2,$3,%lo(x)"
  exit 3
b 1f;dsll32 $2,$3,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll32 $2,$3,1f"
  exit 3
b 1f;dsll32 $2,$3,x+1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsll32 $2,$3,x+1"
  exit 3
b 1f;dsrl32 $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl32 $2,$3,x"
  exit 3
b 1f;dsrl32 $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl32 $2,x"
  exit 3
b 1f;dsrl32 $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl32 $2,$3,%lo(x)"
  exit 3
b 1f;dsrl32 $2,$3,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl32 $2,$3,1f"
  exit 3
b 1f;dsrl32 $2,$3,x+1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsrl32 $2,$3,x+1"
  exit 3
b 1f;dsra32 $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra32 $2,$3,x"
  exit 3
b 1f;dsra32 $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra32 $2,x"
  exit 3
b 1f;dsra32 $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra32 $2,$3,%lo(x)"
  exit 3
b 1f;dsra32 $2,$3,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra32 $2,$3,1f"
  exit 3
b 1f;dsra32 $2,$3,x+1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsra32 $2,$3,x+1"
  exit 3
b 1f;sllv $2,$3,x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "sllv $2,$3,x"
  exit 3
b 1f;sllv $2,x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "sllv $2,x"
  exit 3
b 1f;sllv $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Illegal addressing mode, "sllv $2,$3,%lo(x)"
  exit 3
b 1f;sllv $2,$3,1f;1:nop
  msg p.s(3) : error: Illegal addressing mode, "sllv $2,$3,1f"
  exit 3
b 1f;sllv $2,$3,x+1;1:nop
  msg p.s(3) : error: Illegal addressing mode, "sllv $2,$3,x+1"
  exit 3
b 1f;dsllv $2,$3,x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "dsllv $2,$3,x"
  exit 3
b 1f;dsllv $2,x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "dsllv $2,x"
  exit 3
b 1f;dsllv $2,$3,%lo(x);1:nop
  msg p.s(3) : error: Illegal addressing mode, "dsllv $2,$3,%lo(x)"
  exit 3
b 1f;dsllv $2,$3,1f;1:nop
  msg p.s(3) : error: Illegal addressing mode, "dsllv $2,$3,1f"
  exit 3
b 1f;dsllv $2,$3,x+1;1:nop
  msg p.s(3) : error: Illegal addressing mode, "dsllv $2,$3,x+1"
  exit 3
