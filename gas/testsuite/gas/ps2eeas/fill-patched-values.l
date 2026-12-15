.fill 2,1,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 2,2,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 2,8,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x100,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x1000,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x10000,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x100000,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x1000,16,x;x=3
  exit 0
  object 65952
.fill 1,4,x;x=3
  exit 0
  object 420
.fill 1,8,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 1,1,x;x=3
  exit 0
  object 420
.fill 2,4,x;x=3
  exit 0
  object 424
.fill 2,1,x;x=3
  exit 0
  object 420
.fill 0x10000,8,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x11,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x11,16,x;x=3
  exit 0
  object 688
.fill 0x12,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x12,16,x;x=3
  exit 0
  object 704
.fill 0x20,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x20,16,x;x=3
  exit 0
  object 928
.fill 0x80,16,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x80,16,x;x=3
  exit 0
  object 2464
.fill 0x11,16,x;x=-1
  exit 0
  object 688
.fill 0x11,16,x;x='abcdefghijklmnop'
  exit 0
  object 688
.fill 0x11,16,x;x=1.5
  exit 0
  object 688
.fill 0x11,16,x;x=0x123456789abcdef0123
  exit 0
  object 688
.fill 0x11,16,x;x=y
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x11,16,x+1;x=3
  exit 0
  object 688
.bss;.fill 0x11,16,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x11,16,x;x=0
  exit 0
  object 416
.bss;.fill 0x11,16,x
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x11,16,x;x=3;.fill 0x11,16,y
  msg Second pass... patching
  msg p.s(4) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.fill 0x41,4,x;x=3
  exit 0
  object 676
.bss;.fill 2,4,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 2,4,x;x=0
  exit 0
  object 416
.bss;.fill 2,4,x
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.bss;.fill 2,4,3
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.fill 0x41,4,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x41,4,x;x=0
  exit 0
  object 416
.bss;.fill 0x41,4,x
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.bss;.fill 0x40,4,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x41,4,3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x41,4,x;x=3;.fill 0x41,4,y;y=4
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  msg p.s(5) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x41,4,x;x=3;.fill 0x41,4,5
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  msg p.s(5) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x41,4,5;.fill 0x41,4,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  msg p.s(4) : error: Non zero data in bss section
  exit 3
.sbss;.fill 0x41,4,x;x=3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
.bss;.fill 0x41,4,x;x=0;.word 0
  exit 0
  object 416
.bss;.fill 0x41,4,x;.data;.word 0;x=3
  msg Second pass... patching
  msg p.s(3) : error: Non zero data in bss section
  exit 3
