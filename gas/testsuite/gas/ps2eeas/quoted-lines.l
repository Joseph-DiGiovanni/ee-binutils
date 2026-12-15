	la	$2,  4
  msg p.s(3) : error: Macro expansion is disabled, " la $2, 4"
  exit 3
la $2 , 4
  msg p.s(3) : error: Macro expansion is disabled, "la $2 , 4"
  exit 3
f:	la $2,4
  msg p.s(3) : error: Macro expansion is disabled, "f: la $2,4"
  exit 3
f:  la $2,4
  msg p.s(3) : error: Macro expansion is disabled, "f: la $2,4"
  exit 3
f:la $2,4
  msg p.s(3) : error: Macro expansion is disabled, "f:la $2,4"
  exit 3
  f: la $2,4
  msg p.s(3) : error: Macro expansion is disabled, " f: la $2,4"
  exit 3
la $2,4 # comment
  msg p.s(3) : error: Macro expansion is disabled, "la $2,4"
  exit 3
la $2,4   
  msg p.s(3) : error: Macro expansion is disabled, "la $2,4"
  exit 3
la   $2,4
  msg p.s(3) : error: Macro expansion is disabled, "la $2,4"
  exit 3
f: g: la $2,4
  msg p.s(3) : error: Unrecognised opcode "g", "f: g: la $2,4"
  exit 3
f: .word 0;.space 0x10000;la $2,4
  msg p.s(5) : error: Macro expansion is disabled, "la $2,4"
  exit 3
LA $2,4
  msg p.s(3) : error: Macro expansion is disabled, "la $2,4"
  exit 3
f:;la $2,4
  msg p.s(4) : error: Macro expansion is disabled, "la $2,4"
  exit 3
f: 	add.s $f3,$f3,$f40
  msg p.s(3) : error: Illegal addressing mode, "f: add.s"
  exit 3
