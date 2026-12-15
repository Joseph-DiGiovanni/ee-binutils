b 1f;bc1fl .-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bc1fl .-4"
  exit 3
b 1f;bc1f .-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bc1f .-4"
  exit 3
b 1f;bc1f .+8;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc1f .+8"
  exit 3
b 1f;bc1f 1f;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc1f 1f"
  exit 3
b 1f;bc1f x;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc1f x"
  exit 3
b 1f;bc1f 2f;1:;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc1f 2f"
  exit 3
b 1f;beq $2,$3,.-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,.-4"
  exit 3
b 1f;beq $2,$3,1f;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,1f"
  exit 3
b 1f;beq $2,$3,x;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,x"
  exit 3
b 1f;b .-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "b .-4"
  exit 3
b 1f;b .;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "b ."
  exit 3
b 1f;j .-4;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j .-4"
  exit 3
b 1f;jal .-4;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal .-4"
  exit 3
b 1f;bgtzl $16,.-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bgtzl $16,.-4"
  exit 3
b 1f;bgtzl $16,1f;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgtzl $16,1f"
  exit 3
b 1f;bal .-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bal .-4"
  exit 3
b 1f;bc2t .-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bc2t .-4"
  exit 3
b 1f;bc0f .-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bc0f .-4"
  exit 3
b 1f;beq $2,$3,0;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0"
  exit 3
b 1f;beq $2,$3,0x100;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0x100"
  exit 3
b 1f;beq $2,$3,x+4;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,x+4"
  exit 3
b 1f;beq $2,$3,1f+4;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,1f+4"
  exit 3
b 1f;beq $2,$3,(.);1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,(.)"
  exit 3
b 1f;beq $2,$3,.+0;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,.+0"
  exit 3
b 1f;beqz $2,.-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beqz $2,.-4"
  exit 3
b 1f;bnez $2,.-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bnez $2,.-4"
  exit 3
b 1f;bltz $2,.-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bltz $2,.-4"
  exit 3
b 1f;bgez $2,.;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "bgez $2,."
  exit 3
1:;b 1f;beq $2,$3,1b;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,1b"
  exit 3
b 1f;rsqrt.s $f29,$f16,$f11;1:
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  exit 0
  object 424
b 1f;rsqrt.s $f29,$f16;1:
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  exit 0
  object 424
b 1f;div.s $f1,$f2,$f3;1:
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  exit 0
  object 424
b 1f;sqrt.s $f1,$f2;1:
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "sqrt.s"
  exit 0
  object 424
b 1f;div.s $f1,$f2;1:
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  exit 0
  object 424
b 1f;rsqrt.s $f1,$f1,$f2;1:
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  exit 0
  object 424
b 1f;beq $2,$3,.+4;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,.+4"
  exit 3
b 1f;beq $2,$3,.+2;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,.+2"
  exit 3
b 1f;beq $2,$3,.-0x20000;1:
  msg p.s(3) : error: Value out of range, "beq $2,$3,.-0x20000"
  exit 3
a:;b 1f;beq $2,$3,a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a"
  exit 3
a:;nop;b 1f;beq $2,$3,a;1:
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a"
  exit 3
a:;.align 4;b 1f;beq $2,$3,a;1:
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a"
  exit 3
x=.;b 1f;beq $2,$3,x;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,x"
  exit 3
b 1f;beq $2,$3,x;1:;x:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,x"
  exit 3
.data;a:;.text;b 1f;beq $2,$3,a;1:
  msg p.s(6) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a"
  exit 3
b 1f;beq $2,$3,.-4+4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,.-4+4"
  exit 3
b 1f;beq $2,$3,1b;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,1b"
  exit 3
2:;b 1f;beq $2,$3,2b+4;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,2b+4"
  exit 3
bgeu $3,3,x;.fill 1,4,0xffffffff;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "rsqrt.s"
  exit 3
bgeu $3,3,x;rsqrt.s $f29,$f16,$f11
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgeu $3,3,x;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgeu $3,3,x;div.s $f1,$f2,$f3
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "rsqrt.s"
  exit 3
bgeu $3,3,x;.word 0;addu $2,$3,$4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgeu $3,$4,x;rsqrt.s $f29,$f16,$f11
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
blt $3,3,x;sqrt.s $f1,$f2
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "sqrt.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgeu $3,3,x;rsqrt.s $f29,$f16
  msg p.s(3) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.set reorder;bgeu $3,3,x;rsqrt.s $f29,$f16,$f11
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
a:;b 1f;beq $2,$3,a+4;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a+4"
  exit 3
