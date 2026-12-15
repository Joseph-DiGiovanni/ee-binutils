.equ x,$3
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  exit 0
  object 352
.equ x,$3;addu $2,$3,x
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  exit 0
  object 420
.equiv x,$3;addu $2,$3,x
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equiv x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equiv x,$3"
  exit 0
  object 420
.equ x,$f3
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$f3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$f3"
  exit 0
  object 352
.equ x,$sp
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$sp"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$sp"
  exit 0
  object 352
.equ x,$at
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$at"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$at"
  exit 0
  object 352
.equ x,$1
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$1"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$1"
  exit 0
  object 352
y=$3;.equ x,y
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,y"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equ x,y"
  exit 0
  object 352
.equ x,y;y=$3
  exit 0
  object 352
.equ x,y;y=$3;addu $2,$3,x
  exit 0
  object 420
.equ x,$3+0
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.equ x,($3)
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,($3)"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,($3)"
  exit 0
  object 352
.equ x,-$3
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.equ x,$3;.equ x,$4
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$4"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equ x,$4"
  exit 0
  object 352
.equ x,$3;.equ y,x
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  msg p.s(3) : warning: Setting y to a register is normally only supported by directive .equr., ".equ y,x"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equ y,x"
  exit 0
  object 352
.equ x,$3;x=4
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  exit 0
  object 352
x=4;.equ x,$3
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  exit 0
  object 352
x:;.equ x,$3
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  exit 0
  object 352
.equ x,$3 junk
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3 junk"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3 junk"
  msg p.s(2) : error: Unexpected text at end of line, ".equ x,$3 junk"
  exit 3
.equ x,$3,4
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3,4"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3,4"
  msg p.s(2) : error: Unexpected text at end of line, ".equ x,$3,4"
  exit 3
.equ $3,4
  exit 0
  object 352
.equ x,$kt0
  exit 0
  object 372
.equ x,$vf3
  exit 0
  object 372
.equ x,$40
  exit 0
  object 372
.equ x,$01
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$01"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$01"
  exit 0
  object 352
.equ x,$f01
  exit 0
  object 372
.globl x;.equ x,$3
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  exit 0
  object 352
.equiv x,4;.equiv x,$3
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equiv x,$3"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equiv x,$3"
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,$3"
  exit 3
x=$3;y=x;.equ z,y
  msg p.s(4) : warning: Setting z to a register is normally only supported by directive .equr., ".equ z,y"
  msg p.s(4) : warning:     .equr is available when -sn is used on the command line., ".equ z,y"
  exit 0
  object 352
.equ x,y;.equ y,$3;addu $2,$3,x
  msg p.s(3) : warning: Setting y to a register is normally only supported by directive .equr., ".equ y,$3"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equ y,$3"
  exit 0
  object 420
.equ x , $3
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x , $3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x , $3"
  exit 0
  object 352
.equ x,$31;jalr x
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$31"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$31"
  msg p.s(3) : error: The source and return address registers are the same, "jalr x"
  exit 3
.equiv x,4;.equiv x,5;.word x
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,5"
  exit 3
.equiv x,4;.equiv x,4;.word x
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,4"
  exit 3
x:;.equiv x,5;.word x
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,5"
  exit 3
.globl x;.equiv x,4;.word x
  exit 0
  object 436
.extern x;.equiv x,4;.word x
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,4"
  exit 3
.equiv x,4;x=5;.word x
  exit 0
  object 420
.equiv x,4;.equ x,5;.word x
  exit 0
  object 420
.equiv x,4;x:;.word x
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.lcomm x,4;.equiv x,4;.word x
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,4"
  exit 3
.comm x,4;.equiv x,4;.word x
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,4"
  exit 3
.equiv x,y;.equiv x,z
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,z"
  exit 3
.equiv x,y;.word x
  exit 0
  object 492
.word x;.equiv x,4
  exit 0
  object 420
x=y;.equiv x,4;.word x
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,4"
  exit 3
.equiv x,$3;.equiv x,$4
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equiv x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equiv x,$3"
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equiv x,$4"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equiv x,$4"
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,$4"
  exit 3
.equiv x,4 junk
  msg p.s(2) : error: Unexpected text at end of line, ".equiv x,4 junk"
  exit 3
