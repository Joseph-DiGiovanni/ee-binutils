b 1f;la $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,x"
  exit 3
b 1f;la $2,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,4"
  exit 3
b 1f;la $2,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,0x12345"
  exit 3
b 1f;dla $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dla $2,x"
  exit 3
b 1f;li $2,4;1:nop
  exit 0
  object 428
b 1f;li $2,0xffff;1:nop
  exit 0
  object 428
b 1f;li $2,0x10000;1:nop
  exit 0
  object 428
b 1f;li $2,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,0x12345"
  exit 3
b 1f;li $2,-1;1:nop
  exit 0
  object 428
b 1f;li $2,-32769;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,-32769"
  exit 3
b 1f;li $2,u;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,u"
  exit 3
b 1f;li $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,x"
  exit 3
b 1f;dli $2,4;1:nop
  exit 0
  object 428
b 1f;dli $2,0x123456789;1:nop
  exit 0
  object 444
b 1f;dli $2,-1;1:nop
  exit 0
  object 428
b 1f;li.s $f0,1.5;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li.s"
  exit 3
b 1f;li.d $f0,1.5;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li.d"
  exit 3
b 1f;li.s $f0,0;1:nop
  exit 0
  object 428
b 1f;li.d $f0,0;1:nop
  exit 0
  object 428
b 1f;li.s $2,1.5;1:nop
  exit 0
  object 428
b 1f;li.d $2,1.5;1:nop
  exit 0
  object 432
b 1f;addiu $2,$3,u;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addiu $2,$3,u"
  exit 3
b 1f;addiu $2,$3,4;1:nop
  exit 0
  object 428
b 1f;addiu $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addiu $2,$3,0x12345"
  exit 3
b 1f;addu $2,$3,4;1:nop
  exit 0
  object 428
b 1f;addu $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addu $2,$3,0x12345"
  exit 3
b 1f;addu $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addu $2,$3,x"
  exit 3
b 1f;add $2,$3,4;1:nop
  exit 0
  object 428
b 1f;sub $2,$3,4;1:nop
  exit 0
  object 428
b 1f;subu $2,$3,4;1:nop
  exit 0
  object 428
b 1f;and $2,$3,4;1:nop
  exit 0
  object 428
b 1f;and $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "and $2,$3,0x12345"
  exit 3
b 1f;or $2,$3,0xffff;1:nop
  exit 0
  object 428
b 1f;or $2,$3,0x10000;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "or $2,$3,0x10000"
  exit 3
b 1f;xor $2,$3,4;1:nop
  exit 0
  object 428
b 1f;nor $2,$3,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "nor $2,$3,4"
  exit 3
b 1f;slt $2,$3,4;1:nop
  exit 0
  object 428
b 1f;sltu $2,$3,4;1:nop
  exit 0
  object 428
b 1f;slti $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "slti $2,$3,x"
  exit 3
b 1f;sltiu $2,$3,%lo(x);1:nop
  exit 0
  object 500
b 1f;lw $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,x"
  exit 3
b 1f;lw $2,4($3);1:nop
  exit 0
  object 428
