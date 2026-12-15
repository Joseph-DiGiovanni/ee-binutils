.stabs "s",36,0,0,0;.stabs "s",38,0,0,5;.stabs "s",40,0,0,-1;.stabs "s",132,0,0,7
  exit 0
  object 656
L: nop;M: nop;.stabs "w",36,0,0,M-L
  exit 0
  object 788
$L: nop;$M: nop;.stabs "w",36,0,0,$M-$L
  exit 0
  object 688
L: nop;$M: nop;.stabs "w",36,0,0,$M-L
  exit 0
  object 736
.ent g;g: nop;.end g;M: .stabs "",36,0,0,M-g
  exit 0
  object 856
.ent g;g: nop;M: nop;.end g;.stabs "",36,0,0,M-g
  exit 0
  object 860
.globl g;g: nop;M: nop;.stabs "",36,0,0,M-g
  exit 0
  object 772
.ent g;g: nop;.end g;$M: .stabs "",36,0,0,$M-g
  exit 0
  object 804
.globl g;.ent g;g: nop;.end g;$M: .stabs "",36,0,0,$M-g
  exit 0
  object 804
.ent g;g: nop;.end g;.stabs "s",36,0,0,g
  exit 0
  object 804
.ent g;g: nop;.end g;.stabs "",36,0,0,g-g
  exit 0
  object 804
L: nop;.stabs "",36,0,0,L-L
  exit 0
  object 732
L: nop;M: nop;.stabs "w",100,0,0,M-L;.stabs "w",38,0,0,M-L;.stabs "w",40,0,0,M-L;.stabs "w",132,0,0,M-L
  exit 0
  object 828
.data;L: .word 0;M: .word 0;.stabs "w",38,0,0,M-L
  exit 0
  object 788
.data;L: .word 0;M: .word 0;.stabs "w",38,0,0,M;.stabs "w",38,0,0,L
  exit 0
  object 800
.section .bss;L: .space 4;.stabs "w",40,0,0,L;.sbss;M: .space 4;.stabs "w",40,0,0,M;.rdata;N: .word 0;.stabs "w",38,0,0,N;.sdata;O: .word 0;.stabs "w",38,0,0,O
  exit 0
  object 1116
.section .foo,"aw";L: .word 0;.stabs "w",38,0,0,L
  exit 0
  object 732
.comm c,4;.stabs "w",40,0,0,c
  msg Second pass... patching
  msg p.s(4) : error: Could not calculate value for stab record
  exit 3
.comm c,400;.stabs "w",40,0,0,c
  msg Second pass... patching
  msg p.s(4) : error: Could not calculate value for stab record
  exit 3
.globl e;.data;e: .word 0;.stabs "e",38,0,0,e
  exit 0
  object 720
.weak e;.data;e: .word 0;.stabs "e",38,0,0,e
  exit 0
  object 720
.extern e,4;.stabs "e",38,0,0,e
  msg Second pass... patching
  msg p.s(4) : error: Could not calculate value for stab record
  exit 3
X = 5;.stabs "e",38,0,0,X
  exit 0
  object 616
X = L;L: nop;.stabs "e",38,0,0,X
  msg Second pass... patching
  msg p.s(6) : error: Symbol X, set to another symbol, cannot be written to .mdebug
  exit 3
.stabs "e",38,0,0,L;.set noreorder;L: nop
  exit 0
  object 732
.data;L: .word 0;.stabs "e",38,0,0,L;.text;.stabs "e",38,0,0,L
  exit 0
  object 748