a:;b 1f;beq $2,$3,a-4;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a-4"
  exit 3
a:;b 1f;beq $2,$3,a+0;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a+0"
  exit 3
a:;nop;nop;b 1f;beq $2,$3,a+4;1:
  msg p.s(6) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a+4"
  exit 3
a:;nop;nop;b 1f;beq $2,$3,a+8;1:
  msg p.s(6) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a+8"
  exit 3
a:;nop;nop;b 1f;beq $2,$3,a+12;1:
  msg p.s(6) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a+12"
  exit 3
2:;b 1f;beq $2,$3,2b-4;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,2b-4"
  exit 3
2:;b 1f;beq $2,$3,2b+0;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,2b+0"
  exit 3
2:;b 1f;beq $2,$3,2b;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,2b"
  exit 3
b 1f;beq $2,$3,.+1;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,.+1"
  exit 3
b 1f;beq $2,$3,.-1;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,.-1"
  exit 3
b 1f;beq $2,$3,.+4-4;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,.+4-4"
  exit 3
b 1f;beq $2,$3,.*1;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,.*1"
  exit 3
b 1f;beq $2,$3,-4+.;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,-4+."
  exit 3
b 1f;beq $2,$3,4+.;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,4+."
  exit 3
a:;b 1f;beq $2,$3,4+a;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,4+a"
  exit 3
a:;b 1f;beq $2,$3,a*1;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a*1"
  exit 3
a:;x=a+4;b 1f;beq $2,$3,x;1:
  msg p.s(5) : error: Instruction is not allowed in a delay slot, "beq $2,$3,x"
  exit 3
a:;x=a-4;b 1f;beq $2,$3,x;1:
  msg p.s(5) : error: Instruction is not allowed in a delay slot, "beq $2,$3,x"
  exit 3
a:;b 1f;b a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "b a"
  exit 3
a:;b 1f;bal a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "bal a"
  exit 3
a:;b 1f;beqz $2,a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beqz $2,a"
  exit 3
a:;b 1f;bc1t a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "bc1t a"
  exit 3
a:;b 1f;j a;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j a"
  exit 3
a:;j 1f;beq $2,$3,a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a"
  exit 3
a:;beq $2,$3,1f;beq $2,$3,a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a"
  exit 3
a:;jr $31;beq $2,$3,a
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a"
  exit 3
a:;b 1f;beql $2,$3,a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beql $2,$3,a"
  exit 3
b x;.word 0;rsqrt.s $f1,$f2
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "rsqrt.s"
  exit 3
b x;.word 0;div.s $f1,$f2,$f3
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b x;.word 0;sqrt.s $f1,$f2
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "sqrt.s"
  exit 3
b x;.word 0;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;mult $2,$3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;div $0,$2,$3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;mflo $2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;mfhi $2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.align 3;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "rsqrt.s"
  exit 3
b x;1:;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.byte 0;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "rsqrt.s"
  exit 3
b x;.half 0;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "rsqrt.s"
  exit 3
b x;.space 4;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "rsqrt.s"
  exit 3
b x;.set reorder;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0;rsqrt.s $f29,$f16,$f11
  exit 0
  object 424
.word 0;div.s $f1,$f2,$f3
  exit 0
  object 424
b x;.word 0;add.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;lw $2,0($3)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;mfc1 $2,$f1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;mtc1 $2,$f1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;c.eq.s $f1,$f2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;madd.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;mula.s $f1,$f2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;divu $0,$2,$3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.data;.word 0;.text;rsqrt.s $f29,$f16,$f11
  msg p.s(6) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.data;.word 0;.word 0;.word 0;.text;div.s $f1,$f2,$f3
  msg p.s(8) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,x;nop;.data;.word 0;.text;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,x;nop;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,x;nop;.data;.word 0;.word 0;.text;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
1:;b x;rsqrt.s $f29,$f16,$f11
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "rsqrt.s"
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
nop;1:;div.s $f1,$f2,$f3
  exit 0
  object 432
1:;div.s $f1,$f2,$f3
  exit 0
  object 428
