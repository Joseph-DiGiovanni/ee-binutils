mtc1 $2,$f3;add.s $f3,$f3,$f4
  msg p.s(4) : error: Macro expansion is disabled, "add.s"
  exit 3
.set noreorder;mtc1 $2,$f3;add.s $f3,$f3,$f4
  exit 0
  object 424
c.lt.s $f1,$f2;bc1t f;nop;f:
  msg p.s(4) : error: Macro expansion is disabled, "bc1t f"
  exit 3
.set noreorder;c.lt.s $f1,$f2;bc1t f;nop;f:
  msg p.s(5) : error: Macro expansion is disabled, "bc1t f"
  exit 3
.set noreorder;ctc1 $2,$31;bc1t f;nop;f:
  msg p.s(5) : error: Macro expansion is disabled, "bc1t f"
  exit 3
ctc1 $2,$31;bc1t f;f:
  msg p.s(4) : error: Macro expansion is disabled, "bc1t f"
  exit 3
f: div.s $f1,$f2,$f3
  exit 0
  object 444
.set noreorder;f: div.s $f1,$f2,$f3
  exit 0
  object 444
beq $2,$3,f;nop;f: div.s $f1,$f2,$f3
  msg p.s(5) : error: Macro expansion is disabled, "f: div.s"
  exit 3
f: nop;b f
  msg p.s(4) : error: Macro expansion is disabled, "b f"
  exit 3
.set noreorder;f: nop;b f;nop
  msg p.s(5) : error: Macro expansion is disabled, "b f"
  exit 3
lw $2,r;addu $3,$2,$2
  exit 0
  object 496
mult $2,$3;mflo $4
  exit 0
  object 424
add.s $f3,$f3,$f40
  msg p.s(3) : error: Illegal addressing mode, "add.s"
  exit 3
li.s $2,1.0
  exit 0
  object 420
li.s $2,0.0
  exit 0
  object 420
li.s $f2,0.0
  exit 0
  object 420
li.d $2,1.0
  msg p.s(3) : error: Macro expansion is disabled, "li.d"
  exit 3
l.d $f2,r
  exit 0
  object 492
s.d $f2,r
  exit 0
  object 492
ld $2,r($3)
  exit 0
  object 492
sd $2,r+8($3)
  exit 0
  object 492
lw $2,0x12345($0)
  msg p.s(3) : error: Value out of range, "lw $2,0x12345($0)"
  exit 3
lw $2,%hi(r)($3)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
li $2,%hi(r)
  msg p.s(3) : error: Macro expansion is disabled, "li $2,%hi(r)"
  exit 3
lui $2,0x12345
  msg p.s(3) : error: Value out of range, "lui $2,0x12345"
  exit 3
lui $2,r
  exit 0
  object 492
lw $2,($3)
  exit 0
  object 420
la $2,r
  msg p.s(3) : error: Macro expansion is disabled, "la $2,r"
  exit 3
dla $2,r
  msg p.s(3) : error: Macro expansion is disabled, "dla $2,r"
  exit 3
uld $2,0($3)
  msg p.s(3) : error: Macro expansion is disabled, "uld $2,0($3)"
  exit 3
mul $2,$3
  msg p.s(3) : error: Macro expansion is disabled, "mul $2,$3"
  exit 3
mult $2,$3,$4
  exit 0
  object 420
mul $2,$3,$4
  msg p.s(3) : error: Macro expansion is disabled, "mul $2,$3,$4"
  exit 3
jal r
  exit 0
  object 496
j r
  exit 0
  object 496
jal $2,$3
  exit 0
  object 424
b r
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
bal r
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
beql $2,$3,f;f:
  exit 0
  object 440
bgezal $2,f;f:
  exit 0
  object 440
trunc.w.s $f2,$f3,$2
  msg p.s(3) : error: Opcode not available for this processor, "trunc.w.s"
  exit 3
cvt.w.s $f2,$f3
  exit 0
  object 420
sync
  exit 0
  object 420
sltu $2,$3,-5
  exit 0
  object 420
sltiu $2,$3,0x8000
  msg p.s(3) : error: Value out of range, "sltiu $2,$3,0x8000"
  exit 3
addiu $2,$3,0x8000
  msg p.s(3) : error: Value out of range, "addiu $2,$3,0x8000"
  exit 3
ori $2,$3,0x10000
  msg p.s(3) : error: Value out of range, "ori $2,$3,0x10000"
  exit 3
ori $2,$3,-1
  msg p.s(3) : error: Value out of range, "ori $2,$3,-1"
  exit 3
xor $2,$3,0x8000
  exit 0
  object 420
nor $2,$3,5
  msg p.s(3) : error: Macro expansion is disabled, "nor $2,$3,5"
  exit 3
dadd $2,$3,5
  exit 0
  object 420
daddu $2,$3,0x12345
  msg p.s(3) : error: Value out of range, "daddu $2,$3,0x12345"
  exit 3
rol $2,$3,4
  msg p.s(3) : error: Macro expansion is disabled, "rol $2,$3,4"
  exit 3
ror $2,$3,4
  msg p.s(3) : error: Macro expansion is disabled, "ror $2,$3,4"
  exit 3
