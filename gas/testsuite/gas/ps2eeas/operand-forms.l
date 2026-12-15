lw $2,0x10000($0)
  exit 0
  object 428
lw $2,x($0)
  exit 0
  object 508
lw $2,0x8000($0)
  exit 0
  object 428
lw $2,4($0)
  exit 0
  object 420
lw $2,x+4($0)
  exit 0
  object 508
.sdata;x:.word 1;.text;lw $2,x($0)
  exit 0
  object 576
sw $2,0x10000($zero)
  exit 0
  object 428
lb $2,0x10000($0)
  exit 0
  object 428
ld $2,x($0)
  exit 0
  object 508
lw $2,%lo(x)($0)
  exit 0
  object 492
.set noat;lw $2,0x10000($0)
  exit 0
  object 428
lw $2,-0x8001($0)
  exit 0
  object 428
lwc1 $f2,x($0)
  exit 0
  object 508
s.d $f5,x($zero)
  exit 0
  object 508
sqc2 $14,0xffff($0)
  exit 0
  object 428
l.d $f4,0x10000($0)
  exit 0
  object 428
lq $2,0x10000($0)
  exit 0
  object 428
la $2,x($0)
  exit 0
  object 504
ulh $2,0x10000($0)
  exit 0
  object 436
lw $2,($0)
  exit 0
  object 420
beq $2,$3,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgtul $25,$23,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgtu $25,$23,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
blt $2,$3,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
blt $2,5,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bltl $2,256,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgel $18,256*31,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgt $2,$3,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
blt $2,$0,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
blt $2,0x8000,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bgtu $2,$0,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bge $2,$3,0
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
ble $2,$3,-4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bleu $2,5,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,5,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bne $2,0x12345,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bltu $2,$3,0x100;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
blt $2,$3,.+8
  exit 0
  object 424
bgt $2,5,x;x=0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beqz $2,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bnel $2,5,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.set noreorder;blt $2,$3,0x100;nop
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
bge $2,$0,0x100
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
c.lt.s $fcc0,$3,$f29
  msg p.s(2) : error: Illegal addressing mode, "c.lt.s"
  exit 3
c.lt.s $fcc0,$f3,$f29
  msg p.s(2) : error: Opcode not available for this processor, "c.lt.s"
  exit 3
c.lt.s $fcc1,$f17,$f32
  msg p.s(2) : error: Illegal addressing mode, "c.lt.s"
  exit 3
c.lt.s $fcc7,$f19,$f9
  msg p.s(2) : error: Opcode not available for this processor, "c.lt.s"
  exit 3
c.le.s $fcc1,$f8,x
  msg p.s(2) : error: Illegal addressing mode, "c.le.s"
  exit 3
c.olt.s 1,$f11,$f32
  msg p.s(2) : error: Illegal addressing mode, "c.olt.s"
  exit 3
c.olt.s 1,$f11,$f2
  msg p.s(2) : error: Opcode not available for this processor, "c.olt.s"
  exit 3
c.eq.s $fcc1,$fcc1,$f1
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
c.lt.s $fcc0,$f3
  msg p.s(2) : error: Illegal addressing mode, "c.lt.s"
  exit 3
c.lt.s $fcc8,$f3,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.lt.s"
  exit 3
c.lt.s $fcc0,$f3,$f4 x
  msg p.s(2) : error: Opcode not available for this processor, "c.lt.s"
  exit 3
c.lt.s $fcc0,$f03,$f4
  msg p.s(2) : error: Illegal addressing mode, "c.lt.s"
  exit 3
c.lt.s $fcc0, $f3,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.lt.s"
  exit 3
c.lt.s $fcc0,$f3,$f4,
  msg p.s(2) : error: Unexpected end of line in expression, "c.lt.s"
  exit 3
c.lt.s $fcc0,$f3,$fp
  msg p.s(2) : error: Illegal addressing mode, "c.lt.s"
  exit 3
c.lt.s x,$f3,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.lt.s"
  exit 3
c.lt.s 1,$f3x,$f4
  msg p.s(2) : error: Illegal addressing mode, "c.lt.s"
  exit 3
c.ngl.s $fcc0,$f3,$f30
  msg p.s(2) : error: Illegal condition code, "c.ngl.s"
  exit 3
c.lt.s $fcc0,,$f4
  msg p.s(2) : error: Syntax error in expression, "c.lt.s"
  exit 3
c.f.s $fcc2,$f0,$f31
  msg p.s(2) : error: Opcode not available for this processor, "c.f.s"
  exit 3
c.lt.s $fcc0,$vf1,$f4
  msg p.s(2) : error: Illegal addressing mode, "c.lt.s"
  exit 3
lb $t9,($f3)
  msg p.s(2) : error: Illegal base register specified, "lb $t9,($f3)"
  exit 3
lw $2,4($f3)
  msg p.s(2) : error: Illegal base register specified, "lw $2,4($f3)"
  exit 3
lw $2,($vf1)
  exit 0
  object 508
lw $2,4($vi1)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($vi1)"
  exit 3
lw $2,($x)
  exit 0
  object 504
lw $2,(x)
  exit 0
  object 504
lqc2 $vf1,($f1)
  msg p.s(2) : error: Illegal base register specified, "lqc2 $vf1,($f1)"
  exit 3
lwc1 $f2,($f3)
  msg p.s(2) : error: Illegal base register specified, "lwc1 $f2,($f3)"
  exit 3
sw $2,($f31)
  msg p.s(2) : error: Illegal base register specified, "sw $2,($f31)"
  exit 3
sw $2,($f32)
  exit 0
  object 508
lw $2,($f3)+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,( $f3 )
  msg p.s(2) : error: Illegal base register specified, "lw $2,( $f3 )"
  exit 3
lw $2,($f03)
  exit 0
  object 508
ld $2,($f0)
  msg p.s(2) : error: Illegal base register specified, "ld $2,($f0)"
  exit 3
cache 1,($f3)
  msg p.s(2) : error: Illegal base register specified, "cache 1,($f3)"
  exit 3
pref 1,($f3)
  msg p.s(2) : error: Illegal base register specified, "pref 1,($f3)"
  exit 3
lw $2,($f3)($3)
  msg p.s(2) : error: Illegal base register specified, "lw $2,($f3)($3)"
  exit 3
.half bar
  exit 0
  object 496
.half 0x10000+bar
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte 0x100+bar
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte bar*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0x100000000+bar
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte -foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half 1f+0x12345;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.byte bar
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte 0x100
  msg p.s(2) : error: Value out of range, ".byte 0x100"
  exit 3
.half bar+0x8000
  exit 0
  object 496
.half bar-0x8001
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word %hi(x)+0x10000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half x;x=0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.half x
  exit 0
  object 492
