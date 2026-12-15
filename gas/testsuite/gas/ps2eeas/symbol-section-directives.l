.comm
  msg p.s(2) : error: Illegal name specified, ".comm"
  exit 3
.comm x
  msg p.s(2) : error: Missing / misplaced comma, ".comm x"
  exit 3
.comm x,
  msg p.s(2) : error: Unexpected end of line in expression, ".comm x,"
  exit 3
.comm x,4
  exit 0
  object 368
.comm x,4,8
  exit 0
  object 368
.comm x,4,3
  exit 0
  object 368
.comm x 4
  msg p.s(2) : error: Missing / misplaced comma, ".comm x 4"
  exit 3
.comm x,-1
  exit 0
  object 368
.comm x,0
  exit 0
  object 368
.comm x,y
  msg p.s(2) : error: Constant integer expression required, ".comm x,y"
  exit 3
.comm x,4x
  msg p.s(2) : error: Unexpected text at end of line, ".comm x,4x"
  exit 3
.comm 1,4
  msg p.s(2) : error: Illegal name specified, ".comm 1,4"
  exit 3
.comm $3,4
  exit 0
  object 352
.comm "x",4
  msg p.s(2) : error: Illegal name specified, ".comm "x",4"
  exit 3
.comm x.y,4
  exit 0
  object 372
.comm x$,4
  exit 0
  object 368
.comm .x,4
  exit 0
  object 368
.comm x,0x80000000
  exit 0
  object 368
.comm x,1.5
  msg p.s(2) : error: Constant integer expression required, ".comm x,1.5"
  exit 3
.comm x,'a'
  exit 0
  object 368
.comm x,,4
  msg p.s(2) : error: Syntax error in expression, ".comm x,,4"
  exit 3
.comm x ,4
  exit 0
  object 368
.comm x, 4
  exit 0
  object 368
.comm ,4
  msg p.s(2) : error: Illegal name specified, ".comm ,4"
  exit 3
.comm x,4,
  msg p.s(2) : error: Unexpected end of line in expression, ".comm x,4,"
  exit 3
.comm x,4,y
  msg p.s(2) : error: Constant integer expression required, ".comm x,4,y"
  exit 3
.comm x,y-x
  msg p.s(2) : error: Constant integer expression required, ".comm x,y-x"
  exit 3
.comm x,.
  msg p.s(2) : error: Constant integer expression required, ".comm x,."
  exit 3
.comm x;x:
  msg p.s(2) : error: Missing / misplaced comma, ".comm x"
  exit 3
.lcomm
  msg p.s(2) : error: Illegal name specified, ".lcomm"
  exit 3
.lcomm x
  msg p.s(2) : error: Missing / misplaced comma, ".lcomm x"
  exit 3
.lcomm x,
  msg p.s(2) : error: Unexpected end of line in expression, ".lcomm x,"
  exit 3
.lcomm x,4
  exit 0
  object 432
.lcomm x,4,8
  exit 0
  object 432
.lcomm x,4,3
  msg p.s(2) : error: Alignment boundary (3) must be a power of 2, ".lcomm x,4,3"
  exit 3
.lcomm x 4
  msg p.s(2) : error: Missing / misplaced comma, ".lcomm x 4"
  exit 3
.lcomm x,-1
  exit 0
  object 432
.lcomm x,0
  exit 0
  object 432
.lcomm x,y
  msg p.s(2) : error: Constant integer expression required, ".lcomm x,y"
  exit 3
.lcomm x,4x
  msg p.s(2) : error: Unexpected text at end of line, ".lcomm x,4x"
  exit 3
.lcomm 1,4
  msg p.s(2) : error: Illegal name specified, ".lcomm 1,4"
  exit 3
.lcomm $3,4
  msg p.s(2) : error: Label $3 multiply defined, ".lcomm $3,4"
  exit 3
.lcomm "x",4
  msg p.s(2) : error: Illegal name specified, ".lcomm "x",4"
  exit 3
.lcomm x.y,4
  exit 0
  object 436
.lcomm x$,4
  exit 0
  object 432
.lcomm .x,4
  exit 0
  object 432
.lcomm x,1.5
  msg p.s(2) : error: Constant integer expression required, ".lcomm x,1.5"
  exit 3
.lcomm x,'a'
  exit 0
  object 432
.lcomm x,,4
  msg p.s(2) : error: Syntax error in expression, ".lcomm x,,4"
  exit 3
.lcomm x ,4
  exit 0
  object 432
.lcomm x, 4
  exit 0
  object 432
.lcomm ,4
  msg p.s(2) : error: Illegal name specified, ".lcomm ,4"
  exit 3
.lcomm x,4,
  msg p.s(2) : error: Unexpected end of line in expression, ".lcomm x,4,"
  exit 3
.lcomm x,4,y
  msg p.s(2) : error: Constant integer expression required, ".lcomm x,4,y"
  exit 3
.lcomm x,y-x
  msg p.s(2) : error: Constant integer expression required, ".lcomm x,y-x"
  exit 3
.lcomm x,.
  msg p.s(2) : error: Constant integer expression required, ".lcomm x,."
  exit 3
.lcomm x;x:
  msg p.s(2) : error: Missing / misplaced comma, ".lcomm x"
  exit 3
.xcom
  msg p.s(2) : error: Illegal name specified, ".xcom"
  exit 3
.xcom x
  msg p.s(2) : error: Missing / misplaced comma, ".xcom x"
  exit 3
.xcom x,
  msg p.s(2) : error: Unexpected end of line in expression, ".xcom x,"
  exit 3
.xcom x,4
  exit 0
  object 368
.xcom x,4,8
  exit 0
  object 368
.xcom x,4,3
  exit 0
  object 368
.xcom x 4
  msg p.s(2) : error: Missing / misplaced comma, ".xcom x 4"
  exit 3
.xcom x,-1
  exit 0
  object 368
.xcom x,0
  exit 0
  object 368
.xcom x,y
  msg p.s(2) : error: Constant integer expression required, ".xcom x,y"
  exit 3
.xcom x,4x
  msg p.s(2) : error: Unexpected text at end of line, ".xcom x,4x"
  exit 3
.xcom 1,4
  msg p.s(2) : error: Illegal name specified, ".xcom 1,4"
  exit 3
.xcom $3,4
  exit 0
  object 352
.xcom "x",4
  msg p.s(2) : error: Illegal name specified, ".xcom "x",4"
  exit 3
.xcom x.y,4
  exit 0
  object 372
.xcom x$,4
  exit 0
  object 368
.xcom .x,4
  exit 0
  object 368
.xcom x,0x80000000
  exit 0
  object 368
.xcom x,1.5
  msg p.s(2) : error: Constant integer expression required, ".xcom x,1.5"
  exit 3
.xcom x,'a'
  exit 0
  object 368
.xcom x,,4
  msg p.s(2) : error: Syntax error in expression, ".xcom x,,4"
  exit 3
.xcom x ,4
  exit 0
  object 368
.xcom x, 4
  exit 0
  object 368
.xcom ,4
  msg p.s(2) : error: Illegal name specified, ".xcom ,4"
  exit 3
.xcom x,4,
  msg p.s(2) : error: Unexpected end of line in expression, ".xcom x,4,"
  exit 3
.xcom x,4,y
  msg p.s(2) : error: Constant integer expression required, ".xcom x,4,y"
  exit 3
.xcom x,y-x
  msg p.s(2) : error: Constant integer expression required, ".xcom x,y-x"
  exit 3
.xcom x,.
  msg p.s(2) : error: Constant integer expression required, ".xcom x,."
  exit 3
.xcom x;x:
  msg p.s(2) : error: Missing / misplaced comma, ".xcom x"
  exit 3
.size
  msg p.s(2) : error: Illegal name specified, ".size"
  exit 3
.size x
  msg p.s(2) : error: Missing / misplaced comma, ".size x"
  exit 3
.size x,
  msg p.s(2) : error: Unexpected end of line in expression, ".size x,"
  exit 3
.size x,4
  exit 0
  object 368
.size x,4,8
  msg p.s(2) : error: Unexpected text at end of line, ".size x,4,8"
  exit 3
.size x,4,3
  msg p.s(2) : error: Unexpected text at end of line, ".size x,4,3"
  exit 3
.size x 4
  msg p.s(2) : error: Missing / misplaced comma, ".size x 4"
  exit 3
.size x,-1
  exit 0
  object 368
.size x,0
  exit 0
  object 368
.size x,y
  msg p.s(2) : error: Constant integer expression required, ".size x,y"
  exit 3
.size x,4x
  msg p.s(2) : error: Unexpected text at end of line, ".size x,4x"
  exit 3
.size 1,4
  msg p.s(2) : error: Illegal name specified, ".size 1,4"
  exit 3
.size $3,4
  exit 0
  object 352
.size "x",4
  msg p.s(2) : error: Illegal name specified, ".size "x",4"
  exit 3
.size x.y,4
  exit 0
  object 372
.size x$,4
  exit 0
  object 368
.size .x,4
  exit 0
  object 368
.size x,0x80000000
  exit 0
  object 368
.size x,1.5
  msg p.s(2) : error: Constant integer expression required, ".size x,1.5"
  exit 3
.size x,'a'
  exit 0
  object 368
.size x,,4
  msg p.s(2) : error: Syntax error in expression, ".size x,,4"
  exit 3
.size x ,4
  exit 0
  object 368
.size x, 4
  exit 0
  object 368
.size ,4
  msg p.s(2) : error: Illegal name specified, ".size ,4"
  exit 3
.size x,4,
  msg p.s(2) : error: Unexpected text at end of line, ".size x,4,"
  exit 3
.size x,4,y
  msg p.s(2) : error: Unexpected text at end of line, ".size x,4,y"
  exit 3
.size x,y-x
  msg p.s(2) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.size x,.
  msg p.s(2) : error: Constant integer expression required, ".size x,."
  exit 3
.size x;x:
  msg p.s(2) : error: Missing / misplaced comma, ".size x"
  exit 3
.type
  msg p.s(2) : error: Illegal name specified, ".type"
  exit 3
.type x
  msg p.s(2) : error: Missing / misplaced comma, ".type x"
  exit 3
.type x,
  msg p.s(2) : error: Unrecognised type, ".type x,"
  exit 3
.type x,4
  msg p.s(2) : error: Unrecognised type, ".type x,4"
  exit 3
.type x,4,8
  msg p.s(2) : error: Unrecognised type, ".type x,4,8"
  exit 3
.type x,4,3
  msg p.s(2) : error: Unrecognised type, ".type x,4,3"
  exit 3
.type x 4
  msg p.s(2) : error: Missing / misplaced comma, ".type x 4"
  exit 3
.type x,-1
  msg p.s(2) : error: Unrecognised type, ".type x,-1"
  exit 3
.type x,0
  msg p.s(2) : error: Unrecognised type, ".type x,0"
  exit 3
.type x,y
  msg p.s(2) : error: Unrecognised type, ".type x,y"
  exit 3
.type x,4x
  msg p.s(2) : error: Unrecognised type, ".type x,4x"
  exit 3
.type 1,4
  msg p.s(2) : error: Illegal name specified, ".type 1,4"
  exit 3
.type $3,4
  msg p.s(2) : error: Unrecognised type, ".type $3,4"
  exit 3
.type "x",4
  msg p.s(2) : error: Illegal name specified, ".type "x",4"
  exit 3
.type x.y,4
  msg p.s(2) : error: Unrecognised type, ".type x.y,4"
  exit 3
.type x$,4
  msg p.s(2) : error: Unrecognised type, ".type x$,4"
  exit 3
.type .x,4
  msg p.s(2) : error: Unrecognised type, ".type .x,4"
  exit 3
.type x,0x80000000
  msg p.s(2) : error: Unrecognised type, ".type x,0x80000000"
  exit 3
.type x,1.5
  msg p.s(2) : error: Unrecognised type, ".type x,1.5"
  exit 3
.type x,'a'
  msg p.s(2) : error: Unrecognised type, ".type x,'a'"
  exit 3
.type x,,4
  msg p.s(2) : error: Unrecognised type, ".type x,,4"
  exit 3
.type x ,4
  msg p.s(2) : error: Unrecognised type, ".type x ,4"
  exit 3
.type x, 4
  msg p.s(2) : error: Unrecognised type, ".type x, 4"
  exit 3
.type ,4
  msg p.s(2) : error: Illegal name specified, ".type ,4"
  exit 3
.type x,4,
  msg p.s(2) : error: Unrecognised type, ".type x,4,"
  exit 3
.type x,4,y
  msg p.s(2) : error: Unrecognised type, ".type x,4,y"
  exit 3
.type x,y-x
  msg p.s(2) : error: Unrecognised type, ".type x,y-x"
  exit 3
