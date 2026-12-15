.stabs "s",255,0,0
  msg p.s(3) : error: Missing / misplaced comma, ".stabs "s"
  exit 3
.stabs "s",255,0,0,L
  msg p.s(3) : error: Unsupported stabs type ff, ".stabs "s"
  exit 3
.stabs "s", 128,0,0,0
  exit 0
  object 616
.stabs "s",128,0,0, 0
  exit 0
  object 616
.stabs  "s",128,0,0,0
  exit 0
  object 616
.stabs "s",128,0,0,0 # c
  exit 0
  object 616
.stabs "s",128,0,0,0   
  exit 0
  object 616
.stabs "s",128,0,0,0;nop
  exit 0
  object 684
.stabs "s",x,0,0,0
  msg p.s(3) : error: Constant integer expression required, ".stabs "s"
  exit 3
.stabs "s",128,x,0,0
  msg p.s(3) : error: Constant integer expression required, ".stabs "s"
  exit 3
.stabs "s",128,0,x,0
  msg p.s(3) : error: Constant integer expression required, ".stabs "s"
  exit 3
.stabs "s",128,0,0,
  msg p.s(3) : error: Unexpected end of line in expression, ".stabs "s"
  exit 3
.stabs "s",128,0,0,x+
  msg p.s(3) : error: Unexpected end of line in expression, ".stabs "s"
  exit 3
.stabs "s",36,0,0,x+
  msg p.s(3) : error: Unexpected end of line in expression, ".stabs "s"
  exit 3
.stabs "s",36,0,0,(L)
  msg Second pass... patching
  msg p.s(3) : error: Could not calculate value for stab record
  exit 3
.stabs "s",36,0,0,L;L:
  exit 0
  object 664
.stabn 68,0,5,L;L:
  msg p.s(3) : error: Name is not a label, ".stabn 68,0,5,L"
  exit 3
L: .stabn 68 ,0,5,L
  exit 0
  object 664
L: .stabn 68,0,5,L 
  exit 0
  object 664
L: .stabn 68,0,5,(L)
  msg p.s(3) : error: Illegal name specified, "L: .stabn 68,0,5,(L)"
  exit 3
L: .stabn 68,0,5,$L
  msg p.s(3) : error: Name is not a label, "L: .stabn 68,0,5,$L"
  exit 3
.stabn "s",68,0,5,L
  msg p.s(3) : error: Unsupported stabn type 73, ".stabn "s",68,0,5,L"
  exit 3
.stabs "s
  msg p.s(4) : error: Unterminated string, ".stabs "s"
  exit 3
.stabs "s\"t",128,0,0,0
  exit 0
  object 616
.stabs "ab\\",128,0,0,0
  exit 0
  object 616
.stabs "",128,0,0,0
  exit 0
  object 616
.stabs "s",68,0,0,0;.stabs "t",128,0,0,0
  msg p.s(3) : error: Unsupported stabs type 44, ".stabs "s"
  exit 3
