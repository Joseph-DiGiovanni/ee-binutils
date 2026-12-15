div.x $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "div.x"
  exit 3
add.w $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "add.w"
  exit 3
sqrt.x $f1,$f2
  msg p.s(2) : error: Illegal format specified, "sqrt.x"
  exit 3
c.eq.x $f1,$f2
  msg p.s(2) : error: Illegal format specified, "c.eq.x"
  exit 3
mov.w $f1,$f2
  msg p.s(2) : error: Illegal format specified, "mov.w"
  exit 3
div.
  msg p.s(2) : error: Illegal format specified, "div."
  exit 3
add.
  msg p.s(2) : error: Illegal format specified, "add."
  exit 3
add.q $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "add.q"
  exit 3
add.l $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "add.l"
  exit 3
add.d.s $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "add.d.s"
  exit 3
abs.w $f1,$f2
  msg p.s(2) : error: Illegal format specified, "abs.w"
  exit 3
neg.x $f1,$f2
  msg p.s(2) : error: Illegal format specified, "neg.x"
  exit 3
cvt.s.x $f1,$f2
  msg p.s(2) : error: Illegal format specified, "cvt.s.x"
  exit 3
cvt.x.s $f1,$f2
  msg p.s(2) : error: Opcode not recognised, "cvt.x.s"
  exit 3
cvt.w.d $f1,$f2
  msg p.s(2) : error: Illegal format specified, "cvt.w.d"
  exit 3
cvt.d.w $f1,$f2
  msg p.s(2) : error: Opcode not available for this processor, "cvt.d.w"
  exit 3
cvt.s.l $f1,$f2
  msg p.s(2) : error: Illegal format specified, "cvt.s.l"
  exit 3
trunc.w.x $f1,$f2
  msg p.s(2) : error: Opcode not available for this processor, "trunc.w.x"
  exit 3
round.w.s $f1,$f2
  msg p.s(2) : error: Opcode not available for this processor, "round.w.s"
  exit 3
c.lt.w $f1,$f2
  msg p.s(2) : error: Illegal format specified, "c.lt.w"
  exit 3
c.foo.s $f1,$f2
  msg p.s(2) : error: Illegal condition code, "c.foo.s"
  exit 3
c.eq. $f1,$f2
  msg p.s(2) : error: Illegal format specified, "c.eq."
  exit 3
madd.x $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "madd.x"
  exit 3
madd.s $f1,$f2,$f3
  exit 0
  object 420
mul.x $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "mul.x"
  exit 3
sub.x $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "sub.x"
  exit 3
max.x $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "max.x"
  exit 3
min.w $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "min.w"
  exit 3
rsqrt.x $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "rsqrt.x"
  exit 3
adda.x $f1,$f2
  msg p.s(2) : error: Illegal format specified, "adda.x"
  exit 3
li.x $f1,1.5
  msg p.s(2) : error: Unrecognised opcode, "li.x"
  exit 3
l.x $f1,0($2)
  msg p.s(2) : error: Opcode not recognised, "l.x"
  exit 3
s.x $f1,0($2)
  msg p.s(2) : error: Opcode not recognised, "s.x"
  exit 3
mtc1.x $2,$f1
  msg p.s(2) : error: Illegal addressing mode, "mtc1.x $2,$f1"
  exit 3
lwc1.x $f1,0($2)
  msg p.s(2) : error: Illegal addressing mode, "lwc1.x $f1,0($2)"
  exit 3
foo.x $2
  msg p.s(2) : error: Unrecognised opcode "foo", "foo.x $2"
  exit 3
add.x $2,$3,$4
  msg p.s(2) : error: Illegal format specified, "add.x"
  exit 3
addu.s $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "addu.s $2,$3,$4"
  exit 3
b.x 1f
  msg p.s(2) : error: Unexpected text at end of line, "b.x 1f"
  exit 3
div.x
  msg p.s(2) : error: Illegal format specified, "div.x"
  exit 3
DIV.X $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "div.X"
  exit 3
