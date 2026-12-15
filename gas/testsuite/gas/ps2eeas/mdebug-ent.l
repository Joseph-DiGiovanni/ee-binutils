.bgnb 1
  msg p.s(3) : error: Unrecognised opcode ".bgnb", ".bgnb 1"
  exit 3
.endb 1
  msg p.s(3) : error: Unrecognised opcode ".endb", ".endb 1"
  exit 3
.loc 1 2
  msg p.s(3) : error: Unrecognised opcode ".loc", ".loc 1 2"
  exit 3
.verstamp 1 2
  msg p.s(3) : error: Unrecognised opcode ".verstamp", ".verstamp 1 2"
  exit 3
.livereg 1,2
  exit 0
  object 332
.data;.ent f;f: .word 0;.end f
  exit 0
  object 416
.ent f;f: nop;.data;.end f
  exit 0
  object 416
.ent f;f: nop;.end f,3
  msg p.s(5) : error: Unexpected text at end of line, ".end f,3"
  exit 3
.ent f;f: nop;.end f g
  msg p.s(5) : error: Unexpected text at end of line, ".end f g"
  exit 3
.ent f;f: nop;.fmask 1,2,3;.end f
  msg p.s(5) : error: Unexpected text at end of line, ".fmask 1,2,3"
  exit 3
.fmask 1,2
  msg p.s(3) : error: .fmask without no corresponding .ent directive, ".fmask 1,2"
  exit 3
.ent f;f: nop;.frame $sp,16,$31;.frame $sp,32,$31;.end f
  exit 0
  object 416
.ent f;f: nop;.frame $40,16,$31;.end f
  msg p.s(5) : error: Register required, ".frame $40,16,$31"
  exit 3
.ent f;f: nop;.frame sp,16,$31;.end f
  msg p.s(5) : error: Register required, ".frame sp,16,$31"
  exit 3
.ent f;f: nop;.frame $sp,x,$31;.end f
  msg p.s(5) : error: Constant integer expression required, ".frame $sp,x,$31"
  exit 3
.ent f;f: nop;.mask x,2;.end f
  msg p.s(5) : error: Constant integer expression required, ".mask x,2"
  exit 3
.ent  f;f: nop;.end  f
  exit 0
  object 416
.ent f ;f: nop;.end f 
  exit 0
  object 416
.ent f;f: nop
  msg p.s(5) : error: Missing .end directive at end of file, "f: nop"
  exit 3
.end f
  msg p.s(3) : error: .end with no corresponding .ent, ".end f"
  exit 3
