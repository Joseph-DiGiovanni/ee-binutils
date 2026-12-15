addiu $2,$001,1
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$001,1"
  exit 3
addiu $2,$01,1
  msg p.s(2) : warning: Use of AT register, "addiu $2,$01,1"
  exit 0
  object 420
addiu $2,$00,1
  exit 0
  object 420
addiu $2,$031,1
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$031,1"
  exit 3
addiu $2,$0031,1
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$0031,1"
  exit 3
addiu $2,$32,1
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$32,1"
  exit 3
addiu $2,$010,1
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$010,1"
  exit 3
add.s $f0,$f01,$f2
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
add.s $f0,$f001,$f2
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
add.s $f0,$f00,$f2
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
add.s $f0,$f31,$f2
  exit 0
  object 420
lw $2,0($001)
  msg p.s(2) : error: Error in base register specification, "lw $2,0($001)"
  exit 3
lw $2,0($01)
  msg p.s(2) : warning: Use of AT register, "lw $2,0($01)"
  exit 0
  object 420
lw $2,0($f01)
  msg p.s(2) : error: Error in base register specification, "lw $2,0($f01)"
  exit 3
mtc1 $01,$f01
  msg p.s(2) : warning: Use of AT register, "mtc1 $01,$f01"
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $01,$f01"
  exit 3
mtc1 $001,$f1
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $001,$f1"
  exit 3
mtc1 $1,$f001
  msg p.s(2) : warning: Use of AT register, "mtc1 $1,$f001"
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $1,$f001"
  exit 3
.word $001
  exit 0
  object 496
.word $01
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,$001
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,$01
  msg p.s(2) : warning: Use of AT register, "li $2,$01"
  msg p.s(2) : error: Illegal addressing mode, "li $2,$01"
  exit 3
la $2,$001
  exit 0
  object 508
$001:
  exit 0
  object 352
lwc1 $f001,0($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f001,0($2)"
  exit 3
lwc1 $f01,0($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f01,0($2)"
  exit 3
lwc1 $f1,0($001)
  msg p.s(2) : error: Error in base register specification, "lwc1 $f1,0($001)"
  exit 3
jr $001
  msg p.s(2) : error: Illegal addressing mode, "jr $001"
  exit 3
jr $01
  msg p.s(2) : warning: Use of AT register, "jr $01"
  exit 0
  object 420
move $001,$2
  msg p.s(2) : error: Illegal addressing mode, "move $001,$2"
  exit 3
move $01,$2
  msg p.s(2) : warning: Use of AT register, "move $01,$2"
  exit 0
  object 420
mfc0 $2,$001
  msg p.s(2) : error: Illegal addressing mode, "mfc0 $2,$001"
  exit 3
mfc0 $2,$01
  exit 0
  object 420
add $001,$2,$3
  msg p.s(2) : error: Illegal addressing mode, "add $001,$2,$3"
  exit 3
dmfc1 $2,$f01
  msg p.s(2) : error: Opcode not available for this processor, "dmfc1 $2,$f01"
  exit 3
c.eq.s $f01,$f2
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
vadd.xyz $vf01,$vf2,$vf3
  exit 0
  object 420
vadd.xyz $vf001,$vf2,$vf3
  exit 0
  object 420
viadd $vi01,$vi2,$vi3
  exit 0
  object 420
viadd $vi001,$vi2,$vi3
  exit 0
  object 420
.word $00
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word $09
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word $010
  exit 0
  object 496
.word $f01
  exit 0
  object 496
.word $001+1
  exit 0
  object 496
lw $2,$001
  exit 0
  object 508
sw $2,$01
  msg p.s(2) : warning: Use of AT register, "sw $2,$01"
  msg p.s(2) : error: Illegal addressing mode, "sw $2,$01"
  exit 3
lw $2,4($01)
  msg p.s(2) : warning: Use of AT register, "lw $2,4($01)"
  exit 0
  object 420
lw $2,4($001)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($001)"
  exit 3
lw $2,4($010)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($010)"
  exit 3
lw $2,4($f1)
  msg p.s(2) : error: Illegal base register specified, "lw $2,4($f1)"
  exit 3
lw $2,4($f10)
  msg p.s(2) : error: Illegal base register specified, "lw $2,4($f10)"
  exit 3
lw $2,4($f010)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($f010)"
  exit 3
lw $2,4 ($001)
  msg p.s(2) : error: Error in base register specification, "lw $2,4 ($001)"
  exit 3
lw $2,($001)
  exit 0
  object 508
lw $2,(($01))
  msg p.s(2) : warning: Use of AT register, "lw $2,(($01))"
  exit 0
  object 420
lw $2,(($001))
  exit 0
  object 508
lui $2,($001)
  exit 0
  object 496
lui $2,($01)
  msg p.s(2) : warning: Use of AT register, "lui $2,($01)"
  msg p.s(2) : error: Illegal addressing mode, "lui $2,($01)"
  exit 3
ld $2,$001
  exit 0
  object 508
cfc2 $2,$vi01
  exit 0
  object 420
cfc2 $2,$001
  msg p.s(2) : error: Illegal addressing mode, "cfc2 $2,$001"
  exit 3
ctc1 $2,$01
  exit 0
  object 420
ctc1 $2,$001
  msg p.s(2) : error: Illegal addressing mode, "ctc1 $2,$001"
  exit 3
mfc1 $2,$f00
  msg p.s(2) : error: Illegal addressing mode, "mfc1 $2,$f00"
  exit 3
mfc1 $2,$f0
  exit 0
  object 420
lwc1 $f00,0($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $f00,0($2)"
  exit 3
vmtir $001,$vf1x
  msg p.s(2) : error: Illegal addressing mode, "vmtir $001,$vf1x"
  exit 3
vmtir $01,$vf1x
  msg p.s(2) : error: Illegal register usage, "vmtir $01,$vf1x"
  exit 3
qmtc2 $01,$vf1
  msg p.s(2) : warning: Use of AT register, "qmtc2 $01,$vf1"
  exit 0
  object 420
.mask 0x80000000,-4
  msg p.s(2) : error: .mask without no corresponding .ent directive, ".mask 0x80000000,-4"
  exit 3
mult $001,$2
  msg p.s(2) : error: Illegal addressing mode, "mult $001,$2"
  exit 3
mult $2,$001
  msg p.s(2) : error: Illegal addressing mode, "mult $2,$001"
  exit 3
sll $2,$3,$001
  msg p.s(2) : error: Operand must be a constant, "sll $2,$3,$001"
  exit 3
sllv $2,$3,$001
  msg p.s(2) : error: Illegal addressing mode, "sllv $2,$3,$001"
  exit 3
sllv $2,$3,$01
  msg p.s(2) : warning: Use of AT register, "sllv $2,$3,$01"
  exit 0
  object 420
teq $001,$2
  msg p.s(2) : error: Illegal addressing mode, "teq $001,$2"
  exit 3
break $001
  msg p.s(2) : error: Operand must be a constant, "break $001"
  exit 3
syscall $001
  msg p.s(2) : error: Operand must be a constant, "syscall $001"
  exit 3
.ent f;f:;.frame $030,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $030,8,$31"
  exit 3
.ent f;f:;.frame $30,8,$031;.end f
  msg p.s(4) : error: Register required, ".frame $30,8,$031"
  exit 3
.ent f;f:;.frame $40,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $40,8,$31"
  exit 3
