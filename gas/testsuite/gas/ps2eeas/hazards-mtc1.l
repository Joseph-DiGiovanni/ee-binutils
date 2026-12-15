lw $2,0($4);addu $3,$2,$2
  exit 0
  object 424
mtc1 $2,$f0;add.s $f1,$f0,$f0
  exit 0
  object 428
mtc1 $2,$f0;add.s $f1,$f2,$f2
  exit 0
  object 424
mtc1 $2,$f0;nop;add.s $f1,$f0,$f0
  exit 0
  object 428
lwc1 $f0,0($4);add.s $f1,$f0,$f0
  exit 0
  object 424
add.s $f0,$f1,$f2;add.s $f1,$f0,$f0
  exit 0
  object 424
add.s $f0,$f1,$f2;div.s $f1,$f0,$f0
  exit 0
  object 424
add.s $f0,$f1,$f2;div.s $f1,$f2,$f0
  exit 0
  object 424
add.s $f0,$f1,$f2;div.s $f1,$f2,$f3
  exit 0
  object 424
mul.s $f0,$f1,$f2;div.s $f1,$f0,$f3
  exit 0
  object 424
div.s $f0,$f1,$f2;div.s $f1,$f3,$f3
  exit 0
  object 424
div.s $f0,$f1,$f2;add.s $f1,$f0,$f3
  exit 0
  object 424
c.lt.s $f0,$f1;bc1f 1f;1:
  exit 0
  object 432
c.lt.s $f0,$f1;nop;bc1f 1f;1:
  exit 0
  object 432
mfc1 $2,$f0;addu $3,$2,$2
  exit 0
  object 424
mfhi $2;mult $3,$4
  exit 0
  object 424
mflo $2;mult $3,$4
  exit 0
  object 424
mflo $2;div $0,$3,$4
  exit 0
  object 424
mult $3,$4;mflo $2
  exit 0
  object 424
mtc0 $2,$12;addu $3,$3,$3
  exit 0
  object 424
cfc1 $2,$31;addu $3,$2,$2
  exit 0
  object 424
ctc1 $2,$31;addu $3,$2,$2
  exit 0
  object 424
addu $2,$3,$4;j $31
  exit 0
  object 428
lw $2,0($4);j $31
  exit 0
  object 428
mtc1 $2,$f0
  exit 0
  object 420
add.s $f0,$f1,$f2
  exit 0
  object 420
c.lt.s $f0,$f1
  exit 0
  object 420
mfhi $2
  exit 0
  object 420
mult $3,$4
  exit 0
  object 420
lw $2,0($4)
  exit 0
  object 420
mtc0 $2,$12
  exit 0
  object 420
