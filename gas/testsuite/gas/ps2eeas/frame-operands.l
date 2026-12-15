.frame $sp,8,$31
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $sp,8,$31"
  exit 3
.frame
  msg p.s(2) : error: Unexpected end of line in expression, ".frame"
  exit 3
.frame 8
  msg p.s(2) : error: Register required, ".frame 8"
  exit 3
.frame x
  msg p.s(2) : error: Register required, ".frame x"
  exit 3
.frame $sp
  msg p.s(2) : error: Missing / misplaced comma, ".frame $sp"
  exit 3
.frame $sp,
  msg p.s(2) : error: Unexpected end of line in expression, ".frame $sp,"
  exit 3
.frame $sp,8
  msg p.s(2) : error: Missing / misplaced comma, ".frame $sp,8"
  exit 3
.frame $sp,8,
  msg p.s(2) : error: Unexpected end of line in expression, ".frame $sp,8,"
  exit 3
.frame $sp,8,$31,4
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $sp,8,$31,4"
  exit 3
.frame sp,8,$31
  msg p.s(2) : error: Register required, ".frame sp,8,$31"
  exit 3
.frame $29,8,$31
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $29,8,$31"
  exit 3
.frame $sp,x,$31
  msg p.s(2) : error: Constant integer expression required, ".frame $sp,x,$31"
  exit 3
.frame $sp,8,31
  msg p.s(2) : error: Register required, ".frame $sp,8,31"
  exit 3
.frame $sp,8,ra
  msg p.s(2) : error: Register required, ".frame $sp,8,ra"
  exit 3
.frame $f0,8,$31
  msg p.s(2) : error: Illegal frame register specified, ".frame $f0,8,$31"
  exit 3
.frame $vf1,8,$31
  msg p.s(2) : error: Register required, ".frame $vf1,8,$31"
  exit 3
.frame 1,2,3
  msg p.s(2) : error: Register required, ".frame 1,2,3"
  exit 3
.frame $sp 8 $31
  msg p.s(2) : error: Missing / misplaced comma, ".frame $sp 8 $31"
  exit 3
.frame $sp,8,$31 x
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $sp,8,$31 x"
  exit 3
.frame $sp,1/0,$31
  msg p.s(2) : error: Division by zero, ".frame $sp,1/0,$31"
  exit 3
.frame ,8,$31
  msg p.s(2) : error: Syntax error in expression, ".frame ,8,$31"
  exit 3
.frame $32,8,$31
  msg p.s(2) : error: Register required, ".frame $32,8,$31"
  exit 3
.frame $sp,8,$32
  msg p.s(2) : error: Register required, ".frame $sp,8,$32"
  exit 3
.frame $fp,8,$31
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $fp,8,$31"
  exit 3
.frame $sp,8,$0
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $sp,8,$0"
  exit 3
.frame $sp,-8,$31
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $sp,-8,$31"
  exit 3
.frame $sp,0x12345678,$31
  msg p.s(2) : error: .frame without no corresponding .ent directive, ".frame $sp,0x12345678,$31"
  exit 3
.mask 0,0
  msg p.s(2) : error: .mask without no corresponding .ent directive, ".mask 0,0"
  exit 3
.mask
  msg p.s(2) : error: Unexpected end of line in expression, ".mask"
  exit 3
.mask x,y
  msg p.s(2) : error: Constant integer expression required, ".mask x,y"
  exit 3
.mask 0x80000000,-4
  msg p.s(2) : error: .mask without no corresponding .ent directive, ".mask 0x80000000,-4"
  exit 3
.mask 0x80000000
  msg p.s(2) : error: Missing / misplaced comma, ".mask 0x80000000"
  exit 3
.mask 0x80000000,-4,5
  msg p.s(2) : error: .mask without no corresponding .ent directive, ".mask 0x80000000,-4,5"
  exit 3
.fmask 0,0
  msg p.s(2) : error: .fmask without no corresponding .ent directive, ".fmask 0,0"
  exit 3
.fmask
  msg p.s(2) : error: Unexpected end of line in expression, ".fmask"
  exit 3
.fmask x
  msg p.s(2) : error: Constant integer expression required, ".fmask x"
  exit 3
.ent f;f:.frame;.end f
  msg p.s(3) : error: Unexpected end of line in expression, "f:.frame"
  exit 3
.ent f;f:.frame 8;.end f
  msg p.s(3) : error: Register required, "f:.frame 8"
  exit 3
.ent f;f:.frame x;.end f
  msg p.s(3) : error: Register required, "f:.frame x"
  exit 3
.ent f;f:.frame $sp;.end f
  msg p.s(3) : error: Missing / misplaced comma, "f:.frame $sp"
  exit 3
.ent f;f:.frame $sp,8;.end f
  msg p.s(3) : error: Missing / misplaced comma, "f:.frame $sp,8"
  exit 3
.ent f;f:.frame sp,8,$31;.end f
  msg p.s(3) : error: Register required, "f:.frame sp,8,$31"
  exit 3
.ent f;f:.frame $sp,8,31;.end f
  msg p.s(3) : error: Register required, "f:.frame $sp,8,31"
  exit 3
.ent f;f:.frame $f0,8,$31;.end f
  msg p.s(3) : error: Illegal frame register specified, "f:.frame $f0,8,$31"
  exit 3
.ent f;f:.frame $sp,8,$31,4;.end f
  msg p.s(3) : error: Unexpected text at end of line, "f:.frame $sp,8,$31,4"
  exit 3
.ent f;f:.frame $sp,x,$31;.end f
  msg p.s(3) : error: Constant integer expression required, "f:.frame $sp,x,$31"
  exit 3
.ent f;f:.frame $sp 8 $31;.end f
  msg p.s(3) : error: Missing / misplaced comma, "f:.frame $sp 8 $31"
  exit 3
.ent f;f:.frame ,8,$31;.end f
  msg p.s(3) : error: Syntax error in expression, "f:.frame ,8,$31"
  exit 3
.ent f;f:.mask;.end f
  msg p.s(3) : error: Unexpected end of line in expression, "f:.mask"
  exit 3
.ent f;f:.mask 0x80000000;.end f
  msg p.s(3) : error: Missing / misplaced comma, "f:.mask 0x80000000"
  exit 3
.ent f;f:.fmask;.end f
  msg p.s(3) : error: Unexpected end of line in expression, "f:.fmask"
  exit 3
.end f;.frame $sp,8,$31
  msg p.s(2) : error: .end with no corresponding .ent, ".end f"
  msg p.s(3) : error: .frame without no corresponding .ent directive, ".frame $sp,8,$31"
  exit 3
.ent f;f:.end f;.frame $sp,8,$31
  msg p.s(4) : error: .frame without no corresponding .ent directive, ".frame $sp,8,$31"
  exit 3
.ent f;f:.end f;.frame
  msg p.s(4) : error: Unexpected end of line in expression, ".frame"
  exit 3
.ent f;f:.end f;.frame 8
  msg p.s(4) : error: Register required, ".frame 8"
  exit 3
