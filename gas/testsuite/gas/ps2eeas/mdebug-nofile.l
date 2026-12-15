.stabs "x",128,0,0,0;f: nop
  exit 0
  object 772
f: nop;.stabs "x",128,0,0,0;g: nop
  exit 0
  object 812
.ent f;f: nop;.end f;g: nop
  exit 0
  object 868
nop;.ent f;nop;.end f;f: nop
  exit 0
  object 836
.ent f;f: nop;.globl f;.end f
  exit 0
  object 828
nop;.file 1 "x.c";f: nop
  exit 0
  object 704
.file 1 "x.c";jal x;.file 2 "y.c";x: nop
  exit 0
  object 856
.file 1 "x.c";.data;x: .word 0;.file 2 "y.c";.word 0;y: .word 0
  exit 0
  object 864
.globl f;.type f,@function;f: nop
  exit 0
  object 740
.file 1 "x.c";.globl f;.type f,@function;f: nop
  exit 0
  object 688
.file 1 "x.c";.comm c,4
  exit 0
  object 620
