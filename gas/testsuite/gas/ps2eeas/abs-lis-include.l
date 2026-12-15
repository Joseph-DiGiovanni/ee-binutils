abs $2,$3
  exit 0
  object 428
abs $2,$2
  exit 0
  object 428
abs $2
  exit 0
  object 428
abs $1,$3
  msg p.s(2) : warning: Use of AT register, "abs $1,$3"
  exit 0
  object 428
abs $2,$1
  msg p.s(2) : warning: Use of AT register, "abs $2,$1"
  exit 0
  object 428
abs $0,$3
  exit 0
  object 428
dabs $2,$3
  exit 0
  object 428
abs $2,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "abs $2,$3,$4"
  exit 3
.set reorder;abs $2,$3
  exit 0
  object 428
.set reorder;abs $2,$2
  exit 0
  object 428
.set reorder;abs $2
  exit 0
  object 428
.set reorder;dabs $2,$3
  exit 0
  object 428
.set noat;abs $2,$3
  exit 0
  object 428
.set nomacro;abs $2,$3
  msg p.s(3) : error: Macro expansion is disabled, "abs $2,$3"
  exit 3
b 1f;abs $2,$3;1:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "abs $2,$3"
  exit 3
.set reorder;lw $3,0($4);abs $2,$3
  exit 0
  object 432
abs.s $f1,$f2
  exit 0
  object 420
li.s $f1,$3
  msg p.s(2) : error: Illegal addressing mode, "li.s"
  exit 3
li.s $f1,($3)
  msg p.s(2) : error: Illegal addressing mode, "li.s"
  exit 3
li.s $f1,$3+1
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.s $f1,$f2
  msg p.s(2) : error: Illegal addressing mode, "li.s"
  exit 3
li.s $f1,$sp
  msg p.s(2) : error: Illegal addressing mode, "li.s"
  exit 3
li.d $f2,$3
  msg p.s(2) : error: Illegal addressing mode, "li.d"
  exit 3
li.d $f2,$f4
  msg p.s(2) : error: Illegal addressing mode, "li.d"
  exit 3
li.s $f1,$3 x
  msg p.s(2) : error: Illegal addressing mode, "li.s"
  exit 3
li.s $f1,$3,
  msg p.s(2) : error: Unexpected end of line in expression, "li.s"
  exit 3
li.s $f1,$01
  msg p.s(2) : warning: Use of AT register, "li.s"
  msg p.s(2) : error: Illegal addressing mode, "li.s"
  exit 3
li.s $f1,$40
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.s $f1,$f40
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.d $f2,($f4)
  msg p.s(2) : error: Illegal base register specified, "li.d"
  exit 3
li.s $f1,-$3
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
x=$3;li.s $f1,x
  msg p.s(3) : error: Illegal addressing mode, "li.s"
  exit 3
x=$f3;li.d $f2,x
  msg p.s(3) : error: Illegal addressing mode, "li.d"
  exit 3
li.s $f1,($f2)
  msg p.s(2) : error: Illegal base register specified, "li.s"
  exit 3
li.s $f1,($fp)
  msg p.s(2) : error: Illegal addressing mode, "li.s"
  exit 3
li.s $f1,($f2)+1
  msg p.s(2) : error: Operand must be a constant, "li.s"
  exit 3
li.s $f1,(1.5)
  exit 0
  object 424
li.s $f1,$f2($3)
  msg p.s(2) : error: Illegal index register specified, "li.s"
  exit 3
li.d $f2,$3($4)
  msg p.s(2) : error: Illegal addressing mode, "li.d"
  exit 3
li.s $f1,( $f2 )
  msg p.s(2) : error: Illegal base register specified, "li.s"
  exit 3
.ifndef done;done=1;.include "p.s" x;.endif;.word 1
  msg p.s(1) : error: Unexpected text at end of line, ".include "p.s" x"
  exit 3
.ifndef done;done=1;.include "p.s",x;.endif
  msg p.s(1) : error: Unexpected text at end of line, ".include "p.s",x"
  exit 3
.ifdef done;.word 2;.else;done=1;.include "p.s" junk;.endif
  msg p.s(1) : error: Unexpected text at end of line, ".include "p.s" junk"
  exit 3
.ifndef done;done=1;.include "p.s";.endif;.word 3
  exit 0
  object 424
