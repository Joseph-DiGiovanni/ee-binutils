x==4
  msg p.s(2) : error: Syntax error in expression, "x==4"
  exit 3
x==4;.word x
  msg p.s(2) : error: Syntax error in expression, "x==4"
  exit 3
x == 4
  msg p.s(2) : error: Syntax error in expression, "x == 4"
  exit 3
x ==4
  msg p.s(2) : error: Syntax error in expression, "x ==4"
  exit 3
x== 4
  msg p.s(2) : error: Syntax error in expression, "x== 4"
  exit 3
x= =4
  msg p.s(2) : error: Syntax error in expression, "x= =4"
  exit 3
x = = 4
  msg p.s(2) : error: Syntax error in expression, "x = = 4"
  exit 3
x===4
  msg p.s(2) : error: Syntax error in expression, "x===4"
  exit 3
x==y
  msg p.s(2) : error: Syntax error in expression, "x==y"
  exit 3
x==-4
  msg p.s(2) : error: Syntax error in expression, "x==-4"
  exit 3
x==(4)
  msg p.s(2) : error: Syntax error in expression, "x==(4)"
  exit 3
x=4==4
  exit 0
  object 352
x=(4==4)
  exit 0
  object 352
.word x==4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 4==4
  exit 0
  object 420
x==
  msg p.s(2) : error: Syntax error in expression, "x=="
  exit 3
x=
  msg p.s(2) : error: Unexpected end of line in expression, "x="
  exit 3
x=;.word x
  msg p.s(2) : error: Unexpected end of line in expression, "x="
  exit 3
.word =4
  exit 0
  object 352
li $2,=4
  msg p.s(2) : error: Syntax error in expression, "li $2,=4"
  exit 3
li $2,==4
  msg p.s(2) : error: Syntax error in expression, "li $2,==4"
  exit 3
.equ x,=4
  msg p.s(2) : error: Syntax error in expression, ".equ x,=4"
  exit 3
.set x,=4
  msg p.s(2) : error: Unrecognised option in .set directive, ".set x,=4"
  exit 3
.equ x,==4
  msg p.s(2) : error: Syntax error in expression, ".equ x,==4"
  exit 3
x:==4
  msg p.s(2) : error: Unexpected text at end of line, "x:==4"
  exit 3
 x==4
  msg p.s(2) : error: Syntax error in expression, " x==4"
  exit 3
x=\=4
  msg p.s(2) : error: Syntax error in expression, "x=\=4"
  exit 3
x=!4
  exit 0
  object 352
x=~4
  exit 0
  object 352
x=-4
  exit 0
  object 352
x=+4
  exit 0
  object 352
x=4=4
  exit 0
  object 352
x=4 =4
  exit 0
  object 352
x=4;x==5
  msg p.s(3) : error: Syntax error in expression, "x==5"
  exit 3
x==4;x=5
  msg p.s(2) : error: Syntax error in expression, "x==4"
  exit 3
.word 1;x==.
  msg p.s(3) : error: Syntax error in expression, "x==."
  exit 3
x==.
  msg p.s(2) : error: Syntax error in expression, "x==."
  exit 3
x=.=4
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=. ==4
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
