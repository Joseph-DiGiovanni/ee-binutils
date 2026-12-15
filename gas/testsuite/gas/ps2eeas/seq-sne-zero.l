seq $2,$0,$3
  exit 0
  object 424
seq $2,$3,$0
  exit 0
  object 424
seq $2,$0,$0
  exit 0
  object 424
seq $2,$3,$4
  exit 0
  object 424
seq $2,$0,0
  exit 0
  object 424
seq $2,$0,5
  exit 0
  object 424
seq $2,$0,-5
  exit 0
  object 428
seq $2,$0,0x12345
  exit 0
  object 432
seq $2,$0
  msg p.s(2) : error: Illegal addressing mode, "seq $2,$0"
  exit 3
seq $2,$3
  msg p.s(2) : error: Illegal addressing mode, "seq $2,$3"
  exit 3
seq $0,$0,$3
  exit 0
  object 424
seq $0,$3,$0
  exit 0
  object 424
seq $2,$2,$0
  exit 0
  object 424
seq $2,$0,$2
  exit 0
  object 424
sne $2,$0,$3
  exit 0
  object 424
sne $2,$3,$0
  exit 0
  object 424
sne $2,$0,$0
  exit 0
  object 424
sne $2,$3,$4
  exit 0
  object 424
sne $2,$0,0
  exit 0
  object 424
sne $2,$0,5
  exit 0
  object 424
sne $2,$0,-5
  exit 0
  object 428
sne $2,$0,0x12345
  exit 0
  object 432
sne $2,$0
  msg p.s(2) : error: Illegal addressing mode, "sne $2,$0"
  exit 3
sne $2,$3
  msg p.s(2) : error: Illegal addressing mode, "sne $2,$3"
  exit 3
sne $0,$0,$3
  exit 0
  object 424
sne $2,$2,$0
  exit 0
  object 424
sne $2,$0,$2
  exit 0
  object 424
seq $2,$zero,$3
  exit 0
  object 424
sne $2,$zero,$3
  exit 0
  object 424
seq $2,$0,x
  exit 0
  object 512
sne $2,$0,x
  exit 0
  object 512
.set nomacro;seq $2,$0,$3
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$0,$3"
  exit 3
.set nomacro;sne $2,$0,$3
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$0,$3"
  exit 3
.set nomacro;seq $2,$3,$0
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,$0"
  exit 3
.set nomacro;sne $2,$3,$0
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$3,$0"
  exit 3
.set nomacro;seq $2,$0,$0
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$0,$0"
  exit 3
.set nomacro;sne $2,$0,$0
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$0,$0"
  exit 3
b 1f;seq $2,$0,$3;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "seq $2,$0,$3"
  exit 3
b 1f;sne $2,$0,$3;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sne $2,$0,$3"
  exit 3
b 1f;seq $2,$3,$0;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "seq $2,$3,$0"
  exit 3
b 1f;sne $2,$3,$0;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sne $2,$3,$0"
  exit 3
b 1f;seq $2,$0,$0;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "seq $2,$0,$0"
  exit 3
b 1f;sne $2,$0,$0;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "sne $2,$0,$0"
  exit 3
.set reorder;seq $2,$0,$3
  exit 0
  object 424
.set reorder;sne $2,$0,$3
  exit 0
  object 424