.equiv x
  msg p.s(2) : error: Missing / misplaced comma, ".equiv x"
  exit 3
.equiv x,
  msg p.s(2) : error: Unexpected end of line in expression, ".equiv x,"
  exit 3
.equiv ,4
  msg p.s(2) : error: Illegal name specified, ".equiv ,4"
  exit 3
.equiv x,4;.equiv x,5 junk
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,5 junk"
  exit 3
.equiv x,4;.equiv x,y+
  msg p.s(3) : error: Unexpected end of line in expression, ".equiv x,y+"
  exit 3
.equiv x,4;.equiv x,5;.equiv x,6
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,5"
  msg p.s(4) : error: Cannot redefine symbol x, ".equiv x,6"
  exit 3
.equiv x,4;nop;.equiv x,5;.word x
  msg p.s(4) : error: Cannot redefine symbol x, ".equiv x,5"
  exit 3
.equiv x,1.5;.equiv x,2.5
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,2.5"
  exit 3
.equiv x,.;nop;.equiv x,.
  msg p.s(4) : error: Cannot redefine symbol x, ".equiv x,."
  exit 3
.equ x
  msg p.s(2) : error: Missing / misplaced comma, ".equ x"
  exit 3
.equ ,4
  msg p.s(2) : error: Illegal name specified, ".equ ,4"
  exit 3
.equ
  msg p.s(2) : error: Illegal name specified, ".equ"
  exit 3
.equ x 4
  msg p.s(2) : error: Missing / misplaced comma, ".equ x 4"
  exit 3
.equ 1x,4
  msg p.s(2) : error: Illegal name specified, ".equ 1x,4"
  exit 3
.equ x,4,5
  msg p.s(2) : error: Unexpected text at end of line, ".equ x,4,5"
  exit 3
.equ "x",4
  msg p.s(2) : error: Illegal name specified, ".equ "x",4"
  exit 3
.equ x;.word 0
  msg p.s(2) : error: Missing / misplaced comma, ".equ x"
  exit 3
.equiv
  msg p.s(2) : error: Illegal name specified, ".equiv"
  exit 3
.equiv x 4
  msg p.s(2) : error: Missing / misplaced comma, ".equiv x 4"
  exit 3
.equ x,4 ;.word x
  exit 0
  object 420
.equ .,8
  exit 0
  object 352
.equ x y,4
  msg p.s(2) : error: Missing / misplaced comma, ".equ x y,4"
  exit 3
.equiv x,4;.equiv x,5;.word 9
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,5"
  exit 3
.equ $f3,4
  exit 0
  object 352
.equ .,
  msg p.s(2) : error: Unexpected end of line in expression, ".equ .,"
  exit 3
.equ .,y+
  msg p.s(2) : error: Unexpected end of line in expression, ".equ .,y+"
  exit 3
.equ .,8 junk
  msg p.s(2) : error: Unexpected text at end of line, ".equ .,8 junk"
  exit 3
.equiv .,8
  exit 0
  object 352
x=$3;.equiv x,$4
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equiv x,$4"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equiv x,$4"
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,$4"
  exit 3
x:;.equiv x,$4
  msg p.s(3) : warning: Setting x to a register is normally only supported by directive .equr., ".equiv x,$4"
  msg p.s(3) : warning:     .equr is available when -sn is used on the command line., ".equiv x,$4"
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,$4"
  exit 3
.equiv x,4;.equiv x,
  msg p.s(3) : error: Unexpected end of line in expression, ".equiv x,"
  exit 3
.equiv x,4;.equiv x,y y
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,y y"
  exit 3
.weak x;.equiv x,4;.word x
  exit 0
  object 436
.equiv x,4;.equiv x,5,6
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,5,6"
  exit 3
.equ x,y z
  msg p.s(2) : error: Unexpected text at end of line, ".equ x,y z"
  exit 3
.equ x,4;.equ x,5;.word x
  exit 0
  object 420
.equiv $3,4
  msg p.s(2) : error: Cannot redefine symbol $3, ".equiv $3,4"
  exit 3
.equiv x,$3;.equiv x,4
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equiv x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equiv x,$3"
  msg p.s(3) : error: Cannot redefine symbol x, ".equiv x,4"
  exit 3
