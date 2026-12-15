nop;L: .stabs "",36,0,0,L;.align 3;nop
  exit 0
  object 744
nop;L: .globl x;.align 3;nop
  exit 0
  object 452
nop;L: .type L,@object;.align 3;nop
  exit 0
  object 428
nop;L: .stabn 192,0,0,L;.align 3;nop
  exit 0
  object 744
nop;L: .size L,4;.align 3;nop
  exit 0
  object 428
nop;L: .weak w;.align 3;nop
  exit 0
  object 452
nop;L: .set noreorder;.align 3;nop
  exit 0
  object 428
nop;L: .data;.text;.align 3;nop
  exit 0
  object 428
nop;L: .extern e;.align 3;nop
  exit 0
  object 452
nop;L: .comm c,4;.align 3;nop
  exit 0
  object 452
nop;L: .file 2 "y.c";.align 3;nop
  exit 0
  object 428
nop;L: .ent f;.align 3;f: nop;.end f
  exit 0
  object 452
nop;L: .frame $sp,0,$31;.align 3;nop
  msg p.s(4) : error: .frame without no corresponding .ent directive, "L: .frame $sp,0,$31"
  exit 3
nop;L: .livereg 1,2;.align 3;nop
  exit 0
  object 428
nop;L: X = 4;.align 3;nop
  msg p.s(4) : error: Unrecognised opcode "x", "L: x = 4"
  exit 3
.ent f;f: nop;j $31;.end f;$L: .stabs "",36,0,0,$L-f;.align 3;nop
  exit 0
  object 824
.ent f;f: nop;j $31;.end f;L: .stabs "",36,0,0,L-f;.align 3;nop
  exit 0
  object 880
.ent f;f: nop;j $31;.end f;L: .align 3;nop
  exit 0
  object 460
f: nop;j $31;L: .align 3;nop
  exit 0
  object 460
f: nop;j $31;nop;L: .align 3;nop
  exit 0
  object 460
.set noreorder;f: nop;j $31;nop;L: .align 3;nop
  exit 0
  object 460
f: nop;jal f;L: .align 3;nop
  exit 0
  object 516
f: nop;b f;L: .align 3;nop
  exit 0
  object 476
