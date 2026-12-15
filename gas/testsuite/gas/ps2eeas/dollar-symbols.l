$foo:;nop
  exit 0
  object 400
$L:;nop
  exit 0
  object 400
$Lx:;nop
  exit 0
  object 400
$l1:;nop
  exit 0
  object 400
L$1:;nop
  exit 0
  object 420
_$L1:;nop
  exit 0
  object 420
$L1:;.globl $L1;nop
  exit 0
  object 400
.globl $L1;nop
  exit 0
  object 420
.word $L9
  exit 0
  object 476
x=y
  exit 0
  object 348
x=y;.word 0
  exit 0
  object 416
.word ext-ext
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word f-g;f:;nop;g:
  exit 0
  object 440
b f;nop;f:
  exit 0
  object 424
f:;.size g,4
  exit 0
  object 368
.word 1f;1:
  exit 0
  object 456
$L1:;.word $L1;$L2:
  exit 0
  object 456
.data;$L1:;.text;la $2,$L1+4
  msg Second pass... patching
  msg p.s(5) : error: Relocation against the empty section .data
  exit 3
.globl x;x:;.word x;.text
  exit 0
  object 472
.word x;.globl x;x:
  exit 0
  object 472
.word x;x:;.globl x
  exit 0
  object 472
