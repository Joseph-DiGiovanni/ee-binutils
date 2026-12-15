.ent f;f: nop;nop;nop;.end f
  exit 0
  object 836
.ent f;f: nop;.set reorder;.set reorder;nop;.end f
  exit 0
  object 832
.ent f;f: nop;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;nop;.end f
  exit 0
  object 832
.ent f;f: nop;.space 80;nop;.end f
  exit 0
  object 912
.ent f;f: nop;.end f;.ent g;g: nop;nop;.end g
  exit 0
  object 960
nop;nop;.ent f;f: nop;.end f
  exit 0
  object 836
.ent f;.set reorder;f: nop;.end f
  exit 0
  object 828
.ent f;f: nop;nop;.set reorder;.end f;nop
  exit 0
  object 836
.ent f;f: dli $2,0x123456789abc;nop;.end f
  exit 0
  object 848
.ent f;f: .word 1;.end f
  exit 0
  object 828
.ent f;f:;.end f
  exit 0
  object 756
.ent f;f: nop;.p2align 4;nop;.end f
  exit 0
  object 860
.ent f;f: nop;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.set reorder;.space 80;.end f
  exit 0
  object 912
.ent f;nop;f: nop;.end f;nop
  exit 0
  object 836
.ent f;f: mtc1 $2,$f3;add.s $f3,$f3,$f4;.end f
  exit 0
  object 836
.ent f;f: nop;nop;.ent g;g: nop;.end g;nop;.end f
  msg p.s(5) : error: Missing .end directive for previous .ent, ".ent g"
  msg p.s(7) : error: .end name does not match preceding .ent name, ".end g"
  exit 3
.globl f;.ent f;f: nop;.end f
  exit 0
  object 828
