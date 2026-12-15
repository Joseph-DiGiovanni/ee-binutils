mtc1 $2,$f0;foo:;add.s $f1,$f0,$f0
  exit 0
  object 448
c.lt.s $f0,$f1;foo:;bc1f 1f;1:
  exit 0
  object 452
ctc1 $2,$31;foo:;bc1f 1f;1:
  exit 0
  object 456
foo:;div.s $f0,$f1,$f2
  exit 0
  object 448
beq $2,$3,1f;nop;foo:;div.s $f0,$f1,$f2;1:
  exit 0
  object 460
mtc1 $2,$f0;foo:;div.s $f1,$f0,$f0
  exit 0
  object 452
.set noreorder;beq $2,$3,1f;div.s $f0,$f1,$f2;1:
  msg p.s(4) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  exit 0
  object 424
.set noreorder;1:;beq $2,$3,1b;div.s $f0,$f1,$f2
  msg p.s(5) : warning: DIV related opcode used in branch delay slot - Automatic padding cannot take place, "div.s"
  exit 0
  object 444
.set noreorder;beq $2,$3,1f;nop;div.s $f0,$f1,$f2;1:;div.s $f0,$f1,$f2
  exit 0
  object 448
.set noreorder;1:;nop;foo:;div.s $f0,$f1,$f2
  exit 0
  object 452
beq $2,$3,1f;foo:;div.s $f0,$f1,$f2;1:
  exit 0
  object 456
div.s $f0,$f1,$f2;div.s $f0,$f1,$f2
  exit 0
  object 424
foo:;nop;.word 0;div.s $f0,$f1,$f2
  exit 0
  object 448
foo:;.align 3;div.s $f0,$f1,$f2
  exit 0
  object 452
.data;foo:;.text;div.s $f0,$f1,$f2
  exit 0
  object 448
nop;.data;foo:;.word 0;.text;div.s $f0,$f1,$f2
  exit 0
  object 512
nop;.section .t2,"ax";foo:;nop;.text;div.s $f0,$f1,$f2
  exit 0
  object 512
1:;bnel $2,$3,1b;div.s $f0,$f1,$f2
  exit 0
  object 456