.type x,.
  msg p.s(2) : error: Unrecognised type, ".type x,."
  exit 3
.type x;x:
  msg p.s(2) : error: Missing / misplaced comma, ".type x"
  exit 3
.weakext
  msg p.s(2) : error: Illegal name specified, ".weakext"
  exit 3
.weakext x
  exit 0
  object 368
.weakext x,
  msg p.s(2) : error: Illegal name specified, ".weakext x,"
  exit 3
.weakext x,4
  msg p.s(2) : error: Illegal name specified, ".weakext x,4"
  exit 3
.weakext x,4,8
  msg p.s(2) : error: Illegal name specified, ".weakext x,4,8"
  exit 3
.weakext x,4,3
  msg p.s(2) : error: Illegal name specified, ".weakext x,4,3"
  exit 3
.weakext x 4
  msg p.s(2) : error: Illegal name specified, ".weakext x 4"
  exit 3
.weakext x,-1
  msg p.s(2) : error: Illegal name specified, ".weakext x,-1"
  exit 3
.weakext x,0
  msg p.s(2) : error: Illegal name specified, ".weakext x,0"
  exit 3
.weakext x,4x
  msg p.s(2) : error: Illegal name specified, ".weakext x,4x"
  exit 3
.weakext 1,4
  msg p.s(2) : error: Illegal name specified, ".weakext 1,4"
  exit 3
.weakext $3,4
  msg p.s(2) : error: Illegal name specified, ".weakext $3,4"
  exit 3
.weakext "x",4
  msg p.s(2) : error: Illegal name specified, ".weakext "x",4"
  exit 3
.weakext x.y,4
  msg p.s(2) : error: Illegal name specified, ".weakext x.y,4"
  exit 3
.weakext x$,4
  msg p.s(2) : error: Illegal name specified, ".weakext x$,4"
  exit 3
.weakext .x,4
  msg p.s(2) : error: Illegal name specified, ".weakext .x,4"
  exit 3
.weakext x,0x80000000
  msg p.s(2) : error: Illegal name specified, ".weakext x,0x80000000"
  exit 3
.weakext x,1.5
  msg p.s(2) : error: Illegal name specified, ".weakext x,1.5"
  exit 3
.weakext x,'a'
  msg p.s(2) : error: Illegal name specified, ".weakext x,'a'"
  exit 3
.weakext x,,4
  msg p.s(2) : error: Illegal name specified, ".weakext x,,4"
  exit 3
.weakext x ,4
  msg p.s(2) : error: Illegal name specified, ".weakext x ,4"
  exit 3
.weakext x, 4
  msg p.s(2) : error: Illegal name specified, ".weakext x, 4"
  exit 3
.weakext ,4
  msg p.s(2) : error: Illegal name specified, ".weakext ,4"
  exit 3
.weakext x,4,
  msg p.s(2) : error: Illegal name specified, ".weakext x,4,"
  exit 3
.weakext x,4,y
  msg p.s(2) : error: Illegal name specified, ".weakext x,4,y"
  exit 3
.weakext x,y-x
  msg p.s(2) : error: Unexpected text at end of line, ".weakext x,y-x"
  exit 3
.weakext x;x:
  exit 0
  object 368
.xdef
  msg p.s(2) : error: Illegal name specified, ".xdef"
  exit 3
.xdef x
  exit 0
  object 368
.xdef x,
  exit 0
  object 368
.xdef x,4
  msg p.s(2) : error: Illegal name specified, ".xdef x,4"
  exit 3
.xdef x,4,8
  msg p.s(2) : error: Illegal name specified, ".xdef x,4,8"
  exit 3
.xdef x,4,3
  msg p.s(2) : error: Illegal name specified, ".xdef x,4,3"
  exit 3
.xdef x 4
  msg p.s(2) : error: Illegal name specified, ".xdef x 4"
  exit 3
.xdef x,-1
  msg p.s(2) : error: Illegal name specified, ".xdef x,-1"
  exit 3
.xdef x,0
  msg p.s(2) : error: Illegal name specified, ".xdef x,0"
  exit 3
.xdef x,y
  exit 0
  object 388
.xdef x,4x
  msg p.s(2) : error: Illegal name specified, ".xdef x,4x"
  exit 3
.xdef 1,4
  msg p.s(2) : error: Illegal name specified, ".xdef 1,4"
  exit 3
.xdef $3,4
  msg p.s(2) : error: Illegal name specified, ".xdef $3,4"
  exit 3
.xdef "x",4
  msg p.s(2) : error: Illegal name specified, ".xdef "x",4"
  exit 3
.xdef x.y,4
  msg p.s(2) : error: Illegal name specified, ".xdef x.y,4"
  exit 3
.xdef x$,4
  msg p.s(2) : error: Illegal name specified, ".xdef x$,4"
  exit 3
.xdef .x,4
  msg p.s(2) : error: Illegal name specified, ".xdef .x,4"
  exit 3
.xdef x,0x80000000
  msg p.s(2) : error: Illegal name specified, ".xdef x,0x80000000"
  exit 3
.xdef x,1.5
  msg p.s(2) : error: Illegal name specified, ".xdef x,1.5"
  exit 3
.xdef x,'a'
  msg p.s(2) : error: Illegal name specified, ".xdef x,'a'"
  exit 3
.xdef x,,4
  msg p.s(2) : error: Illegal name specified, ".xdef x,,4"
  exit 3
.xdef x ,4
  msg p.s(2) : error: Illegal name specified, ".xdef x ,4"
  exit 3
.xdef x, 4
  msg p.s(2) : error: Illegal name specified, ".xdef x, 4"
  exit 3
.xdef ,4
  msg p.s(2) : error: Illegal name specified, ".xdef ,4"
  exit 3
.xdef x,4,
  msg p.s(2) : error: Illegal name specified, ".xdef x,4,"
  exit 3
.xdef x,4,y
  msg p.s(2) : error: Illegal name specified, ".xdef x,4,y"
  exit 3
.xdef x,y-x
  msg p.s(2) : error: Illegal name specified, ".xdef x,y-x"
  exit 3
.xdef x,.
  exit 0
  object 388
.xdef x;x:
  exit 0
  object 368
.xref
  msg p.s(2) : error: Illegal name specified, ".xref"
  exit 3
.xref x
  exit 0
  object 368
.xref x,
  msg p.s(2) : error: Unexpected end of line in expression, ".xref x,"
  exit 3
.xref x,4
  exit 0
  object 368
.xref x,4,8
  msg p.s(2) : error: Unexpected text at end of line, ".xref x,4,8"
  exit 3
.xref x,4,3
  msg p.s(2) : error: Unexpected text at end of line, ".xref x,4,3"
  exit 3
.xref x 4
  msg p.s(2) : error: Unexpected text at end of line, ".xref x 4"
  exit 3
.xref x,-1
  exit 0
  object 368
.xref x,0
  exit 0
  object 368
.xref x,y
  msg p.s(2) : error: Constant integer expression required, ".xref x,y"
  exit 3
.xref x,4x
  msg p.s(2) : error: Unexpected text at end of line, ".xref x,4x"
  exit 3
.xref 1,4
  msg p.s(2) : error: Illegal name specified, ".xref 1,4"
  exit 3
.xref $3,4
  exit 0
  object 352
.xref "x",4
  msg p.s(2) : error: Illegal name specified, ".xref "x",4"
  exit 3
.xref x.y,4
  exit 0
  object 372
.xref x$,4
  exit 0
  object 368
.xref .x,4
  exit 0
  object 368
.xref x,0x80000000
  exit 0
  object 368
.xref x,1.5
  msg p.s(2) : error: Constant integer expression required, ".xref x,1.5"
  exit 3
.xref x,'a'
  exit 0
  object 368
.xref x,,4
  msg p.s(2) : error: Syntax error in expression, ".xref x,,4"
  exit 3
.xref x ,4
  exit 0
  object 368
.xref x, 4
  exit 0
  object 368
.xref ,4
  msg p.s(2) : error: Illegal name specified, ".xref ,4"
  exit 3
.xref x,4,
  msg p.s(2) : error: Unexpected text at end of line, ".xref x,4,"
  exit 3
.xref x,4,y
  msg p.s(2) : error: Unexpected text at end of line, ".xref x,4,y"
  exit 3
.xref x,y-x
  msg p.s(2) : error: Constant integer expression required, ".xref x,y-x"
  exit 3
.xref x,.
  msg p.s(2) : error: Constant integer expression required, ".xref x,."
  exit 3
.xref x;x:
  exit 0
  object 368
.extern
  msg p.s(2) : error: Illegal name specified, ".extern"
  exit 3
.extern x
  exit 0
  object 368
.extern x,
  msg p.s(2) : error: Unexpected end of line in expression, ".extern x,"
  exit 3
.extern x,4
  exit 0
  object 368
.extern x,4,8
  msg p.s(2) : error: Unexpected text at end of line, ".extern x,4,8"
  exit 3
.extern x,4,3
  msg p.s(2) : error: Unexpected text at end of line, ".extern x,4,3"
  exit 3
.extern x 4
  msg p.s(2) : error: Unexpected text at end of line, ".extern x 4"
  exit 3
.extern x,-1
  exit 0
  object 368
.extern x,0
  exit 0
  object 368
.extern x,y
  msg p.s(2) : error: Constant integer expression required, ".extern x,y"
  exit 3
.extern x,4x
  msg p.s(2) : error: Unexpected text at end of line, ".extern x,4x"
  exit 3
.extern 1,4
  msg p.s(2) : error: Illegal name specified, ".extern 1,4"
  exit 3
.extern $3,4
  exit 0
  object 352
.extern "x",4
  msg p.s(2) : error: Illegal name specified, ".extern "x",4"
  exit 3
.extern x.y,4
  exit 0
  object 372
.extern x$,4
  exit 0
  object 368
.extern .x,4
  exit 0
  object 368
.extern x,0x80000000
  exit 0
  object 368
.extern x,1.5
  msg p.s(2) : error: Constant integer expression required, ".extern x,1.5"
  exit 3
.extern x,'a'
  exit 0
  object 368
.extern x,,4
  msg p.s(2) : error: Syntax error in expression, ".extern x,,4"
  exit 3
.extern x ,4
  exit 0
  object 368
.extern x, 4
  exit 0
  object 368
.extern ,4
  msg p.s(2) : error: Illegal name specified, ".extern ,4"
  exit 3
.extern x,4,
  msg p.s(2) : error: Unexpected text at end of line, ".extern x,4,"
  exit 3
.extern x,4,y
  msg p.s(2) : error: Unexpected text at end of line, ".extern x,4,y"
  exit 3
.extern x,y-x
  msg p.s(2) : error: Constant integer expression required, ".extern x,y-x"
  exit 3
.extern x,.
  msg p.s(2) : error: Constant integer expression required, ".extern x,."
  exit 3
.extern x;x:
  exit 0
  object 368
.globl
  msg p.s(2) : error: Illegal name specified, ".globl"
  exit 3
.globl x
  exit 0
  object 368
.globl x,
  msg p.s(2) : error: Illegal name specified, ".globl x,"
  exit 3
.globl x,4
  msg p.s(2) : error: Illegal name specified, ".globl x,4"
  exit 3
.globl x,4,8
  msg p.s(2) : error: Illegal name specified, ".globl x,4,8"
  exit 3
.globl x,4,3
  msg p.s(2) : error: Illegal name specified, ".globl x,4,3"
  exit 3
.globl x 4
  msg p.s(2) : error: Illegal name specified, ".globl x 4"
  exit 3
.globl x,-1
  msg p.s(2) : error: Illegal name specified, ".globl x,-1"
  exit 3
.globl x,0
  msg p.s(2) : error: Illegal name specified, ".globl x,0"
  exit 3
.globl x,y
  msg p.s(2) : error: Illegal name specified, ".globl x,y"
  exit 3
.globl x,4x
  msg p.s(2) : error: Illegal name specified, ".globl x,4x"
  exit 3
.globl 1,4
  msg p.s(2) : error: Illegal name specified, ".globl 1,4"
  exit 3
.globl $3,4
  msg p.s(2) : error: Illegal name specified, ".globl $3,4"
  exit 3
.globl "x",4
  msg p.s(2) : error: Illegal name specified, ".globl "x",4"
  exit 3
.globl x.y,4
  msg p.s(2) : error: Illegal name specified, ".globl x.y,4"
  exit 3
.globl x$,4
  msg p.s(2) : error: Illegal name specified, ".globl x$,4"
  exit 3
.globl .x,4
  msg p.s(2) : error: Illegal name specified, ".globl .x,4"
  exit 3
.globl x,0x80000000
  msg p.s(2) : error: Illegal name specified, ".globl x,0x80000000"
  exit 3
.globl x,1.5
  msg p.s(2) : error: Illegal name specified, ".globl x,1.5"
  exit 3
