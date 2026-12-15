sw $3,r
  exit 0
  object 492
sw $3,r+4
  exit 0
  object 492
sw $3,r-4
  exit 0
  object 492
.data;r: .word 0;.text;sw $3,r+4
  exit 0
  object 560
.sdata;r: .word 0;.text;sw $3,r+4
  exit 0
  object 560
.sdata;.word 0;r: .word 0;.text;sw $3,r
  exit 0
  object 564
.sdata;.word 0;r: .word 0;.text;sw $3,r+4
  exit 0
  object 564
.globl r;.sdata;.word 0;r: .word 0;.text;sw $3,r
  exit 0
  object 564
.globl r;.sdata;.word 0;r: .word 0;.text;sw $3,r+4
  exit 0
  object 564
.globl r;.data;.word 0;r: .word 0;.text;sw $3,r
  exit 0
  object 564
.weak r;.sdata;.word 0;r: .word 0;.text;sw $3,r
  exit 0
  object 564
.extern r,4;sw $3,r+4
  exit 0
  object 492
.extern r;sw $3,r
  exit 0
  object 492
.extern r,100;sw $3,r
  exit 0
  object 492
.comm r,4;sw $3,r+4
  exit 0
  object 492
.comm r,400;sw $3,r
  exit 0
  object 492
.lcomm r,4;sw $3,r
  exit 0
  object 556
sw $3,r;.sdata;r: .word 0
  exit 0
  object 560
sw $3,r;.sdata;.word 0;r: .word 0
  exit 0
  object 564
sw $3,r+4;.sdata;.word 0;r: .word 0
  exit 0
  object 564
sw $3,r;.globl r;.sdata;.word 0;r: .word 0
  exit 0
  object 564
sw $3,r;.data;.word 0;r: .word 0
  exit 0
  object 564
sw $3,r;.globl r;.data;.word 0;r: .word 0
  exit 0
  object 564
sw $3,r;.weak r
  exit 0
  object 492
sw $3,r;.globl r
  msg Second pass... patching
  msg p.s(4) : error: Undefined local label 'r'
  exit 3
sw $3,r;.comm r,4
  exit 0
  object 492
sw $3,0x1234
  exit 0
  object 420
sw $3,r($0)
  exit 0
  object 492
sw $3,($4)
  exit 0
  object 420
sw $3,r+0x10000
  msg Second pass... patching
  msg p.s(4) : error: Value out of range
  exit 3
la $2,r
  msg p.s(4) : error: Macro expansion is disabled, "la $2,r"
  exit 3
dla $2,r
  msg p.s(4) : error: Macro expansion is disabled, "dla $2,r"
  exit 3
lw $2,%lo(r)($3)
  exit 0
  object 492
