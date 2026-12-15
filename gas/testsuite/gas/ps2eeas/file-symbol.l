nop
  exit 0
  object 420
.file 1 "x.c";nop
  exit 0
  object 400
.file "y.c";nop
  msg p.s(2) : error: Decimal number expected, ".file "y.c""
  exit 3
.text;nop;.file 1 "x.c"
  exit 0
  object 400
.data;.word 1
  exit 0
  object 420
.rdata;.word 1
  exit 0
  object 420
.rodata;.word 1
  exit 0
  object 420
.sdata;.word 1
  exit 0
  object 420
.sbss;.word 0
  exit 0
  object 416
.bss;.word 0
  exit 0
  object 416
.section .bss;.space 4
  exit 0
  object 416
.section .sbss;.space 4
  exit 0
  object 416
.section .sdata;.word 1
  exit 0
  object 420
.section .rodata;.word 1
  exit 0
  object 420
.section .foo;.word 1
  exit 0
  object 420
.section .foo,"a";.word 1
  exit 0
  object 420
.section .foo,"aw";.word 1
  exit 0
  object 420
.section .foo,"ax";.word 1
  exit 0
  object 420
.section .foo,"w";.word 1
  exit 0
  object 420
.section .foo,"",@nobits;.word 0
  exit 0
  object 416
.section .foo,"aw",@nobits;.space 4
  exit 0
  object 416
.section .text.x;nop
  exit 0
  object 420
.section .data.x;nop
  exit 0
  object 420
.section .bss.x;nop
  exit 0
  object 420
.section .rodata.x;nop
  exit 0
  object 424
.section .ctors;.word 1
  exit 0
  object 420
.section .ctors,"aw";.word 1
  exit 0
  object 420
.section .vutext;.word 1
  exit 0
  object 420
.data;.word 1;.text;nop;.rdata;.word 1;.section .foo;.word 1;.bss;.space 4;.sdata;.word 1;.sbss;.space 4
  exit 0
  object 808
.section .foo;.word 1;.data;.word 1;.text;nop
  exit 0
  object 552
.comm c,4
  exit 0
  object 368
.comm c,16
  exit 0
  object 368
.comm c,4,16
  exit 0
  object 368
.lcomm c,4
  exit 0
  object 432
.lcomm c,16
  exit 0
  object 432
.globl x
  exit 0
  object 368
.globl x;.word x
  exit 0
  object 492
.extern x
  exit 0
  object 368
.extern x;.word x
  exit 0
  object 492
.weak x
  exit 0
  object 368
.weak x;.word x
  exit 0
  object 492
.weak x;x:;nop
  exit 0
  object 436
x=5
  exit 0
  object 352
x=5;.globl x
  exit 0
  object 368
.set x,5;.word x
  msg p.s(2) : error: Unrecognised option in .set directive, ".set x,5"
  exit 3
x=y;.word x
  exit 0
  object 492
x=y+4;.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x:;y=x+4;.word y
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.align 4;nop
  exit 0
  object 436
.align 3;nop;nop;nop
  exit 0
  object 436
.align 2;.byte 1
  exit 0
  object 420
.data;.align 4;.byte 1
  exit 0
  object 436
.bss;.align 4;.space 3
  exit 0
  object 416
.data;.byte 1
  exit 0
  object 416
.data;.half 1
  exit 0
  object 416
.data;.space 3
  exit 0
  object 416
.data;.align 3;.space 9
  exit 0
  object 436
.data;.byte 1;.word 2
  exit 0
  object 424
.data;.byte 1;.half 2;.dword 3
  exit 0
  object 436
.data;.byte 1;.float 1.0;.double 1.0
  exit 0
  object 436
.data;.ascii "a";.word 1
  exit 0
  object 424
.data;.asciz "abc";.word 1
  exit 0
  object 424
