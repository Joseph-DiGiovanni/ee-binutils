.rept 2;.word 1;.endr
  exit 0
  object 424
.rept 0;.word 1;.endr
  exit 0
  object 352
.rept -1;.word 1;.endr
  exit 0
  object 352
.rept 3;.word 1;.endr;.word 2
  exit 0
  object 432
.rep 2;.word 1;.endr
  exit 0
  object 424
.rept 2;.word 1;.endm
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.rept 2;.word 1;.endif
  msg p.s(4) : error: Unexpected .endif, ".endif"
  exit 3
.rept 2;.word 1
  exit 0
  object 420
.rept 2
  exit 0
  object 352
.rept 2 x;.word 1;.endr
  msg p.s(2) : error: Unexpected text at end of line, ".rept 2 x"
  exit 3
.rept 2,3;.word 1;.endr
  msg p.s(2) : error: Unexpected text at end of line, ".rept 2,3"
  exit 3
.rept x;.word 1;.endr
  msg p.s(2) : error: Constant integer expression required, ".rept x"
  msg p.s(4) : error: Unexpected .endr, ".endr"
  exit 3
.rept 1.5;.word 1;.endr
  msg p.s(2) : error: Constant integer expression required, ".rept 1.5"
  msg p.s(4) : error: Unexpected .endr, ".endr"
  exit 3
.rept 'a'/32;.word 1;.endr
  exit 0
  object 428
.rept y;.word 1;.endr;y=2
  msg p.s(2) : error: Constant integer expression required, ".rept y"
  msg p.s(4) : error: Unexpected .endr, ".endr"
  exit 3
y=2;.rept y;.word 1;.endr
  exit 0
  object 424
.endr
  msg p.s(2) : error: Unexpected .endr, ".endr"
  exit 3
.endr x
  msg p.s(2) : error: Unexpected .endr, ".endr x"
  exit 3
.rept 2;.rept 2;.word 1;.endr;.endr
  exit 0
  object 432
.rept 2;.rept 2;.word 1;.endr
  exit 0
  object 424
.rept 2;x:;.endr
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.rept 2;1:;.endr;.word 1b
  exit 0
  object 476
.rept 2;.if 1;.word 1;.endif;.endr
  exit 0
  object 424
.rept 2;.if 1;.word 1;.endr;.endif
  exit 0
  object 424
.rept 2;.if 1;.word 1;.endr
  exit 0
  object 424
.rept 2;.endif;.endr
  msg p.s(3) : error: Unexpected .endif, ".endif"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
.rept 2;.else;.endr
  msg p.s(3) : error: Unexpected .else, ".else"
  msg p.s(3) : error: Unexpected .else, ".else"
  exit 3
.rept 2;.exitm;.word 1;.endr
  msg p.s(3) : error: Not legal outside macro expansion, ".exitm"
  msg p.s(3) : error: Not legal outside macro expansion, ".exitm"
  exit 3
.rept 2;.mexit;.word 1;.endr
  msg p.s(3) : error: Not legal outside macro expansion, ".mexit"
  msg p.s(3) : error: Not legal outside macro expansion, ".mexit"
  exit 3
.rept 2;"x";.endr
  msg p.s(3) : error: Syntax Error, ""x""
  msg p.s(3) : error: Syntax Error, ""x""
  exit 3
.rept 2;.word \1;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \1"
  msg p.s(3) : error: Syntax error in expression, ".word \1"
  exit 3
.rept 2;.macro m;.endm;.endr
  msg p.s(3) : error: Attempt to redefine m as a macro, ".macro m"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.rept 2;.macro m;.endr;.endm
  exit 0
  object 352
.rept 0;.bogus;.endr
  exit 0
  object 352
.rept 2;.bogus;.endr
  msg p.s(3) : error: Unrecognised opcode ".bogus", ".bogus"
  msg p.s(3) : error: Unrecognised opcode ".bogus", ".bogus"
  exit 3
.rept 2;nop x;.endr
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  exit 3
.rept 0x100000002;.word 1;.endr
  exit 0
  object 424
.rept 0x80000001;.endr
  exit 0
  object 352
.REPT 2;.WORD 1;.ENDR
  exit 0
  object 424
.rept 2;.word 1;.ENDR
  exit 0
  object 424
.rept 2;  .endr;.word 1
  exit 0
  object 420
