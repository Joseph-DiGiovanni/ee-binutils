.rept 2;.word 1;.endr x
  msg p.s(2) : error: Unexpected text at end of line, ".endr x"
  msg p.s(4) : error: Unexpected text at end of line, ".endr x"
  exit 3
.rept 3;.word 1;.endr x
  msg p.s(2) : error: Unexpected text at end of line, ".endr x"
  msg p.s(2) : error: Unexpected text at end of line, ".endr x"
  msg p.s(4) : error: Unexpected text at end of line, ".endr x"
  exit 3
.rept 2;.word 1;.word 2;.endr x
  msg p.s(2) : error: Unexpected text at end of line, ".endr x"
  msg p.s(5) : error: Unexpected text at end of line, ".endr x"
  exit 3
.rept 1;.word 1;.endr x
  msg p.s(4) : error: Unexpected text at end of line, ".endr x"
  exit 3
.rept 0;.word 1;.endr x
  msg p.s(4) : error: Unexpected text at end of line, ".endr x"
  exit 3
.if 1;.rept 2;.endif;.endr
  exit 0
  object 352
.if 1;.rept 2;.endif;.endr;.word 5
  exit 0
  object 420
.if 1;.rept 2;.endif;.word 3;.endr;.word 5
  exit 0
  object 428
.if 0;.rept 2;.endif;.word 3;.endr;.word 5
  msg p.s(4) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  exit 3
.rept 2;.if 1;.endr;.word 7;.endif
  exit 0
  object 420
.rept 2;.if 1;.endr;.word 7;.endif;.endif
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.rept 2;.include "nofile";.endr
  msg p.s(3) : error: Could not open file nofile, ".include "nofile""
  exit 3
.rept 2;.include "nofile";.word 4;.endr
  msg p.s(3) : error: Could not open file nofile, ".include "nofile""
  exit 3
.include "nofile";.word 4
  msg p.s(2) : error: Could not open file nofile, ".include "nofile""
  exit 3
.rept 2;x: .endr;.word 1
  msg p.s(3) : error: Label x multiply defined, "x: .endr"
  exit 3
.rept 2;x: .endr
  msg p.s(3) : error: Label x multiply defined, "x: .endr"
  exit 3
.rept 2;.word x;x: .endr
  msg p.s(4) : error: Label x multiply defined, "x: .endr"
  exit 3
.include "nofile";.word x y
  msg p.s(2) : error: Could not open file nofile, ".include "nofile""
  exit 3
.rept 2;.word 1;.include "nofile";.word 2;.endr
  msg p.s(4) : error: Could not open file nofile, ".include "nofile""
  exit 3
.rept 3;.word 1;.include "nofile";.endr;.word 9 z
  msg p.s(4) : error: Could not open file nofile, ".include "nofile""
  exit 3
.rept 2;.word 1;.endr;.include "nofile";.word 2 x
  msg p.s(5) : error: Could not open file nofile, ".include "nofile""
  exit 3
.irpc x,1 2;.word \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word "
  exit 3
.irpc x,1 2;.word 0\x;.endr
  exit 0
  object 428
.irpc x,12;.word \x;.endr
  exit 0
  object 424
.irpc x,1 2;.byte 0\x;.endr
  exit 0
  object 420
.irpc x,"1 2";.byte 0\x;.endr
  msg p.s(3) : error: Unexpected text at end of line, ".byte 0""
  msg p.s(3) : error: Unexpected text at end of line, ".byte 0""
  exit 3
.irp x,1, 2;.byte 0\x;.endr
  exit 0
  object 420
.irpc x,;.word 5\x;.endr
  exit 0
  object 420
.irpc x;.word 5\x;.endr
  exit 0
  object 420
.irpc x;.word \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word "
  exit 3
.irpc x;.word \x ;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word "
  exit 3
.irp x;.word \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  exit 3
.irp x,;.word \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  exit 3
.rept 2;.word ;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  exit 3
.irpc x,1 2;.word 0\x+5;.endr
  exit 0
  object 428
.irpc x;.word 0\x+5;.endr
  exit 0
  object 420
.irpc x,;.word 0\x+5;.endr
  exit 0
  object 420