.globl x,'a'
  msg p.s(2) : error: Illegal name specified, ".globl x,'a'"
  exit 3
.globl x,,4
  msg p.s(2) : error: Illegal name specified, ".globl x,,4"
  exit 3
.globl x ,4
  msg p.s(2) : error: Illegal name specified, ".globl x ,4"
  exit 3
.globl x, 4
  msg p.s(2) : error: Illegal name specified, ".globl x, 4"
  exit 3
.globl ,4
  msg p.s(2) : error: Illegal name specified, ".globl ,4"
  exit 3
.globl x,4,
  msg p.s(2) : error: Illegal name specified, ".globl x,4,"
  exit 3
.globl x,4,y
  msg p.s(2) : error: Illegal name specified, ".globl x,4,y"
  exit 3
.globl x,y-x
  msg p.s(2) : error: Illegal name specified, ".globl x,y-x"
  exit 3
.globl x,.
  msg p.s(2) : error: Illegal name specified, ".globl x,."
  exit 3
.globl x;x:
  exit 0
  object 368
.global
  msg p.s(2) : error: Illegal name specified, ".global"
  exit 3
.global x
  exit 0
  object 368
.global x,
  msg p.s(2) : error: Illegal name specified, ".global x,"
  exit 3
.global x,4
  msg p.s(2) : error: Illegal name specified, ".global x,4"
  exit 3
.global x,4,8
  msg p.s(2) : error: Illegal name specified, ".global x,4,8"
  exit 3
.global x,4,3
  msg p.s(2) : error: Illegal name specified, ".global x,4,3"
  exit 3
.global x 4
  msg p.s(2) : error: Illegal name specified, ".global x 4"
  exit 3
.global x,-1
  msg p.s(2) : error: Illegal name specified, ".global x,-1"
  exit 3
.global x,0
  msg p.s(2) : error: Illegal name specified, ".global x,0"
  exit 3
.global x,y
  msg p.s(2) : error: Illegal name specified, ".global x,y"
  exit 3
.global x,4x
  msg p.s(2) : error: Illegal name specified, ".global x,4x"
  exit 3
.global 1,4
  msg p.s(2) : error: Illegal name specified, ".global 1,4"
  exit 3
.global $3,4
  msg p.s(2) : error: Illegal name specified, ".global $3,4"
  exit 3
.global "x",4
  msg p.s(2) : error: Illegal name specified, ".global "x",4"
  exit 3
.global x.y,4
  msg p.s(2) : error: Illegal name specified, ".global x.y,4"
  exit 3
.global x$,4
  msg p.s(2) : error: Illegal name specified, ".global x$,4"
  exit 3
.global .x,4
  msg p.s(2) : error: Illegal name specified, ".global .x,4"
  exit 3
.global x,0x80000000
  msg p.s(2) : error: Illegal name specified, ".global x,0x80000000"
  exit 3
.global x,1.5
  msg p.s(2) : error: Illegal name specified, ".global x,1.5"
  exit 3
.global x,'a'
  msg p.s(2) : error: Illegal name specified, ".global x,'a'"
  exit 3
.global x,,4
  msg p.s(2) : error: Illegal name specified, ".global x,,4"
  exit 3
.global x ,4
  msg p.s(2) : error: Illegal name specified, ".global x ,4"
  exit 3
.global x, 4
  msg p.s(2) : error: Illegal name specified, ".global x, 4"
  exit 3
.global ,4
  msg p.s(2) : error: Illegal name specified, ".global ,4"
  exit 3
.global x,4,
  msg p.s(2) : error: Illegal name specified, ".global x,4,"
  exit 3
.global x,4,y
  msg p.s(2) : error: Illegal name specified, ".global x,4,y"
  exit 3
.global x,y-x
  msg p.s(2) : error: Illegal name specified, ".global x,y-x"
  exit 3
.global x,.
  msg p.s(2) : error: Illegal name specified, ".global x,."
  exit 3
.global x;x:
  exit 0
  object 368
.weak
  msg p.s(2) : error: Illegal name specified, ".weak"
  exit 3
.weak x
  exit 0
  object 368
.weak x,
  msg p.s(2) : error: Illegal name specified, ".weak x,"
  exit 3
.weak x,4
  msg p.s(2) : error: Illegal name specified, ".weak x,4"
  exit 3
.weak x,4,8
  msg p.s(2) : error: Illegal name specified, ".weak x,4,8"
  exit 3
.weak x,4,3
  msg p.s(2) : error: Illegal name specified, ".weak x,4,3"
  exit 3
.weak x 4
  msg p.s(2) : error: Unexpected text at end of line, ".weak x 4"
  exit 3
.weak x,-1
  msg p.s(2) : error: Illegal name specified, ".weak x,-1"
  exit 3
.weak x,0
  msg p.s(2) : error: Illegal name specified, ".weak x,0"
  exit 3
.weak x,y
  exit 0
  object 388
.weak x,4x
  msg p.s(2) : error: Illegal name specified, ".weak x,4x"
  exit 3
.weak 1,4
  msg p.s(2) : error: Illegal name specified, ".weak 1,4"
  exit 3
.weak $3,4
  msg p.s(2) : error: Illegal name specified, ".weak $3,4"
  exit 3
.weak "x",4
  msg p.s(2) : error: Illegal name specified, ".weak "x",4"
  exit 3
.weak x.y,4
  msg p.s(2) : error: Illegal name specified, ".weak x.y,4"
  exit 3
.weak x$,4
  msg p.s(2) : error: Illegal name specified, ".weak x$,4"
  exit 3
.weak .x,4
  msg p.s(2) : error: Illegal name specified, ".weak .x,4"
  exit 3
.weak x,0x80000000
  msg p.s(2) : error: Illegal name specified, ".weak x,0x80000000"
  exit 3
.weak x,1.5
  msg p.s(2) : error: Illegal name specified, ".weak x,1.5"
  exit 3
.weak x,'a'
  msg p.s(2) : error: Illegal name specified, ".weak x,'a'"
  exit 3
.weak x,,4
  msg p.s(2) : error: Illegal name specified, ".weak x,,4"
  exit 3
.weak x ,4
  msg p.s(2) : error: Illegal name specified, ".weak x ,4"
  exit 3
.weak x, 4
  msg p.s(2) : error: Illegal name specified, ".weak x, 4"
  exit 3
.weak ,4
  msg p.s(2) : error: Illegal name specified, ".weak ,4"
  exit 3
.weak x,4,
  msg p.s(2) : error: Illegal name specified, ".weak x,4,"
  exit 3
.weak x,4,y
  msg p.s(2) : error: Illegal name specified, ".weak x,4,y"
  exit 3
.weak x,y-x
  msg p.s(2) : error: Unexpected text at end of line, ".weak x,y-x"
  exit 3
.weak x,.
  exit 0
  object 388
.weak x;x:
  exit 0
  object 368
.local
  msg p.s(2) : error: Unrecognised opcode ".local", ".local"
  exit 3
.local x
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x"
  exit 3
.local x,
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,"
  exit 3
.local x,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,4"
  exit 3
.local x,4,8
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,4,8"
  exit 3
.local x,4,3
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,4,3"
  exit 3
.local x 4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x 4"
  exit 3
.local x,-1
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,-1"
  exit 3
.local x,0
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,0"
  exit 3
.local x,y
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,y"
  exit 3
.local x,4x
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,4x"
  exit 3
.local 1,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local 1,4"
  exit 3
.local $3,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local $3,4"
  exit 3
.local "x",4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local "x",4"
  exit 3
.local x.y,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x.y,4"
  exit 3
.local x$,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x$,4"
  exit 3
.local .x,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local .x,4"
  exit 3
.local x,0x80000000
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,0x80000000"
  exit 3
.local x,1.5
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,1.5"
  exit 3
.local x,'a'
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,'a'"
  exit 3
.local x,,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,,4"
  exit 3
.local x ,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x ,4"
  exit 3
.local x, 4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x, 4"
  exit 3
.local ,4
  msg p.s(2) : error: Unrecognised opcode ".local", ".local ,4"
  exit 3
.local x,4,
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,4,"
  exit 3
.local x,4,y
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,4,y"
  exit 3
.local x,y-x
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,y-x"
  exit 3
.local x,.
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,."
  exit 3
.local x;x:
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x"
  exit 3
.common
  msg p.s(2) : error: Unrecognised opcode ".common", ".common"
  exit 3
.common x
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x"
  exit 3
.common x,
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,"
  exit 3
.common x,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,4"
  exit 3
.common x,4,8
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,4,8"
  exit 3
.common x,4,3
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,4,3"
  exit 3
.common x 4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x 4"
  exit 3
.common x,-1
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,-1"
  exit 3
.common x,0
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,0"
  exit 3
.common x,y
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,y"
  exit 3
.common x,4x
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,4x"
  exit 3
.common 1,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common 1,4"
  exit 3
.common $3,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common $3,4"
  exit 3
.common "x",4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common "x",4"
  exit 3
.common x.y,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x.y,4"
  exit 3
.common x$,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x$,4"
  exit 3
.common .x,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common .x,4"
  exit 3
.common x,0x80000000
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,0x80000000"
  exit 3
.common x,1.5
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,1.5"
  exit 3
.common x,'a'
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,'a'"
  exit 3
.common x,,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,,4"
  exit 3
.common x ,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x ,4"
  exit 3
.common x, 4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x, 4"
  exit 3
.common ,4
  msg p.s(2) : error: Unrecognised opcode ".common", ".common ,4"
  exit 3
.common x,4,
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,4,"
  exit 3
.common x,4,y
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,4,y"
  exit 3
.common x,y-x
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,y-x"
  exit 3
.common x,.
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x,."
  exit 3
.common x;x:
  msg p.s(2) : error: Unrecognised opcode ".common", ".common x"
  exit 3
.type x,@object
  exit 0
  object 368
x:;.type x,@object
  exit 0
  object 368
.type x,@function
  exit 0
  object 368
x:;.type x,@function
  exit 0
  object 368
.type x,object
  msg p.s(2) : error: Unrecognised type, ".type x,object"
  exit 3
x:;.type x,object
  msg p.s(3) : error: Unrecognised type, ".type x,object"
  exit 3
.type x,"function"
  msg p.s(2) : error: Unrecognised type, ".type x,"function""
  exit 3
x:;.type x,"function"
  msg p.s(3) : error: Unrecognised type, ".type x,"function""
  exit 3
.type x,%object
  msg p.s(2) : error: Unrecognised type, ".type x,%object"
  exit 3
x:;.type x,%object
  msg p.s(3) : error: Unrecognised type, ".type x,%object"
  exit 3
.type x,#object
  msg p.s(2) : error: Unrecognised type, ".type x,"
  exit 3
x:;.type x,#object
  msg p.s(3) : error: Unrecognised type, ".type x,"
  exit 3
.type x,@foo
  msg p.s(2) : error: Unrecognised type, ".type x,@foo"
  exit 3
x:;.type x,@foo
  msg p.s(3) : error: Unrecognised type, ".type x,@foo"
  exit 3
.type x,@notype
  msg p.s(2) : error: Unrecognised type, ".type x,@notype"
  exit 3
x:;.type x,@notype
  msg p.s(3) : error: Unrecognised type, ".type x,@notype"
  exit 3
.type x,@common
  msg p.s(2) : error: Unrecognised type, ".type x,@common"
  exit 3
x:;.type x,@common
  msg p.s(3) : error: Unrecognised type, ".type x,@common"
  exit 3
.type x,STT_OBJECT
  msg p.s(2) : error: Unrecognised type, ".type x,STT_OBJECT"
  exit 3
x:;.type x,STT_OBJECT
  msg p.s(3) : error: Unrecognised type, ".type x,STT_OBJECT"
  exit 3
.type x,1
  msg p.s(2) : error: Unrecognised type, ".type x,1"
  exit 3
x:;.type x,1
  msg p.s(3) : error: Unrecognised type, ".type x,1"
  exit 3
x:;.size x,4
  exit 0
  object 368
x:;.size x,y-x
  msg p.s(3) : error: Constant integer expression required, ".size x,y-x"
  exit 3
x:;.comm x,4
  exit 0
  object 368
x:;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
x:;.xcom x,4
  exit 0
  object 368
x:;.weakext x
  exit 0
  object 368
x:;.xdef x
  exit 0
  object 368
x:;.xref x
  exit 0
  object 368
x:;.globl x
  exit 0
  object 368
x:;.extern x,4
  exit 0
  object 368
x:;.weak x
  exit 0
  object 368
.globl x;.size x,4
  exit 0
  object 368
.globl x;.size x,y-x
  msg p.s(3) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.globl x;.comm x,4
  exit 0
  object 368
.globl x;.lcomm x,4
  exit 0
  object 432