.rept 2;.endr;.endr
  msg p.s(4) : error: Unexpected .endr, ".endr"
  exit 3
.rept 2;.end;.endr
  msg p.s(3) : error: Illegal name specified, ".end"
  msg p.s(3) : error: Illegal name specified, ".end"
  exit 3
.rept 2;.word 1 # .endr;.endr
  exit 0
  object 424
.rept 2;.ascii ".endr";.endr
  exit 0
  object 428
.rept 2;.endrx;.endr
  msg p.s(3) : error: Unrecognised opcode ".endrx", ".endrx"
  msg p.s(3) : error: Unrecognised opcode ".endrx", ".endrx"
  exit 3
.rept 2;.endr2;.word 1
  msg p.s(3) : error: Unrecognised opcode ".endr2", ".endr2"
  exit 3
.rept 2;.endrep;.word 1
  msg p.s(3) : error: Unrecognised opcode ".endrep", ".endrep"
  exit 3
.irp x,1,2;.word x;.endr
  msg p.s(3) : error: Illegal use of string in expression, ".word x"
  msg p.s(3) : error: Illegal use of string in expression, ".word x"
  exit 3
.irp x,1,2;.word \x;.endr
  exit 0
  object 424
.irp x;.word \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  exit 3
.irp x,;.word \x;.endr
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  exit 3
.irp x 1,2;.word \x;.endr
  msg p.s(2) : error: Expected comma after name, ".irp x 1,2"
  msg p.s(3) : error: Syntax error in expression, ".word \x"
  msg p.s(4) : error: Unexpected .endr, ".endr"
  exit 3
.irp x,1 2;.word \x;.endr
  msg p.s(3) : error: Unexpected text at end of line, ".word 1 2"
  exit 3
.irp x,(1,2);.word \x;.endr
  msg p.s(3) : error: Missing / misplaced ')' in expression, ".word (1"
  msg p.s(3) : error: Unexpected text at end of line, ".word 2)"
  exit 3
.irp x,<1,2>;.word \x;.endr
  msg p.s(3) : error: Syntax error in expression, ".word <1"
  msg p.s(3) : error: Unexpected end of line in expression, ".word 2>"
  exit 3
.irp x,"1,2";.word \x;.endr
  msg p.s(3) : error: Unexpected text at end of line, ".word 2""
  exit 3
.irp x,1,,2;.word \x+0;.endr
  exit 0
  object 428
.irp 1,2;.word 1;.endr
  msg p.s(2) : error: Illegal name specified, ".irp 1,2"
  msg p.s(4) : error: Unexpected .endr, ".endr"
  exit 3
.irp $3,1;.word 1;.endr
  msg p.s(2) : error: Symbol $3 is already defined, ".irp $3,1"
  msg p.s(4) : error: Unexpected .endr, ".endr"
  exit 3
.irp x,1,2;.word \y;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \y"
  msg p.s(3) : error: Syntax error in expression, ".word \y"
  exit 3
.irp x,1,2;.word \x\x;.endr
  exit 0
  object 424
.irp x,a,b;.word \x;.endr;a=1;b=2
  exit 0
  object 424
.irp x,1,2;.endr
  exit 0
  object 352
.irp x,1,2
  exit 0
  object 352
.irp x,1,2;.word \x
  exit 0
  object 420
.irpc x,12;.word \x;.endr
  exit 0
  object 424
.irpc x,1,2;.word \x;.endr
  msg p.s(3) : error: Syntax error in expression, ".word ,"
  exit 3
.irpc x,"12";.word \x;.endr
  exit 0
  object 432
.irep x,1,2;.word \x;.endr
  exit 0
  object 424
.irepc x,12;.word \x;.endr
  exit 0
  object 424
.irp x,1,2;.irp y,3,4;.word \x*10+\y;.endr;.endr
  exit 0
  object 432
.irp x,1,2;.word \x;.endm
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.irp xy,1;.word \xy;.endr
  exit 0
  object 420
.irp xy,1;.word \x;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \x"
  exit 3
.irp X,1;.word \x;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \x"
  exit 3
.irp x,1;.word \X;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \X"
  exit 3
.irp x,1;.ascii "\x";.endr
  exit 0
  object 420
.irp x,1;.word 1\x;.endr
  exit 0
  object 420