.irpc x,1 2;.word \x 5;.endr
  msg p.s(3) : error: Unexpected text at end of line, ".word 1 5"
  msg p.s(3) : error: Syntax error in expression, ".word   5"
  msg p.s(3) : error: Unexpected text at end of line, ".word 2 5"
  exit 3
.irpc x,1  2;.word 0\x+5;.endr
  exit 0
  object 428
.irp x,1, 2 ,3;.word 0\x+5;.endr
  exit 0
  object 428
.irpc x,a b;.ascii "\x";.endr
  exit 0
  object 420
.irpc x,1 2;.word  \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word "
  exit 3
.irpc x,1 2;.word \x\x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word  "
  exit 3
.irpc x,1 2;.word \x,\x;.endr
  msg p.s(3) : error: Syntax error in expression, ".word  ,"
  exit 3
.irpc x,1 ;.word \x;.endr
  exit 0
  object 420
.irpc x, 1;.word \x;.endr
  exit 0
  object 420
.irpc x,;.ascii "a\xb";.endr
  exit 0
  object 420
.irp x,1, ,2;.word \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  exit 3
.irp x,1 , 2 ;.ascii "<\x>";.endr
  exit 0
  object 424
.irp x, "a b" ;.ascii "<\x>";.endr
  msg p.s(3) : error: Unexpected text at end of line, ".ascii "<"a b">""
  exit 3
.irpc x,1 2;.word \x\x\x;.endr
  msg p.s(3) : error: Syntax error in expression, ".word   "
  exit 3
.macro m a;.word \a;.endm;m
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.irp x,a,b;.word \x\x;.endr
  exit 0
  object 524
.irpc x,1  2;.word \x+\x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word  +"
  exit 3
.macro m;.word \x;.endm;.irp x,1,2;m;.endr
  exit 0
  object 424
.irp x,1,2;.irp y,3,4;.word \x\y;.endr;.endr
  exit 0
  object 432
.irp x,1,2;.macro m\x;.word \x;.endm;.endr;m1;m2
  exit 0
  object 424
.irp x,1,2;.word \x;.rept 2;.word \x;.endr;.endr
  exit 0
  object 440
.rept 2;.word x y;.endr
  msg p.s(3) : error: Unexpected text at end of line, ".word x y"
  msg p.s(3) : error: Unexpected text at end of line, ".word x y"
  exit 3
.rept 2;.rept 2;.word x y;.endr;.endr
  msg p.s(4) : error: Unexpected text at end of line, ".word x y"
  msg p.s(4) : error: Unexpected text at end of line, ".word x y"
  msg p.s(4) : error: Unexpected text at end of line, ".word x y"
  msg p.s(4) : error: Unexpected text at end of line, ".word x y"
  exit 3
.macro m;.word x y;.endm;.rept 2;m;.endr
  msg p.s(3) : error: Unexpected text at end of line, ".word x y"
  msg   in macro called from...
  msg p.s(6):
  msg p.s(3) : error: Unexpected text at end of line, ".word x y"
  msg   in macro called from...
  msg p.s(6):
  exit 3
.macro m;.rept 2;.word x y;.endr;.endm;m
  msg p.s(4) : error: Unexpected text at end of line, ".word x y"
  msg   in macro called from...
  msg p.s(7):
  msg p.s(4) : error: Unexpected text at end of line, ".word x y"
  msg   in macro called from...
  msg p.s(7):
  exit 3
.rept 2;.rept 2;.endr x;.endr y
  msg p.s(3) : error: Unexpected text at end of line, ".endr x"
  msg p.s(4) : error: Unexpected text at end of line, ".endr x"
  msg p.s(2) : error: Unexpected text at end of line, ".endr y"
  msg p.s(3) : error: Unexpected text at end of line, ".endr x"
  msg p.s(4) : error: Unexpected text at end of line, ".endr x"
  msg p.s(5) : error: Unexpected text at end of line, ".endr y"
  exit 3
.if 1;.rept 2;.else;.word 1;.endif;.endr;.word 9
  exit 0
  object 420
.if 0;.else;.rept 2;.else;.word 1;.endif;.endr;.word 9
  exit 0
  object 420
.rept 2;.if 0;.endr;.word 7;.endif
  msg p.s(4) : error: Expecting .else or .endif to match directive at p.s(3) but found .endr, ".endr"
  exit 3
