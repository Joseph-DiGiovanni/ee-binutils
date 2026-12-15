lq $2,r
  exit 0
  object 504
sq $2,r
  exit 0
  object 504
lq $2,4
  exit 0
  object 420
lq $2,r($3)
  exit 0
  object 508
.sdata;r: .word 0;.text;lq $2,r
  exit 0
  object 560
.set nomacro;lq $2,4
  exit 0
  object 420
.set nomacro;lq $2,r($3)
  exit 0
  object 492
.set nomacro;lq $2,0x12345
  msg p.s(3) : error: Value out of range, "lq $2,0x12345"
  exit 3
.set nomacro;sw $3,r+0
  exit 0
  object 492
.set nomacro;.globl r;sw $3,r
  msg Second pass... patching
  msg p.s(4) : error: Undefined local label 'r'
  exit 3
.set nomacro;.globl r;sw $3,r+4
  exit 0
  object 492
.set nomacro;sw $3,r+4;.globl r
  exit 0
  object 492
.set nomacro;.globl r;.comm r,4;sw $3,r
  msg Second pass... patching
  msg p.s(5) : error: $gp relative relocation against the common symbol r
  exit 3
.set nomacro;.extern r,4;.data;r: .word 0;.text;sw $3,r
  msg p.s(5) : warning: Symbol r previously assumed to be in section .sbss, "r: .word 0"
  exit 0
  object 560
.set nomacro;.extern r,4;.globl r;.data;r: .word 0;.text;sw $3,r
  msg p.s(6) : warning: Symbol r previously assumed to be in section .sbss, "r: .word 0"
  exit 0
  object 560
.set nomacro;sw $3,($4)
  exit 0
  object 420
.set nomacro;sw $3,r-0x8000
  exit 0
  object 492
.set nomacro;sw $3,r-0x8001
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.set nomacro;sw $3,r+0x7fff
  exit 0
  object 492
.set nomacro;.data;r: .word 0;.text;sw $3,r+0x8000
  msg Second pass... patching
  msg p.s(6) : error: Value out of range
  exit 3
.set nomacro;sw $3,r;.set macro;sw $3,r
  exit 0
  object 516
.set nomacro;sw $3,r;.data;r=.
  exit 0
  object 492
.set nomacro;.weak r;.sdata;.type r,@object;r: .word 0;.text;sw $3,r
  exit 0
  object 560
.set nomacro;sw $3,r;.weak r;.data;.type r,@object;r: .word 0
  exit 0
  object 560
.set nomacro;lw $2,r($0);.data;.word 0;r: .word 0
  exit 0
  object 564
.set nomacro;.data;.word 0;r: .word 0;.text;lw $2,r+4($3)
  exit 0
  object 564
.set nomacro;.globl r;.data;.word 0;r: .word 0;.text;lw $2,r($3)
  exit 0
  object 564
