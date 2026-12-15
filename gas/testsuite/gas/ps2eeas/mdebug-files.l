L: nop;.stabs "",100,0,0,L;.stabs "",38,0,0,L;.stabs "",36,0,0,L;.stabs "",132,0,0,L;.stabs "",36,0,0,0;.stabs "",128,0,0,0;.stabs "",40,0,0,L
  exit 0
  object 812
a: nop;.file 2 "y.c";b: nop;jal c;.globl d;d: nop;.comm e,4;.ent f;f: nop;.end f;.globl g;.ent g;g: nop;.end g
  exit 0
  object 1288
a: nop;.file 2 "y.c";.globl a;.globl b;.file 3 "z.c";b: nop
  exit 0
  object 952
.file 2 "y.c";.stabs "s",128,0,0,0;.file 3 "z.c";.stabs "t",128,0,0,0
  exit 0
  object 840
.stabs "s",128,0,0,0;.file 2 "y.c";.stabs "t",128,0,0,0
  exit 0
  object 736
.ent f;f: nop;.file 2 "y.c";nop;.end f
  exit 0
  object 880
.ent f;f: nop;.end f;.file 2 "y.c";.ent g;g: nop;.end g
  exit 0
  object 1004
.type x,@function;x: nop
  exit 0
  object 688
.type x,@object;x: nop
  exit 0
  object 700
.data;.type x,@function;x: .word 0
  exit 0
  object 688
.size x,4;x: nop
  exit 0
  object 700
.globl f;.ent f;f: nop;.end f;.ent f;nop;.end f
  exit 0
  object 864
.ent f;nop;.end f
  exit 0
  object 772
.globl f;.ent f;nop;.end f
  exit 0
  object 772
.ent f;nop;.end f;f: nop
  exit 0
  object 776
.ent f;f: nop;.end f;.ent f;nop;.end f
  exit 0
  object 864
.ent 0;nop;.end 0
  msg p.s(3) : error: Illegal name specified, ".ent 0"
  msg p.s(5) : error: Illegal name specified, ".end 0"
  exit 3
.ent f,3;f: nop;.end f
  msg p.s(3) : error: Unexpected text at end of line, ".ent f,3"
  exit 3
.ent f;.data;f: .word 0;.text;.end f
  exit 0
  object 772
.ent f;f: nop;.end g
  msg p.s(5) : error: .end name does not match preceding .ent name, ".end g"
  msg p.s(6) : error: Missing .end directive at end of file, ".end g"
  exit 3
.ent f;f: nop;.end
  msg p.s(5) : error: Illegal name specified, ".end"
  msg p.s(6) : error: Missing .end directive at end of file, ".end"
  exit 3
.ent f;f: nop;.frame $sp,16,$31,5;.end f
  msg p.s(5) : error: Unexpected text at end of line, ".frame $sp,16,$31,5"
  exit 3
.ent f;f: nop;.frame $fp,16;.end f
  msg p.s(5) : error: Missing / misplaced comma, ".frame $fp,16"
  exit 3
.ent f;f: nop;.mask 1;.end f
  msg p.s(5) : error: Missing / misplaced comma, ".mask 1"
  exit 3
.frame $sp,16,$31;.mask 1,2
  msg p.s(3) : error: .frame without no corresponding .ent directive, ".frame $sp,16,$31"
  msg p.s(4) : error: .mask without no corresponding .ent directive, ".mask 1,2"
  exit 3