.rept 2;.if 0;.endr;.word 7;.endif;.endr
  msg p.s(4) : error: Expecting .else or .endif to match directive at p.s(3) but found .endr, ".endr"
  msg p.s(4) : error: Expecting .else or .endif to match directive at p.s(3) but found .endr, ".endr"
  exit 3
.rept 2;.if 1;.word 1;.else;.endr;.word 7;.endif
  msg p.s(6) : error: Expecting .else or .endif to match directive at p.s(3) but found .endr, ".endr"
  exit 3
.rept 2;.if 0;.word 1;.else;.endr;.word 7;.endif
  exit 0
  object 420
.if 1;.rept 3;.word 4;.endif;.endif;.endr
  msg p.s(6) : error: Unexpected .endif, ".endif"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if 1;.if 1;.rept 3;.word 4;.endif;.endif;.endr
  exit 0
  object 428
.if 1;.if 1;.rept 2;.word 4;.endif;.endif;.endr;.endif
  msg p.s(9) : error: Unexpected .endif, ".endif"
  exit 3
.rept 2;.word 4;.endr;.endr
  msg p.s(5) : error: Unexpected .endr, ".endr"
  exit 3
.macro m;.endr;.word 3;.endm;.rept 2;.word 1;m;.word 2
  exit 0
  object 432
.macro m;.word 3;.endr;.endm;.rept 2;.word 1;m;.word 2
  exit 0
  object 436
.macro m;.rept 2;.endm;m;.word 1;.endr;.word 2
  exit 0
  object 428
.macro m;.rept 2;.word 5;.endm;m;.word 1;.endr;.word 2
  exit 0
  object 436
.macro m;.rept 2;.word 5;.endm;m;.word 1;.endr x;.word 2
  msg p.s(3) : error: Unexpected text at end of line, ".endr x"
  msg   in macro called from...
  msg p.s(6):
  msg p.s(8) : error: Unexpected text at end of line, ".endr x"
  exit 3
.irp x,5;.endr;.word \x
  exit 0
  object 420
.irp x,5,6;.endr;.word \x
  exit 0
  object 420
.irp x,5;.endr;.macro m;.word \x;.endm;m
  exit 0
  object 420
.irpc x,56;.endr;.word \x
  exit 0
  object 420
.irp x;.endr;.word \x
  msg p.s(4) : error: Unexpected end of line in expression, ".word"
  exit 3
.irp x,5;.endr;.word x
  msg p.s(4) : error: Illegal use of string in expression, ".word x"
  exit 3
.irp x,5;.endr;.word \x;.irp x,7;.endr;.word \x
  exit 0
  object 424
.irp x,5;.endr;.macro m x;.word \x;.endm;m 3
  exit 0
  object 420
.rept 0;.irp x,5;.endr;.endr;.word \x
  msg p.s(6) : error: Syntax error in expression, ".word \x"
  exit 3
.irp x,5;.word \y;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \y"
  exit 3
.irp x,5;.endr;.irp y,\x\x;.word \y;.endr
  exit 0
  object 420
.irp x,5;.endr;.ascii "\x"
  exit 0
  object 420
.irp x,5;.endr;.if 0;.word \x;.endif
  exit 0
  object 352
.rept 0;.if 1;.endr;.word 5;.endif
  msg p.s(4) : error: Expecting .else or .endif to match directive at p.s(3) but found .endr, ".endr"
  exit 3
.rept 0;.if 1;.endif;.endr;.word 5
  exit 0
  object 420
.rept 0;.endif;.endr;.word 5
  msg p.s(3) : error: Expecting .endr to match directive at p.s(2) but found .endif, ".endif"
  exit 3
.rept 0;.else;.endr;.word 5
  msg p.s(3) : error: Expecting .endr to match directive at p.s(2) but found .else, ".else"
  exit 3
.rept 0;.macro m;.endr;.endm;.endr;.word 5
  exit 0
  object 420
.rept 0;.word x y;.endr;.word 5
  exit 0
  object 420
.rept 0;"abc";.endr;.word 5
  msg p.s(3) : error: Syntax Error, ""abc""
  exit 3
.rept 0;.rept 2;.endr;.word 1;.endr;.word 5
  exit 0
  object 420