b x;1:;div.s $f1,$f2,$f3
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;1:;2:;div.s $f1,$f2,$f3
  msg p.s(5) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg p.s(5) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;1:;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.set reorder;b x;1:;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.word 0;1:;div.s $f1,$f2,$f3
  msg p.s(5) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
beq $2,$3,x;.word 0;nop;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,x;nop;.word 0;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j x;.word 0;div.s $f1,$f2,$f3
  exit 0
  object 500
jr $31;.word 0;div.s $f1,$f2,$f3
  exit 0
  object 428
b x;.word 0;vdiv Q,$vf1x,$vf2y
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "vdiv Q,$vf1x,$vf2y"
  exit 3
b x;.word 0;mult $2,$3,$4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.space 8;div.s $f1,$f2,$f3
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b x;.space 12;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.space 16;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b x;.align 4;div.s $f1,$f2,$f3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.data;b x;.word 0;div.s $f1,$f2,$f3
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
beq $2,$3,1f;nop;.data;.word 0;.text;div.s $f1,$f2,$f3;1:
  exit 0
  object 500
beq $2,$3,1f;nop;.data;.word 0;.word 0;.text;div.s $f1,$f2,$f3;1:
  exit 0
  object 504
beq $2,$3,1f;nop;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
beq $2,$3,1f;nop;.space 4;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
beq $2,$3,1f;nop;.word 0;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
beq $2,$3,1f;nop;.align 4;div.s $f1,$f2,$f3;1:
  exit 0
  object 452
beq $2,$3,1f;nop;.space 8;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
nop;2:;.data;.word 0;.text;div.s $f1,$f2,$f3
  exit 0
  object 496
nop;2:;.space 4;div.s $f1,$f2,$f3
  exit 0
  object 432
nop;2:;.word 0;div.s $f1,$f2,$f3
  exit 0
  object 432
b 1f;.data;.word 0;.word 0;.word 0;.text;div.s $f1,$f2,$f3;1:
  msg p.s(8) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  exit 0
  object 496
b 1f;.space 8;div.s $f1,$f2,$f3;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.space 4;div.s $f1,$f2,$f3;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.space 12;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
b 1f;.word 0;div.s $f1,$f2,$f3;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.align 4;div.s $f1,$f2,$f3;1:
  exit 0
  object 452
b 1f;1:;div.s $f1,$f2,$f3
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  exit 0
  object 424
.data;b 1f;.word 0;div.s $f1,$f2,$f3;1:
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
.set reorder;beq $2,$3,1f;.data;.word 0;.text;div.s $f1,$f2,$f3;1:
  exit 0
  object 500
.set reorder;beq $2,$3,1f;.space 4;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
.data;1:;.text;div.s $f1,$f2,$f3
  exit 0
  object 428
nop;.data;1:;.text;div.s $f1,$f2,$f3
  exit 0
  object 428
nop;nop;.data;1:;.text;div.s $f1,$f2,$f3
  exit 0
  object 428
nop;nop;.data;nop;1:;.text;div.s $f1,$f2,$f3
  exit 0
  object 496
.data;beq $2,$3,1f;nop;1:;.text;div.s $f1,$f2,$f3
  exit 0
  object 488
nop;nop;nop;nop;.data;beq $2,$3,1f;nop;1:;.text;div.s $f1,$f2,$f3
  exit 0
  object 504
nop;nop;nop;nop;.data;beq $2,$3,1f;nop;1:;.text;nop;div.s $f1,$f2,$f3
  exit 0
  object 508
nop;nop;nop;nop;.data;beq $2,$3,1f;nop;.word 0;.text;div.s $f1,$f2,$f3;.data;1:
  exit 0
  object 508
beq $2,$3,1f;nop;.data;nop;nop;nop;nop;.text;div.s $f1,$f2,$f3;1:
  exit 0
  object 512
1:;.data;nop;nop;.text;div.s $f1,$f2,$f3
  exit 0
  object 496
a:;.space 0x20000;b 1f;beq $2,$3,a;1:
  msg p.s(5) : error: Value out of range, "beq $2,$3,a"
  exit 3
a:;.space 0x1fff8;b 1f;beq $2,$3,a;1:
  msg p.s(5) : error: Instruction is not allowed in a delay slot, "beq $2,$3,a"
  exit 3
