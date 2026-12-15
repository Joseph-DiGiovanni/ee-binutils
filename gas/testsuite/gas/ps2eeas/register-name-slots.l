lwc1 $vf1,4($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $vf1,4($3)"
  exit 3
add.s $f0,$vf1,$f2
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
mtc1 $2,$vf1
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $2,$vf1"
  exit 3
mov.s $vf1,$f2
  msg p.s(2) : error: Illegal addressing mode, "mov.s"
  exit 3
c.eq.s $vi1,$f2
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
swc1 $vi1,0($3)
  msg p.s(2) : error: Illegal addressing mode, "swc1 $vi1,0($3)"
  exit 3
add.s $vf0,$f1,$f2
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
mfc1 $2,$VF1
  msg p.s(2) : error: Illegal addressing mode, "mfc1 $2,$VF1"
  exit 3
lwc1 $vf31,0($3)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $vf31,0($3)"
  exit 3
addu $f1,$2,$3
  msg p.s(2) : error: Illegal addressing mode, "addu $f1,$2,$3"
  exit 3
addu $2,$f1,$3
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$f1,$3"
  exit 3
lw $f1,0($3)
  msg p.s(2) : error: Illegal addressing mode, "lw $f1,0($3)"
  exit 3
jr $f1
  msg p.s(2) : error: Illegal addressing mode, "jr $f1"
  exit 3
mult $f31,$3
  msg p.s(2) : error: Illegal addressing mode, "mult $f31,$3"
  exit 3
.size x,8;x=3
  exit 0
  object 368
x=3;.size x,8
  exit 0
  object 368
.type x,@object;x=3
  exit 0
  object 368
.type x,@function;x=3
  exit 0
  object 368
.weak x;x=3
  exit 0
  object 368
.extern x;x=3
  exit 0
  object 352
.extern x,4;x=3
  exit 0
  object 352