.irp x,1;.word \x\();.endr
  msg p.s(3) : error: Unexpected text at end of line, ".word 1\()"
  exit 3
.irp x,1;.word \(x);.endr
  msg p.s(3) : error: Syntax error in expression, ".word \(x)"
  exit 3
.irp x,1;.word \@;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \@"
  exit 3
.rept 2;.word \@;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \@"
  msg p.s(3) : error: Syntax error in expression, ".word \@"
  exit 3
.irp x,1;.word \0;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \0"
  exit 3
.irp x,1;.word \1;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \1"
  exit 3
.irp x,1;.word \\x;.endr
  msg p.s(3) : error: Syntax error in expression, ".word \1"
  exit 3
.macro m;.word 1;.endm;m;m
  exit 0
  object 424
.macro m;.word 1;.endm
  exit 0
  object 352
.macro m;.word 1;.endm;m x
  exit 0
  object 420
.macro m a;.word \a;.endm;m 3
  exit 0
  object 420
.macro m a;.word a;.endm;m 3
  msg p.s(3) : error: Illegal use of macro parameter in expression, ".word a"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a,b;.word \a,\b;.endm;m 3,4
  exit 0
  object 424
.macro m a b;.word \a,\b;.endm;m 3,4
  exit 0
  object 424
.macro m a,b;.word \a,\b;.endm;m 3 4
  msg p.s(3) : error: Unexpected text at end of line, ".word 3 4,"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a,b;.word \a,\b;.endm;m 3
  msg p.s(3) : error: Unexpected end of line in expression, ".word 3,"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a,b;.word \a+0,\b+0;.endm;m 3
  exit 0
  object 424
.macro m a,b;.word \a,\b;.endm;m 3,4,5
  exit 0
  object 424
.macro m a=5;.word \a;.endm;m
  exit 0
  object 420
.macro m a=5;.word \a;.endm;m 2
  exit 0
  object 420
.macro m a;.word \a;.endm;m a=7
  exit 0
  object 420
.macro m a,b;.word \a,\b;.endm;m b=1,a=2
  exit 0
  object 424
.macro m;.word \1;.endm;m 3
  exit 0
  object 420
.macro m;.word \0;.endm;m 3
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m;.word \@;.endm;m;m
  exit 0
  object 424
.macro m;.word \1,\2;.endm;m 3,4
  exit 0
  object 424
.macro m;.word narg;.endm;m 3,4
  exit 0
  object 496
.macro m;.word \narg;.endm;m 3,4
  msg p.s(3) : error: Syntax error in expression, ".word \narg"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a;.exitm;.word 1;.endm;m 1
  exit 0
  object 352
.macro m a;.mexit;.word 1;.endm;m 1
  exit 0
  object 352
.macro m a;.word 2;.exitm x;.word 1;.endm;m 1
  msg p.s(7) : error: Unexpected text at end of line, ".exitm x"
  exit 3
.macro m;.endm;.macro m;.endm
  msg p.s(4) : error: Attempt to redefine m as a macro, ".macro m"
  msg p.s(5) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro m;.endm;.purgem m;.macro m;.endm
  exit 0
  object 352
.macro m;.endm;.purgem m;m
  msg p.s(5) : error: Unrecognised opcode "m", "m"
  exit 3
.macro m;.endm;.purgem m;.purgem m
  msg p.s(5) : error: m is not a macro, ".purgem m"
  exit 3
.purgem x
  msg p.s(2) : error: x is not a macro, ".purgem x"
  exit 3
.purgem 1
  msg p.s(2) : error: Illegal name specified, ".purgem 1"
  exit 3
.purgem m x
  msg p.s(2) : error: m is not a macro, ".purgem m x"
  exit 3
.macro m;.endm;.purgem m x
  msg p.s(4) : error: Unexpected text at end of line, ".purgem m x"
  exit 3
.macro nop;.word 7;.endm;nop
  exit 0
  object 420
.macro addu;.word 7;.endm;addu
  msg p.s(5) : error: Unexpected end of line in expression, "addu"
  exit 3
.macro word;.word 7;.endm;word
  exit 0
  object 420
.macro .word;.word 7;.endm
  exit 0
  object 352
.macro .x;.word 7;.endm;.x
  exit 0
  object 420
.macro M;.word 7;.endm;m
  exit 0
  object 420
.macro m;.word 7;.endm;M
  exit 0
  object 420