a:;.space 0x1fffc;b 1f;beq $2,$3,a;1:
  msg p.s(5) : error: Value out of range, "beq $2,$3,a"
  exit 3
b 1f;beq $2,$3,.-0x1fffc;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,.-0x1fffc"
  exit 3
b 1f;beq $2,$3,.-0x20000+4;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,.-0x20000+4"
  exit 3
1:;nop;b 2f;b 1b;2:
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "b 1b"
  exit 3
1:;b 2f;b 1b;2:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "b 1b"
  exit 3
1:;nop;nop;nop;nop;nop;nop;nop;b 2f;b 1b;2:
  msg p.s(11) : error: Instruction is not allowed in a delay slot, "b 1b"
  exit 3
.set nomacro;a:;b 1f;beq $2,$3,a;1:
  msg p.s(5) : error: Macro expansion is disabled, "beq $2,$3,a"
  exit 3
.set nomacro;b 1f;b .-4;1:
  msg p.s(4) : error: Macro expansion is disabled, "b .-4"
  exit 3
a:;b 1f;bgtul $2,$3,a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "bgtul $2,$3,a"
  exit 3
a:;b 1f;beql $2,$3,a+0;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beql $2,$3,a+0"
  exit 3
a:;b 1f;bne $2,$0,a;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "bne $2,$0,a"
  exit 3
a:;b 1f;bc1t a;1:;.set reorder
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "bc1t a"
  exit 3
b 1f;bc1t a;a:;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc1t a"
  exit 3
a:;b 1f;teq $2,$3;1:
  exit 0
  object 440
a:;b 1f;jr $2;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jr $2"
  exit 3
a:;b 1f;jalr $2;1:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jalr $2"
  exit 3
a:;b 1f;beq $2,$3,a x;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "beq $2,$3,a x"
  exit 3
a:;b 1f;beq $2,$3,a,4;1:
  msg p.s(4) : error: Illegal addressing mode, "beq $2,$3,a,4"
  exit 3
a:;b 1f;beq $2,a;1:
  msg p.s(4) : error: Illegal addressing mode, "beq $2,a"
  exit 3
a:;b 1f;b a 1;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "b a 1"
  exit 3
b 1f;.word 0;vsqrt Q,$vf1x;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "vsqrt Q,$vf1x"
  exit 3
b 1f;.word 0;vrsqrt Q,$vf1x,$vf2y;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "vrsqrt Q,$vf1x,$vf2y"
  exit 3
b 1f;.byte 0;div.s $f1,$f2,$f3;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.word 0;div.s $f1,$f2,$f3 x;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.word 0;div.s $f1,$f2;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.word 0;div.d $f1,$f2,$f3;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.d"
  exit 3
b 1f;.word 0;sqrt.d $f1,$f2;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "sqrt.d"
  exit 3
.set nomacro;b 1f;.word 0;div.s $f1,$f2,$f3;1:
  msg p.s(5) : error: Macro expansion is disabled, "div.s"
  exit 3
b 1f;.word 0;1:;div.s $f1,$f2,$f3
  msg p.s(5) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
bc1t 1f;.word 0;div.s $f1,$f2,$f3;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
beql $2,$3,1f;.word 0;div.s $f1,$f2,$f3;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.word 0;.word 0;div.s $f1,$f2,$f3;1:
  msg p.s(5) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
b 1f;.word 0;.word 0;.word 0;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
b 1f;nop;.word 0;div.s $f1,$f2,$f3;1:
  exit 0
  object 436
b 1f;.word 0;div.s $f1,$f2,$f3;nop;1:
  msg p.s(4) : error: Macro expansion not allowed in a delay slot, "div.s"
  exit 3
a:;nop;beq $2,$3,a+0;nop
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
a:;nop;beq $2,$3,a+4;nop
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
a:;nop;beq $2,$3,a-4;nop
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
a:;nop;beq $2,$3,a;nop
  exit 0
  object 460
a:;nop;beq $2,$3,a*1;nop
  exit 0
  object 460
a:;nop;beq $2,$3,.-4;nop
  exit 0
  object 460
a:;nop;beq $2,$3,.-4+0;nop
  exit 0
  object 460
a:;nop;beq $2,$3,.+0;nop
  exit 0
  object 464
2:;nop;beq $2,$3,2b+0;nop
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=.;nop;beq $2,$3,x;nop
  exit 0
  object 460