.globl x;.xcom x,4
  exit 0
  object 368
.globl x;.weakext x
  exit 0
  object 368
.globl x;.xdef x
  exit 0
  object 368
.globl x;.xref x
  exit 0
  object 368
.globl x;.type x,@object
  exit 0
  object 368
.globl x;.globl x
  exit 0
  object 368
.globl x;.extern x,4
  exit 0
  object 368
.globl x;.weak x
  exit 0
  object 368
.comm x,8;.size x,4
  exit 0
  object 368
.comm x,8;.comm x,4
  exit 0
  object 368
.comm x,8;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
.comm x,8;.xcom x,4
  exit 0
  object 368
.comm x,8;.weakext x
  exit 0
  object 368
.comm x,8;.xdef x
  exit 0
  object 368
.comm x,8;.xref x
  exit 0
  object 368
.comm x,8;.type x,@object
  exit 0
  object 368
.comm x,8;.globl x
  exit 0
  object 368
.comm x,8;.extern x,4
  exit 0
  object 368
.comm x,8;.weak x
  exit 0
  object 368
.lcomm x,8;.size x,4
  exit 0
  object 432
.lcomm x,8;.size x,y-x
  msg p.s(3) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.lcomm x,8;.comm x,4
  exit 0
  object 432
.lcomm x,8;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
.lcomm x,8;.xcom x,4
  exit 0
  object 432
.lcomm x,8;.weakext x
  exit 0
  object 432
.lcomm x,8;.xdef x
  exit 0
  object 432
.lcomm x,8;.xref x
  exit 0
  object 432
.lcomm x,8;.type x,@object
  exit 0
  object 432
.lcomm x,8;.globl x
  exit 0
  object 432
.lcomm x,8;.extern x,4
  exit 0
  object 432
.lcomm x,8;.weak x
  exit 0
  object 432
x=3;.size x,4
  exit 0
  object 368
x=3;.size x,y-x
  msg p.s(3) : error: Constant integer expression required, ".size x,y-x"
  exit 3
x=3;.comm x,4
  exit 0
  object 352
x=3;.lcomm x,4
  msg p.s(3) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
x=3;.xcom x,4
  exit 0
  object 352
x=3;.weakext x
  exit 0
  object 368
x=3;.xdef x
  exit 0
  object 368
x=3;.xref x
  exit 0
  object 352
x=3;.type x,@object
  exit 0
  object 368
x=3;.globl x
  exit 0
  object 368
x=3;.extern x,4
  exit 0
  object 352
x=3;.weak x
  exit 0
  object 368
.extern x;.size x,4
  exit 0
  object 368
.extern x;.size x,y-x
  msg p.s(3) : error: Constant integer expression required, ".size x,y-x"
  exit 3
.extern x;.comm x,4
  exit 0
  object 368
.extern x;.lcomm x,4
  exit 0
  object 432
.extern x;.xcom x,4
  exit 0
  object 368
.extern x;.weakext x
  exit 0
  object 368
.extern x;.xdef x
  exit 0
  object 368
.extern x;.xref x
  exit 0
  object 368
.extern x;.type x,@object
  exit 0
  object 368
.extern x;.globl x
  exit 0
  object 368
.extern x;.extern x,4
  exit 0
  object 368
.extern x;.weak x
  exit 0
  object 368
.abort
  msg p.s(2) : error: ABORT directive, ".abort"
  exit 3
.abort x
  msg p.s(2) : error: ABORT directive, ".abort x"
  exit 3
.abort 1
  msg p.s(2) : error: ABORT directive, ".abort 1"
  exit 3
.abort "x"
  msg p.s(2) : error: ABORT directive, ".abort "x""
  exit 3
.abort "x",1
  msg p.s(2) : error: ABORT directive, ".abort "x",1"
  exit 3
.abort 1,2
  msg p.s(2) : error: ABORT directive, ".abort 1,2"
  exit 3
.abort 1,2,3
  msg p.s(2) : error: ABORT directive, ".abort 1,2,3"
  exit 3
.abort x y
  msg p.s(2) : error: ABORT directive, ".abort x y"
  exit 3
.abort 'a'
  msg p.s(2) : error: ABORT directive, ".abort 'a'"
  exit 3
.abort -1
  msg p.s(2) : error: ABORT directive, ".abort -1"
  exit 3
.abort ""
  msg p.s(2) : error: ABORT directive, ".abort """
  exit 3
.err
  msg p.s(2) : error: .err directive, ".err"
  exit 3
.err x
  msg p.s(2) : error: .err directive, ".err x"
  exit 3
.err 1
  msg p.s(2) : error: .err directive, ".err 1"
  exit 3
.err "x"
  msg p.s(2) : error: .err directive, ".err "x""
  exit 3
.err "x",1
  msg p.s(2) : error: .err directive, ".err "x",1"
  exit 3
.err 1,2
  msg p.s(2) : error: .err directive, ".err 1,2"
  exit 3
.err 1,2,3
  msg p.s(2) : error: .err directive, ".err 1,2,3"
  exit 3
.err x y
  msg p.s(2) : error: .err directive, ".err x y"
  exit 3
.err 'a'
  msg p.s(2) : error: .err directive, ".err 'a'"
  exit 3
.err -1
  msg p.s(2) : error: .err directive, ".err -1"
  exit 3
.err ""
  msg p.s(2) : error: .err directive, ".err """
  exit 3
.fail
  msg p.s(2) : error: Unexpected end of line in expression, ".fail"
  exit 3
.fail x
  msg p.s(2) : error: Constant integer expression required, ".fail x"
  exit 3
.fail 1
  msg p.s(2) : error: .fail 1, ".fail 1"
  exit 3
.fail "x"
  msg p.s(2) : error: .fail 120, ".fail "x""
  exit 3
.fail "x",1
  msg p.s(2) : error: .fail 120, ".fail "x",1"
  exit 3
.fail 1,2
  msg p.s(2) : error: .fail 1, ".fail 1,2"
  exit 3
.fail 1,2,3
  msg p.s(2) : error: .fail 1, ".fail 1,2,3"
  exit 3
.fail x y
  msg p.s(2) : error: Constant integer expression required, ".fail x y"
  exit 3
.fail 'a'
  msg p.s(2) : error: .fail 97, ".fail 'a'"
  exit 3
.fail -1
  msg p.s(2) : error: .fail -1, ".fail -1"
  exit 3
.fail ""
  msg p.s(2) : error: .fail 0, ".fail """
  exit 3
.abicalls
  msg p.s(2) : error: .abicalls not implemented, ".abicalls"
  exit 3
.abicalls x
  msg p.s(2) : error: .abicalls not implemented, ".abicalls x"
  exit 3
.abicalls 1
  msg p.s(2) : error: .abicalls not implemented, ".abicalls 1"
  exit 3
.abicalls "x"
  msg p.s(2) : error: .abicalls not implemented, ".abicalls "x""
  exit 3
.abicalls "x",1
  msg p.s(2) : error: .abicalls not implemented, ".abicalls "x",1"
  exit 3
.abicalls 1,2
  msg p.s(2) : error: .abicalls not implemented, ".abicalls 1,2"
  exit 3
.abicalls 1,2,3
  msg p.s(2) : error: .abicalls not implemented, ".abicalls 1,2,3"
  exit 3
.abicalls x y
  msg p.s(2) : error: .abicalls not implemented, ".abicalls x y"
  exit 3
.abicalls 'a'
  msg p.s(2) : error: .abicalls not implemented, ".abicalls 'a'"
  exit 3
.abicalls -1
  msg p.s(2) : error: .abicalls not implemented, ".abicalls -1"
  exit 3
.abicalls ""
  msg p.s(2) : error: .abicalls not implemented, ".abicalls """
  exit 3
.option
  msg p.s(2) : error: Unrecognised option, ".option"
  exit 3
.option x
  msg p.s(2) : error: Unrecognised option, ".option x"
  exit 3
.option 1
  msg p.s(2) : error: Unrecognised option, ".option 1"
  exit 3
.option "x"
  msg p.s(2) : error: Unrecognised option, ".option "x""
  exit 3
.option "x",1
  msg p.s(2) : error: Unrecognised option, ".option "x",1"
  exit 3
.option 1,2
  msg p.s(2) : error: Unrecognised option, ".option 1,2"
  exit 3
.option 1,2,3
  msg p.s(2) : error: Unrecognised option, ".option 1,2,3"
  exit 3
.option x y
  msg p.s(2) : error: Unrecognised option, ".option x y"
  exit 3
.option 'a'
  msg p.s(2) : error: Unrecognised option, ".option 'a'"
  exit 3
.option -1
  msg p.s(2) : error: Unrecognised option, ".option -1"
  exit 3
.option ""
  msg p.s(2) : error: Unrecognised option, ".option """
  exit 3
.linkonce
  msg p.s(2) : error: .linkonce not supported, ".linkonce"
  exit 3
.linkonce x
  msg p.s(2) : error: .linkonce not supported, ".linkonce x"
  exit 3
.linkonce 1
  msg p.s(2) : error: .linkonce not supported, ".linkonce 1"
  exit 3
.linkonce "x"
  msg p.s(2) : error: .linkonce not supported, ".linkonce "x""
  exit 3
.linkonce "x",1
  msg p.s(2) : error: .linkonce not supported, ".linkonce "x",1"
  exit 3
.linkonce 1,2
  msg p.s(2) : error: .linkonce not supported, ".linkonce 1,2"
  exit 3
.linkonce 1,2,3
  msg p.s(2) : error: .linkonce not supported, ".linkonce 1,2,3"
  exit 3
.linkonce x y
  msg p.s(2) : error: .linkonce not supported, ".linkonce x y"
  exit 3
.linkonce 'a'
  msg p.s(2) : error: .linkonce not supported, ".linkonce 'a'"
  exit 3
.linkonce -1
  msg p.s(2) : error: .linkonce not supported, ".linkonce -1"
  exit 3
.linkonce ""
  msg p.s(2) : error: .linkonce not supported, ".linkonce """
  exit 3
.balignw
  exit 0
  object 352
.balignw x
  msg p.s(2) : error: Constant integer expression required, ".balignw x"
  exit 3
.balignw 1
  exit 0
  object 352
.balignw "x"
  msg p.s(2) : error: Alignment boundary (120) must be a power of 2, ".balignw "x""
  exit 3
.balignw "x",1
  msg p.s(2) : error: Alignment boundary (120) must be a power of 2, ".balignw "x",1"
  exit 3
.balignw 1,2
  exit 0
  object 352
.balignw 1,2,3
  exit 0
  object 352
.balignw x y
  msg p.s(2) : error: Constant integer expression required, ".balignw x y"
  exit 3
.balignw 'a'
  msg p.s(2) : error: Alignment boundary (97) must be a power of 2, ".balignw 'a'"
  exit 3
.balignw -1
  msg p.s(2) : error: Alignment boundary (-1) must be a power of 2, ".balignw -1"
  exit 3
.balignw ""
  exit 0
  object 352
.balignl
  exit 0
  object 352
.balignl x
  msg p.s(2) : error: Constant integer expression required, ".balignl x"
  exit 3
.balignl 1
  exit 0
  object 352
.balignl "x"
  msg p.s(2) : error: Alignment boundary (120) must be a power of 2, ".balignl "x""
  exit 3
.balignl "x",1
  msg p.s(2) : error: Alignment boundary (120) must be a power of 2, ".balignl "x",1"
  exit 3
.balignl 1,2
  exit 0
  object 352
.balignl 1,2,3
  exit 0
  object 352
.balignl x y
  msg p.s(2) : error: Constant integer expression required, ".balignl x y"
  exit 3
.balignl 'a'
  msg p.s(2) : error: Alignment boundary (97) must be a power of 2, ".balignl 'a'"
  exit 3
.balignl -1
  msg p.s(2) : error: Alignment boundary (-1) must be a power of 2, ".balignl -1"
  exit 3
.balignl ""
  exit 0
  object 352
.p2alignw
  exit 0
  object 352
.p2alignw x
  msg p.s(2) : error: Constant integer expression required, ".p2alignw x"
  exit 3
.p2alignw 1
  exit 0
  object 352
.p2alignw "x"
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".p2alignw "x""
  exit 3
.p2alignw "x",1
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".p2alignw "x",1"
  exit 3
.p2alignw 1,2
  exit 0
  object 352
.p2alignw 1,2,3
  exit 0
  object 352
.p2alignw x y
  msg p.s(2) : error: Constant integer expression required, ".p2alignw x y"
  exit 3
.p2alignw 'a'
  exit 0
  object 352
.p2alignw -1
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".p2alignw -1"
  exit 3
.p2alignw ""
  exit 0
  object 352
.p2alignl
  exit 0
  object 352
.p2alignl x
  msg p.s(2) : error: Constant integer expression required, ".p2alignl x"
  exit 3
