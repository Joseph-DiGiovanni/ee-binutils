.ascii "A";.sbss;not $5;bc2f 1f
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 148
.ascii "A";.sbss;bc2f 1f
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 148
.ascii "A";bc2f 1f;.data;.word 2;.sbss;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 160
.ascii "A";.data;.word 2;.word %hi(x)*2;.rdata;.word 3;.sbss;.word 1
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 180
.ascii "A";.data;.word 2;.rdata;.word 3;.word %hi(x)*2;.sbss;.word 1
  msg Second pass... patching
  msg p.s(7) : error: Required relocation can't be represented in ELF format
  msg p.s(7) : error: Initialised data in bss section
  exit 3
  object 176
addu $2,$3,$4;.data;.word 2;.rdata;.word 3;.sbss;.word 1;.sdata;.word %hi(x)*2
  msg Second pass... patching
  msg p.s(10) : error: Required relocation can't be represented in ELF format
  msg p.s(10) : error: Initialised data in bss section
  exit 3
  object 200
x=1;.word 1;y: .word 1;.data;.word y;.sbss;.word 1;.sdata;.word %hi(z)*2
  msg Second pass... patching
  msg p.s(10) : error: Required relocation can't be represented in ELF format
  msg p.s(10) : error: Initialised data in bss section
  exit 3
  object 212
.word 1;.word x*y;.sbss;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 160
.word 1;.sbss;.word 1;.bss;.word 2
  msg Second pass... patching
  msg p.s(7) : error: Initialised data in bss section
  exit 3
  object 144
.word 1;.bss;.word 1;.sbss;.word 2
  msg Second pass... patching
  msg p.s(7) : error: Initialised data in bss section
  exit 3
  object 144
.word x;.data;.word y*2;.bss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 188
.word x*2;.data;.word y;.bss;.word 1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 176
.word x;.data;.word y;.bss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 200
.word x;.data;.word y;.sbss;.word x*3;.bss;.word 1
  msg Second pass... patching
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  msg p.s(6) : error: Initialised data in bss section
  exit 3
  object 216
.word 1;.data;.double x;.sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 160
.word 1;.data;.double 1.5;.sbss;.word 1;.double y
  msg Second pass... patching
  msg p.s(7) : error: Required relocation can't be represented in ELF format
  msg p.s(7) : error: Initialised data in bss section
  exit 3
  object 168
.word 1;.data;.fill 2,4,y;.sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Relocation patch cannot be represented in ELF file format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 160
.word 1;.data;.fill 2,4,y;y=3;.sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 152
.word 1;.rdata;.word 1b;.sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 176
1: .word 1;.data;.word 1b;.word 2b;.sbss;.word 1
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 188
.word 1;.section .foo;.word 2;.word x*2;.sbss;.word 1
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 160
.word 1;.section .foo;.word 2;.sbss;.word 1
  msg Second pass... patching
  msg p.s(7) : error: Initialised data in bss section
  exit 3
  object 144
.section .foo;.word 2;.word x*2;.text;.word 1;.sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 160
.word 1;.lit4;.word x*2;.sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 160
.word 1;.sdata;.word x*2;.lit8;.word 5;.sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 184
.word 1;.sbss;.word 1;.sdata;.word x*2
  msg Second pass... patching
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  msg p.s(6) : error: Initialised data in bss section
  exit 3
  object 160
.sbss;.word 1;.text;.word x*2
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 140
.sbss;.word 1;.bss;.double x
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 139
.sbss;.double x;.bss;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 139
.bss;.word 1;.sbss;.double x
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 139
.sbss;.word 1;.fill 2,4,x
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;.fill 2,4,x;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;.fill 2,4,x;.fill 1,4,y
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(5) : error: Initialised data in bss section
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 141
.sbss;.space 4;.fill 2,4,x
  msg Second pass... patching
  msg p.s(4) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.sbss;.word 1;.fill 0x20000,4,x
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;.fill 2,4,x;x=1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.fill 2,4,x;x=0
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.fill 2,4,x*2;x=0
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.fill 2,4,1.5*x
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.bss;.word 1;.fill 2,4,x
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 0;.fill 2,4,x
  msg Second pass... patching
  msg p.s(4) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.sbss;.byte 1;.fill 2,1,x
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.fill 2,4,x;.fill 2,4,y;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  msg p.s(4) : error: Relocation patch cannot be represented in ELF file format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 141
.sbss;.word 1;.space 4,x
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;.space 4,x;.word 2
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;.skip 4,x
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.word 1;.sbss;.word 1;.text;nop;bc2f 1f
  msg Second pass... patching
  msg p.s(7) : error: Required relocation can't be represented in ELF format
  msg p.s(7) : error: Initialised data in bss section
  exit 3
  object 144
.word 1;.sbss;.word 1;.data;.word 1f
  msg Second pass... patching
  msg p.s(6) : error: Initialised data in bss section
  exit 3
  object 176
.word 1;.data;.word 1f;.word 1;.sbss;.word 1;.bss;.word 3
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 196
.word 1;.data;.word x;.word 1;.sbss;.word 1;.text;.word y*2
  msg Second pass... patching
  msg p.s(9) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 176