.macro m;.word 7;.endm;m.x
  exit 0
  object 420
.macro 1m;.endm
  msg p.s(2) : error: Illegal name specified, ".macro 1m"
  msg p.s(3) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro m$;.endm
  exit 0
  object 352
.macro $m;.endm
  exit 0
  object 352
.macro m_x.y;.word 1;.endm;m_x.y
  exit 0
  object 420
.macro m;.endm x
  msg p.s(3) : error: Unexpected text at end of line, ".endm x"
  exit 3
.macro m;.endm;.endm
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.endm
  msg p.s(2) : error: Not legal outside macro expansion, ".endm"
  exit 3
.endm x
  msg p.s(2) : error: Not legal outside macro expansion, ".endm x"
  exit 3
.macro m;.macro n;.word 2;.endm;.word 1;.endm;m;n
  exit 0
  object 424
.macro m;.macro n;.word 2;.endm;.endm;.word 1
  exit 0
  object 420
.macro m;.word 1;.endm;.macro n;m;m;.endm;n
  exit 0
  object 424
.macro m;.if 1;.word 1;.endm;m;.endif
  exit 0
  object 420
.macro m;.endif;.endm;.if 1;m
  exit 0
  object 352
.macro m a;.irp x,\a;.word \x;.endr;.endm;m 5
  exit 0
  object 420
.macro m;.word 1;nop x;.endm;m;m
  msg p.s(4) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(6):
  msg p.s(4) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(7):
  exit 3
.macro m;.word 1;.endm;m;nop x
  msg p.s(6) : error: Unexpected text at end of line, "nop x"
  exit 3
.macro m;.word \a;.endm;m
  msg p.s(3) : error: Syntax error in expression, ".word \a"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a;.word \a;.endm;m "1,2"
  exit 0
  object 420
.macro m a;.word \a;.endm;m <1,2>
  msg p.s(3) : error: Syntax error in expression, ".word <1"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a;.word \a;.endm;m (1,2)
  msg p.s(3) : error: Missing / misplaced ')' in expression, ".word (1"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a;.ascii "\a";.endm;m xyz
  exit 0
  object 420
.macro m a;.ascii "\a";.endm;m "xyz"
  msg p.s(3) : error: Unexpected text at end of line, ".ascii ""xyz"""
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a;.word \a;.endm;m  5
  exit 0
  object 420
.macro m a;.word \a;.endm;m 5 
  exit 0
  object 420
.macro m a,b;.word \a;.word \b;.endm;m ,6
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  msg   in macro called from...
  msg p.s(6):
  exit 3
.macro m a,a;.endm
  msg p.s(2) : error: Parameter name a repeated, ".macro m a,a"
  msg p.s(3) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro m a,;.endm
  exit 0
  object 352
.macro m ,a;.endm
  exit 0
  object 352
.macro m a b c;.word \a+\b+\c;.endm;m 1,2,3
  exit 0
  object 420
.macro m a=;.word \a+0;.endm;m
  exit 0
  object 420
.macro m a:req;.word \a;.endm;m
  msg p.s(2) : error: Illegal name specified, ".macro m a:req"
  msg p.s(3) : error: Syntax error in expression, ".word \a"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  msg p.s(5) : error: Unrecognised opcode "m", "m"
  exit 3
.macro m a:vararg;.word \a;.endm;m 1,2
  msg p.s(2) : error: Illegal name specified, ".macro m a:vararg"
  msg p.s(3) : error: Syntax error in expression, ".word \a"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  msg p.s(5) : error: Unrecognised opcode "m", "m 1,2"
  exit 3
.macro m 1;.endm
  msg p.s(2) : error: Illegal name specified, ".macro m 1"
  msg p.s(3) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro m a;x\a:;.endm;m 1;.word x1
  exit 0
  object 492
.macro m a;.word \a\a;.endm;m 2
  exit 0
  object 420
.macro m a;.word \ab;.endm;m 2
  msg p.s(3) : error: Syntax error in expression, ".word \ab"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m ab;.word \a;.endm;m 2
  msg p.s(3) : error: Syntax error in expression, ".word \a"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a;.word \A;.endm;m 2
  msg p.s(3) : error: Syntax error in expression, ".word \A"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m;.word 1
  msg p.s(2) : error: Unexpected end of file search for end of macro definition, ".word 1"
  exit 3
