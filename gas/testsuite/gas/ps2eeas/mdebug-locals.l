a: nop;.globl a
  exit 0
  object 688
a: nop;.weak a
  exit 0
  object 688
jal x;y: nop;x: nop
  exit 0
  object 820
.globl x;jal x;y: nop;x: nop
  exit 0
  object 804
.ent f;nop;f: nop;.end f
  exit 0
  object 776
.ent f;nop;nop;.end f;f: nop
  exit 0
  object 780
nop;f: nop;nop;.ent f;nop;.end f
  exit 0
  object 784
x: nop;.type x,@function
  exit 0
  object 688
x: nop;.type x,@object;.type x,@function
  exit 0
  object 688
X = 5;Y = X+1;x: nop
  exit 0
  object 700
.data;x: .word 0;.size x,4;.type x,@object
  exit 0
  object 700
.extern x;x: nop
  exit 0
  object 700
.comm x,4;y: nop
  exit 0
  object 736
.lcomm x,4;y: nop
  exit 0
  object 812
.data;x: .space 4;.globl x
  exit 0
  object 688
.ent f;f: nop;.end f;.globl f
  exit 0
  object 772
.ent f;f: nop;.end f;.weak f
  exit 0
  object 772
.weak f;.ent f;f: nop;.end f
  exit 0
  object 772
.globl f;f: nop;.ent f;nop;.end f
  exit 0
  object 776
.ent f;f: nop;.end f;.ent g;g: nop;.end g;.ent h;h: nop;.end h;.ent i;i: nop;.end i
  exit 0
  object 1152
