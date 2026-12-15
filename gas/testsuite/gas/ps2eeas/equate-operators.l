x=%lo(y)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=%hi(y)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=%lo(y);.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=%lo(y);lw $2,x($3)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=%lo(4)
  exit 0
  object 352
x=%hi(0x12345)
  exit 0
  object 352
x=%lo(y);y=4
  exit 0
  object 352
x=%lo(y);y=4;.word x
  exit 0
  object 420
x=%lo(y);y:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=%lo(y)+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=%lo(y+1)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=%lo(y)*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=%gp_rel(y)
  msg p.s(2) : error: Error in binary constant, "x=%gp_rel(y)"
  exit 3
x=%lo(4);.word x
  exit 0
  object 420
w=v+1;x=%lo(y)
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "w"
  exit 3
x=%lo(y);w=v+1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
.word x;x=%lo(y)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
x=%lo(x)
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y;x=3;.word x
  exit 0
  object 436
x=y+1;x=3;.word x
  exit 0
  object 436
x=%lo(y);x=3;.word x
  exit 0
  object 436
x=3;x=y;.word x
  exit 0
  object 492
x=y;x=z;.word x
  exit 0
  object 512