a:;x=a+0;nop;beq $2,$3,x;nop
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.set nomacro;a:;nop;beq $2,$3,a+0;nop
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,a*1;nop;a:
  exit 0
  object 440
beq $2,$3,x*1;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
a:;nop;beq $2,$3,1*a;nop
  exit 0
  object 460
a:;nop;beq $2,$3,a/1;nop
  exit 0
  object 460
a:;nop;b a*1;nop
  exit 0
  object 460
a:;nop;j a*1;nop
  exit 0
  object 500
a:;nop;beq $2,$3,(a);nop
  exit 0
  object 460
a:;nop;beq $2,$3,+a;nop
  exit 0
  object 460
a:;nop;bc1t a*1;nop
  exit 0
  object 460
a:;nop;beq $2,$3,a*z;nop;z=1
  exit 0
  object 444
.word a*1;a:
  exit 0
  object 492
a:;nop;beqz $2,a*1;nop
  exit 0
  object 460
a:;nop;beql $2,$3,a*1;nop
  exit 0
  object 460
s.s $f32,1000(x)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $f31,1000(x)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
l.s $f32,1000(x)
  msg p.s(2) : error: Error in base register specification, "l.s"
  exit 3
lwc1 $f32,1000(x)
  msg p.s(2) : error: Error in base register specification, "lwc1 $f32,1000(x)"
  exit 3
swc1 $f32,1000(x)
  msg p.s(2) : error: Error in base register specification, "swc1 $f32,1000(x)"
  exit 3