b 1f;lw $2,0x12345($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,0x12345($3)"
  exit 3
b 1f;lw $2,x($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,x($3)"
  exit 3
b 1f;lw $2,%lo(x)($3);1:nop
  exit 0
  object 500
b 1f;lui $2,%hi(x);1:nop
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
b 1f;addiu $2,$2,%lo(x);1:nop
  exit 0
  object 500
b 1f;sw $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sw $2,x"
  exit 3
b 1f;sw $2,4($3);1:nop
  exit 0
  object 428
b 1f;ld $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ld $2,x"
  exit 3
b 1f;lq $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lq $2,x"
  exit 3
b 1f;lwc1 $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lwc1 $f0,x"
  exit 3
b 1f;l.s $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "l.s"
  exit 3
b 1f;l.d $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "l.d"
  exit 3
b 1f;s.s $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "s.s"
  exit 3
b 1f;lwc1 $f0,4($3);1:nop
  exit 0
  object 428
b 1f;ulw $2,4($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ulw $2,4($3)"
  exit 3
b 1f;usw $2,4($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "usw $2,4($3)"
  exit 3
b 1f;lqc2 $vf1,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lqc2 $vf1,x"
  exit 3
b 1f;sqc2 $vf1,4($3);1:nop
  exit 0
  object 428
b 1f;mul $2,$3,$4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "mul $2,$3,$4"
  exit 3
b 1f;mul $2,$3,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "mul $2,$3,4"
  exit 3
b 1f;mult $2,$3;1:nop
  exit 0
  object 428
b 1f;mult $2,$3,$4;1:nop
  exit 0
  object 428
b 1f;div $2,$3;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "div $2,$3"
  exit 3
b 1f;div $2,$3,$4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "div $2,$3,$4"
  exit 3
b 1f;divu $2,$3,$4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "divu $2,$3,$4"
  exit 3
b 1f;rem $2,$3,$4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "rem $2,$3,$4"
  exit 3
b 1f;div $0,$3,$4;1:nop
  exit 0
  object 428
b 1f;rol $2,$3,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "rol $2,$3,4"
  exit 3
b 1f;ror $2,$3,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ror $2,$3,4"
  exit 3
b 1f;rol $2,$3,$4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "rol $2,$3,$4"
  exit 3
b 1f;neg $2,$3;1:nop
  exit 0
  object 428
b 1f;not $2,$3;1:nop
  exit 0
  object 428
b 1f;move $2,$3;1:nop
  exit 0
  object 428
b 1f;abs $2,$3;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "abs $2,$3"
  exit 3
b 1f;seq $2,$3,$4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "seq $2,$3,$4"
  exit 3
b 1f;sne $2,$3,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sne $2,$3,4"
  exit 3
b 1f;sge $2,$3,$4;1:nop
  exit 0
  object 432
b 1f;sgt $2,$3,$4;1:nop
  exit 0
  object 428
b 1f;sle $2,$3,4;1:nop
  exit 0
  object 428
b 1f;sltu $2,$3,$4;1:nop
  exit 0
  object 428
b 1f;tge $2,5;1:nop
  exit 0
  object 428
b 1f;teq $2,0x12345;1:nop
  exit 0
  object 428
b 1f;tlt $2,$3;1:nop
  exit 0
  object 428
b 1f;beq $2,$x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "beq $2,$x"
  exit 3
b 1f;beq $2,4,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,4,1f"
  exit 3
b 1f;bge $2,$3,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bge $2,$3,1f"
  exit 3
b 1f;blt $2,4,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "blt $2,4,1f"
  exit 3
b 1f;bgt $2,4,1f;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bgt $2,4,1f"
  exit 3
b 1f;mfc0 $2,$12;1:nop
  exit 0
  object 428
b 1f;mtc1 $2,$f0;1:nop
  exit 0
  object 428
b 1f;mov.s $f0,$f1;1:nop
  exit 0
  object 428
b 1f;add.s $f0,$f1,$f2;1:nop
  exit 0
  object 428
b 1f;cvt.s.w $f0,$f1;1:nop
  exit 0
  object 428
b 1f;c.eq.s $f0,$f1;1:nop
  exit 0
  object 428
b 1f;nop;1:nop
  exit 0
  object 428
b 1f;ssnop;1:nop
  msg p.s(3) : error: Unrecognised opcode "ssnop", "ssnop"
  exit 3
b 1f;sll $2,$3,4;1:nop
  exit 0
  object 428
b 1f;sll $2,$3,$4;1:nop
  exit 0
  object 428
b 1f;dsll $2,$3,40;1:nop
  exit 0
  object 428
b 1f;dsll32 $2,$3,4;1:nop
  exit 0
  object 428
b 1f;dsra $2,$3,33;1:nop
  exit 0
  object 428
b 1f;dsrl $2,$3,$4;1:nop
  exit 0
  object 428
b 1f;srl $2,$3,33;1:nop
  msg p.s(3) : error: Illegal operand value, "srl $2,$3,33"
  exit 3
b 1f;vadd.xyz $vf1,$vf2,$vf3;1:nop
  exit 0
  object 428
b 1f;vcallms 0;1:nop
  exit 0
  object 428
b 1f;vcallms x;1:nop
  exit 0
  object 500
b 1f;qmfc2 $2,$vf1;1:nop
  exit 0
  object 428
b 1f;ctc2 $2,$vi1;1:nop
  exit 0
  object 428
b 1f;mtsab $2,4;1:nop
  exit 0
  object 428
b 1f;mtsah $2,x;1:nop
  msg p.s(3) : error: Operand must be a constant, "mtsah $2,x"
  exit 3
b 1f;lwl $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lwl $2,x"
  exit 3
b 1f;pref 1,x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "pref 1,x"
  exit 3
b 1f;cache 1,x;1:nop
  msg p.s(3) : error: Illegal addressing mode, "cache 1,x"
  exit 3
b 1f;.word 0;1:nop
  exit 0
  object 428
b 1f;.word x;1:nop
  exit 0
  object 500
b 1f;addu $2,$3,$4;1:nop
  exit 0
  object 428
b 1f;sltiu $2,$3,-1;1:nop
  exit 0
  object 428
b 1f;andi $2,$3,-1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "andi $2,$3,-1"
  exit 3
b 1f;ori $2,$3,-1;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ori $2,$3,-1"
  exit 3
b 1f;andi $2,$3,0x10000;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "andi $2,$3,0x10000"
  exit 3
b 1f;addi $2,$3,0x8000;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addi $2,$3,0x8000"
  exit 3
b 1f;addiu $2,$3,-32769;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addiu $2,$3,-32769"
  exit 3
b 1f;daddu $2,$3,4;1:nop
  exit 0
  object 428
b 1f;daddiu $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "daddiu $2,$3,0x12345"
  exit 3
b 1f;dsub $2,$3,4;1:nop
  exit 0
  object 428
b 1f;dsubu $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dsubu $2,$3,0x12345"
  exit 3
b 1f;dmul $2,$3,$4;1:nop
  msg p.s(3) : error: Opcode not available for this processor, "dmul $2,$3,$4"
  exit 3
b 1f;ddiv $2,$3,$4;1:nop
  msg p.s(3) : error: Opcode not available for this processor, "ddiv $2,$3,$4"
  exit 3
b 1f;mfhi $2;1:nop
  exit 0
  object 428
b 1f;mflo1 $2;1:nop
  exit 0
  object 428
b 1f;mult1 $2,$3,$4;1:nop
  exit 0
  object 428
b 1f;madd $2,$3;1:nop
  exit 0
  object 428
b 1f;pmfhl.lw $2;1:nop
  exit 0
  object 428
jr $31;la $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,x"
  exit 3
jr $31;la $2,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,4"
  exit 3
jr $31;la $2,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "la $2,0x12345"
  exit 3
jr $31;dla $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "dla $2,x"
  exit 3
jr $31;li $2,4;1:nop
  exit 0
  object 428
jr $31;li $2,0xffff;1:nop
  exit 0
  object 428
jr $31;li $2,0x10000;1:nop
  exit 0
  object 428
jr $31;li $2,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,0x12345"
  exit 3
jr $31;li $2,-1;1:nop
  exit 0
  object 428
jr $31;li $2,-32769;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,-32769"
  exit 3
jr $31;li $2,u;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,u"
  exit 3
jr $31;li $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li $2,x"
  exit 3
jr $31;dli $2,4;1:nop
  exit 0
  object 428
jr $31;dli $2,0x123456789;1:nop
  exit 0
  object 444
jr $31;dli $2,-1;1:nop
  exit 0
  object 428
jr $31;li.s $f0,1.5;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li.s"
  exit 3
jr $31;li.d $f0,1.5;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "li.d"
  exit 3
jr $31;li.s $f0,0;1:nop
  exit 0
  object 428
jr $31;li.d $f0,0;1:nop
  exit 0
  object 428
jr $31;li.s $2,1.5;1:nop
  exit 0
  object 428
jr $31;li.d $2,1.5;1:nop
  exit 0
  object 432
jr $31;addiu $2,$3,u;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addiu $2,$3,u"
  exit 3
jr $31;addiu $2,$3,4;1:nop
  exit 0
  object 428
jr $31;addiu $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addiu $2,$3,0x12345"
  exit 3
jr $31;addu $2,$3,4;1:nop
  exit 0
  object 428
jr $31;addu $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addu $2,$3,0x12345"
  exit 3
jr $31;addu $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "addu $2,$3,x"
  exit 3
jr $31;add $2,$3,4;1:nop
  exit 0
  object 428
jr $31;sub $2,$3,4;1:nop
  exit 0
  object 428
jr $31;subu $2,$3,4;1:nop
  exit 0
  object 428
jr $31;and $2,$3,4;1:nop
  exit 0
  object 428
jr $31;and $2,$3,0x12345;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "and $2,$3,0x12345"
  exit 3
jr $31;or $2,$3,0xffff;1:nop
  exit 0
  object 428
jr $31;or $2,$3,0x10000;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "or $2,$3,0x10000"
  exit 3
jr $31;xor $2,$3,4;1:nop
  exit 0
  object 428
jr $31;nor $2,$3,4;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "nor $2,$3,4"
  exit 3
jr $31;slt $2,$3,4;1:nop
  exit 0
  object 428
jr $31;sltu $2,$3,4;1:nop
  exit 0
  object 428
jr $31;slti $2,$3,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "slti $2,$3,x"
  exit 3
jr $31;sltiu $2,$3,%lo(x);1:nop
  exit 0
  object 500
jr $31;lw $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,x"
  exit 3
jr $31;lw $2,4($3);1:nop
  exit 0
  object 428
jr $31;lw $2,0x12345($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,0x12345($3)"
  exit 3
jr $31;lw $2,x($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lw $2,x($3)"
  exit 3
jr $31;lw $2,%lo(x)($3);1:nop
  exit 0
  object 500
jr $31;lui $2,%hi(x);1:nop
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
jr $31;addiu $2,$2,%lo(x);1:nop
  exit 0
  object 500
jr $31;sw $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sw $2,x"
  exit 3
jr $31;sw $2,4($3);1:nop
  exit 0
  object 428
jr $31;ld $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ld $2,x"
  exit 3
jr $31;lq $2,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lq $2,x"
  exit 3
jr $31;lwc1 $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lwc1 $f0,x"
  exit 3
jr $31;l.s $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "l.s"
  exit 3
jr $31;l.d $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "l.d"
  exit 3
jr $31;s.s $f0,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "s.s"
  exit 3
jr $31;lwc1 $f0,4($3);1:nop
  exit 0
  object 428
jr $31;ulw $2,4($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "ulw $2,4($3)"
  exit 3
jr $31;usw $2,4($3);1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "usw $2,4($3)"
  exit 3
jr $31;lqc2 $vf1,x;1:nop
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "lqc2 $vf1,x"
  exit 3
jr $31;sqc2 $vf1,4($3);1:nop
  exit 0
  object 428
