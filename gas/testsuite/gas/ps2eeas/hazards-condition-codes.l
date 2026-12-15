c.lt.s $f0,$f1;addu $2,$2,$2;bc1f 1f;1:
  exit 0
  object 432
ctc1 $2,$31;addu $2,$2,$2;bc1f 1f;1:
  exit 0
  object 436
ctc1 $2,$31;addu $2,$2,$2;addu $2,$2,$2;bc1f 1f;1:
  exit 0
  object 436
ctc1 $2,$31;c.lt.s $f0,$f1;bc1f 1f;1:
  exit 0
  object 436
ctc1 $2,$31;nop;bc1f 1f;1:
  exit 0
  object 436
mtc1 $2,$f0;addu $2,$2,$2;add.s $f1,$f0,$f0
  exit 0
  object 428
mtc1 $2,$f0;add.s $f1,$f2,$f0
  exit 0
  object 428
mtc1 $2,$f0;madd.s $f1,$f2,$f0
  exit 0
  object 428
mtc1 $2,$f0;mov.s $f1,$f0
  exit 0
  object 428
mtc1 $2,$f0;cvt.w.s $f1,$f0
  exit 0
  object 428
mtc1 $2,$f0;c.lt.s $f1,$f0
  exit 0
  object 428
mtc1 $2,$f0;mtc1 $3,$f0
  exit 0
  object 424
mtc1 $2,$f0;lwc1 $f0,0($4)
  exit 0
  object 424
mtc1 $2,$f0;adda.s $f0,$f1
  exit 0
  object 428
mtc1 $2,$f0;madda.s $f1,$f0
  exit 0
  object 428
mtc1 $2,$f0;rsqrt.s $f1,$f2,$f0
  exit 0
  object 428
mtc1 $2,$f0;sqrt.s $f1,$f0
  exit 0
  object 428
mtc1 $2,$f0;div.s $f1,$f2,$f0
  exit 0
  object 428
mtc1 $2,$f0;max.s $f1,$f2,$f0
  exit 0
  object 428
mtc1 $2,$f0;add.s $f0,$f1,$f1
  exit 0
  object 424
mtc1 $2,$f1;add.s $f0,$f1,$f1
  exit 0
  object 428
mtc1 $2,$f0;li.s $f0,1.0
  exit 0
  object 428
li.s $f0,1.0;add.s $f1,$f0,$f0
  exit 0
  object 432
li.s $f0,0.0;add.s $f1,$f0,$f0
  exit 0
  object 428
l.s $f0,0($4);add.s $f1,$f0,$f0
  exit 0
  object 424
l.s $f0,x;add.s $f1,$f0,$f0
  exit 0
  object 508
li.s $f0,1.0;nop;add.s $f1,$f0,$f0
  exit 0
  object 432
mtc1 $2,$f0;.set noreorder;add.s $f1,$f0,$f0
  exit 0
  object 428
mtc1 $2,$f0;1:;add.s $f1,$f0,$f0
  exit 0
  object 428
mtc1 $2,$f0;.align 3;add.s $f1,$f0,$f0
  exit 0
  object 436
mtc1 $2,$f0;.word 0;add.s $f1,$f0,$f0
  exit 0
  object 432
.set noreorder;mtc1 $2,$f0;.set reorder;add.s $f1,$f0,$f0
  exit 0
  object 424
.set noreorder;c.lt.s $f0,$f1;.set reorder;bc1f 1f;1:
  exit 0
  object 432
c.lt.s $f0,$f1;.set noreorder;bc1f 1f;nop;1:
  exit 0
  object 432
c.lt.s $f0,$f1;bc1fl 1f;1:
  exit 0
  object 432
c.lt.s $f0,$f1;bc1t 1f;1:
  exit 0
  object 432
c.lt.s $f0,$f1;bc1tl 1f;1:
  exit 0
  object 432
c.lt.s $f0,$f1;cfc1 $2,$31
  exit 0
  object 424
ctc1 $2,$31;cfc1 $2,$31
  exit 0
  object 424
ctc1 $2,$31;add.s $f1,$f0,$f0
  exit 0
  object 424
ctc1 $2,$31;c.lt.s $f0,$f1
  exit 0
  object 424
