.lit4;.word 5
  exit 0
  object 420
.lit8;.word 5
  exit 0
  object 428
.lit4;x: .word 1;.text;lw $2,x
  exit 0
  object 560
.lit8;x: .word 1;.text;lw $2,x
  exit 0
  object 564
.lit4;.byte 1
  exit 0
  object 420
.lit4 junk
  msg p.s(2) : error: Unexpected text at end of line, ".lit4 junk"
  exit 3
.lcomm x,1;.lcomm y,4,2
  exit 0
  object 452
.lcomm x,1;.lcomm y,1,16
  exit 0
  object 452
.lcomm x,1;.lcomm y,4,1
  exit 0
  object 452
.lcomm x,1;.lcomm y,100,32
  exit 0
  object 512
.lcomm x,1;.lcomm y,4,3
  msg p.s(3) : error: Alignment boundary (3) must be a power of 2, ".lcomm y,4,3"
  exit 3
.lcomm x,1;.lcomm y,2,-1
  msg p.s(3) : error: Alignment boundary (-1) must be a power of 2, ".lcomm y,2,-1"
  exit 3
.lcomm x,1;.lcomm y,2,z
  msg p.s(3) : error: Constant integer expression required, ".lcomm y,2,z"
  exit 3
f: nop: x
  msg p.s(2) : error: Unexpected text at end of line, "f: nop: x"
  exit 3
f: g: nop
  msg p.s(2) : error: Unrecognised opcode "g", "f: g: nop"
  exit 3