div.S $f1,$f2,$f3
  exit 0
  object 420
div.x.s $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "div.x.s"
  exit 3
div.sx $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "div.sx"
  exit 3
div.ss $f1,$f2,$f3
  msg p.s(2) : error: Illegal format specified, "div.ss"
  exit 3
.set nomacro;teq $3,x
  exit 0
  object 436
.set nomacro;teq $3,5
  exit 0
  object 420
.set nomacro;teq $3,0x12345
  exit 0
  object 420
.set nomacro;tne $3,x
  exit 0
  object 436
.set nomacro;tge $3,x
  exit 0
  object 436
.set nomacro;tgeu $3,x
  exit 0
  object 436
.set nomacro;tlt $3,x
  exit 0
  object 436
.set nomacro;tltu $3,x
  exit 0
  object 436
.set nomacro;teq $3,x+4
  exit 0
  object 436
.set nomacro;teq $3,%lo(x)
  exit 0
  object 436
.set nomacro;teq $3,x;x=5
  exit 0
  object 420
.set nomacro;x=5;teq $3,x
  exit 0
  object 420
.set nomacro;teq $3,x;x:
  exit 0
  object 436
.set nomacro;teqi $3,x
  exit 0
  object 436
.set nomacro;tgei $3,x
  exit 0
  object 436
teq $3,x
  exit 0
  object 436
tne $3,x
  exit 0
  object 436
teq $3,x;x=5
  exit 0
  object 420
.set nomacro;b 1f;teq $3,x;1:
  exit 0
  object 440
.set nomacro;flush
  msg p.s(3) : error: Unrecognised opcode "flush", "flush"
  exit 3
.set nomacro;invalidate
  msg p.s(3) : error: Unrecognised opcode "invalidate", "invalidate"
  exit 3
.set nomacro;lcache
  msg p.s(3) : error: Unrecognised opcode "lcache", "lcache"
  exit 3
.set nomacro;scache
  msg p.s(3) : error: Unrecognised opcode "scache", "scache"
  exit 3
.set nomacro;flush $2
  msg p.s(3) : error: Unrecognised opcode "flush", "flush $2"
  exit 3
.set nomacro;lcache 0($2)
  msg p.s(3) : error: Unrecognised opcode "lcache", "lcache 0($2)"
  exit 3
.set nomacro;scache 0($2)
  msg p.s(3) : error: Unrecognised opcode "scache", "scache 0($2)"
  exit 3
.set nomacro;invalidate 0($2)
  msg p.s(3) : error: Unrecognised opcode "invalidate", "invalidate 0($2)"
  exit 3
.set nomacro;sync
  exit 0
  object 420
.set nomacro;cache 0,0($2)
  exit 0
  object 420
flush
  msg p.s(2) : error: Unrecognised opcode "flush", "flush"
  exit 3
invalidate
  msg p.s(2) : error: Unrecognised opcode "invalidate", "invalidate"
  exit 3
lcache
  msg p.s(2) : error: Unrecognised opcode "lcache", "lcache"
  exit 3
scache
  msg p.s(2) : error: Unrecognised opcode "scache", "scache"
  exit 3
flush $2
  msg p.s(2) : error: Unrecognised opcode "flush", "flush $2"
  exit 3
lcache 0($2)
  msg p.s(2) : error: Unrecognised opcode "lcache", "lcache 0($2)"
  exit 3
scache 0($2)
  msg p.s(2) : error: Unrecognised opcode "scache", "scache 0($2)"
  exit 3
invalidate 0($2)
  msg p.s(2) : error: Unrecognised opcode "invalidate", "invalidate 0($2)"
  exit 3
b 1f;flush;1:
  msg p.s(3) : error: Unrecognised opcode "flush", "flush"
  exit 3
b 1f;lcache 0($2);1:
  msg p.s(3) : error: Unrecognised opcode "lcache", "lcache 0($2)"
  exit 3
.set nomacro;.set macro;flush
  msg p.s(4) : error: Unrecognised opcode "flush", "flush"
  exit 3