.p2alignl 1
  exit 0
  object 352
.p2alignl "x"
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".p2alignl "x""
  exit 3
.p2alignl "x",1
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".p2alignl "x",1"
  exit 3
.p2alignl 1,2
  exit 0
  object 352
.p2alignl 1,2,3
  exit 0
  object 352
.p2alignl x y
  msg p.s(2) : error: Constant integer expression required, ".p2alignl x y"
  exit 3
.p2alignl 'a'
  exit 0
  object 352
.p2alignl -1
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".p2alignl -1"
  exit 3
.p2alignl ""
  exit 0
  object 352
.balign
  exit 0
  object 352
.balign x
  msg p.s(2) : error: Constant integer expression required, ".balign x"
  exit 3
.balign 1
  exit 0
  object 352
.balign "x"
  msg p.s(2) : error: Alignment boundary (120) must be a power of 2, ".balign "x""
  exit 3
.balign "x",1
  msg p.s(2) : error: Alignment boundary (120) must be a power of 2, ".balign "x",1"
  exit 3
.balign 1,2
  exit 0
  object 352
.balign 1,2,3
  exit 0
  object 352
.balign x y
  msg p.s(2) : error: Constant integer expression required, ".balign x y"
  exit 3
.balign 'a'
  msg p.s(2) : error: Alignment boundary (97) must be a power of 2, ".balign 'a'"
  exit 3
.balign -1
  msg p.s(2) : error: Alignment boundary (-1) must be a power of 2, ".balign -1"
  exit 3
.balign ""
  exit 0
  object 352
.p2align
  exit 0
  object 352
.p2align x
  msg p.s(2) : error: Constant integer expression required, ".p2align x"
  exit 3
.p2align 1
  exit 0
  object 352
.p2align "x"
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".p2align "x""
  exit 3
.p2align "x",1
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".p2align "x",1"
  exit 3
.p2align 1,2
  exit 0
  object 352
.p2align 1,2,3
  exit 0
  object 352
.p2align x y
  msg p.s(2) : error: Constant integer expression required, ".p2align x y"
  exit 3
.p2align 'a'
  exit 0
  object 352
.p2align -1
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".p2align -1"
  exit 3
.p2align ""
  exit 0
  object 352
.eject
  exit 0
  object 352
.eject x
  exit 0
  object 352
.eject 1
  exit 0
  object 352
.eject "x"
  exit 0
  object 352
.eject "x",1
  exit 0
  object 352
.eject 1,2
  exit 0
  object 352
.eject 1,2,3
  exit 0
  object 352
.eject x y
  exit 0
  object 352
.eject 'a'
  exit 0
  object 352
.eject -1
  exit 0
  object 352
.eject ""
  exit 0
  object 352
.list
  exit 0
  object 352
.list x
  exit 0
  object 352
.list 1
  exit 0
  object 352
.list "x"
  exit 0
  object 352
.list "x",1
  exit 0
  object 352
.list 1,2
  exit 0
  object 352
.list 1,2,3
  exit 0
  object 352
.list x y
  exit 0
  object 352
.list 'a'
  exit 0
  object 352
.list -1
  exit 0
  object 352
.list ""
  exit 0
  object 352
.nolist
  exit 0
  object 352
.nolist x
  exit 0
  object 352
.nolist 1
  exit 0
  object 352
.nolist "x"
  exit 0
  object 352
.nolist "x",1
  exit 0
  object 352
.nolist 1,2
  exit 0
  object 352
.nolist 1,2,3
  exit 0
  object 352
.nolist x y
  exit 0
  object 352
.nolist 'a'
  exit 0
  object 352
.nolist -1
  exit 0
  object 352
.nolist ""
  exit 0
  object 352
.page
  exit 0
  object 352
.page x
  exit 0
  object 352
.page 1
  exit 0
  object 352
.page "x"
  exit 0
  object 352
.page "x",1
  exit 0
  object 352
.page 1,2
  exit 0
  object 352
.page 1,2,3
  exit 0
  object 352
.page x y
  exit 0
  object 352
.page 'a'
  exit 0
  object 352
.page -1
  exit 0
  object 352
.page ""
  exit 0
  object 352
.llen
  exit 0
  object 352
.llen x
  exit 0
  object 352
.llen 1
  exit 0
  object 352
.llen "x"
  exit 0
  object 352
.llen "x",1
  exit 0
  object 352
.llen 1,2
  exit 0
  object 352
.llen 1,2,3
  exit 0
  object 352
.llen x y
  exit 0
  object 352
.llen 'a'
  exit 0
  object 352
.llen -1
  exit 0
  object 352
.llen ""
  exit 0
  object 352
.plen
  exit 0
  object 352
.plen x
  exit 0
  object 352
.plen 1
  exit 0
  object 352
.plen "x"
  exit 0
  object 352
.plen "x",1
  exit 0
  object 352
.plen 1,2
  exit 0
  object 352
.plen 1,2,3
  exit 0
  object 352
.plen x y
  exit 0
  object 352
.plen 'a'
  exit 0
  object 352
.plen -1
  exit 0
  object 352
.plen ""
  exit 0
  object 352
.psize
  exit 0
  object 352
.psize x
  exit 0
  object 352
.psize 1
  exit 0
  object 352
.psize "x"
  exit 0
  object 352
.psize "x",1
  exit 0
  object 352
.psize 1,2
  exit 0
  object 352
.psize 1,2,3
  exit 0
  object 352
.psize x y
  exit 0
  object 352
.psize 'a'
  exit 0
  object 352
.psize -1
  exit 0
  object 352
.psize ""
  exit 0
  object 352
.title
  exit 0
  object 352
.title x
  exit 0
  object 352
.title 1
  exit 0
  object 352
.title "x"
  exit 0
  object 352
.title "x",1
  exit 0
  object 352
.title 1,2
  exit 0
  object 352
.title 1,2,3
  exit 0
  object 352
.title x y
  exit 0
  object 352
.title 'a'
  exit 0
  object 352
.title -1
  exit 0
  object 352
.title ""
  exit 0
  object 352
.sbttl
  exit 0
  object 352
.sbttl x
  exit 0
  object 352
.sbttl 1
  exit 0
  object 352
.sbttl "x"
  exit 0
  object 352
.sbttl "x",1
  exit 0
  object 352
.sbttl 1,2
  exit 0
  object 352
.sbttl 1,2,3
  exit 0
  object 352
.sbttl x y
  exit 0
  object 352
.sbttl 'a'
  exit 0
  object 352
.sbttl -1
  exit 0
  object 352
.sbttl ""
  exit 0
  object 352
.ttl
  exit 0
  object 352
.ttl x
  exit 0
  object 352
.ttl 1
  exit 0
  object 352
.ttl "x"
  exit 0
  object 352
.ttl "x",1
  exit 0
  object 352
.ttl 1,2
  exit 0
  object 352
.ttl 1,2,3
  exit 0
  object 352
.ttl x y
  exit 0
  object 352
.ttl 'a'
  exit 0
  object 352
.ttl -1
  exit 0
  object 352
.ttl ""
  exit 0
  object 352
.lsym
  exit 0
  object 352
.lsym x
  exit 0
  object 352
.lsym 1
  exit 0
  object 352
.lsym "x"
  exit 0
  object 352
.lsym "x",1
  exit 0
  object 352
.lsym 1,2
  exit 0
  object 352
.lsym 1,2,3
  exit 0
  object 352
.lsym x y
  exit 0
  object 352
.lsym 'a'
  exit 0
  object 352
.lsym -1
  exit 0
  object 352
.lsym ""
  exit 0
  object 352
.octa
  msg p.s(2) : error: Unexpected end of line in expression, ".octa"
  exit 3
.octa 1
  exit 0
  object 436
.octa "x"
  exit 0
  object 436
.octa "x",1
  exit 0
  object 452
.octa 1,2
  exit 0
  object 452
.octa 1,2,3
  exit 0
  object 468
.octa 'a'
  exit 0
  object 436
.octa -1
  exit 0
  object 436
.octa ""
  exit 0
  object 436
.offset
  exit 0
  object 352
.offset x
  exit 0
  object 352
.offset 1
  exit 0
  object 352
.offset "x"
  exit 0
  object 352
.offset "x",1
  exit 0
  object 352
.offset 1,2
  exit 0
  object 352
.offset 1,2,3
  exit 0
  object 352
.offset x y
  exit 0
  object 352
.offset 'a'
  exit 0
  object 352
.offset -1
  exit 0
  object 352
.offset ""
  exit 0
  object 352
.struct
  exit 0
  object 352
.struct x
  exit 0
  object 352
.struct 1
  exit 0
  object 352
.struct "x"
  exit 0
  object 352
.struct "x",1
  exit 0
  object 352
.struct 1,2
  exit 0
  object 352
.struct 1,2,3
  exit 0
  object 352
.struct x y
  exit 0
  object 352
.struct 'a'
  exit 0
  object 352
.struct -1
  exit 0
  object 352
.struct ""
  exit 0
  object 352
.rva
  exit 0
  object 352
.rva x
  exit 0
  object 352
.rva 1
  exit 0
  object 352
.rva "x"
  exit 0
  object 352
.rva "x",1
  exit 0
  object 352
.rva 1,2
  exit 0
  object 352
.rva 1,2,3
  exit 0
  object 352
.rva x y
  exit 0
  object 352
.rva 'a'
  exit 0
  object 352
.rva -1
  exit 0
  object 352
.rva ""
  exit 0
  object 352
.sleb128
  msg p.s(2) : error: Unexpected end of line in expression, ".sleb128"
  exit 3
.sleb128 x
  exit 0
  object 368
.sleb128 1
  exit 0
  object 352
.sleb128 "x"
  exit 0
  object 352
.sleb128 "x",1
  exit 0
  object 352
.sleb128 1,2
  exit 0
  object 352
.sleb128 1,2,3
  exit 0
  object 352
.sleb128 x y
  msg p.s(2) : error: Unexpected text at end of line, ".sleb128 x y"
  exit 3
.sleb128 'a'
  exit 0
  object 352
.sleb128 -1
  exit 0
  object 352
.sleb128 ""
  exit 0
  object 352
.uleb128
  msg p.s(2) : error: Unexpected end of line in expression, ".uleb128"
  exit 3
.uleb128 x
  exit 0
  object 368
.uleb128 1
  exit 0
  object 352
.uleb128 "x"
  exit 0
  object 352
.uleb128 "x",1
  exit 0
  object 352
.uleb128 1,2
  exit 0
  object 352
.uleb128 1,2,3
  exit 0
  object 352
.uleb128 x y
  msg p.s(2) : error: Unexpected text at end of line, ".uleb128 x y"
  exit 3
.uleb128 'a'
  exit 0
  object 352
.uleb128 -1
  exit 0
  object 352
.uleb128 ""
  exit 0
  object 352
.ident
  exit 0
  object 352
.ident x
  exit 0
  object 352
.ident 1
  exit 0
  object 352
.ident "x"
  exit 0
  object 352
.ident "x",1
  exit 0
  object 352
.ident 1,2
  exit 0
  object 352
.ident 1,2,3
  exit 0
  object 352
.ident x y
  exit 0
  object 352
.ident 'a'
  exit 0
  object 352
.ident -1
  exit 0
  object 352
.ident ""
  exit 0
  object 352
.insn
  exit 0
  object 352
.insn x
  exit 0
  object 352
.insn 1
  exit 0
  object 352
.insn "x"
  exit 0
  object 352
.insn "x",1
  exit 0
  object 352
.insn 1,2
  exit 0
  object 352
.insn 1,2,3
  exit 0
  object 352
.insn x y
  exit 0
  object 352
.insn 'a'
  exit 0
  object 352
.insn -1
  exit 0
  object 352
.insn ""
  exit 0
  object 352
.func
  exit 0
  object 352
.func x
  exit 0
  object 352
.func 1
  exit 0
  object 352
.func "x"
  exit 0
  object 352
.func "x",1
  exit 0
  object 352
.func 1,2
  exit 0
  object 352
.func 1,2,3
  exit 0
  object 352
.func x y
  exit 0
  object 352
.func 'a'
  exit 0
  object 352
.func -1
  exit 0
  object 352
.func ""
  exit 0
  object 352
.endfunc
  exit 0
  object 352
.endfunc x
  exit 0
  object 352
.endfunc 1
  exit 0
  object 352
.endfunc "x"
  exit 0
  object 352
.endfunc "x",1
  exit 0
  object 352
.endfunc 1,2
  exit 0
  object 352
.endfunc 1,2,3
  exit 0
  object 352
.endfunc x y
  exit 0
  object 352
.endfunc 'a'
  exit 0
  object 352
.endfunc -1
  exit 0
  object 352
