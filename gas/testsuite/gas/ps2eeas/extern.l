.extern x
  exit 0
  object 368
.extern x,4
  exit 0
  object 368
.extern x,4;.word x
  exit 0
  object 492
.extern x,4;x:;nop
  msg p.s(3) : warning: Symbol x previously assumed to be in section .sbss, "x:"
  exit 0
  object 436
.extern x;x:;nop
  exit 0
  object 436
x:;nop;.extern x,4
  exit 0
  object 436
.extern x,4;.comm x,8
  exit 0
  object 368
.extern x,4;.extern x,8
  exit 0
  object 368
.extern x,4;.extern y,8
  exit 0
  object 388
.extern x, 4
  exit 0
  object 368
.extern x 4
  msg p.s(2) : error: Unexpected text at end of line, ".extern x 4"
  exit 3
.extern x,
  msg p.s(2) : error: Unexpected end of line in expression, ".extern x,"
  exit 3
.extern 4
  msg p.s(2) : error: Illegal name specified, ".extern 4"
  exit 3
.extern
  msg p.s(2) : error: Illegal name specified, ".extern"
  exit 3
.extern x,y
  msg p.s(2) : error: Constant integer expression required, ".extern x,y"
  exit 3
.extern x,-1
  exit 0
  object 368
.extern x,0x10
  exit 0
  object 368
.extern x,4+4
  exit 0
  object 368
.extern $x,4
  exit 0
  object 368
.extern x,4;.globl x
  exit 0
  object 368
.extern x,4;.weak x
  exit 0
  object 368
.weak x;.extern x,4
  exit 0
  object 368
.extern x,4;.size x,8
  exit 0
  object 368
.sdata;.globl c;c:;.word 1;.text;la $2,c($3)
  exit 0
  object 564
.sdata;c:;.word 1;.text;la $2,c($3)
  exit 0
  object 564
.extern c,4;.text;la $2,c($3)
  exit 0
  object 496
.sdata;.globl c;c:;.word 1;.text;lw $2,c ($3)
  exit 0
  object 576
.sdata;.globl c;c:;.word 1;.text;lw $2, c
  exit 0
  object 560
.sdata;.globl c;c:;.word 1;.text;lw $2,c 
  exit 0
  object 560
.sdata;.globl c;c:;.word 1;.text;lw $2,(c)
  exit 0
  object 560
.sdata;.globl c;c:;.word 1;.text;sw $0,c
  exit 0
  object 560
.sdata;.globl c;c:;.word 1;.text;sh $0,c
  exit 0
  object 560