.macro m
  msg p.s(2) : error: Unexpected end of file search for end of macro definition, ".macro m"
  exit 3
.macro
  msg p.s(2) : error: Illegal name specified, ".macro"
  exit 3
.macro m;"x";.endm
  exit 0
  object 352
.macro m;.endm;.rept 2;m;.endr
  exit 0
  object 352
.macro m;.word 1;.endm;.irp x,1,2;m;.endr
  exit 0
  object 424
.macro m;.word 1;.endm;.if 0;m;.endif
  exit 0
  object 352
.macro m;.word 1;.endm;.if 0;.purgem m;.endif;m
  exit 0
  object 420
.macro m;.word 1;.endm;.rept 0;m;.endr
  exit 0
  object 352
.macro m a;.ifc \a,x;.word 1;.else;.word 2;.endif;.endm;m x;m y
  exit 0
  object 424
.macro m a;.ifb \a;.word 1;.endif;.endm;m
  msg p.s(3) : error: Unrecognised opcode ".ifb", ".ifb"
  msg   in macro called from...
  msg p.s(7):
  msg p.s(5) : error: Unexpected .endif, ".endif"
  msg   in macro called from...
  msg p.s(7):
  exit 3
.macro m a;.ifnb \a;.word 1;.endif;.endm;m 1
  msg p.s(3) : error: Unrecognised opcode ".ifnb", ".ifnb 1"
  msg   in macro called from...
  msg p.s(7):
  msg p.s(5) : error: Unexpected .endif, ".endif"
  msg   in macro called from...
  msg p.s(7):
  exit 3
.macro m;.word 1;.endm;x: m
  exit 0
  object 436
.macro m;.word 1;.endm;x:m
  exit 0
  object 436
.macro m;x:;.endm;m;m
  msg p.s(3) : error: Label x multiply defined, "x:"
  msg   in macro called from...
  msg p.s(6):
  exit 3
.macro m;1:;.word 1b;.endm;m;m
  exit 0
  object 488
.irp x,1;.endr;.word x
  msg p.s(4) : error: Illegal use of string in expression, ".word x"
  exit 3
.irp x,1;.endr;.irp x,2;.word \x;.endr
  exit 0
  object 420
x:;.irp x,1;.word \x;.endr
  msg p.s(3) : error: Symbol x is already defined, ".irp x,1"
  msg p.s(4) : error: Syntax error in expression, ".word \x"
  msg p.s(5) : error: Unexpected .endr, ".endr"
  exit 3
x=3;.irp x,1;.word \x;.endr
  msg p.s(3) : error: Symbol x is already defined, ".irp x,1"
  msg p.s(4) : error: Syntax error in expression, ".word \x"
  msg p.s(5) : error: Unexpected .endr, ".endr"
  exit 3
.irp x,1;.endr;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.irp x,1;.endr;x=3;.word x
  exit 0
  object 420
.irp x,1;.word x+1;.endr
  msg p.s(3) : error: Illegal use of string in expression, ".word x+1"
  exit 3
.irp x,1;nop;.endr;.globl x
  exit 0
  object 420
.irpc x,1;.endr;.word x
  msg p.s(4) : error: Illegal use of string in expression, ".word x"
  exit 3
.irp x,1;.word \x;.endr;.irp x,1;.word \x;.endr
  exit 0
  object 424
.macro m a;.endm;.word a
  exit 0
  object 492
.macro m a;.endm;a:
  exit 0
  object 368
.macro m a;.endm;m 1;.word a
  exit 0
  object 492
.macro m a;.word a;.endm
  exit 0
  object 352
.macro m a;.endm;.irp a,1;.word \a;.endr
  exit 0
  object 420
.macro m,a;.word \a;.endm;m 1
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m a b,c;.word \a,\b,\c;.endm;m 1,2,3
  exit 0
  object 428
.macro m a=1,b=2;.word \a,\b;.endm;m ,5
  exit 0
  object 424
.macro m a=1,b=2;.word \a,\b;.endm;m b=5
  exit 0
  object 424
.macro m a=1,b=2;.word \a,\b;.endm;m c=5
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.macro m a=1,b=2;.word \a,\b;.endm;m a = 5
  exit 0
  object 424
.macro m a;.word \a;.endm;m 'a,b'
  exit 0
  object 420