.sbss;.double +1f,'ab'
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 127
.sbss;.double 1.5
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.double 1.5;nop
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.float 1.5;nop
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.double 1f;nop
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.double 1f
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.double x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.double x;nop
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.double 'ab'
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.double 'ab';nop
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.float x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.float 'ab'
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.float 1;.word 2
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.double 2
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.double x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.double x;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.space 4;.double x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.space 4;.double 1.5
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.bss;.double x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.bss;.double 1.5;.text;nop
  msg Second pass... patching
  msg p.s(6) : error: Initialised data in bss section
  exit 3
  object 128
.sbss;.double 0
  exit 0
  object 416
.sbss;.double 0.0;nop
  exit 0
  object 416
.sbss;.float 0;nop
  exit 0
  object 416
.sbss;.dword x
  exit 0
  object 488
.sbss;.dword 1.5
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.half x
  exit 0
  object 488
.sbss;.byte x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;li.d $f2,1.5
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;li.s $f2,x
  msg p.s(3) : error: Operand must be a constant, "li.s"
  exit 3
.sbss;.double x;.data;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.data;.word 1;.sbss;.double x;.text;nop;nop
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.double x,y
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.space 4;.double x;.space 4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
.sbss;.word 1;.double x;.space 4
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Initialised data in bss section
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.double x;.space 4;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;.float x;.word 2
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.fill 2,4,x;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;.space x;x=4
  msg p.s(4) : error: Constant integer expression required, ".space x"
  exit 3
.sbss;.word 1;.space 4,x;x=1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.space 4,x;x=0
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.double x;x=1.5
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word 1;.double x;x=0
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.double x;.word 1;x=0
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.double x;.word 1;x=2;nop
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 105
.sbss;.word x;.double y;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 141
.sbss;.double y;.word x;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 141
.sbss;.word 1;.double 1.5*x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 123
.sbss;.word 1;li.d $f2,x
  msg p.s(4) : error: Operand must be a constant, "li.d"
  exit 3
.sbss;.word 1;.double x;.text;nop;nop
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 148
.sbss;.word 1;.double x;.data;.word y
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 172
.bss;.double x;.sbss;.word 1
  msg Second pass... patching
  msg p.s(3) : error: Initialised data in bss section
  exit 3
  object 139
.sbss;.word 1;.double x;.bss;.word 2
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 139
.comm x,8;.type x,@function
  exit 0
  object 368
.type x,@function;.comm x,8
  exit 0
  object 368
.comm x,8;.type x,@notype
  msg p.s(3) : error: Unrecognised type, ".type x,@notype"
  exit 3
.comm x,8;.type x,@object
  exit 0
  object 368
.comm x,8;.type x,function
  msg p.s(3) : error: Unrecognised type, ".type x,function"
  exit 3
.comm x,8;.type x,@file
  msg p.s(3) : error: Unrecognised type, ".type x,@file"
  exit 3
.comm x,8;.type x,@section
  msg p.s(3) : error: Unrecognised type, ".type x,@section"
  exit 3
.comm x,8;.type x,@tls_object
  msg p.s(3) : error: Unrecognised type, ".type x,@tls_object"
  exit 3
.comm x,8;.type x,@gnu_indirect_function
  msg p.s(3) : error: Unrecognised type, ".type x,@gnu_indirect_function"
  exit 3
.comm x,8;.type x,@foo
  msg p.s(3) : error: Unrecognised type, ".type x,@foo"
  exit 3
.extern x,4;.type x,@function
  exit 0
  object 368
.type x,@function;.extern x,4
  exit 0
  object 368
.comm x,8;.type x,@function;.globl x
  exit 0
  object 368
.comm x,8;.type x,@function;.size x,4
  exit 0
  object 368
.comm x,8;.type x,@function;la $2,x
  exit 0
  object 492
.comm x,0;.type x,@function
  exit 0
  object 368
.comm x,8;.type x,@function;.lcomm x,4
  msg p.s(4) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
.lcomm x,4;.comm x,8;.type x,@function
  exit 0
  object 432
.comm x,8;.weak x;.type x,@function
  exit 0
  object 368
.comm x,8;.type x,@function;.type x,@object
  exit 0
  object 368
.comm x,8;.type x,@function;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
x:;.comm x,8;.type x,@function
  exit 0
  object 368
.comm x,8;.type x,@function;.word x
  exit 0
  object 492
.comm x,8;.type x,@function;.local x
  msg p.s(4) : error: Unrecognised opcode ".local", ".local x"
  exit 3
.local x;.comm x,8;.type x,@function
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x"
  exit 3
.comm x,8;.type x , @function
  exit 0
  object 368
.comm x,8;.type x,%function
  msg p.s(3) : error: Unrecognised type, ".type x,%function"
  exit 3
.comm x,8;.type x,STT_FUNC
  msg p.s(3) : error: Unrecognised type, ".type x,STT_FUNC"
  exit 3
.comm x,8;.type x,#function
  msg p.s(3) : error: Unrecognised type, ".type x,"
  exit 3
