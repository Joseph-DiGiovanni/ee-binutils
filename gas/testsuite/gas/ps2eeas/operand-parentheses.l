bc1t 1f,x;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1t 1f,x"
  exit 3
bc1t 1,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1t 1,1f"
  exit 3
bc1t x,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1t x,1f"
  exit 3
bc1t 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc1t 1f($2)"
  exit 3
bc1f 1f,x;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1f 1f,x"
  exit 3
bc1f 1,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1f 1,1f"
  exit 3
bc1f x,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1f x,1f"
  exit 3
bc1f 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc1f 1f($2)"
  exit 3
bc1tl 1f,x;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1tl 1f,x"
  exit 3
bc1tl 1,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1tl 1,1f"
  exit 3
bc1tl x,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1tl x,1f"
  exit 3
bc1tl 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc1tl 1f($2)"
  exit 3
bc1fl 1f,x;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1fl 1f,x"
  exit 3
bc1fl 1,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1fl 1,1f"
  exit 3
bc1fl x,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1fl x,1f"
  exit 3
bc1fl 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc1fl 1f($2)"
  exit 3
bc0t 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc0t 1f($2)"
  exit 3
bc0f 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc0f 1f($2)"
  exit 3
bc2t 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc2t 1f($2)"
  exit 3
bc2f 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc2f 1f($2)"
  exit 3
bc2tl 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc2tl 1f($2)"
  exit 3
bc0tl 1f($2);1:
  msg p.s(2) : error: Illegal addressing mode, "bc0tl 1f($2)"
  exit 3
lw $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "lw $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,($1)($3)"
  exit 3
lw $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,($3)($4)"
  exit 3
lw $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,($3)(4)"
  exit 3
lw $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,($sp)($3)"
  exit 3
sw $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "sw $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "sw $2,($1)($3)"
  exit 3
sw $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "sw $2,($3)($4)"
  exit 3
sw $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "sw $2,($3)(4)"
  exit 3
sw $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "sw $2,($sp)($3)"
  exit 3
lb $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "lb $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lb $2,($1)($3)"
  exit 3
lb $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lb $2,($3)($4)"
  exit 3
lb $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "lb $2,($3)(4)"
  exit 3
lb $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "lb $2,($sp)($3)"
  exit 3
lq $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "lq $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lq $2,($1)($3)"
  exit 3
lq $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lq $2,($3)($4)"
  exit 3
lq $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "lq $2,($3)(4)"
  exit 3
lq $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "lq $2,($sp)($3)"
  exit 3
sq $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "sq $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "sq $2,($1)($3)"
  exit 3
sq $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "sq $2,($3)($4)"
  exit 3
sq $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "sq $2,($3)(4)"
  exit 3
sq $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "sq $2,($sp)($3)"
  exit 3
ld $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "ld $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "ld $2,($1)($3)"
  exit 3
ld $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "ld $2,($3)($4)"
  exit 3
ld $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "ld $2,($3)(4)"
  exit 3
ld $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "ld $2,($sp)($3)"
  exit 3
lwc1 $f0,($1)($3)
  msg p.s(2) : warning: Use of AT register, "lwc1 $f0,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lwc1 $f0,($1)($3)"
  exit 3
lwc1 $f0,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lwc1 $f0,($3)($4)"
  exit 3
lwc1 $f0,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "lwc1 $f0,($3)(4)"
  exit 3
lwc1 $f0,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "lwc1 $f0,($sp)($3)"
  exit 3
swc1 $f0,($1)($3)
  msg p.s(2) : warning: Use of AT register, "swc1 $f0,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "swc1 $f0,($1)($3)"
  exit 3
swc1 $f0,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "swc1 $f0,($3)($4)"
  exit 3
swc1 $f0,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "swc1 $f0,($3)(4)"
  exit 3
swc1 $f0,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "swc1 $f0,($sp)($3)"
  exit 3
lqc2 $vf1,($1)($3)
  msg p.s(2) : warning: Use of AT register, "lqc2 $vf1,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,($1)($3)"
  exit 3
