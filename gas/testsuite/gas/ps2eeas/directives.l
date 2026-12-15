.file "y.c";nop
  msg p.s(2) : error: Decimal number expected, ".file "y.c""
  exit 3
.file x "y.c";nop
  msg p.s(2) : error: Decimal number expected, ".file x "y.c""
  exit 3
.file 1 y.c;nop
  exit 0
  object 652
.file 1,"y.c";nop
  exit 0
  object 652
.file 1x "y.c";nop
  exit 0
  object 656
.file 1;nop
  exit 0
  object 648
.file;nop
  msg p.s(2) : error: Decimal number expected, ".file"
  exit 3
.type x,@FUNCTION;x: nop
  exit 0
  object 740
.type x,@Object;x: nop
  exit 0
  object 740
.type x,%function;x: nop
  msg p.s(2) : error: Unrecognised type, ".type x,%function"
  exit 3
.type x,STT_FUNC;x: nop
  msg p.s(2) : error: Unrecognised type, ".type x,STT_FUNC"
  exit 3
.type x @function;x: nop
  msg p.s(2) : error: Missing / misplaced comma, ".type x @function"
  exit 3
.type x,@function junk;x: nop
  msg p.s(2) : error: Unrecognised type, ".type x,@function junk"
  exit 3
.type x;x: nop
  msg p.s(2) : error: Missing / misplaced comma, ".type x"
  exit 3
.type 1,@function;x: nop
  msg p.s(2) : error: Illegal name specified, ".type 1,@function"
  exit 3
.stabs "s" ,128,0,0,0
  msg p.s(2) : error: Missing / misplaced comma, ".stabs "s"
  exit 3
.stabs "s",128 ,0,0,0
  exit 0
  object 668
.stabs "s;t",128,0,0,0;nop
  exit 0
  object 736
.stabs "s;nop;nop
  msg p.s(5) : error: Unterminated string, ".stabs "snopnop"
  exit 3
.stabn "ab",68,0,5,L
  msg p.s(2) : error: Unsupported stabn type 6162, ".stabn "ab",68,0,5,L"
  exit 3
f: g: nop
  msg p.s(2) : error: Unrecognised opcode "g", "f: g: nop"
  exit 3
f: g:
  msg p.s(2) : error: Unrecognised opcode "g", "f: g:"
  exit 3
1: f: nop
  msg p.s(2) : error: Unrecognised opcode "f", "1: f: nop"
  exit 3
f: .L1: nop
  msg p.s(2) : error: Unrecognised opcode ".l1", "f: .l1: nop"
  exit 3
f: 1: nop
  msg p.s(2) : error: Unexpected text at end of line, "f: 1: nop"
  exit 3
.section .foo,"",@nobits;.word 0
  exit 0
  object 700
.section .foo,"w",@nobits;.space 4
  exit 0
  object 700
.section .foo,"x",@nobits;.word 0
  exit 0
  object 700
.section .foo,"",@progbits;.word 0
  exit 0
  object 704
.weak r;.comm r,4
  exit 0
  object 672
.weak r;.comm r,4;lw $2,r
  exit 0
  object 796
.comm r,4;.weak r
  exit 0
  object 672
.weak r;.lcomm r,4
  exit 0
  object 736
.globl r;.comm r,4;sw $3,r
  msg Second pass... patching
  msg p.s(4) : error: $gp relative relocation against the common symbol r
  exit 3