.endfunc ""
  exit 0
  object 352
.previous
  msg p.s(2) : error: No previous section to switch back to, ".previous"
  exit 3
.previous x
  msg p.s(2) : error: No previous section to switch back to, ".previous x"
  exit 3
.previous 1
  msg p.s(2) : error: No previous section to switch back to, ".previous 1"
  exit 3
.previous "x"
  msg p.s(2) : error: No previous section to switch back to, ".previous "x""
  exit 3
.previous "x",1
  msg p.s(2) : error: No previous section to switch back to, ".previous "x",1"
  exit 3
.previous 1,2
  msg p.s(2) : error: No previous section to switch back to, ".previous 1,2"
  exit 3
.previous 1,2,3
  msg p.s(2) : error: No previous section to switch back to, ".previous 1,2,3"
  exit 3
.previous x y
  msg p.s(2) : error: No previous section to switch back to, ".previous x y"
  exit 3
.previous 'a'
  msg p.s(2) : error: No previous section to switch back to, ".previous 'a'"
  exit 3
.previous -1
  msg p.s(2) : error: No previous section to switch back to, ".previous -1"
  exit 3
.previous ""
  msg p.s(2) : error: No previous section to switch back to, ".previous """
  exit 3
.section
  msg p.s(2) : error: Missing / illegal section name specified, ".section"
  exit 3
.section x
  exit 0
  object 352
.section 1
  msg p.s(2) : error: Missing / illegal section name specified, ".section 1"
  exit 3
.section "x"
  exit 0
  object 352
.section "x",1
  msg p.s(2) : error: Unexpected text at end of line, ".section "x",1"
  exit 3
.section 1,2
  msg p.s(2) : error: Missing / illegal section name specified, ".section 1,2"
  exit 3
.section 1,2,3
  msg p.s(2) : error: Missing / illegal section name specified, ".section 1,2,3"
  exit 3
.section x y
  msg p.s(2) : error: Unexpected text at end of line, ".section x y"
  exit 3
.section 'a'
  msg p.s(2) : error: Missing / illegal section name specified, ".section 'a'"
  exit 3
.section -1
  msg p.s(2) : error: Missing / illegal section name specified, ".section -1"
  exit 3
.section ""
  msg p.s(2) : error: Missing / illegal section name specified, ".section """
  exit 3
.spc
  exit 0
  object 352
.spc x
  exit 0
  object 352
.spc 1
  exit 0
  object 352
.spc "x"
  exit 0
  object 352
.spc "x",1
  exit 0
  object 352
.spc 1,2
  exit 0
  object 352
.spc 1,2,3
  exit 0
  object 352
.spc x y
  exit 0
  object 352
.spc 'a'
  exit 0
  object 352
.spc -1
  exit 0
  object 352
.spc ""
  exit 0
  object 352
.name
  exit 0
  object 352
.name x
  exit 0
  object 352
.name 1
  exit 0
  object 352
.name "x"
  exit 0
  object 352
.name "x",1
  exit 0
  object 352
.name 1,2
  exit 0
  object 352
.name 1,2,3
  exit 0
  object 352
.name x y
  exit 0
  object 352
.name 'a'
  exit 0
  object 352
.name -1
  exit 0
  object 352
.name ""
  exit 0
  object 352
.format
  exit 0
  object 352
.format x
  exit 0
  object 352
.format 1
  exit 0
  object 352
.format "x"
  exit 0
  object 352
.format "x",1
  exit 0
  object 352
.format 1,2
  exit 0
  object 352
.format 1,2,3
  exit 0
  object 352
.format x y
  exit 0
  object 352
.format 'a'
  exit 0
  object 352
.format -1
  exit 0
  object 352
.format ""
  exit 0
  object 352
.noformat
  exit 0
  object 352
.noformat x
  exit 0
  object 352
.noformat 1
  exit 0
  object 352
.noformat "x"
  exit 0
  object 352
.noformat "x",1
  exit 0
  object 352
.noformat 1,2
  exit 0
  object 352
.noformat 1,2,3
  exit 0
  object 352
.noformat x y
  exit 0
  object 352
.noformat 'a'
  exit 0
  object 352
.noformat -1
  exit 0
  object 352
.noformat ""
  exit 0
  object 352
.lflags
  exit 0
  object 352
.lflags x
  exit 0
  object 352
.lflags 1
  exit 0
  object 352
.lflags "x"
  exit 0
  object 352
.lflags "x",1
  exit 0
  object 352
.lflags 1,2
  exit 0
  object 352
.lflags 1,2,3
  exit 0
  object 352
.lflags x y
  exit 0
  object 352
.lflags 'a'
  exit 0
  object 352
.lflags -1
  exit 0
  object 352
.lflags ""
  exit 0
  object 352
.livereg
  exit 0
  object 352
.livereg x
  exit 0
  object 352
.livereg 1
  exit 0
  object 352
.livereg "x"
  exit 0
  object 352
.livereg "x",1
  exit 0
  object 352
.livereg 1,2
  exit 0
  object 352
.livereg 1,2,3
  exit 0
  object 352
.livereg x y
  exit 0
  object 352
.livereg 'a'
  exit 0
  object 352
.livereg -1
  exit 0
  object 352
.livereg ""
  exit 0
  object 352
.weakext 1
  msg p.s(2) : error: Illegal name specified, ".weakext 1"
  exit 3
.weakext "x"
  msg p.s(2) : error: Illegal name specified, ".weakext "x""
  exit 3
.weakext "x",1
  msg p.s(2) : error: Illegal name specified, ".weakext "x",1"
  exit 3
.weakext 1,2
  msg p.s(2) : error: Illegal name specified, ".weakext 1,2"
  exit 3
.weakext 1,2,3
  msg p.s(2) : error: Illegal name specified, ".weakext 1,2,3"
  exit 3
.weakext 'a'
  msg p.s(2) : error: Illegal name specified, ".weakext 'a'"
  exit 3
.weakext -1
  msg p.s(2) : error: Illegal name specified, ".weakext -1"
  exit 3
.weakext ""
  msg p.s(2) : error: Illegal name specified, ".weakext """
  exit 3
.xdef 1
  msg p.s(2) : error: Illegal name specified, ".xdef 1"
  exit 3
.xdef "x"
  msg p.s(2) : error: Illegal name specified, ".xdef "x""
  exit 3
.xdef "x",1
  msg p.s(2) : error: Illegal name specified, ".xdef "x",1"
  exit 3
.xdef 1,2
  msg p.s(2) : error: Illegal name specified, ".xdef 1,2"
  exit 3
.xdef 1,2,3
  msg p.s(2) : error: Illegal name specified, ".xdef 1,2,3"
  exit 3
.xdef x y
  exit 0
  object 388
.xdef 'a'
  msg p.s(2) : error: Illegal name specified, ".xdef 'a'"
  exit 3
.xdef -1
  msg p.s(2) : error: Illegal name specified, ".xdef -1"
  exit 3
.xdef ""
  msg p.s(2) : error: Illegal name specified, ".xdef """
  exit 3
.exitm
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm"
  exit 3
.exitm x
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm x"
  exit 3
.exitm 1
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm 1"
  exit 3
.exitm "x"
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm "x""
  exit 3
.exitm "x",1
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm "x",1"
  exit 3
.exitm 1,2
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm 1,2"
  exit 3
.exitm 1,2,3
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm 1,2,3"
  exit 3
.exitm x y
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm x y"
  exit 3
.exitm 'a'
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm 'a'"
  exit 3
.exitm -1
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm -1"
  exit 3
.exitm ""
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm """
  exit 3
.mexit
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit"
  exit 3
.mexit x
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit x"
  exit 3
.mexit 1
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit 1"
  exit 3
.mexit "x"
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit "x""
  exit 3
.mexit "x",1
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit "x",1"
  exit 3
.mexit 1,2
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit 1,2"
  exit 3
.mexit 1,2,3
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit 1,2,3"
  exit 3
.mexit x y
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit x y"
  exit 3
.mexit 'a'
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit 'a'"
  exit 3
.mexit -1
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit -1"
  exit 3
.mexit ""
  msg p.s(2) : error: Not legal outside macro expansion, ".mexit """
  exit 3
.purgem
  msg p.s(2) : error: Illegal name specified, ".purgem"
  exit 3
.purgem x
  msg p.s(2) : error: x is not a macro, ".purgem x"
  exit 3
.purgem 1
  msg p.s(2) : error: Illegal name specified, ".purgem 1"
  exit 3
.purgem "x"
  msg p.s(2) : error: Illegal name specified, ".purgem "x""
  exit 3
.purgem "x",1
  msg p.s(2) : error: Illegal name specified, ".purgem "x",1"
  exit 3
.purgem 1,2
  msg p.s(2) : error: Illegal name specified, ".purgem 1,2"
  exit 3
.purgem 1,2,3
  msg p.s(2) : error: Illegal name specified, ".purgem 1,2,3"
  exit 3
.purgem x y
  msg p.s(2) : error: x is not a macro, ".purgem x y"
  exit 3
.purgem 'a'
  msg p.s(2) : error: Illegal name specified, ".purgem 'a'"
  exit 3
.purgem -1
  msg p.s(2) : error: Illegal name specified, ".purgem -1"
  exit 3
.purgem ""
  msg p.s(2) : error: Illegal name specified, ".purgem """
  exit 3
.2byte
  msg p.s(2) : error: Unexpected end of line in expression, ".2byte"
  exit 3
.2byte x
  exit 0
  object 492
.2byte 1
  exit 0
  object 420
.2byte "x"
  exit 0
  object 420
.2byte "x",1
  exit 0
  object 420
.2byte 1,2
  exit 0
  object 420
.2byte 1,2,3
  exit 0
  object 424
.2byte x y
  msg p.s(2) : error: Unexpected text at end of line, ".2byte x y"
  exit 3
.2byte 'a'
  exit 0
  object 420
.2byte -1
  exit 0
  object 420
.2byte ""
  exit 0
  object 420
.4byte
  msg p.s(2) : error: Unexpected end of line in expression, ".4byte"
  exit 3
.4byte x
  exit 0
  object 492
.4byte 1
  exit 0
  object 420
.4byte "x"
  exit 0
  object 420
.4byte "x",1
  exit 0
  object 424
.4byte 1,2
  exit 0
  object 424
.4byte 1,2,3
  exit 0
  object 428
.4byte x y
  msg p.s(2) : error: Unexpected text at end of line, ".4byte x y"
  exit 3
.4byte 'a'
  exit 0
  object 420
.4byte -1
  exit 0
  object 420
.4byte ""
  exit 0
  object 420
.8byte
  msg p.s(2) : error: Unexpected end of line in expression, ".8byte"
  exit 3
.8byte x
  exit 0
  object 496
.8byte 1
  exit 0
  object 424
.8byte "x"
  exit 0
  object 424
.8byte "x",1
  exit 0
  object 432
.8byte 1,2
  exit 0
  object 432
.8byte 1,2,3
  exit 0
  object 440
.8byte x y
  msg p.s(2) : error: Unexpected text at end of line, ".8byte x y"
  exit 3
.8byte 'a'
  exit 0
  object 424
.8byte -1
  exit 0
  object 424
.8byte ""
  exit 0
  object 424
.hword
  msg p.s(2) : error: Unexpected end of line in expression, ".hword"
  exit 3
.hword x
  exit 0
  object 492
.hword 1
  exit 0
  object 420
.hword "x"
  exit 0
  object 420
.hword "x",1
  exit 0
  object 420
.hword 1,2
  exit 0
  object 420
.hword 1,2,3
  exit 0
  object 424
.hword x y
  msg p.s(2) : error: Unexpected text at end of line, ".hword x y"
  exit 3
.hword 'a'
  exit 0
  object 420
.hword -1
  exit 0
  object 420
.hword ""
  exit 0
  object 420
.int
  msg p.s(2) : error: Unexpected end of line in expression, ".int"
  exit 3
.int x
  exit 0
  object 492
.int 1
  exit 0
  object 420
.int "x"
  exit 0
  object 420
.int "x",1
  exit 0
  object 424
.int 1,2
  exit 0
  object 424
.int 1,2,3
  exit 0
  object 428
.int x y
  msg p.s(2) : error: Unexpected text at end of line, ".int x y"
  exit 3
.int 'a'
  exit 0
  object 420
.int -1
  exit 0
  object 420
.int ""
  exit 0
  object 420
.long
  msg p.s(2) : error: Unexpected end of line in expression, ".long"
  exit 3
.long x
  exit 0
  object 492
.long 1
  exit 0
  object 420
.long "x"
  exit 0
  object 420
.long "x",1
  exit 0
  object 424
.long 1,2
  exit 0
  object 424
.long 1,2,3
  exit 0
  object 428
.long x y
  msg p.s(2) : error: Unexpected text at end of line, ".long x y"
  exit 3
