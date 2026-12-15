.fill 0x10000001,16,1
  exit 0
  object 432
.fill 0x10000002,16,0x12
  exit 0
  object 448
.fill 0x20000001,8,3
  exit 0
  object 424
.fill 0x40000001,4,5
  exit 0
  object 420
.fill 0x80000001,2,5
  msg p.s(2) : error: Out of memory, ".fill 0x80000001,2,5"
  exit 3
.fill 0x10000000,16,0;.word 1
  exit 0
  object 420
.bss;.fill 0x8000000,16,0
  exit 0
  object 416
.bss;.fill 0x7ffffff,16,0
  exit 0
  object 416
.bss;.fill 0x7ffffff,16,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x8000000,16,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.space 0x80000000
  exit 0
  object 416
.bss;.fill 0x10000001,16,0
  exit 0
  object 416
.bss;.fill 2,16,0
  exit 0
  object 416
.bss;.fill 2,4,0
  exit 0
  object 416
.bss;.fill 2,4,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.fill 0,4,1
  exit 0
  object 352
.fill 0
  exit 0
  object 352
.fill 0,16,0
  exit 0
  object 352
.data;.fill 0,1,0
  exit 0
  object 352
.data;.fill 0x20000000,8,1
  exit 0
  object 416
.fill -1,4,0
  msg p.s(2) : error: Out of memory, ".fill -1,4,0"
  exit 3
.sdata;.fill 0x10000000,16,0
  exit 0
  object 416
.bss;.fill 0,4,0
  exit 0
  object 352
.bss;.fill 0x10000000,16,0
  exit 0
  object 416
.section .foo;.fill 0,4,0
  exit 0
  object 352
.text;.fill 0,4,0;.data;.word 1
  exit 0
  object 420
.bss;.fill 1,16,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 2,16,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 0x1000,16,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x100000,4,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 1,4,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 2,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 4,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 0x100000,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.byte 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 4;.fill 1,4,1
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 1,4,1;.space 4
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 3,1,0;.fill 2,1,1
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 1,16,0x100000000
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 2,8,0x100000000
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 0x7ffffff,16,0;.fill 1,4,1
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 0x10000001,16,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x7ffffff,16,1;.byte 1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.byte 1;.fill 0x7ffffff,16,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.fill 2,4,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 2,4,x
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.bss;.space 8,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 8,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 16,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 16,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 32,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 32,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 64,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 64,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 100,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 100,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 128,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 128,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 255,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 255,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 256,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 256,1,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.space 257,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 257,1,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.space 512,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 512,1,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.space 1024,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 1024,1,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.space 4096,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 4096,1,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 64,4,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 16,16,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 17,16,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 128,2,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 129,2,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 32,8,1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 33,8,1
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