.macro m a;.word \a;.endm;m "a",1
  exit 0
  object 420
.macro m a,b;.word \a;.word \b;.endm;m "1" ,2
  exit 0
  object 424
.macro m a,b;.word \a;.word \b;.endm;m (1),2
  exit 0
  object 424
.macro m a;.ascii "\a";.endm;m a\b
  exit 0
  object 420
.macro m a;.word \a;.endm;m \a
  msg p.s(3) : error: Syntax error in expression, ".word \a"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m;.word \9;.endm;m 1,2,3,4,5,6,7,8,9
  exit 0
  object 420
.macro m;.word \10;.endm;m 1,2,3,4,5,6,7,8,9,10
  exit 0
  object 420
.macro m a;.word \1;.endm;m 5
  exit 0
  object 420
.macro m a;.word \1+\a;.endm;m 5
  exit 0
  object 420
.macro m;.word \@;.endm;m;.irp x,1;m;.endr;m
  exit 0
  object 428
.macro m;.word \@;.word \@;.endm;m;m
  exit 0
  object 432
.macro m;.ascii "\@";.endm;m
  exit 0
  object 420
.macro m a;.word \a;.endm;m;m 1;m
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  msg   in macro called from...
  msg p.s(5):
  msg p.s(3) : error: Unexpected end of line in expression, ".word"
  msg   in macro called from...
  msg p.s(7):
  exit 3
.macro m;.word 1;.endm;M;m;mM
  msg p.s(7) : error: Unrecognised opcode "mm", "mm"
  exit 3
.macro m;.word 1;.endm;.m
  msg p.s(5) : error: Unrecognised opcode ".m", ".m"
  exit 3
.macro .m;.word 1;.endm;.m
  exit 0
  object 420
.macro .m;.word 1;.endm;m
  msg p.s(5) : error: Unrecognised opcode "m", "m"
  exit 3
.macro .text;.word 1;.endm;.text
  msg p.s(2) : error: Attempt to redefine .text as a macro, ".macro .text"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro m.x;.word 1;.endm;m.x
  exit 0
  object 420
.macro m.x;.word 1;.endm;m
  exit 0
  object 420
.macro m;.word 1;.endm;m.xyz 1
  exit 0
  object 420
.macro m a;.word \a;.endm;m.q 7
  msg p.s(3) : error: Unexpected text at end of line, ".word .q 7"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro lw;.word 1;.endm;lw
  msg p.s(5) : error: Unexpected end of line in expression, "lw"
  exit 3
.macro li;.word 1;.endm;li
  msg p.s(5) : error: Unexpected end of line in expression, "li"
  exit 3
.macro b;.word 1;.endm;b
  msg p.s(5) : error: Unexpected end of line in expression, "b"
  exit 3
.macro vadd;.word 1;.endm;vadd
  msg p.s(5) : error: Illegal addressing mode, "vadd"
  exit 3
.macro foo;.word 1;.endm;foo:
  msg p.s(5) : error: Label foo multiply defined, "foo:"
  exit 3
.macro m;.word 1;.endm;x: m;.word x
  exit 0
  object 496
.macro m;.endm;.macro M;.endm
  msg p.s(4) : error: Attempt to redefine m as a macro, ".macro m"
  msg p.s(5) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro m;.endm;.purgem M;m
  msg p.s(4) : error: M is not a macro, ".purgem M"
  exit 3
.macro m;.endm;.purgem m,n
  msg p.s(4) : error: Unexpected text at end of line, ".purgem m,n"
  exit 3
.macro m;.endm;.macro n;.endm;.purgem m,n;m
  msg p.s(6) : error: Unexpected text at end of line, ".purgem m,n"
  msg p.s(7) : error: Unrecognised opcode "m", "m"
  exit 3
.macro m a;.word \a;.endm;.rept 2;m 1;.endr
  exit 0
  object 424
.macro m;.rept 2;.word 1;.endr;.endm;m
  exit 0
  object 424
.macro m;.rept 2;.word 1;.endm;m;.endr
  exit 0
  object 424
.macro m a;.irpc c,\a;.word \c;.endr;.endm;m 12
  exit 0
  object 424
.macro m;.word 1;.exitm;.word 2;.endm;.rept 2;m;.endr
  exit 0
  object 424
.macro m;.if 1;.exitm;.endif;.word 2;.endm;m;.word 3
  exit 0
  object 420
