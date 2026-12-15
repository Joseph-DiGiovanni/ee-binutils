.word 1,,
  msg p.s(2) : error: Syntax error in expression, ".word 1,,"
  exit 3
.byte 1,2,,
  msg p.s(2) : error: Syntax error in expression, ".byte 1,2,,"
  exit 3
.word 
  msg p.s(2) : error: Unexpected end of line in expression, ".word"
  exit 3
.space
  msg p.s(2) : error: Unexpected end of line in expression, ".space"
  exit 3
.space 4,
  msg p.s(2) : error: Unexpected end of line in expression, ".space 4,"
  exit 3
.space 4,,
  msg p.s(2) : error: Syntax error in expression, ".space 4,,"
  exit 3
.align 2,
  msg p.s(2) : error: Unexpected end of line in expression, ".align 2,"
  exit 3
.align 2,,
  msg p.s(2) : error: Syntax error in expression, ".align 2,,"
  exit 3
.comm c,4,
  msg p.s(2) : error: Unexpected end of line in expression, ".comm c,4,"
  exit 3
.comm c,4,,
  msg p.s(2) : error: Syntax error in expression, ".comm c,4,,"
  exit 3
.lcomm l,4,
  msg p.s(2) : error: Unexpected end of line in expression, ".lcomm l,4,"
  exit 3
.extern x,,
  msg p.s(2) : error: Syntax error in expression, ".extern x,,"
  exit 3
.ascii
  msg p.s(2) : error: Expecting string literal, ".ascii"
  exit 3
.ascii ,"a"
  msg p.s(2) : error: Expecting string literal, ".ascii ,"a""
  exit 3
.ascii "a",
  msg p.s(2) : error: Expecting string literal, ".ascii "a","
  exit 3
.ascii "a""b"
  msg p.s(2) : error: Unexpected text at end of line, ".ascii "a""b""
  exit 3
.ascii "a" "b"
  msg p.s(2) : error: Unexpected text at end of line, ".ascii "a" "b""
  exit 3
.text,
  msg p.s(2) : error: Unexpected text at end of line, ".text,"
  exit 3
.text 1
  msg p.s(2) : error: Unexpected text at end of line, ".text 1"
  exit 3
.data 1
  msg p.s(2) : error: Unexpected text at end of line, ".data 1"
  exit 3
.bss 1
  msg p.s(2) : error: Unexpected text at end of line, ".bss 1"
  exit 3
.end f,
  msg p.s(2) : error: .end with no corresponding .ent, ".end f,"
  exit 3
.end f x
  msg p.s(2) : error: .end with no corresponding .ent, ".end f x"
  exit 3
.ent f;f: nop;.end f x
  msg p.s(4) : error: Unexpected text at end of line, ".end f x"
  exit 3
.org 4;.word 1
  exit 0
  object 420
.word 2;.org 8;.word 1
  exit 0
  object 424
.org 4,1
  exit 0
  object 352
.space 4,x;x=1
  exit 0
  object 420
.space 4,x;x=300
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.space 4,x;x:
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.half 3;.space 4,x;.word 5;.space 2,y
  msg Second pass... patching
  msg p.s(3) : error: Relocation patch cannot be represented in ELF file format
  msg p.s(5) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.globl 
  msg p.s(2) : error: Illegal name specified, ".globl"
  exit 3
.set 
  msg p.s(2) : error: Unrecognised option in .set directive, ".set"
  exit 3
