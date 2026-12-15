l: .word: 1
  msg p.s(2) : error: Syntax error in expression, "l: .word: 1"
  exit 3
l: .word: x
  msg p.s(2) : error: Syntax error in expression, "l: .word: x"
  exit 3
l: .word:
  msg p.s(2) : error: Syntax error in expression, "l: .word:"
  exit 3
l: .half: 1
  msg p.s(2) : error: Syntax error in expression, "l: .half: 1"
  exit 3
l: .byte: 1
  msg p.s(2) : error: Syntax error in expression, "l: .byte: 1"
  exit 3
l: .dword: 1
  msg p.s(2) : error: Syntax error in expression, "l: .dword: 1"
  exit 3
l: .space: 4
  msg p.s(2) : error: Syntax error in expression, "l: .space: 4"
  exit 3
l: .align: 2
  msg p.s(2) : error: Syntax error in expression, "l: .align: 2"
  exit 3
l: .float: 1
  msg p.s(2) : error: Syntax error in expression, "l: .float: 1"
  exit 3
l: .double: 1
  msg p.s(2) : error: Syntax error in expression, "l: .double: 1"
  exit 3
l: .float :1
  msg p.s(2) : error: Syntax error in expression, "l: .float :1"
  exit 3
.word )
  msg p.s(2) : error: Syntax error in expression, ".word )"
  exit 3
.word 1,:2
  msg p.s(2) : error: Syntax error in expression, ".word 1,:2"
  exit 3
.word 1;.word )
  msg p.s(3) : error: Syntax error in expression, ".word )"
  exit 3
.word 1:2
  msg p.s(2) : error: Unexpected text at end of line, ".word 1:2"
  exit 3
.byte 1:2
  msg p.s(2) : error: Unexpected text at end of line, ".byte 1:2"
  exit 3
l: .word 1:
  msg p.s(2) : error: Unexpected text at end of line, "l: .word 1:"
  exit 3
.float 1.0:2
  msg p.s(2) : error: Unexpected text at end of line, ".float 1.0:2"
  exit 3
.float )
  msg p.s(2) : error: Syntax error in expression, ".float )"
  exit 3
.float -)
  msg p.s(2) : error: Syntax error in expression, ".float -)"
  exit 3
.float ,1
  msg p.s(2) : error: Syntax error in expression, ".float ,1"
  exit 3
.float 1,)
  msg p.s(2) : error: Syntax error in expression, ".float 1,)"
  exit 3
.float :1
  msg p.s(2) : error: Unexpected text at end of line, ".float :1"
  exit 3
lw $2,:4($3)
  msg p.s(2) : error: Syntax error in expression, "lw $2,:4($3)"
  exit 3
addiu $2,$3,:4
  msg p.s(2) : error: Syntax error in expression, "addiu $2,$3,:4"
  exit 3
.ascii x
  msg p.s(2) : error: Expecting string literal, ".ascii x"
  exit 3
.ascii "a",
  msg p.s(2) : error: Expecting string literal, ".ascii "a","
  exit 3
.ascii "a", x
  msg p.s(2) : error: Expecting string literal, ".ascii "a", x"
  exit 3
.ascii "a","b"
  exit 0
  object 420
.ascii <65>
  msg p.s(2) : error: Expecting string literal, ".ascii <65>"
  exit 3
l: .ascii: "a"
  msg p.s(2) : error: Expecting string literal, "l: .ascii: "a""
  exit 3
.globl )
  msg p.s(2) : error: Illegal name specified, ".globl )"
  exit 3
.globl 1
  msg p.s(2) : error: Illegal name specified, ".globl 1"
  exit 3
.weak )
  msg p.s(2) : error: Illegal name specified, ".weak )"
  exit 3
.weak a,)
  msg p.s(2) : error: Illegal name specified, ".weak a,)"
  exit 3
.set nomacro;nor $2,$3,r
  msg p.s(3) : error: Macro expansion is disabled, "nor $2,$3,r"
  exit 3
.set nomacro;seq $2,$3,r
  msg p.s(3) : error: Macro expansion is disabled, "seq $2,$3,r"
  exit 3
.set nomacro;sne $2,$3,r
  msg p.s(3) : error: Macro expansion is disabled, "sne $2,$3,r"
  exit 3
.set nomacro;rem $2,$3,r
  msg p.s(3) : error: Macro expansion is disabled, "rem $2,$3,r"
  exit 3
.set nomacro;li $2,r
  msg p.s(3) : error: Macro expansion is disabled, "li $2,r"
  exit 3
