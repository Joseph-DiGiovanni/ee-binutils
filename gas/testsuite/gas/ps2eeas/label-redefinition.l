x=x;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=y;y=x;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
x=y;y=x;y:
  msg p.s(4) : error: Label y multiply defined, "y:"
  exit 3
x=y;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=y+1;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=3;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=y*2;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=x+1;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=x;x=1
  exit 0
  object 352
x=x;.globl x;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
x=y;y:;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
x:;x=x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x:;x=3
  exit 0
  object 352
x=%lo(y);x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.set x,x;x:
  msg p.s(2) : error: Unrecognised option in .set directive, ".set x,x"
  exit 3
x=x;nop;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
x=x;x: nop
  msg p.s(3) : error: Label x multiply defined, "x: nop"
  exit 3
.equ x,3;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.equiv x,3;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x:;.equ x,3
  exit 0
  object 352
1:;1:
  exit 0
  object 352
x:;.comm x,4
  exit 0
  object 368
x:;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
.comm x,4;.comm x,4
  exit 0
  object 368
.comm x,4;x=3
  exit 0
  object 352
x=3;.comm x,4
  exit 0
  object 352
.globl x;x:;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
x:;nop;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.weak x;x:
  exit 0
  object 368
