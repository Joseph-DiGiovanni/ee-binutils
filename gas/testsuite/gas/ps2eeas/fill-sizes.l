.fill 2
  exit 0
  object 420
.fill 2,1
  exit 0
  object 420
.fill 2,2,0x1234
  exit 0
  object 420
.fill 2,4,0x12345678
  exit 0
  object 424
.fill 2,8,0x12345678
  exit 0
  object 432
.fill 2,3,0x123456
  msg p.s(2) : error: Fill size 3 not supported, ".fill 2,3,0x123456"
  exit 3
.fill 2,9,1
  msg p.s(2) : error: Fill size 9 not supported, ".fill 2,9,1"
  exit 3
.fill 0,1,1
  exit 0
  object 352
.fill 2,-1,1
  msg p.s(2) : error: Fill size -1 not supported, ".fill 2,-1,1"
  exit 3
.fill 2,1,300
  msg p.s(2) : error: Value out of range, ".fill 2,1,300"
  exit 3
.fill 2,1,-1
  exit 0
  object 420
.fill 2,1,-129
  msg p.s(2) : error: Value out of range, ".fill 2,1,-129"
  exit 3
.fill 2,2,70000
  msg p.s(2) : error: Value out of range, ".fill 2,2,70000"
  exit 3
.fill 1,1,1;.word 0
  exit 0
  object 424
.fill x,1,1;x=3
  msg p.s(2) : error: Constant integer expression required, ".fill x,1,1"
  exit 3
.fill 2,x,1;x=3
  msg p.s(2) : error: Constant integer expression required, ".fill 2,x,1"
  exit 3
.fill 2,1,x;x=3
  exit 0
  object 420
.fill 2,1,u
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.space 2,u
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.space 2,x;x=3
  exit 0
  object 420
.space 2,x;x=300
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.fill 2,1,1.5
  exit 0
  object 420
.fill 1.5,1,1
  msg p.s(2) : error: Constant integer expression required, ".fill 1.5,1,1"
  exit 3
.fill 2,1,'a'
  exit 0
  object 420
.fill 2,1,x;x=3.5
  exit 0
  object 420
.space 2,x;x=3.5
  exit 0
  object 420
.space 2,x;x=-3
  exit 0
  object 420
.fill 2,2,x;x=-3
  exit 0
  object 420
.fill 2,1,x;x=-3
  exit 0
  object 420
.fill 2,16,1
  exit 0
  object 448
.fill 3,16,0x1234
  exit 0
  object 464
.fill 2,16,-1
  exit 0
  object 448
.fill 2,16
  exit 0
  object 448
.fill 2,16,'abcdefghijklmnop'
  exit 0
  object 448
.fill 2,16,0x123456789abcdef0
  exit 0
  object 448
.fill 4,16,1.5
  exit 0
  object 480
.fill -1,16,1
  msg p.s(2) : error: Out of memory, ".fill -1,16,1"
  exit 3
.fill 5,16,7;.word 1
  exit 0
  object 500
.data;.fill 3,16,2
  exit 0
  object 464
.byte 1;.fill 2,16,1
  exit 0
  object 452
.fill 2,16,1/0
  msg p.s(2) : error: Division by zero, ".fill 2,16,1/0"
  exit 3
.fill 2,16,1 x
  msg p.s(2) : error: Unexpected text at end of line, ".fill 2,16,1 x"
  exit 3
