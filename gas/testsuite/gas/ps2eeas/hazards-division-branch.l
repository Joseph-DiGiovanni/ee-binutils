1:;bc1f 1b;sub.s $f0,$f1,$f0;div.s $f0,$f1,$f0
  exit 0
  object 456
1:;bc1f 1b;sub.s $f0,$f1,$f0;div.s $f2,$f1,$f3
  exit 0
  object 456
1:;bc1f 1b;div.s $f2,$f1,$f3
  exit 0
  object 456
1:;beq $2,$3,1b;div.s $f2,$f1,$f3
  exit 0
  object 456
1:;beq $2,$3,1b;addu $2,$3,$4;div.s $f2,$f1,$f3
  exit 0
  object 456
1:;beq $2,$3,1b;div $0,$2,$3
  exit 0
  object 448
1:;beq $2,$3,1b;addu $2,$3,$4;div $0,$2,$3
  exit 0
  object 452
1:;beq $2,$3,1b;addu $2,$3,$4;divu $0,$2,$3
  exit 0
  object 452
1:;beq $2,$3,1b;addu $2,$3,$4;div1 $0,$2,$3
  exit 0
  object 452
1:;beq $2,$3,1b;addu $2,$3,$4;sqrt.s $f0,$f1
  exit 0
  object 456
1:;beq $2,$3,1b;addu $2,$3,$4;rsqrt.s $f0,$f1,$f2
  exit 0
  object 456
1:;beq $2,$3,1b;addu $2,$3,$4;addu $2,$3,$4;div.s $f2,$f1,$f3
  exit 0
  object 456
1:;j 1b;addu $2,$3,$4;div.s $f2,$f1,$f3
  exit 0
  object 488
1:;jr $2;addu $2,$3,$4;div.s $f2,$f1,$f3
  exit 0
  object 432
addu $2,$3,$4;div.s $f2,$f1,$f3
  exit 0
  object 424
.set noreorder;1:;beq $2,$3,1b;addu $2,$3,$4;div.s $f2,$f1,$f3
  exit 0
  object 456
.set noreorder;1:;beq $2,$3,1b;nop;div $0,$2,$3
  exit 0
  object 448
.set noreorder;1:;beq $2,$3,1b;div $0,$2,$3;nop
  exit 0
  object 448