.long 'a'
  exit 0
  object 420
.long -1
  exit 0
  object 420
.long ""
  exit 0
  object 420
.short
  msg p.s(2) : error: Unexpected end of line in expression, ".short"
  exit 3
.short x
  exit 0
  object 492
.short 1
  exit 0
  object 420
.short "x"
  exit 0
  object 420
.short "x",1
  exit 0
  object 420
.short 1,2
  exit 0
  object 420
.short 1,2,3
  exit 0
  object 424
.short x y
  msg p.s(2) : error: Unexpected text at end of line, ".short x y"
  exit 3
.short 'a'
  exit 0
  object 420
.short -1
  exit 0
  object 420
.short ""
  exit 0
  object 420
.quad
  msg p.s(2) : error: Unexpected end of line in expression, ".quad"
  exit 3
.quad x
  exit 0
  object 500
.quad 1
  exit 0
  object 428
.quad "x"
  exit 0
  object 428
.quad "x",1
  exit 0
  object 436
.quad 1,2
  exit 0
  object 436
.quad 1,2,3
  exit 0
  object 444
.quad x y
  msg p.s(2) : error: Unexpected text at end of line, ".quad x y"
  exit 3
.quad 'a'
  exit 0
  object 428
.quad -1
  exit 0
  object 428
.quad ""
  exit 0
  object 428
.zero
  msg p.s(2) : error: Unexpected end of line in expression, ".zero"
  exit 3
.zero x
  msg p.s(2) : error: Constant integer expression required, ".zero x"
  exit 3
.zero 1
  exit 0
  object 420
.zero "x"
  exit 0
  object 536
.zero "x",1
  exit 0
  object 536
.zero 1,2
  exit 0
  object 420
.zero 1,2,3
  msg p.s(2) : error: Unexpected text at end of line, ".zero 1,2,3"
  exit 3
.zero x y
  msg p.s(2) : error: Constant integer expression required, ".zero x y"
  exit 3
.zero 'a'
  exit 0
  object 516
.zero ""
  exit 0
  object 416
.skip
  msg p.s(2) : error: Unexpected end of line in expression, ".skip"
  exit 3
.skip x
  msg p.s(2) : error: Constant integer expression required, ".skip x"
  exit 3
.skip 1
  exit 0
  object 420
.skip "x"
  exit 0
  object 536
.skip "x",1
  exit 0
  object 536
.skip 1,2
  exit 0
  object 420
.skip 1,2,3
  msg p.s(2) : error: Unexpected text at end of line, ".skip 1,2,3"
  exit 3
.skip x y
  msg p.s(2) : error: Constant integer expression required, ".skip x y"
  exit 3
.skip 'a'
  exit 0
  object 516
.skip ""
  exit 0
  object 416
.single
  msg p.s(2) : error: Unexpected end of line in expression, ".single"
  exit 3
.single x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.single 1
  exit 0
  object 420
.single "x"
  exit 0
  object 420
.single "x",1
  exit 0
  object 424
.single 1,2
  exit 0
  object 424
.single 1,2,3
  exit 0
  object 428
.single x y
  msg p.s(2) : error: Unexpected text at end of line, ".single x y"
  exit 3
.single 'a'
  exit 0
  object 420
.single -1
  exit 0
  object 420
.single ""
  exit 0
  object 420
.string
  msg p.s(2) : error: Expecting string literal, ".string"
  exit 3
.string x
  msg p.s(2) : error: Expecting string literal, ".string x"
  exit 3
.string 1
  msg p.s(2) : error: Expecting string literal, ".string 1"
  exit 3
.string "x"
  exit 0
  object 420
.string "x",1
  msg p.s(2) : error: Expecting string literal, ".string "x",1"
  exit 3
.string 1,2
  msg p.s(2) : error: Expecting string literal, ".string 1,2"
  exit 3
.string 1,2,3
  msg p.s(2) : error: Expecting string literal, ".string 1,2,3"
  exit 3
.string x y
  msg p.s(2) : error: Expecting string literal, ".string x y"
  exit 3
.string 'a'
  msg p.s(2) : error: Expecting string literal, ".string 'a'"
  exit 3
.string -1
  msg p.s(2) : error: Expecting string literal, ".string -1"
  exit 3
.string ""
  exit 0
  object 352
.asciz
  msg p.s(2) : error: Expecting string literal, ".asciz"
  exit 3
.asciz x
  msg p.s(2) : error: Expecting string literal, ".asciz x"
  exit 3
.asciz 1
  msg p.s(2) : error: Expecting string literal, ".asciz 1"
  exit 3
.asciz "x"
  exit 0
  object 420
.asciz "x",1
  msg p.s(2) : error: Expecting string literal, ".asciz "x",1"
  exit 3
.asciz 1,2
  msg p.s(2) : error: Expecting string literal, ".asciz 1,2"
  exit 3
.asciz 1,2,3
  msg p.s(2) : error: Expecting string literal, ".asciz 1,2,3"
  exit 3
.asciz x y
  msg p.s(2) : error: Expecting string literal, ".asciz x y"
  exit 3
.asciz 'a'
  msg p.s(2) : error: Expecting string literal, ".asciz 'a'"
  exit 3
.asciz -1
  msg p.s(2) : error: Expecting string literal, ".asciz -1"
  exit 3
.asciz ""
  exit 0
  object 420
.fail 0
  msg p.s(2) : error: .fail 0, ".fail 0"
  exit 3
.fail 500
  msg p.s(2) : warning: .fail 500, ".fail 500"
  exit 0
  object 352
.fail x;x=1
  msg p.s(2) : error: Constant integer expression required, ".fail x"
  exit 3
.err;.word 1
  msg p.s(2) : error: .err directive, ".err"
  exit 3
.abort;.word 1
  msg p.s(2) : error: ABORT directive, ".abort"
  exit 3
.word 1;.abort
  msg p.s(3) : error: ABORT directive, ".abort"
  exit 3
.balign 4,1
  exit 0
  object 352
.balign 4,1,2
  exit 0
  object 352
.balignw 4,0x1234
  exit 0
  object 352
.balignl 8,0x12345678
  exit 0
  object 352
.balignw 4,1,2
  exit 0
  object 352
.balign 3
  msg p.s(2) : error: Alignment boundary (3) must be a power of 2, ".balign 3"
  exit 3
.balign 0
  exit 0
  object 352
.p2alignw 2,0x1234
  exit 0
  object 352
.p2alignl 3,0x12345678
  exit 0
  object 352
.word 1;.balign 8
  exit 0
  object 428
.word 1;.balignw 8,0x1234
  exit 0
  object 428
.word 1;.balignl 16,0x12345678
  exit 0
  object 436
.byte 1;.balignw 4,0x1234
  exit 0
  object 420
.byte 1;.balignl 8,1
  exit 0
  object 428
.byte 1;.balign 4,7
  exit 0
  object 420
.data;.byte 1;.balignw 4,0x1234
  exit 0
  object 420
.section .foo
  exit 0
  object 352
.section .foo,"aw"
  exit 0
  object 416
.section .foo,"ax"
  exit 0
  object 416
.section .foo,"a"
  exit 0
  object 416
.section .foo,"w"
  exit 0
  object 416
.section .foo,""
  exit 0
  object 416
.section .foo,"z"
  msg p.s(2) : error: Unrecognised section attribute z, ".section .foo,"z""
  exit 3
.section .foo,"aw",@progbits
  exit 0
  object 416
.section .foo,"aw",@nobits
  exit 0
  object 416
.section .foo,aw
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo,aw"
  exit 3
.section .foo,#alloc
  exit 0
  object 352
.section .foo x
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo x"
  exit 3
.section "foo"
  exit 0
  object 352
.section .text,"aw"
  exit 0
  object 416
.section .data
  exit 0
  object 416
.section .bss
  exit 0
  object 416
.section .bss,"aw"
  exit 0
  object 416
.section .rdata
  exit 0
  object 416
.section .sdata
  exit 0
  object 416
.section .sbss
  exit 0
  object 416
.section .foo;.word 1
  exit 0
  object 420
.section .foo,"aw";.word 1
  exit 0
  object 420
.section .foo,"a";.word 1
  exit 0
  object 420
.section .foo,"ax";.word 1
  exit 0
  object 420
.section .foo;.previous;.word 1
  exit 0
  object 420
.data;.previous;.word 1
  exit 0
  object 420
.data;.text;.previous;.word 1
  exit 0
  object 420
.section .foo;.section .bar;.previous;.word 1
  exit 0
  object 420
.section .foo;.previous;.previous;.word 1
  msg p.s(4) : error: No previous section to switch back to, ".previous"
  exit 3
.data;.section .foo;.previous;.word 1
  exit 0
  object 420
.option pic0
  msg p.s(2) : error: PIC mode not supported, ".option pic0"
  exit 3
.option pic2
  msg p.s(2) : error: PIC mode not supported, ".option pic2"
  exit 3
.option O1
  msg p.s(2) : error: Unrecognised option, ".option O1"
  exit 3
.ident "x";.ident "y"
  exit 0
  object 352
.ident "GCC: (GNU) 2.95"
  exit 0
  object 352
.linkonce discard
  msg p.s(2) : error: .linkonce not supported, ".linkonce discard"
  exit 3
.linkonce one_only
  msg p.s(2) : error: .linkonce not supported, ".linkonce one_only"
  exit 3
.linkonce same_size
  msg p.s(2) : error: .linkonce not supported, ".linkonce same_size"
  exit 3
.linkonce same_contents
  msg p.s(2) : error: .linkonce not supported, ".linkonce same_contents"
  exit 3
.octa 0x123456789abcdef0123456789abcdef
  exit 0
  object 436
.octa 1.5
  exit 0
  object 436
.sleb128 300
  exit 0
  object 352
.uleb128 300
  exit 0
  object 352
.sleb128 x;x=3
  exit 0
  object 352
.uleb128 1.5
  exit 0
  object 352
.rva x;x:
  exit 0
  object 368
.insn;nop
  exit 0
  object 420
.lsym x,4
  exit 0
  object 352
.lsym x,4;.word x
  exit 0
  object 492
.struct 4;x:;.text;.word x
  exit 0
  object 492
.offset 4;x:;.text;.word x
  exit 0
  object 492
.struct;x:
  exit 0
  object 368
.offset 8;x:.word 1
  exit 0
  object 436
.func f
  exit 0
  object 352
.func f,g
  exit 0
  object 352
.func f;.endfunc
  exit 0
  object 352
.endfunc;.endfunc
  exit 0
  object 352
.abicalls;.word 1
  msg p.s(2) : error: .abicalls not implemented, ".abicalls"
  exit 3
.exitm;.word 1
  msg p.s(2) : error: Not legal outside macro expansion, ".exitm"
  exit 3
.purgem m;.word 1
  msg p.s(2) : error: m is not a macro, ".purgem m"
  exit 3
.abort;nop x
  msg p.s(2) : error: ABORT directive, ".abort"
  exit 3
nop x;.abort;nop x
  msg p.s(2) : error: Unexpected text at end of line, "nop x"
  msg p.s(3) : error: ABORT directive, ".abort"
  exit 3
.abort;.err
  msg p.s(2) : error: ABORT directive, ".abort"
  exit 3
.err;nop x
  msg p.s(2) : error: .err directive, ".err"
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  exit 3
.fail 499
  msg p.s(2) : error: .fail 499, ".fail 499"
  exit 3
.fail 500;.word 1
  msg p.s(2) : warning: .fail 500, ".fail 500"
  exit 0
  object 420
.fail 0x100000000
  msg p.s(2) : error: .fail 0, ".fail 0x100000000"
  exit 3
.fail 1.5
  msg p.s(2) : error: Constant integer expression required, ".fail 1.5"
  exit 3
.fail '
  msg p.s(2) : error: .fail 0, ".fail '"
  exit 3
.fail 1;nop x
  msg p.s(2) : error: .fail 1, ".fail 1"
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  exit 3
.option pic1
  msg p.s(2) : error: PIC mode not supported, ".option pic1"
  exit 3
.option pic3
  msg p.s(2) : error: PIC mode not supported, ".option pic3"
  exit 3
.option PIC0
  msg p.s(2) : error: PIC mode not supported, ".option PIC0"
  exit 3
.option pic0 x
  msg p.s(2) : error: PIC mode not supported, ".option pic0 x"
  exit 3
.option pic2,x
  msg p.s(2) : error: PIC mode not supported, ".option pic2,x"
  exit 3
.option pic0;.word 1
  msg p.s(2) : error: PIC mode not supported, ".option pic0"
  exit 3
.option O0
  msg p.s(2) : error: Unrecognised option, ".option O0"
  exit 3
.option O2
  msg p.s(2) : error: Unrecognised option, ".option O2"
  exit 3