s.s $f32,1000($3)
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f32,x
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f32,1000(
  msg p.s(2) : error: Unexpected end of line in expression, "s.s"
  exit 3
s.s $f32,($3)
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f32,(x)
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f40,0(x)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $f3x,0(x)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $32,0(x)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $f32,0($32)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
l.d $f32,0(x)
  msg p.s(2) : error: Error in base register specification, "l.d"
  exit 3
s.d $f32,0(x)
  msg p.s(2) : error: Error in base register specification, "s.d"
  exit 3
sw $32,1000(x)
  msg p.s(2) : error: Error in base register specification, "sw $32,1000(x)"
  exit 3
lw $2,1000(x)
  msg p.s(2) : error: Error in base register specification, "lw $2,1000(x)"
  exit 3
lwc2 $32,0(x)
  msg p.s(2) : error: Opcode not available for this processor, "lwc2 $32,0(x)"
  exit 3
lqc2 $vf32,0(x)
  msg p.s(2) : error: Error in base register specification, "lqc2 $vf32,0(x)"
  exit 3
sqc2 $vf32,0(x)
  msg p.s(2) : error: Error in base register specification, "sqc2 $vf32,0(x)"
  exit 3
s.s $f32,0($vf1)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
mtc1 $2,$f32
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $2,$f32"
  exit 3
add.s $f32,$f1,$f2
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
c.lt.s $f32,$f3,$f4($3)
  msg p.s(2) : error: Illegal index register specified, "c.lt.s"
  exit 3
mtc1 $2,$f32(x)
  msg p.s(2) : error: Error in base register specification, "mtc1 $2,$f32(x)"
  exit 3
add.s $f32,$f1,1(x)
  msg p.s(2) : error: Error in base register specification, "add.s"
  exit 3
s.s $f32,1(x)+4
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $f32,x(
  msg p.s(2) : error: Unexpected end of line in expression, "s.s"
  exit 3
s.s $f32,x()
  msg p.s(2) : error: Syntax error in expression, "s.s"
  exit 3
s.s $f32,4 (x)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $f32,4(($3))
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f32,4($3) x
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f32,4(x) y
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
lwc1 $f32,4($3)(x)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f32,4($3)(x)"
  exit 3
s.s $f32,a+(4)(x)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
swc1 $f33,0($f1)
  msg p.s(2) : error: Illegal base register specified, "swc1 $f33,0($f1)"
  exit 3
ldc1 $f32,0(x)
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f32,0(x)"
  exit 3
sdc1 $f32,0(x)
  msg p.s(2) : error: Opcode not available for this processor, "sdc1 $f32,0(x)"
  exit 3
mfc1 $2,$f32
  msg p.s(2) : error: Illegal addressing mode, "mfc1 $2,$f32"
  exit 3
cvt.s.w $f32,$f1(x)
  msg p.s(2) : error: Error in base register specification, "cvt.s.w"
  exit 3
lwxc1 $f32,$2($3)
  msg p.s(2) : error: Opcode not available for this processor, "lwxc1 $f32,$2($3)"
  exit 3
lw $2,4(($3))
  exit 0
  object 420
lw $32,4(($3))
  msg p.s(2) : error: Illegal addressing mode, "lw $32,4(($3))"
  exit 3
s.s $f1,4(($3))
  exit 0
  object 420
s.s $f32,4(($3)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "s.s"
  exit 3
s.s $f32,4($3))
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f32,4( $3 )
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
s.s $f32,4(%lo(x))
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $f32,4(1)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
s.s $f32,4($3+1)
  msg p.s(2) : error: Error in base register specification, "s.s"
  exit 3
lwc1 $f32,4((x))
  msg p.s(2) : error: Error in base register specification, "lwc1 $f32,4((x))"
  exit 3
lw $2,4((($3)))
  exit 0
  object 420
x=$3;lw $2,4(x)
  exit 0
  object 420
lw $2,(($3))
  exit 0
  object 420
lw $2,4(+$3)
  exit 0
  object 420
lw $2,4($3*1)
  exit 0
  object 420
lw $2,4(-$3)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(-$3)"
  exit 3
lw $2,4(($3)+0)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(($3)+0)"
  exit 3
lw $2,4(( $3 ))
  exit 0
  object 420
lw $2,4(($3) )
  exit 0
  object 420
lw $2,4(($sp))
  exit 0
  object 420
lw $2,4(($f3))
  msg p.s(2) : error: Illegal base register specified, "lw $2,4(($f3))"
  exit 3
lw $2,4(($vi3))
  msg p.s(2) : error: Error in base register specification, "lw $2,4(($vi3))"
  exit 3
lw $2,4((x))
  msg p.s(2) : error: Error in base register specification, "lw $2,4((x))"
  exit 3
lw $2,4(($3)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4(($3)"
  exit 3
lw $2,4($3))
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4($3))"
  exit 3
sw $2,4(($3))
  exit 0
  object 420
lb $2,4(($3))
  exit 0
  object 420
lwc1 $f2,4(($3))
  exit 0
  object 420
lq $2,4(($3))
  exit 0
  object 420
cache 1,4(($3))
  exit 0
  object 420
pref 1,4(($3))
  exit 0
  object 420
lw $2,(($3))4
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,(($3))4"
  exit 3
la $2,4(($3))
  exit 0
  object 420
lw $2,x(($3))
  exit 0
  object 508
lw $2,4(($3))(4)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,4(($3))(4)"
  exit 3
lw $2,4($3*2)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($3*2)"
  exit 3
lw $2,4($3/1)
  exit 0
  object 420
lw $2,4(1*$3)
  exit 0
  object 420
lw $2,4($3+0)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($3+0)"
  exit 3
lw $2,4(++$3)
  exit 0
  object 420
x=$3;lw $2,4((x))
  exit 0
  object 420
lw $2,4($3|0)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($3|0)"
  exit 3
lw $2,4(~~$3)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(~~$3)"
  exit 3
lw $2,4(- -$3)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(- -$3)"
  exit 3
lw $2,4($3*1.0)
  exit 0
  object 420
lw $2,4($3 * 1)
  exit 0
  object 420
lw $2,4((+$3))
  exit 0
  object 420
lw $2,4(+($3))
  exit 0
  object 420
lw $2,4(+ $3)
  exit 0
  object 420
lw $2,4($3*z);z=1
  msg p.s(2) : error: Error in base register specification, "lw $2,4($3*z)"
  exit 3
lw $2,4($3*1+0)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($3*1+0)"
  exit 3
lw $2,4($3*(1))
  exit 0
  object 420
lw $2,4(!$3)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(!$3)"
  exit 3
lw $2,4($3-0)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($3-0)"
  exit 3
lw $2,4($zero*1)
  exit 0
  object 420
lw $2,4($sp*1)
  exit 0
  object 420
lw $2,4(+$f3)
  msg p.s(2) : error: Illegal base register specified, "lw $2,4(+$f3)"
  exit 3
lw $2,4(+$vi3)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(+$vi3)"
  exit 3
lw $2,4(+x)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(+x)"
  exit 3
lw $2,4(+1)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(+1)"
  exit 3