.rept -1;.word 1;.endr;.word 5
  exit 0
  object 420
.rept 0;.endm;.endr
  msg p.s(3) : error: Not legal outside macro expansion, ".endm"
  exit 3
.rept 0;.exitm;.endr
  msg p.s(3) : error: Not legal outside macro expansion, ".exitm"
  exit 3
.rept 0;.word 1;.endr x;.word 5
  msg p.s(4) : error: Unexpected text at end of line, ".endr x"
  exit 3
.rept 0;.word 1
  exit 0
  object 352
.irp x;.endr
  exit 0
  object 352
.rept 0;.include "nofile";.endr;.word 5
  exit 0
  object 420
.if 1;.rept 0;.endif;.endr;.word 5
  msg p.s(4) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  exit 3
.irp x,endif;.endr;.if 0;.\x;.word 1
  exit 0
  object 420
.irp x,endr;.endr;.rept 2;.word 1;.\x;.word 2
  exit 0
  object 428
.irp x,5;.endr;.word \xy
  msg p.s(4) : error: Syntax error in expression, ".word \xy"
  exit 3
.irp x,5;.endr;.word \X
  msg p.s(4) : error: Syntax error in expression, ".word \X"
  exit 3
.irp x,5;.endr;x=3;.word \x
  msg p.s(5) : error: Syntax error in expression, ".word \x"
  exit 3
.irp x,5;.endr;.word \x+x
  msg p.s(4) : error: Illegal use of string in expression, ".word 5+x"
  exit 3
.if 1;.rept 2;.endif;.if 0;.endr;.word 5;.endif;.word 6
  msg p.s(6) : error: Expecting .else or .endif to match directive at p.s(5) but found .endr, ".endr"
  exit 3
.if 1;.rept 2;.endif;.if 0;.endr;.word 5;.endif;.word 6;.endif
  msg p.s(6) : error: Expecting .else or .endif to match directive at p.s(5) but found .endr, ".endr"
  msg p.s(10) : error: Unexpected .endif, ".endif"
  exit 3
.rept 2;.macro m;.endm;.endr
  msg p.s(3) : error: Attempt to redefine m as a macro, ".macro m"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.word x;.include "nofile"
  msg p.s(3) : error: Could not open file nofile, ".include "nofile""
  exit 3
.word 1;.include "nofile";.word 2
  msg p.s(3) : error: Could not open file nofile, ".include "nofile""
  exit 3
.macro m;.rept 2;.word 1;.exitm;.endr;.endm;m;.word 2
  exit 0
  object 424
.macro m;.rept 2;.word 1;.exitm;.word 3;.endm;m;.word 2;.endr;.word 4
  exit 0
  object 436
.rept 2;.irp x,1,2;.word \x;.endr;.endr
  exit 0
  object 432
.irp x,a,b;.irp x,c;.endr;.ascii "\x";.endr
  exit 0
  object 420
.irp x,1,2;.word \x;.endr junk
  msg p.s(2) : error: Unexpected text at end of line, ".endr junk"
  msg p.s(4) : error: Unexpected text at end of line, ".endr junk"
  exit 3
.irp x,1,2;.word \x;.endr junk\x
  msg p.s(2) : error: Unexpected text at end of line, ".endr junk1"
  msg p.s(4) : error: Unexpected text at end of line, ".endr junk2"
  exit 3
.irpc x,ab;.ascii "\x";.endr \x
  msg p.s(2) : error: Unexpected text at end of line, ".endr a"
  msg p.s(4) : error: Unexpected text at end of line, ".endr b"
  exit 3
.if 1;.rept 2;.else;.endr;.endif;.if 1;.endr;.endif
  msg p.s(5) : error: Expecting .else or .endif to match directive at p.s(2) but found .endr, ".endr"
  msg p.s(5) : error: Expecting .else or .endif to match directive at p.s(2) but found .endr, ".endr"
  exit 3
.if 1;.if 1;.rept 2;.endif;.endif;.if 1;.else;.endr;.endif;.word 1
  msg p.s(9) : error: Expecting .else or .endif to match directive at p.s(7) but found .endr, ".endr"
  exit 3
.if 1;.rept 2;.word 1;.else;.endif;.if 1;.endr;.endif;.word 2
  exit 0
  object 424