lqc2 $vf1,x($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,x($3)($4)"
  exit 3
lqc2 $vf1,($3)x
  msg p.s(2) : error: Unexpected text at end of line, "lqc2 $vf1,($3)x"
  exit 3
lqc2 $vf1,($3)+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
la $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "la $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "la $2,($1)($3)"
  exit 3
la $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "la $2,($3)($4)"
  exit 3
la $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "la $2,($3)(4)"
  exit 3
la $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "la $2,($sp)($3)"
  exit 3
lwl $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "lwl $2,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "lwl $2,($1)($3)"
  exit 3
lwl $2,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "lwl $2,($3)($4)"
  exit 3
lwl $2,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "lwl $2,($3)(4)"
  exit 3
lwl $2,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "lwl $2,($sp)($3)"
  exit 3
cache 1,($1)($3)
  msg p.s(2) : warning: Use of AT register, "cache 1,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,($1)($3)"
  exit 3
cache 1,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,($3)($4)"
  exit 3
cache 1,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,($3)(4)"
  exit 3
cache 1,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "cache 1,($sp)($3)"
  exit 3
pref 1,($1)($3)
  msg p.s(2) : warning: Use of AT register, "pref 1,($1)($3)"
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,($1)($3)"
  exit 3
pref 1,($3)($4)
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,($3)($4)"
  exit 3
pref 1,($3)(4)
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,($3)(4)"
  exit 3
pref 1,($sp)($3)
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,($sp)($3)"
  exit 3
lui $2,($1)($3)
  msg p.s(2) : warning: Use of AT register, "lui $2,($1)($3)"
  msg p.s(2) : error: Illegal addressing mode, "lui $2,($1)($3)"
  exit 3
lui $2,0($3)($4)
  msg p.s(2) : error: Illegal addressing mode, "lui $2,0($3)($4)"
  exit 3
lui $2,(x)($3)
  msg p.s(2) : error: Illegal addressing mode, "lui $2,(x)($3)"
  exit 3
lui $2,((4))($3)
  msg p.s(2) : error: Illegal addressing mode, "lui $2,((4))($3)"
  exit 3
addiu $2,$3,4($3)
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$3,4($3)"
  exit 3
li $2,4($3)
  msg p.s(2) : error: Illegal addressing mode, "li $2,4($3)"
  exit 3
li $2,4 ($3)
  msg p.s(2) : error: Illegal addressing mode, "li $2,4 ($3)"
  exit 3
li $2,4(
  msg p.s(2) : error: Unexpected end of line in expression, "li $2,4("
  exit 3
li $2,4($3) x
  msg p.s(2) : error: Illegal addressing mode, "li $2,4($3) x"
  exit 3
ori $2,$3,4($3)
  msg p.s(2) : error: Illegal addressing mode, "ori $2,$3,4($3)"
  exit 3
j 4($3)
  msg p.s(2) : error: Illegal addressing mode, "j 4($3)"
  exit 3
sll $2,$3,4($3)
  msg p.s(2) : error: Illegal addressing mode, "sll $2,$3,4($3)"
  exit 3
break 4($3)
  msg p.s(2) : error: Illegal addressing mode, "break 4($3)"
  exit 3
syscall 4($3)
  msg p.s(2) : error: Illegal addressing mode, "syscall 4($3)"
  exit 3
beq $2,$3,4($3)
  msg p.s(2) : error: Illegal addressing mode, "beq $2,$3,4($3)"
  exit 3
addu $2,$3,4($3)
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$3,4($3)"
  exit 3
move $2,$3($4)
  msg p.s(2) : error: Illegal addressing mode, "move $2,$3($4)"
  exit 3
jr $3($4)
  msg p.s(2) : error: Illegal addressing mode, "jr $3($4)"
  exit 3
mfc0 $2,$12($3)
  msg p.s(2) : error: Illegal addressing mode, "mfc0 $2,$12($3)"
  exit 3
mtsah $2,4($3)
  msg p.s(2) : error: Illegal addressing mode, "mtsah $2,4($3)"
  exit 3
teq $2,$3($4)
  msg p.s(2) : error: Illegal addressing mode, "teq $2,$3($4)"
  exit 3
