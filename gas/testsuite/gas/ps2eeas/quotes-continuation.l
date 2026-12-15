nop'
  msg p.s(2) : error: Unexpected text at end of line, "nop'"
  exit 3
nop'x
  msg p.s(2) : error: Unexpected text at end of line, "nop'x"
  exit 3
addu $2,$3,$4'
  msg p.s(2) : error: Unexpected text at end of line, "addu $2,$3,$4'"
  exit 3
li $2,1'a'
  msg p.s(2) : error: Unexpected text at end of line, "li $2,1'a'"
  exit 3
lw $2,0($3)''
  msg p.s(2) : error: Unexpected text at end of line, "lw $2,0($3)''"
  exit 3
syscall'a'
  exit 0
  object 420
syscall'ab
  exit 0
  object 420
syscall''
  exit 0
  object 420
.word 'a'
  exit 0
  object 420
.word 'ab'
  exit 0
  object 420
.word 'abcd'
  exit 0
  object 420
.word 'abcde'
  msg p.s(2) : error: Value out of range, ".word 'abcde'"
  exit 3
.word ''
  exit 0
  object 420
.word 'a'+1
  exit 0
  object 420
.word 'a"b'
  exit 0
  object 420
.word "a'b"
  exit 0
  object 420
.word 'a,2
  exit 0
  object 420
.word 'a#'
  exit 0
  object 420
.word '\x41'
  exit 0
  object 420
.word '\q'
  msg p.s(2) : warning: Unknown escape sequence in string, ".word '\q'"
  exit 0
  object 420
.word 'a'b
  msg p.s(2) : error: Unexpected text at end of line, ".word 'a'b"
  exit 3
.byte 'a b'
  msg p.s(2) : error: Value out of range, ".byte 'a b'"
  exit 3
.float 'a'
  exit 0
  object 420
.ascii 'abc'
  msg p.s(2) : error: Expecting string literal, ".ascii 'abc'"
  exit 3
nop\
  exit 0
  object 420
nop\;nop
  msg p.s(3) : error: Unrecognised opcode "nopnop", "nopnop"
  exit 3
nop\;  x
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  exit 3
addu $2,\;  $3,$4
  exit 0
  object 420
.word 1,\;2
  exit 0
  object 424
nop\;nop\;addu $2,$3
  msg p.s(4) : error: Unrecognised opcode "nopnopaddu", "nopnopaddu $2,$3"
  exit 3
nop\ 
  msg p.s(2) : error: Unexpected text at end of line, "nop\"
  exit 3
nop\x
  msg p.s(2) : error: Unexpected text at end of line, "nop\x"
  exit 3
addu $2,$3,$4\ 
  msg p.s(2) : error: Unexpected text at end of line, "addu $2,$3,$4\"
  exit 3
syscall\x
  msg p.s(2) : error: Syntax error in expression, "syscall\x"
  exit 3
.ascii "ab\;cd"
  msg p.s(3) : warning: Unknown escape sequence in string, ".ascii "ab\cd""
  exit 0
  object 420
'
  msg p.s(2) : error: Syntax Error, "'"
  exit 3
'a'
  msg p.s(2) : error: Syntax Error, "'a'"
  exit 3
(
  msg p.s(2) : error: Syntax Error, "("
  exit 3
1
  msg p.s(2) : error: Syntax Error, "1"
  exit 3
x: '
  msg p.s(2) : error: Unexpected text at end of line, "x: '"
  exit 3
*
  exit 0
  object 352
* foo
  exit 0
  object 352
*;nop
  exit 0
  object 420
  * foo
  msg p.s(2) : error: Syntax Error, " * foo"
  exit 3
j 
  msg p.s(2) : error: Unexpected end of line in expression, "j"
  exit 3
vcallms 
  msg p.s(2) : error: Unexpected end of line in expression, "vcallms"
  exit 3
jal	
  msg p.s(2) : error: Unexpected end of line in expression, "jal"
  exit 3
x: j  
  msg p.s(2) : error: Unexpected end of line in expression, "x: j"
  exit 3
nop, 
  msg p.s(2) : error: Unexpected text at end of line, "nop,"
  exit 3
