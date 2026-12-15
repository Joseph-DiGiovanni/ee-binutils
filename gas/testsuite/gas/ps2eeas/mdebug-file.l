f: nop
  exit 0
  object 700
x: nop;.stabs "x",128,0,0,0
  exit 0
  object 732
.stabs "a",128,0,0,0;.stabs "a",128,0,0,0;.stabn 192,0,0,0
  msg p.s(5) : error: Illegal name specified, ".stabn 192,0,0,0"
  exit 3
.stabs "s",100,0,0,L;L: nop;.stabs "u",36,0,0,u;.stabs "v",36,0,0,L+4;.stabs "w",36,0,0,L-M;M: nop
  msg Second pass... patching
  msg p.s(6) : error: Could not calculate value for stab record
  exit 3
.globl g;.ent g;g: nop;.end g;.stabs "g:F1",36,0,1,g
  exit 0
  object 808
L: nop;.stabn 68,0,5,L;.ent g;g: nop;M: .stabn 68,0,7,M;nop;.end g
  exit 0
  object 928
.data;d: .word 0;.globl e;e: .word 0;.sdata;s: .word 0;.section .bss;b: .space 4;.sbss;c: .space 4;.rdata;r: .word 0;.comm m,4;.comm n,100;.extern q,4;.extern t;.weak w;w: .word 0;.weak z;.text;lw $2,q;jal t
  exit 0
  object 1556
.data;.stabs "d:S1",38,0,1,d;d: .word 0;.stabs "e:G1",32,0,1,e;.stabs "b:V1",40,0,1,b;.section .bss;b: .space 4;.globl e;e: .space 4;.stabs "c:V1",40,0,1,c;.comm c,4
  msg p.s(6) : error: Constant integer expression required, ".stabs "e:G1"
  exit 3
.ent g;.frame $sp,16,$31;.mask 0x80000000,-8;.fmask 0x00000003,-4;g: nop;.end g
  exit 0
  object 772
.globl g;.ent g;g: nop;.end g;.ent h;h: nop;.end h;.globl k;k: nop
  exit 0
  object 940
.ent g;g: nop;.ent h;h: nop;.end h;.end g
  msg p.s(5) : error: Missing .end directive for previous .ent, ".ent h"
  msg p.s(7) : error: .end name does not match preceding .ent name, ".end h"
  exit 3
.ent g;g: nop
  msg p.s(5) : error: Missing .end directive at end of file, "g: nop"
  exit 3
.end g
  msg p.s(3) : error: .end with no corresponding .ent, ".end g"
  exit 3
.aent g;g: nop
  msg p.s(3) : error: Unrecognised opcode ".aent", ".aent g"
  exit 3
.ent g;.aent g2;g: nop;g2: nop;.end g
  msg p.s(4) : error: Unrecognised opcode ".aent", ".aent g2"
  exit 3
.file 2 "y.c";y: nop
  exit 0
  object 804
.file 1 "x.c";y: nop
  exit 0
  object 804
nop;.stabn 68,0,3,0
  msg p.s(4) : error: Illegal name specified, ".stabn 68,0,3,0"
  exit 3
x.1: nop;$y: nop;.stabs "x.1",128,0,0,0
  exit 0
  object 744
.stabs "q",128,0,0,99999;.stabs "r",128,0,0,-1;.stabs "zz",128,0,0,0x12345678
  exit 0
  object 644
.stabs "n",128,0,0,L;.stabs "n2",128,0,0,L+8;.data;L: .word 0
  msg p.s(3) : error: Constant integer expression required, ".stabs "n"
  msg p.s(4) : error: Constant integer expression required, ".stabs "n2"
  exit 3
