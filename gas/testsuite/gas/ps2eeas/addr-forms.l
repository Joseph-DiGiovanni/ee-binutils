lw $2,4(
  msg p.s(2) : error: Unexpected end of line in expression, "lw $2,4("
  exit 3
lw $2,4($3
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($3"
  exit 3
lw $2,4($
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($"
  exit 3
lw $2,x(
  msg p.s(2) : error: Unexpected end of line in expression, "lw $2,x("
  exit 3
lw $2,(
  msg p.s(2) : error: Unexpected end of line in expression, "lw $2,("
  exit 3
lw $2,%lo(x
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,%lo(x"
  exit 3
lw $2,%lo(
  msg p.s(2) : error: Unexpected end of line in expression, "lw $2,%lo("
  exit 3
lw $2,4( )
  msg p.s(2) : error: Syntax error in expression, "lw $2,4( )"
  exit 3
lw $2,4()
  msg p.s(2) : error: Syntax error in expression, "lw $2,4()"
  exit 3
lw $2,4(x)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(x)"
  exit 3
lw $2,4($x)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($x)"
  exit 3
lw $2,4(3)
  msg p.s(2) : error: Error in base register specification, "lw $2,4(3)"
  exit 3
lw $2,4($3 )
  exit 0
  object 420
lw $2,4( $3)
  exit 0
  object 420
lw $2,4($3,$4)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($3,$4)"
  exit 3
lw $2,4($3 x)
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($3 x)"
  exit 3
lw $2,4($3x)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($3x)"
  exit 3
lw $2,4($f3)
  msg p.s(2) : error: Illegal base register specified, "lw $2,4($f3)"
  exit 3
lw $2,4($f31)
  msg p.s(2) : error: Illegal base register specified, "lw $2,4($f31)"
  exit 3
lw $2,4($f32)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($f32)"
  exit 3
lw $2,4($f3
  msg p.s(2) : error: Missing / misplaced ')' in expression, "lw $2,4($f3"
  exit 3
lw $2,4($vf3)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($vf3)"
  exit 3
lw $2,4($sp)
  exit 0
  object 420
lw $2,4($s8)
  exit 0
  object 420
lw $2,4($32)
  msg p.s(2) : error: Error in base register specification, "lw $2,4($32)"
  exit 3
lwc1 $f2,4($f3)
  msg p.s(2) : error: Illegal base register specified, "lwc1 $f2,4($f3)"
  exit 3
sw $2,4(
  msg p.s(2) : error: Unexpected end of line in expression, "sw $2,4("
  exit 3
lq $2,4(x)
  msg p.s(2) : error: Error in base register specification, "lq $2,4(x)"
  exit 3
la $2,4(x)
  msg p.s(2) : error: Error in base register specification, "la $2,4(x)"
  exit 3
addiu $2,$3,(
  msg p.s(2) : error: Unexpected end of line in expression, "addiu $2,$3,("
  exit 3
addiu $2,$3,(4
  msg p.s(2) : error: Missing / misplaced ')' in expression, "addiu $2,$3,(4"
  exit 3
li $2,(
  msg p.s(2) : error: Unexpected end of line in expression, "li $2,("
  exit 3
li $2,-
  msg p.s(2) : error: Unexpected end of line in expression, "li $2,-"
  exit 3
j (
  msg p.s(2) : error: Unexpected end of line in expression, "j ("
  exit 3
.word (
  msg p.s(2) : error: Unexpected end of line in expression, ".word ("
  exit 3
.word (1
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".word (1"
  exit 3
.word 1+
  msg p.s(2) : error: Unexpected end of line in expression, ".word 1+"
  exit 3
.word 1*
  msg p.s(2) : error: Unexpected end of line in expression, ".word 1*"
  exit 3
.word -
  msg p.s(2) : error: Unexpected end of line in expression, ".word -"
  exit 3
.word ~
  msg p.s(2) : error: Unexpected end of line in expression, ".word ~"
  exit 3
.float (
  msg p.s(2) : error: Unexpected end of line in expression, ".float ("
  exit 3
.float 1+
  msg p.s(2) : error: Unexpected end of line in expression, ".float 1+"
  exit 3
li.s $f2,1+
  msg p.s(2) : error: Unexpected end of line in expression, "li.s"
  exit 3