.macro m;.if 1;.exitm;.endif;.word 2;.endm;m;.endif;.word 3
  exit 0
  object 420
.rept 2;.exitm;.endr
  msg p.s(3) : error: Not legal outside macro expansion, ".exitm"
  msg p.s(3) : error: Not legal outside macro expansion, ".exitm"
  exit 3
.word 1;.macro m
  msg p.s(3) : error: Unexpected end of file search for end of macro definition, ".macro m"
  exit 3
.macro m;nop x;.endm;m;.rept 2;m;.endr
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(5):
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(7):
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(7):
  exit 3
.macro m;.rept 2;nop x;.endr;.endm;m
  msg p.s(4) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(7):
  msg p.s(4) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(7):
  exit 3
.macro m;nop x;.endm;.macro n;.rept 2;m;.endr;.endm;n
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(7):
  msg   in macro called from...
  msg p.s(10):
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  msg   in macro called from...
  msg p.s(7):
  msg   in macro called from...
  msg p.s(10):
  exit 3
.macro m;.word x;.endm;m
  exit 0
  object 492
.macro m;.word 1;.endm;m;m;m
  exit 0
  object 428
.macro m;.fail 600;.endm;m
  msg p.s(3) : warning: .fail 600, ".fail 600"
  msg   in macro called from...
  msg p.s(5):
  exit 0
  object 352
.macro m;.err;.endm;m
  msg p.s(3) : error: .err directive, ".err"
  msg   in macro called from...
  msg p.s(5):
  exit 3
.macro m;.endm;.rept 2;.endm;.endr
  msg p.s(5) : error: Not legal outside macro expansion, ".endm"
  msg p.s(5) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .byte;.word 7;.endm
  exit 0
  object 352
.macro .half;.word 7;.endm
  exit 0
  object 352
.macro .dword;.word 7;.endm
  exit 0
  object 352
.macro .float;.word 7;.endm
  exit 0
  object 352
.macro .double;.word 7;.endm
  exit 0
  object 352
.macro .ascii;.word 7;.endm
  exit 0
  object 352
.macro .asciiz;.word 7;.endm
  exit 0
  object 352
.macro .align;.word 7;.endm
  exit 0
  object 352
.macro .space;.word 7;.endm
  exit 0
  object 352
.macro .data;.word 7;.endm
  msg p.s(2) : error: Attempt to redefine .data as a macro, ".macro .data"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .text;.word 7;.endm
  msg p.s(2) : error: Attempt to redefine .text as a macro, ".macro .text"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .bss;.word 7;.endm
  msg p.s(2) : error: Attempt to redefine .bss as a macro, ".macro .bss"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .globl;.word 7;.endm
  exit 0
  object 352
.macro .set;.word 7;.endm
  exit 0
  object 352
.macro .equ;.word 7;.endm
  exit 0
  object 352
.macro .ent;.word 7;.endm
  exit 0
  object 352
.macro .end;.word 7;.endm
  exit 0
  object 352
.macro .if;.word 7;.endm
  exit 0
  object 352
.macro .else;.word 7;.endm
  exit 0
  object 352
.macro .endif;.word 7;.endm
  exit 0
  object 352
.macro .rept;.word 7;.endm
  exit 0
  object 352
.macro .endr;.word 7;.endm
  exit 0
  object 352
.macro .macro;.word 7;.endm
  exit 0
  object 352
.macro .endm;.word 7;.endm
  exit 0
  object 352
.macro .include;.word 7;.endm
  exit 0
  object 352
.macro .section;.word 7;.endm
  exit 0
  object 352
.macro .rdata;.word 7;.endm
  msg p.s(2) : error: Attempt to redefine .rdata as a macro, ".macro .rdata"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .sdata;.word 7;.endm
  msg p.s(2) : error: Attempt to redefine .sdata as a macro, ".macro .sdata"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .comm;.word 7;.endm
  exit 0
  object 352
.macro .lcomm;.word 7;.endm
  exit 0
  object 352
.macro .extern;.word 7;.endm
  exit 0
  object 352
.macro .file;.word 7;.endm
  exit 0
  object 352
.macro .frame;.word 7;.endm
  exit 0
  object 352
.macro .mask;.word 7;.endm
  exit 0
  object 352
.macro .org;.word 7;.endm
  exit 0
  object 352
