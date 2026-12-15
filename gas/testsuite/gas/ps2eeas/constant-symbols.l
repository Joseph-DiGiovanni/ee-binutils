.lcomm x,4;x=3
  exit 0
  object 432
.lcomm x,4;x=3;.word x
  exit 0
  object 496
.lcomm x,4;.word x;x=3
  exit 0
  object 496
.lcomm x,4;x=y
  exit 0
  object 432
.lcomm x,4;x=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
.lcomm x,4;x=3;x=4
  exit 0
  object 432
.lcomm x,4;.set x,3
  msg p.s(3) : error: Unrecognised option in .set directive, ".set x,3"
  exit 3
.lcomm x,4;.equ x,3
  exit 0
  object 432
.lcomm x,8;x=0x12345678
  exit 0
  object 432
.lcomm x,4;x=3;.globl x
  exit 0
  object 432
.globl x;.lcomm x,4;x=3
  exit 0
  object 432
.lcomm x,4;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.lcomm x,4;x:;nop
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.lcomm x,4;.data;x:.word 0
  msg p.s(4) : error: Label x multiply defined, "x:.word 0"
  exit 3
.lcomm x,4;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
.lcomm x,4;.comm x,4
  exit 0
  object 432
.comm x,4;x=3
  exit 0
  object 352
.comm x,4;x=3;.word x
  exit 0
  object 420
.comm x,4;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.comm x,4;x=y
  exit 0
  object 368
x=3;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
x=3;.comm x,4
  exit 0
  object 352
x:;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
.lcomm x,4;x=3;la $2,x
  exit 0
  object 496
.lcomm x,4;.extern x;x=3
  exit 0
  object 432
.extern x,4;x=3
  exit 0
  object 352
.extern x;x=3
  exit 0
  object 352
.lcomm x,100;x=3
  exit 0
  object 432
.lcomm x,4;x=-1
  exit 0
  object 432
.lcomm x,4;x=3+y
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.lcomm x,4;.size x,8;x=3
  exit 0
  object 432
.lcomm x,4;x=3;.size x,8
  exit 0
  object 432
.lcomm x,4;.type x,@object;x=3
  exit 0
  object 432
.lcomm x,4;y=x;x=3
  exit 0
  object 432
.lcomm x,4;x=3;y=x
  exit 0
  object 432
.lcomm x,4;.lcomm y,4;x=y
  exit 0
  object 432
.bss;.lcomm x,4;x=3
  exit 0
  object 432
.lcomm x,4;.sdata;x=3
  exit 0
  object 432
.lcomm x,0;x=3
  exit 0
  object 416
