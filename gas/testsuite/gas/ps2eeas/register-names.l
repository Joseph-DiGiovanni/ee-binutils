addu $zero,$at,$v0
  msg p.s(2) : warning: Use of AT register, "addu $zero,$at,$v0"
  exit 0
  object 420
addu $v1,$a0,$a1
  exit 0
  object 420
addu $a2,$a3,$t0
  exit 0
  object 420
addu $t1,$t2,$t3
  exit 0
  object 420
addu $t4,$t5,$t6
  exit 0
  object 420
addu $t7,$s0,$s1
  exit 0
  object 420
addu $s2,$s3,$s4
  exit 0
  object 420
addu $s5,$s6,$s7
  exit 0
  object 420
addu $t8,$t9,$k0
  exit 0
  object 420
addu $k1,$gp,$sp
  exit 0
  object 420
addu $fp,$s8,$ra
  exit 0
  object 420
addu $kt0,$kt1,$31
  msg p.s(2) : error: Illegal addressing mode, "addu $kt0,$kt1,$31"
  exit 3
addu $A0,$V0,$SP
  msg p.s(2) : error: Illegal addressing mode, "addu $A0,$V0,$SP"
  exit 3
addu a0,a1,a2
  msg p.s(2) : error: Illegal addressing mode, "addu a0,a1,a2"
  exit 3
addu $r4,$r5,$r6
  msg p.s(2) : error: Illegal addressing mode, "addu $r4,$r5,$r6"
  exit 3
addu $4,$5,$a8
  exit 0
  object 512
lw $2,0($sp)
  exit 0
  object 420
lwc1 $f0,0($a0)
  exit 0
  object 420
add.s $f0,$f1,$f31
  exit 0
  object 420
mfc0 $2,$12
  exit 0
  object 420
mfc0 $a0,$12
  exit 0
  object 420
lw $2,($sp)
  exit 0
  object 420
lw $2,4 ( $sp )
  exit 0
  object 420
.set noat;addu $1,$at,$1
  exit 0
  object 420
