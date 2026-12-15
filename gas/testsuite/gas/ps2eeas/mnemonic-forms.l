xor.ob $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "xor.ob $2,$3,$4"
  exit 3
xor.x $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "xor.x $2,$3,$4"
  exit 3
xor.ob $f2,$f4,$f6
  msg p.s(2) : error: Illegal addressing mode, "xor.ob $f2,$f4,$f6"
  exit 3
addu.ob $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "addu.ob $2,$3,$4"
  exit 3
addu.x $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "addu.x $2,$3,$4"
  exit 3
addu.x
  msg p.s(2) : error: Illegal addressing mode, "addu.x"
  exit 3
nop.x
  msg p.s(2) : error: Unexpected text at end of line, "nop.x"
  exit 3
nop.ob
  msg p.s(2) : error: Unexpected text at end of line, "nop.ob"
  exit 3
sll.ob $2,$3,4
  msg p.s(2) : error: Illegal addressing mode, "sll.ob $2,$3,4"
  exit 3
sll.x $2,$3,4
  msg p.s(2) : error: Illegal addressing mode, "sll.x $2,$3,4"
  exit 3
and.ob
  msg p.s(2) : error: Illegal addressing mode, "and.ob"
  exit 3
and.x
  msg p.s(2) : error: Illegal addressing mode, "and.x"
  exit 3
lw.x $2,0($3)
  msg p.s(2) : error: Illegal addressing mode, "lw.x $2,0($3)"
  exit 3
xor.s $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "xor.s $2,$3,$4"
  exit 3
xor.d $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "xor.d $2,$3,$4"
  exit 3
and.ob $2,$3,4
  msg p.s(2) : error: Illegal addressing mode, "and.ob $2,$3,4"
  exit 3
or.ob $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "or.ob $2,$3,$4"
  exit 3
foo.ob $2
  msg p.s(2) : error: Unrecognised opcode "foo", "foo.ob $2"
  exit 3
mul.ob $2,$3,$4
  msg p.s(2) : error: Illegal format specified, "mul.ob"
  exit 3
mul.x $2,$3,$4
  msg p.s(2) : error: Illegal format specified, "mul.x"
  exit 3
add.ob $f2,$f4,$f6
  msg p.s(2) : error: Illegal format specified, "add.ob"
  exit 3
add.ob $2,$3,$4
  msg p.s(2) : error: Illegal format specified, "add.ob"
  exit 3
sub.ob $2,$3,$4
  msg p.s(2) : error: Illegal format specified, "sub.ob"
  exit 3
max.ob $2,$3,$4
  msg p.s(2) : error: Illegal format specified, "max.ob"
  exit 3
min.ob $2,$3,$4
  msg p.s(2) : error: Illegal format specified, "min.ob"
  exit 3
alni.ob $2,$3,$4,1
  msg p.s(2) : error: Unrecognised opcode "alni", "alni.ob $2,$3,$4,1"
  exit 3
shfl.mixh.ob $f2,$f4,$f6
  msg p.s(2) : error: Unrecognised opcode "shfl", "shfl.mixh.ob $f2,$f4,$f6"
  exit 3
c.eq.ob $f2,$f4
  msg p.s(2) : error: Illegal format specified, "c.eq.ob"
  exit 3
pickf.ob $2,$3,$4
  msg p.s(2) : error: Unrecognised opcode "pickf", "pickf.ob $2,$3,$4"
  exit 3
xor.ob
  msg p.s(2) : error: Illegal addressing mode, "xor.ob"
  exit 3
xor.
  msg p.s(2) : error: Illegal addressing mode, "xor."
  exit 3
xor.ob.x $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "xor.ob.x $2,$3,$4"
  exit 3
j.x 1f;1:
  msg p.s(2) : error: Unexpected text at end of line, "j.x 1f"
  exit 3
beq.x $2,$3,1f;1:
  msg p.s(2) : error: Illegal addressing mode, "beq.x $2,$3,1f"
  exit 3
mfhi.x $2
  msg p.s(2) : error: Illegal addressing mode, "mfhi.x $2"
  exit 3
break.x
  msg p.s(2) : error: Operand must be a constant, "break.x"
  exit 3