.if 0;.rept 2;.word 1;.else;.word 3;.endif;.if 1;.endr;.endif;.word 2
  msg p.s(5) : error: Expecting .endr to match directive at p.s(3) but found .else, ".else"
  msg p.s(7) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  msg p.s(9) : error: Expecting .else or .endif to match directive at p.s(8) but found .endr, ".endr"
  exit 3
.rept 2;.if 1;.word 1;.endr;.else;.word 3;.endif;.word 2
  exit 0
  object 428
.rept 3;.if 0;.else;.word 3;.endr;.word 4;.endif;.word 2
  exit 0
  object 436
.macro m;.include "nofile";.word 1 x;.endm;m;.word 2 y
  msg p.s(3) : error: Could not open file nofile, ".include "nofile""
  msg   in macro called from...
  msg p.s(6):
  exit 3
.ent f;.include "nofile"
  msg p.s(3) : error: Could not open file nofile, ".include "nofile""
  exit 3
.if 1;.include "nofile"
  msg p.s(3) : error: Could not open file nofile, ".include "nofile""
  exit 3
.macro m;.endm;.macro n;.include "nofile"
  msg p.s(4) : error: Unexpected end of file search for end of macro definition, ".include "nofile""
  exit 3
.macro m;.irp x,0,1;.if \x;.exitm;.endif;.word 5;.endm;m;.word 6;.endr;.word 7
  msg p.s(11) : error: Expecting .else or .endif to match directive at p.s(4) but found .endr, ".endr"
  exit 3
.macro m;.word \@;.endm;.rept 2;m;.endr
  exit 0
  object 424
.macro m;.rept 2;.word \@;.endm;m;.endr;m;.endr
  exit 0
  object 432
.ifc a ,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a ,a ;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a, a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,  a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,a ;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a b,a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a  b,a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a	b,a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,a	;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a	,a	;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc  a,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a  ,a  ;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a ,a  ;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a , a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a+b , a+b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a + b,a + b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a + b,a+b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,a # c;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,b ,c;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,b , c;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a ,a,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "a b" ,"a b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "a  b","a b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a ,'a;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Missing / misplaced comma, ".ifc 'a ,'a"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc a(b) ,a(b);.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a( b),a(b);.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc $2 ,$2;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a ,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc ,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc  ,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifc a b"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifnc a ,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs "a" ,"a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a , a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.IFC a ,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x: .ifc a ,a;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.if 0;.ifc a ,a;.word 1;.else;.word 2;.endif;.endif
  exit 0
  object 352
.macro m;.ifc a ,a;.word 1;.else;.word 2;.endif;.endm;m
  exit 0
  object 420
.macro m p;.ifc \p,a;.word 1;.else;.word 2;.endif;.endm;m a
  exit 0
  object 420
.irp x,a;.ifc \x,a;.word 1;.else;.word 2;.endif;.endr
  exit 0
  object 420
.rept 2;.ifc a ,a;.word 1;.else;.word 2;.endif;.endr
  exit 0
  object 424
.rept 2;.ifc a,a;.word 1;.else;.word 2;.endif;.endr
  exit 0
  object 424
.ifc a,a;.word 1;.ifc b ,b;.word 3;.endif;.endif
  exit 0
  object 420
.ifc "a",a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,'a';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a','a';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a',"a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a b','a b';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a  b','a b';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a',a ;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a' ,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a',a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a,a;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: First string not terminated, ".ifc 'a,a"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc a,'a;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string not terminated, ".ifc a,'a"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc a,'a'b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifc a,'a'b"
  exit 3
.ifc 'a'b,ab;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Missing / misplaced comma, ".ifc 'a'b,ab"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc '',;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a''b',a'b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Missing / misplaced comma, ".ifc 'a''b',a'b"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc 'a\'b',a'b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Missing / misplaced comma, ".ifc 'a\'b',a'b"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc 'a\nb',a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,'a' ;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,'a' x;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifc a,'a' x"
  exit 3
.ifc 'A',a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs 'a',a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc ,'';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a','a',x;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifc 'a','a',x"
  exit 3
.ifc "a  b","a  b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a	b','a b';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,'a'	;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc 'a',a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a ,'a';.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Missing / misplaced comma, ".ifc 'a ,'a'"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
