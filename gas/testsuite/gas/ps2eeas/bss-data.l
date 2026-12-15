.bss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.word 0;.word 1
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.section .bss;.space 4;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 4;.word 1;.space 4
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.word 1;.lcomm x,4
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 139
.lcomm x,4;.bss;.byte 1
  msg Second pass... patching
  msg p.s(2) : error: Initialised data in bss section
  exit 3
  object 139
.data;.space 0
  exit 0
  object 416
.bss;.space 0
  exit 0
  object 416
.section .foo,"aw",@nobits;.word 0
  exit 0
  object 416
.section .foo,"aw",@nobits;.word x
  exit 0
  object 488
.data;.word 1;.bss;.word 1;.sdata;.word 2
  msg Second pass... patching
  msg p.s(8) : error: Initialised data in bss section
  exit 3
  object 148
nop;.bss;.byte 1;.text;bogus
  msg p.s(6) : error: Unrecognised opcode "bogus", "bogus"
  exit 3
.lcomm x,1;.lcomm y,4;.lcomm z,2
  exit 0
  object 468
