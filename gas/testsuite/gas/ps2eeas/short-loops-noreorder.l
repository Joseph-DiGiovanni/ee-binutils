1:;nop;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;jal x;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 516
1:;j 2f;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 500
1:;jr $2;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;jalr $2;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;beq $2,$3,2f;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;bc1f 2f;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;bgez $2,2f;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;beql $2,$3,2f;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;syscall;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;break;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;eret;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;bc0f 2f;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;bc2f 2f;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;mfc1 $2,$f0;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;c.lt.s $f0,$f1;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;cfc1 $2,$31;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;ctc1 $2,$31;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;mtc1 $2,$f0;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;qmfc2 $2,$vf1;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;cfc2 $2,$vi1;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;ctc2 $2,$vi1;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;qmtc2 $2,$vf1;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;vnop;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;.word 0x08000000;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;.word 0x10000000;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;mfc0 $2,$12;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
1:;mtc0 $2,$12;nop;bne $4,$5,1b;nop;2:
  exit 0
  object 444