.macro .fill;.word 7;.endm
  exit 0
  object 352
.macro .quad;.word 7;.endm
  exit 0
  object 352
.macro .octa;.word 7;.endm
  exit 0
  object 352
.macro .int;.word 7;.endm
  exit 0
  object 352
.macro .long;.word 7;.endm
  exit 0
  object 352
.macro .short;.word 7;.endm
  exit 0
  object 352
.macro .single;.word 7;.endm
  exit 0
  object 352
.macro .string;.word 7;.endm
  exit 0
  object 352
.macro .zero;.word 7;.endm
  exit 0
  object 352
.macro .skip;.word 7;.endm
  exit 0
  object 352
.macro .hword;.word 7;.endm
  exit 0
  object 352
.macro .sbss;.word 7;.endm
  msg p.s(2) : error: Attempt to redefine .sbss as a macro, ".macro .sbss"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .lit4;.word 7;.endm
  msg p.s(2) : error: Attempt to redefine .lit4 as a macro, ".macro .lit4"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .err;.word 7;.endm
  exit 0
  object 352
.macro .fail;.word 7;.endm
  exit 0
  object 352
.macro .abort;.word 7;.endm
  exit 0
  object 352
.macro .weak;.word 7;.endm
  exit 0
  object 352
.macro .type;.word 7;.endm
  exit 0
  object 352
.macro .size;.word 7;.endm
  exit 0
  object 352
.macro .gpword;.word 7;.endm
  exit 0
  object 352
.macro .cpload;.word 7;.endm
  exit 0
  object 352
.macro .option;.word 7;.endm
  exit 0
  object 352
.macro .previous;.word 7;.endm
  exit 0
  object 352
.macro .irp;.word 7;.endm
  exit 0
  object 352
.macro .exitm;.word 7;.endm
  exit 0
  object 352
.macro .purgem;.word 7;.endm
  exit 0
  object 352
.macro .eject;.word 7;.endm
  exit 0
  object 352
.macro .list;.word 7;.endm
  exit 0
  object 352
x:;.macro x;.endm
  msg p.s(3) : error: Attempt to redefine x as a macro, ".macro x"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
x=1;.macro x;.endm
  msg p.s(3) : error: Attempt to redefine x as a macro, ".macro x"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.globl x;.macro x;.endm
  exit 0
  object 352
.extern x;.macro x;.endm
  msg p.s(3) : error: Attempt to redefine x as a macro, ".macro x"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.comm x,4;.macro x;.endm
  msg p.s(3) : error: Attempt to redefine x as a macro, ".macro x"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.irp x,1;.endr;.macro x;.endm
  msg p.s(4) : error: Attempt to redefine x as a macro, ".macro x"
  msg p.s(5) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .rodata;.endm
  msg p.s(2) : error: Attempt to redefine .rodata as a macro, ".macro .rodata"
  msg p.s(3) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .lit8;.endm
  msg p.s(2) : error: Attempt to redefine .lit8 as a macro, ".macro .lit8"
  msg p.s(3) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .comment;.endm
  exit 0
  object 352
.section .foo;.macro .foo;.endm
  msg p.s(3) : error: Attempt to redefine .foo as a macro, ".macro .foo"
  msg p.s(4) : error: Not legal outside macro expansion, ".endm"
  exit 3
.macro .foo;.endm;.section .foo
  msg p.s(4) : error: Illegal section name specified, ".section .foo"
  exit 3
.macro x;.endm;x=1
  exit 0
  object 352
.macro x;.endm;.globl x
  exit 0
  object 352
.macro x;.endm;.word x
  msg p.s(4) : error: Illegal use of macro in expression, ".word x"
  exit 3
.macro x;.endm;.irp x,1;.endr
  msg p.s(4) : error: Symbol x is already defined, ".irp x,1"
  msg p.s(5) : error: Unexpected .endr, ".endr"
  exit 3
.macro x;.endm;.equ x,1
  exit 0
  object 352
.macro x;.endm;.comm x,4
  exit 0
  object 352
.macro x;.endm;.ifdef x;.word 1;.endif
  exit 0
  object 420
.macro X;.endm;X:
  exit 0
  object 368
.macro X;.endm;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.macro $x;.endm;$x
  exit 0
  object 352
.macro m;.endm;.purgem m;m:
  exit 0
  object 368
