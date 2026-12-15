add.d $f2,$f4,$f6
  msg p.s(2) : error: Illegal format specified, "add.d"
  exit 3
ldc1 $f2,r
  msg p.s(2) : error: Opcode not available for this processor, "ldc1 $f2,r"
  exit 3
sdc1 $f2,0($3)
  msg p.s(2) : error: Opcode not available for this processor, "sdc1 $f2,0($3)"
  exit 3
ldc2 $2,0($3)
  msg p.s(2) : error: Opcode not available for this processor, "ldc2 $2,0($3)"
  exit 3
ll $2,0($3)
  msg p.s(2) : error: Opcode not available for this processor, "ll $2,0($3)"
  exit 3
lld $2,0($3)
  msg p.s(2) : error: Opcode not available for this processor, "lld $2,0($3)"
  exit 3
dmtc1 $2,$f2
  msg p.s(2) : error: Opcode not available for this processor, "dmtc1 $2,$f2"
  exit 3
cvt.d.s $f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "cvt.d.s"
  exit 3
trunc.w.s $f2,$f3
  msg p.s(2) : error: Opcode not available for this processor, "trunc.w.s"
  exit 3
trunc.w.s $f2,$f3,$2
  msg p.s(2) : error: Opcode not available for this processor, "trunc.w.s"
  exit 3
round.w.s $f2,$f3,$2
  msg p.s(2) : error: Opcode not available for this processor, "round.w.s"
  exit 3
madd.d $f2,$f4,$f6,$f8
  msg p.s(2) : error: Illegal format specified, "madd.d"
  exit 3
movf $2,$3,$fcc0
  msg p.s(2) : error: Opcode not available for this processor, "movf $2,$3,$fcc0"
  exit 3
c.eq.d $f2,$f4
  msg p.s(2) : error: Illegal format specified, "c.eq.d"
  exit 3
mfhc1 $2,$f2
  msg p.s(2) : error: Unrecognised opcode "mfhc1", "mfhc1 $2,$f2"
  exit 3
l.s $f2,r
  exit 0
  object 504
li $2,r
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,%lo(r)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,%hi(r)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,0xffff8000
  exit 0
  object 420
li $2,0x80000000
  exit 0
  object 420
li $2,-0x80000000
  exit 0
  object 420
li $2,0xffffffff
  exit 0
  object 420
li $2,0x100000000
  exit 0
  object 424
lui $2,-0x8000
  exit 0
  object 420
lui $2,-0x8001
  msg p.s(2) : error: Value out of range, "lui $2,-0x8001"
  exit 3
lui $2,0xffff
  exit 0
  object 420