lwc1 $5,8($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $5,8($2)"
  exit 3
swc1 $5,8($2)
  msg p.s(2) : error: Illegal addressing mode, "swc1 $5,8($2)"
  exit 3
lwc1 $0,8($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $0,8($2)"
  exit 3
lwc1 $31,8($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $31,8($2)"
  exit 3
lwc1 $sp,8($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1 $sp,8($2)"
  exit 3
l.s $5,8($2)
  msg p.s(2) : error: Illegal addressing mode, "l.s"
  exit 3
s.s $5,8($2)
  msg p.s(2) : error: Illegal addressing mode, "s.s"
  exit 3
mtc1 $2,$5
  exit 0
  object 420
mfc1 $2,$5
  exit 0
  object 420
ctc1 $2,$5
  exit 0
  object 420
cfc1 $2,$5
  exit 0
  object 420
add.s $5,$f2,$f4
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
add.s $f2,$5,$f4
  msg p.s(2) : error: Illegal addressing mode, "add.s"
  exit 3
mov.s $5,$f2
  msg p.s(2) : error: Illegal addressing mode, "mov.s"
  exit 3
cvt.s.w $5,$f2
  msg p.s(2) : error: Illegal addressing mode, "cvt.s.w"
  exit 3
c.eq.s $5,$f2
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
madd.s $f1,$5,$f2
  msg p.s(2) : error: Illegal addressing mode, "madd.s"
  exit 3
li.s $5,1.5
  exit 0
  object 420
lwc1 $f5,8($2)
  exit 0
  object 420
mtc1 $2,$f5
  exit 0
  object 420
mfpc $2,0
  exit 0
  object 420
mfpc $2,1
  exit 0
  object 420
mfpc $2,2
  msg p.s(2) : error: Illegal operand value, "mfpc $2,2"
  exit 3
mfpc $2,3
  msg p.s(2) : error: Illegal operand value, "mfpc $2,3"
  exit 3
mfpc $2,-1
  msg p.s(2) : error: Value out of range, "mfpc $2,-1"
  exit 3
mfps $2,0
  exit 0
  object 420
mfps $2,1
  exit 0
  object 420
mtpc $2,1
  exit 0
  object 420
mtps $2,0
  exit 0
  object 420
mtps $2,1
  exit 0
  object 420
mfpc $2
  msg p.s(2) : error: Illegal addressing mode, "mfpc $2"
  exit 3
mfps $2
  msg p.s(2) : error: Illegal addressing mode, "mfps $2"
  exit 3
mtpc $2
  msg p.s(2) : error: Illegal addressing mode, "mtpc $2"
  exit 3
mtps $2
  msg p.s(2) : error: Illegal addressing mode, "mtps $2"
  exit 3
mfpc $2,31
  msg p.s(2) : error: Illegal operand value, "mfpc $2,31"
  exit 3
rsqrt.s $f2,$f4
  exit 0
  object 420
rsqrt.s $f2,$f4,$f6
  exit 0
  object 420
sqrt.s $f2,$f4
  exit 0
  object 420
add.s $f2,$f4
  exit 0
  object 420
sub.s $f2,$f4
  exit 0
  object 420
mul.s $f2,$f4
  exit 0
  object 420
div.s $f2,$f4
  exit 0
  object 420
max.s $f2,$f4
  exit 0
  object 420
min.s $f2,$f4
  exit 0
  object 420
madd.s $f2,$f4
  exit 0
  object 420
msub.s $f2,$f4
  exit 0
  object 420
adda.s $f2
  msg p.s(2) : error: Illegal addressing mode, "adda.s"
  exit 3
mula.s $f2
  msg p.s(2) : error: Illegal addressing mode, "mula.s"
  exit 3
abs.s $f2
  msg p.s(2) : error: Illegal addressing mode, "abs.s"
  exit 3
neg.s $f2
  msg p.s(2) : error: Illegal addressing mode, "neg.s"
  exit 3
mov.s $f2
  msg p.s(2) : error: Illegal addressing mode, "mov.s"
  exit 3
rsqrt.s $f2
  msg p.s(2) : error: Illegal addressing mode, "rsqrt.s"
  exit 3
c.eq.s $fcc1,$f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.eq.s"
  exit 3
c.eq.s $fcc0,$f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.eq.s"
  exit 3
c.eq.s 1,$f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.eq.s"
  exit 3
c.eq.s 0,$f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.eq.s"
  exit 3
c.eq.s $f2,$f4,$f6
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
c.eq.s $2,$f2,$f4
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
c.eq.s x,$f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.eq.s"
  exit 3
c.eq.s $fcc1,$f2
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
c.eq.s $f2
  msg p.s(2) : error: Illegal addressing mode, "c.eq.s"
  exit 3
c.f.s 0,$f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.f.s"
  exit 3
c.lt.s $fcc7,$f2,$f4
  msg p.s(2) : error: Opcode not available for this processor, "c.lt.s"
  exit 3
bc1t $fcc1,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1t $fcc1,1f"
  exit 3
bc1t 1,1f;1:
  msg p.s(2) : error: Opcode not available for this processor, "bc1t 1,1f"
  exit 3
mfpc $2,32
  msg p.s(2) : error: Illegal operand value, "mfpc $2,32"
  exit 3
mfpc $2,0x10000
  msg p.s(2) : error: Illegal operand value, "mfpc $2,0x10000"
  exit 3
mfpc $2,0x80000000
  msg p.s(2) : error: Illegal operand value, "mfpc $2,0x80000000"
  exit 3
mfpc $2,-2
  msg p.s(2) : error: Value out of range, "mfpc $2,-2"
  exit 3
mfpc $2,1.5
  exit 0
  object 420
mfpc $2,'a'
  msg p.s(2) : error: Illegal operand value, "mfpc $2,'a'"
  exit 3
mfpc $2,%lo(1)
  exit 0
  object 420
mtps $2,2
  msg p.s(2) : error: Illegal operand value, "mtps $2,2"
  exit 3
mtps $2,-1
  msg p.s(2) : error: Value out of range, "mtps $2,-1"
  exit 3
mfpc $2,2;nop
  msg p.s(2) : error: Illegal operand value, "mfpc $2,2"
  exit 3
mfpc $2,(1)
  exit 0
  object 420
mfpc $2,1+1
  msg p.s(2) : error: Illegal operand value, "mfpc $2,1+1"
  exit 3
mfpc $2,4 x
  msg p.s(2) : error: Illegal operand value, "mfpc $2,4 x"
  exit 3
