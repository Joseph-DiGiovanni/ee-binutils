mtc1 $2,$f0;.set noreorder;addu $3,$3,$3
  exit 0
  object 424
mtc1 $2,$f0;.set noreorder;add.s $f1,$f0,$f0
  exit 0
  object 428
mtc1 $2,$f0;.data;.word 0;.text;add.s $f1,$f0,$f0
  exit 0
  object 492
mtc1 $2,$f0;.section .t2,"ax";addu $3,$3,$3;.text;add.s $f1,$f0,$f0
  exit 0
  object 488
mtc1 $2,$f0;.section .t2,"ax";add.s $f1,$f0,$f0
  exit 0
  object 488
mtc1 $2,$f0;foo:;add.s $f1,$f0,$f0;.word foo
  exit 0
  object 508
mtc1 $2,$f0;.globl foo;foo:;add.s $f1,$f0,$f0
  exit 0
  object 448
c.lt.s $f0,$f1;foo:;bc1f 1f;1:;.word foo
  exit 0
  object 512
.set noreorder;c.lt.s $f0,$f1;foo:;bc1f 1f;nop;1:;.word foo
  exit 0
  object 512
c.lt.s $f0,$f1;.data;.word 0;.text;bc1f 1f;1:
  exit 0
  object 496
mtc1 $2,$f0;mfc1 $2,$f0
  exit 0
  object 428
mtc1 $2,$f0;mov.s $f1,$f0
  exit 0
  object 428
mtc1 $2,$f0;swc1 $f0,0($2)
  exit 0
  object 428
mtc1 $2,$f0;s.s $f0,0($2)
  exit 0
  object 428
mtc1 $2,$f0;sw $2,0($2)
  exit 0
  object 424
mtc1 $2,$f0;mtc1 $3,$f1;add.s $f2,$f0,$f1
  exit 0
  object 432
mtc1 $2,$f0;mtc1 $3,$f1;add.s $f2,$f1,$f0
  exit 0
  object 432
mtc1 $2,$f0;mtc1 $3,$f1;add.s $f2,$f0,$f0
  exit 0
  object 428
mtc1 $0,$f0;c.eq.s $f0,$f1;bc1t 1f;1:
  exit 0
  object 440
mtc1 $2,$f0;cvt.s.w $f0,$f0
  exit 0
  object 428
lwc1 $f0,0($2);mfc1 $2,$f0
  exit 0
  object 424
mtc1 $2,$f0;j $31
  exit 0
  object 428
mtc1 $2,$f0;beq $2,$3,1f;add.s $f1,$f0,$f0;1:
  exit 0
  object 432
.set noreorder;mtc1 $2,$f0;nop;.set reorder;add.s $f1,$f0,$f0
  exit 0
  object 428
ctc1 $2,$31;.set noreorder;nop;bc1f 1f;nop;1:
  exit 0
  object 436
ctc1 $2,$31;.set noreorder;bc1f 1f;nop;1:
  exit 0
  object 436
.set noreorder;ctc1 $2,$31;nop;bc1f 1f;nop;1:
  exit 0
  object 436
.set noreorder;c.lt.s $f0,$f1;bc1f 1f;nop;1:
  exit 0
  object 432
.set noreorder;mtc1 $2,$f0;add.s $f1,$f0,$f0
  exit 0
  object 424
dmtc1 $2,$f0;add.s $f1,$f0,$f0
  msg p.s(2) : error: Opcode not available for this processor, "dmtc1 $2,$f0"
  exit 3
mtc1 $2,$f0;madd.s $f1,$f0,$f2
  exit 0
  object 428
mtc1 $2,$f31;add.s $f1,$f31,$f2
  exit 0
  object 428
qmtc2 $2,$vf1;vadd.xyzw $vf2,$vf1,$vf1
  exit 0
  object 424
ctc2 $2,$vi1;vcallmsr $vi27
  exit 0
  object 424
mtc0 $2,$12;eret
  exit 0
  object 424
mtsa $2;qfsrv $2,$3,$4
  exit 0
  object 424
mthi $2;mfhi $3
  exit 0
  object 424
mtlo $2;mflo $3
  exit 0
  object 424
mult $2,$3;mflo $4
  exit 0
  object 424
mult1 $2,$3;mflo1 $4
  exit 0
  object 424
pmthi $2;pmfhi $3
  exit 0
  object 424
lw $2,0($3);jr $2
  exit 0
  object 428
