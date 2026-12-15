1:;nop;b 1b;nop
  exit 0
  object 444
1:;nop;beq $4,$5,1b;nop
  exit 0
  object 444
1:;nop;beql $4,$5,1b;nop
  exit 0
  object 444
1:;nop;bnel $4,$5,1b;nop
  exit 0
  object 444
1:;nop;bgez $4,1b;nop
  exit 0
  object 444
1:;nop;bltzal $4,1b;nop
  exit 0
  object 444
1:;nop;bal 1b;nop
  exit 0
  object 444
1:;nop;bc1f 1b;nop
  exit 0
  object 444
1:;nop;bc1tl 1b;nop
  exit 0
  object 444
1:;nop;bc0f 1b;nop
  exit 0
  object 444
1:;nop;bc2t 1b;nop
  exit 0
  object 444
1:;nop;j 1b;nop
  exit 0
  object 484
1:;nop;jal 1b;nop
  exit 0
  object 484
1:;nop;beqz $4,1b;nop
  exit 0
  object 444
1:;nop;bgt $4,$5,1b;nop
  exit 0
  object 444
1:;nop;beq $4,$5,1b+4;nop
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
1:;nop;beq $4,$5,1b-4;nop
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
1:;nop;beq $4,$5,foo;nop
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
1:;nop;beq $4,$5,.+4;nop
  exit 0
  object 428
foo:;nop;.section .t2,"ax";beq $4,$5,foo;nop
  msg Second pass... patching
  msg p.s(6) : error: Required relocation can't be represented in ELF format
  exit 3
.globl foo;foo:;nop;beq $4,$5,foo;nop
  exit 0
  object 464
nop;foo=.;nop;beq $4,$5,foo;nop
  exit 0
  object 468
1:;.word 0;beq $4,$5,1b;nop
  exit 0
  object 444
1:;.byte 0;.align 2;beq $4,$5,1b;nop
  exit 0
  object 444
1:;.space 8;beq $4,$5,1b;nop
  exit 0
  object 444
1:;.space 24;beq $4,$5,1b;nop
  exit 0
  object 448
1:;nop;nop;nop;nop;beq $4,$5,1b;nop
  exit 0
  object 444
1:;nop;nop;nop;nop;nop;beq $4,$5,1b;nop
  exit 0
  object 444
1:;.align 3;nop;beq $4,$5,1b;nop
  exit 0
  object 452
.set reorder;1:;nop;beq $4,$5,1b
  exit 0
  object 444
.set reorder;1:;nop;bc1t 1b
  exit 0
  object 444
.set reorder;1:;c.lt.s $f0,$f1;bc1t 1b
  exit 0
  object 444
