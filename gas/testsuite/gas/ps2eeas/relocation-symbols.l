f:;nop;jal f;nop
  exit 0
  object 504
.globl f;f:;nop;jal f;nop
  exit 0
  object 504
f:;nop;j f+8;nop
  exit 0
  object 504
f:;nop;b f;nop
  exit 0
  object 464
.globl f;f:;nop;b f;nop
  exit 0
  object 464
b ext;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
nop;$L1:;nop;jal $L1;nop
  exit 0
  object 492
nop;1:;nop;jal 1b;nop
  exit 0
  object 492
nop;.L1:;nop;jal .L1;nop
  exit 0
  object 512
nop;L1:;nop;jal L1;nop
  exit 0
  object 508
f:;nop;la $2,f+4
  exit 0
  object 508
nop;$L1:;nop;la $2,$L1+4
  exit 0
  object 496
la $2,ext+4
  exit 0
  object 508
la $2,ext+0x12345
  exit 0
  object 508
la $2,ext-4
  exit 0
  object 508
lw $2,ext+0x8000
  exit 0
  object 508
.word ext+4;.word ext-4
  exit 0
  object 508
f:;.word f+4;.word 0
  exit 0
  object 496
.data;nop;$L1:;.word $L1+4;.text;.word $L1
  exit 0
  object 604
.data;nop;f:;.word f+4;.text;.word f
  exit 0
  object 620
.data;.word 1;.text;.word $L1;.data;$L1:
  exit 0
  object 544
.data;.word 1;.text;.word f;.data;f:
  exit 0
  object 560
.data;.word 1;.text;.word f;.data;.globl f;f:
  exit 0
  object 560
.data;.word 1;.text;la $2,f;.data;f:
  exit 0
  object 572
.data;.word 1;.text;la $2,$L1;.data;$L1:
  exit 0
  object 556
.word f-g;f:;g:;nop
  exit 0
  object 460
.word f-.;f:;nop
  exit 0
  object 440
.half ext;.byte ext
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.dword ext
  exit 0
  object 500
lui $2,%hi(ext);addiu $2,$2,%lo(ext)
  exit 0
  object 508
lui $2,%hi(ext+0x8000);addiu $2,$2,%lo(ext+0x8000)
  exit 0
  object 508
lui $2,%hi(f);addiu $2,$2,%lo(f);f:
  exit 0
  object 504
lui $2,%hi($L1);nop;addiu $2,$2,%lo($L1);$L1:
  exit 0
  object 492
lui $2,%hi(ext);lui $3,%hi(ext);addiu $2,$2,%lo(ext);addiu $3,$3,%lo(ext)
  exit 0
  object 532
addiu $2,$2,%lo(ext);lui $2,%hi(ext)
  exit 0
  object 508
lui $2,%hi(ext);lui $3,%hi(ext2);addiu $3,$3,%lo(ext2);addiu $2,$2,%lo(ext)
  exit 0
  object 552
lw $2,%gp_rel(ext)($gp)
  msg p.s(2) : error: Error in binary constant, "lw $2,%gp_rel(ext)($gp)"
  exit 3
lw $2,ext($gp)
  exit 0
  object 512
jal ext+4
  exit 0
  object 500
