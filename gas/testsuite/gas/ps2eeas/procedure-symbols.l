.ent f;f:;nop;nop;.end f
  exit 0
  object 420
.globl f;.ent f;f:;nop;nop;.end f
  exit 0
  object 420
.ent f;f:;nop;nop
  msg p.s(6) : error: Missing .end directive at end of file, "nop"
  exit 3
f:;.ent f;nop;nop;.end f
  exit 0
  object 420
.ent f;nop;f:;nop;nop;.end f
  exit 0
  object 424
.ent f;f:;nop;nop;.end f;nop
  exit 0
  object 424
.ent f;f:;nop;nop;.end f;.align 3;g:;nop
  exit 0
  object 452
.ent f;f:;nop;nop;.end
  msg p.s(6) : error: Illegal name specified, ".end"
  msg p.s(7) : error: Missing .end directive at end of file, ".end"
  exit 3
.data;.type x,@object;.size x,4;x:;.word 1
  exit 0
  object 416
.data;.globl x;.type x,@object;.size x,8;x:;.word 1
  exit 0
  object 416
.data;.size x,8;x:;.word 1
  exit 0
  object 416
.data;.type x,@object;x:;.word 1
  exit 0
  object 416
.type x,@function;x:;nop
  exit 0
  object 416
.data;x:;.word 1;.type x,@object;.size x,4
  exit 0
  object 416
.data;.type x,@object;.size x,4
  exit 0
  object 348
.data;.globl x;.type x,@object;.size x,4
  exit 0
  object 348
.type x,@object;.size x,4;.globl x;.data;.word 1
  exit 0
  object 416
.data;.type x,object;.size x,4;x:;.word 1
  msg p.s(3) : error: Unrecognised type, ".type x,object"
  exit 3
.data;.type x,#object;.size x,4;x:;.word 1
  msg p.s(3) : error: Unrecognised type, ".type x,"
  exit 3
.data;.type x,@object;.size x,4*2;x:;.word 1
  exit 0
  object 416
.data;x:;.word 1;y:;.size x,y-x
  exit 0
  object 436
.data;.type x,@notype;x:;.word 1
  msg p.s(3) : error: Unrecognised type, ".type x,@notype"
  exit 3