.option nopic
  msg p.s(2) : error: Unrecognised option, ".option nopic"
  exit 3
.option pic
  msg p.s(2) : error: PIC mode not supported, ".option pic"
  exit 3
.option arch=x
  msg p.s(2) : error: Unrecognised option, ".option arch=x"
  exit 3
.p2align 15
  exit 0
  object 352
.p2align 16
  msg p.s(2) : error: Alignment boundary 65536 too large, ".p2align 16"
  exit 3
.p2align 17
  msg p.s(2) : error: Alignment boundary 131072 too large, ".p2align 17"
  exit 3
.p2align 20
  msg p.s(2) : error: Alignment boundary 1048576 too large, ".p2align 20"
  exit 3
.p2align 23
  msg p.s(2) : error: Alignment boundary 8388608 too large, ".p2align 23"
  exit 3
.p2align 24
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".p2align 24"
  exit 3
.p2align 30
  msg p.s(2) : error: Alignment boundary 1073741824 too large, ".p2align 30"
  exit 3
.p2align 31
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".p2align 31"
  exit 3
.p2align 32
  exit 0
  object 352
.p2align 33
  exit 0
  object 352
.p2align 47
  exit 0
  object 352
.p2align -31
  exit 0
  object 352
.p2align 0x80000000
  exit 0
  object 352
.balign 0x8000
  exit 0
  object 352
.balign 0x10000
  msg p.s(2) : error: Alignment boundary 65536 too large, ".balign 0x10000"
  exit 3
.balign 0x20000
  msg p.s(2) : error: Alignment boundary 131072 too large, ".balign 0x20000"
  exit 3
.balign 0x800000
  msg p.s(2) : error: Alignment boundary 8388608 too large, ".balign 0x800000"
  exit 3
.balign 0x1000000
  msg p.s(2) : error: Alignment boundary 16777216 too large, ".balign 0x1000000"
  exit 3
.balign 0x80000000
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".balign 0x80000000"
  exit 3
.balign 2,0x12345
  exit 0
  object 352
.balign 4,0x12345
  exit 0
  object 352
.balign 4,-1
  exit 0
  object 352
.balign 4,x
  msg p.s(2) : error: Constant integer expression required, ".balign 4,x"
  exit 3
.balign 4,1,x
  msg p.s(2) : error: Constant integer expression required, ".balign 4,1,x"
  exit 3
.balign 4,1,1
  exit 0
  object 352
.balign 4,1,0
  exit 0
  object 352
.balign 8,1,3
  exit 0
  object 352
.balign 8,,3
  exit 0
  object 352
.balign 4,
  msg p.s(2) : error: Unexpected end of line in expression, ".balign 4,"
  exit 3
.balign 4,1,
  msg p.s(2) : error: Unexpected end of line in expression, ".balign 4,1,"
  exit 3
.byte 1;.balign 8,7,3
  exit 0
  object 428
.byte 1;.balign 8,7,6
  exit 0
  object 428
.byte 1;.balign 8,7,7
  exit 0
  object 428
.byte 1;.balign 8,,7
  exit 0
  object 428
.byte 1;.balignw 8,0x1234
  exit 0
  object 428
.byte 1;.balignw 8,0x1234,3
  exit 0
  object 428
.byte 1;.balignl 16,0x12345678
  exit 0
  object 436
.byte 1;.byte 2;.balignl 16,0x12345678
  exit 0
  object 436
.byte 1;.byte 2;.byte 3;.balignl 16,0x12345678
  exit 0
  object 436
.half 1;.balignl 16,0x12345678
  exit 0
  object 436
.half 1;.balignw 16,0x1234
  exit 0
  object 436
.byte 1;.p2alignw 3,0x1234
  exit 0
  object 428
.byte 1;.p2alignl 4,0x12345678
  exit 0
  object 436
.byte 1;.p2alignl 4,0x12345678,8
  exit 0
  object 436
.byte 1;.balignl 4,0x12345678
  exit 0
  object 420
.byte 1;.balignw 2,0x1234
  exit 0
  object 420
.byte 1;.balignw 4
  exit 0
  object 420
.byte 1;.balignl 8
  exit 0
  object 428
.byte 1;.balignl 8,
  msg p.s(3) : error: Unexpected end of line in expression, ".balignl 8,"
  exit 3
.byte 1;.balignw 4,x
  msg p.s(3) : error: Constant integer expression required, ".balignw 4,x"
  exit 3
.byte 1;.balignw 4,0x123456
  exit 0
  object 420
.byte 1;.balignl 8,0x123456789
  exit 0
  object 428
.bss;.byte 1;.balignl 8,1
  msg Second pass... patching
  msg p.s(5) : error: Initialised data in bss section
  exit 3
  object 105
.data;.byte 1;.balign 8,7
  exit 0
  object 428
.byte 1;.p2align 3,7
  exit 0
  object 428
.byte 1;.p2align 3,7,2
  exit 0
  object 428
.sleb128 1 2
  msg p.s(2) : error: Unexpected text at end of line, ".sleb128 1 2"
  exit 3
.sleb128 1,
  msg p.s(2) : error: Unexpected end of line in expression, ".sleb128 1,"
  exit 3
.sleb128 ,1
  msg p.s(2) : error: Syntax error in expression, ".sleb128 ,1"
  exit 3
.sleb128 (
  msg p.s(2) : error: Unexpected end of line in expression, ".sleb128 ("
  exit 3
.sleb128 1/0
  msg p.s(2) : error: Division by zero, ".sleb128 1/0"
  exit 3
.uleb128 $3
  exit 0
  object 352
.sleb128 1.5
  exit 0
  object 352
.uleb128 "abc"
  exit 0
  object 352
.uleb128 1;.word 2
  exit 0
  object 420
.octa 1 2
  msg p.s(2) : error: Unexpected text at end of line, ".octa 1 2"
  exit 3
.octa 0x123456789abcdef01
  exit 0
  object 436
.section .foo,"aw";.word 1;.section .foo;.word 2
  exit 0
  object 424
.section .foo,"aw";.section .foo,"ax"
  exit 0
  object 416
.section .foo,"AW"
  msg p.s(2) : error: Unrecognised section attribute A, ".section .foo,"AW""
  exit 3
.section .foo,"wa"
  exit 0
  object 416
.section .foo,"x"
  exit 0
  object 416
.section .foo,"axw"
  exit 0
  object 416
.section .foo,"aa"
  exit 0
  object 416
.section .foo,"a" x
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo,"a" x"
  exit 3
.section .foo, "a"
  exit 0
  object 416
.section .foo ,"a"
  exit 0
  object 416
.section .foo,
  exit 0
  object 352
.section .foo,"a",
  exit 0
  object 416
.section .foo,"a",@nobits;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.section .foo,"aw",@progbits;.word 1
  exit 0
  object 420
.section .foo,"aw",@foo
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo,"aw",@foo"
  exit 3
.section .foo,"aw",progbits
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo,"aw",progbits"
  exit 3
.section .foo,"aw",@progbits,x
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo,"aw",@progbits,x"
  exit 3
.section .foo,"a,w"
  msg p.s(2) : error: Unrecognised section attribute ,, ".section .foo,"a,w""
  exit 3
.section .foo,"a w"
  msg p.s(2) : error: Unrecognised section attribute  , ".section .foo,"a w""
  exit 3
.section .foo,"a\x"
  msg p.s(2) : error: Unrecognised section attribute \, ".section .foo,"a\x""
  exit 3
.section .foo,'a'
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo,'a'"
  exit 3
.section .foo.bar
  exit 0
  object 352
.section foo
  exit 0
  object 352
.section _foo;.word 1
  exit 0
  object 420
.section $foo
  exit 0
  object 352
.section .foo$x
  exit 0
  object 352
.section .foo-x
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo-x"
  exit 3
.section .foo+x
  msg p.s(2) : error: Unexpected text at end of line, ".section .foo+x"
  exit 3
.section .data,"a";.word 1
  exit 0
  object 420
.section .text,"w";.word 1
  exit 0
  object 420
.section .text,"ax"
  exit 0
  object 416
.section .bss,"aw";.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.section .sbss;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Initialised data in bss section
  exit 3
  object 105
.section .rodata;.word 1
  exit 0
  object 420
.section .rdata;.word 1
  exit 0
  object 420
.section .lit4;.word 1
  exit 0
  object 420
.section .comment;.word 1
  exit 0
  object 424
.section .mdebug;.word 1
  exit 0
  object 420
.section .shstrtab;.word 1
  exit 0
  object 424
.section .symtab;.word 1
  exit 0
  object 420
.section .rel.text;.word 1
  exit 0
  object 424
.section .FOO;.word 1
  exit 0
  object 420
.section .Text;.word 1
  exit 0
  object 420
.section .text x
  exit 0
  object 416
.section .text;.previous
  exit 0
  object 416
.data;.data;.previous;.word 1
  exit 0
  object 420
.data;.sdata;.previous;.word 1
  exit 0
  object 420
.data;.section .foo;.previous;.previous;.word 1
  msg p.s(5) : error: No previous section to switch back to, ".previous"
  exit 3
.section .foo;.section .bar;.previous;.previous;.word 1
  msg p.s(5) : error: No previous section to switch back to, ".previous"
  exit 3
.data;.text;.previous;.previous;.previous;.word 1
  msg p.s(5) : error: No previous section to switch back to, ".previous"
  msg p.s(6) : error: No previous section to switch back to, ".previous"
  exit 3
.previous;.previous
  msg p.s(2) : error: No previous section to switch back to, ".previous"
  msg p.s(3) : error: No previous section to switch back to, ".previous"
  exit 3
.rdata;.previous;.word 1
  exit 0
  object 420
.bss;.previous;.word 1
  exit 0
  object 420
.sbss;.previous;.word 1
  exit 0
  object 420
.lit8;.previous;.word 1
  exit 0
  object 420
.section .data;.previous;.word 1
  exit 0
  object 480
.word 1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<1.5"
  exit 3
.word 1>>1.5
  msg p.s(2) : error: Shift count must be an integer, ".word 1>>1.5"
  exit 3
.word 1.5<<1
  msg p.s(2) : error: Can only shift integer values, ".word 1.5<<1"
  exit 3
.word 1.5>>1
  msg p.s(2) : error: Can only shift integer values, ".word 1.5>>1"
  exit 3
.word 1.5<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".word 1.5<<1.5"
  exit 3
.word 2<<x;x=1
  exit 0
  object 420
.word 1<<0.0
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<0.0"
  exit 3
.word 0.0<<1
  msg p.s(2) : error: Can only shift integer values, ".word 0.0<<1"
  exit 3
.byte 1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".byte 1<<1.5"
  exit 3
.half 1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".half 1<<1.5"
  exit 3
.dword 1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".dword 1<<1.5"
  exit 3
.float 1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".float 1<<1.5"
  exit 3
.double 1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".double 1<<1.5"
  exit 3
li $2,1<<1.5
  msg p.s(2) : error: Shift count must be an integer, "li $2,1<<1.5"
  exit 3
addiu $2,$3,1<<1.5
  msg p.s(2) : error: Shift count must be an integer, "addiu $2,$3,1<<1.5"
  exit 3
x=1<<1.5
  msg p.s(2) : error: Shift count must be an integer, "x=1<<1.5"
  exit 3
x=1<<1.5;.word x
  msg p.s(2) : error: Shift count must be an integer, "x=1<<1.5"
  exit 3
x=1<<y;y=1.5;.word x
  msg p.s(4) : error: Shift count must be an integer, ".word x"
  exit 3
.word 1<<-1.5
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<-1.5"
  exit 3
.word 1<<(1.5)
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<(1.5)"
  exit 3
.word 1<<1e10
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<1e10"
  exit 3
.word 1<<1.5+1
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<1.5+1"
  exit 3
.word 1+1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".word 1+1<<1.5"
  exit 3
.word (1<<1.5)+1
  msg p.s(2) : error: Shift count must be an integer, ".word (1<<1.5)+1"
  exit 3
.word 1<<1.5,2
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<1.5,2"
  exit 3
.if 1<<1.5;.endif
  msg p.s(2) : error: Shift count must be an integer, ".if 1<<1.5"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
.space 1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".space 1<<1.5"
  exit 3
.word 1<<'a'
  exit 0
  object 420
lui $2,1<<1.5
  msg p.s(2) : error: Shift count must be an integer, "lui $2,1<<1.5"
  exit 3
.fill 1,4,1<<1.5
  msg p.s(2) : error: Shift count must be an integer, ".fill 1,4,1<<1.5"
  exit 3
.word -1.5>>1
  msg p.s(2) : error: Can only shift integer values, ".word -1.5>>1"
  exit 3
.word 1<<%hi(1.5)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1<<%hi(1.5)"
  exit 3
