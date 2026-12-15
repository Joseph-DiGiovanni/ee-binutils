.data;.space -1,5
  msg p.s(3) : error: Out of memory, ".space -1,5"
  exit 3
.data;.space -2,0
  msg p.s(3) : error: Out of memory, ".space -2,0"
  exit 3
.data;.space 0x80000000,5
  msg p.s(3) : error: Out of memory, ".space 0x80000000,5"
  exit 3
.bss;.space -1
  exit 0
  object 416
.sbss;.space -2
  exit 0
  object 416
.lcomm x,4;.bss;.space -1
  exit 0
  object 492
.section .foo,"aw",@nobits;.space -1
  exit 0
  object 416
.bss;.space 0x80000000
  exit 0
  object 416
nor $2,$3,4
  exit 0
  object 424
xor $2,$3,r
  exit 0
  object 508
.data;.space -1
  msg Second pass... patching
  msg p.s(3) : error: Error writing output file. Disk full?
  exit 3
.space -1
  msg Second pass... patching
  msg p.s(2) : error: Error writing output file. Disk full?
  exit 3
.sdata;.space -1
  msg Second pass... patching
  msg p.s(3) : error: Error writing output file. Disk full?
  exit 3
.data;.space 0x80000000;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Error writing output file. Disk full?
  exit 3
nop;.data;.space -2;.text;nop
  msg Second pass... patching
  msg p.s(4) : error: Error writing output file. Disk full?
  exit 3
