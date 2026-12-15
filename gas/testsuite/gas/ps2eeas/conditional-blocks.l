.if 0;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.if 1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.if -1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.if 2;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.if x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".if x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if 1+1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.if 1,2;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".if 1,2"
  exit 3
.if 1 x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".if 1 x"
  exit 3
.if (1;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".if (1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if 'a';.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.if 1.5;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".if 1.5"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if $3;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".if $3"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if .;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".if ."
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if . - .;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.if y-x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".if y-x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if z;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".if z"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if 1;.word 1;.endif
  exit 0
  object 420
.if 0;.word 1;.endif
  exit 0
  object 352
.ifeq 0;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifeq 1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifeq -1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifeq 2;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifeq x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifeq x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeq 1+1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifeq 1,2;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifeq 1,2"
  exit 3
.ifeq 1 x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifeq 1 x"
  exit 3
.ifeq (1;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".ifeq (1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeq 'a';.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifeq 1.5;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifeq 1.5"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeq $3;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifeq $3"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeq .;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifeq ."
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeq . - .;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifeq y-x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifeq y-x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeq z;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifeq z"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeq 1;.word 1;.endif
  exit 0
  object 352
.ifeq 0;.word 1;.endif
  exit 0
  object 420
.ifne 0;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifne 1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifne -1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifne 2;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifne x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifne x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifne 1+1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifne 1,2;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifne 1,2"
  exit 3
.ifne 1 x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifne 1 x"
  exit 3
.ifne (1;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".ifne (1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifne 'a';.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifne 1.5;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifne 1.5"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifne $3;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifne $3"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifne .;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifne ."
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifne . - .;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifne y-x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifne y-x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifne z;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifne z"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifne 1;.word 1;.endif
  exit 0
  object 420
.ifne 0;.word 1;.endif
  exit 0
  object 352
.iflt 0;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.iflt 1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.iflt -1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.iflt 2;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.iflt x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".iflt x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.iflt 1+1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.iflt 1,2;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".iflt 1,2"
  exit 3
.iflt 1 x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".iflt 1 x"
  exit 3
.iflt (1;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".iflt (1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.iflt 'a';.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.iflt 1.5;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".iflt 1.5"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.iflt $3;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".iflt $3"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.iflt .;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".iflt ."
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.iflt . - .;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.iflt y-x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".iflt y-x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.iflt z;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".iflt z"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.iflt 1;.word 1;.endif
  exit 0
  object 352
.iflt 0;.word 1;.endif
  exit 0
  object 352
.ifle 0;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifle 1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifle -1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifle 2;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifle x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifle x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifle 1+1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifle 1,2;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifle 1,2"
  exit 3
.ifle 1 x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifle 1 x"
  exit 3
.ifle (1;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".ifle (1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifle 'a';.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifle 1.5;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifle 1.5"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifle $3;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifle $3"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifle .;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifle ."
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifle . - .;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifle y-x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifle y-x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifle z;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifle z"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifle 1;.word 1;.endif
  exit 0
  object 352
.ifle 0;.word 1;.endif
  exit 0
  object 420
.ifgt 0;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifgt 1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifgt -1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifgt 2;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifgt x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifgt x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifgt 1+1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifgt 1,2;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifgt 1,2"
  exit 3
.ifgt 1 x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifgt 1 x"
  exit 3
.ifgt (1;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".ifgt (1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifgt 'a';.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifgt 1.5;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifgt 1.5"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifgt $3;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifgt $3"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifgt .;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifgt ."
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifgt . - .;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifgt y-x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifgt y-x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifgt z;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifgt z"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifgt 1;.word 1;.endif
  exit 0
  object 420
.ifgt 0;.word 1;.endif
  exit 0
  object 352
.ifge 0;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifge 1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifge -1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifge 2;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifge x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifge x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifge 1+1;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifge 1,2;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifge 1,2"
  exit 3
.ifge 1 x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Unexpected text at end of line, ".ifge 1 x"
  exit 3
.ifge (1;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".ifge (1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifge 'a';.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifge 1.5;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifge 1.5"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifge $3;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifge $3"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifge .;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifge ."
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifge . - .;.word 1;.else;.word 2;.endif;.word 3
  exit 0
  object 424
.ifge y-x;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifge y-x"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifge z;.word 1;.else;.word 2;.endif;.word 3
  msg p.s(2) : error: Constant integer expression required, ".ifge z"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifge 1;.word 1;.endif
  exit 0
  object 420
.ifge 0;.word 1;.endif
  exit 0
  object 420
.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifdef 1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
x=1;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
x:;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
.globl x;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
.extern x;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
.comm x,4;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
.lcomm x,4;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
.word x;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
x=y;.ifdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x,y"
  exit 3
.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
x=1;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
x:;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
.globl x;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
.extern x;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
.comm x,4;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
.lcomm x,4;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
.word x;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
x=y;.ifdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x y"
  exit 3
.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
x=1;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
x:;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
.globl x;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
.extern x;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
.comm x,4;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
.lcomm x,4;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
.word x;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
x=y;.ifdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifdef x+1"
  exit 3
.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifdef "x""
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifndef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifndef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifndef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifndef 1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifndef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
x=1;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
x:;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
.globl x;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
.extern x;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
.comm x,4;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
.lcomm x,4;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
.word x;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
x=y;.ifndef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x,y"
  exit 3
.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
x=1;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
x:;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
.globl x;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
.extern x;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
.comm x,4;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
.lcomm x,4;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
.word x;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
x=y;.ifndef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x y"
  exit 3
.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
x=1;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
x:;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
.globl x;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
.extern x;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
.comm x,4;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
.lcomm x,4;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
.word x;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
x=y;.ifndef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifndef x+1"
  exit 3
.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifndef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifndef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifndef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifndef "x""
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifndef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifndef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifndef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifndef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifndef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifnotdef x;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifnotdef y;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifnotdef $3;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifnotdef 1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
x=1;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
x:;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
.globl x;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
.extern x;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
.comm x,4;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
.lcomm x,4;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
.word x;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
x=y;.ifnotdef x,y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x,y"
  exit 3
.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
x=1;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
x:;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
.globl x;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
.extern x;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
.comm x,4;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
.lcomm x,4;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
.word x;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
x=y;.ifnotdef x y;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x y"
  exit 3
.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
x=1;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
x:;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
.globl x;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
.extern x;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
.comm x,4;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
.lcomm x,4;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
.word x;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
x=y;.ifnotdef x+1;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".ifnotdef x+1"
  exit 3
.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifnotdef (x);.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef (x)"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifnotdef .;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifnotdef 1f;.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef 1f"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x:;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.globl x;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.extern x;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.comm x,4;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.lcomm x,4;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.word x;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
x=y;.ifnotdef "x";.word 1;.else;.word 2;.endif
  msg p.s(3) : error: Illegal name specified, ".ifnotdef "x""
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifnotdef z;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifnotdef L1;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x=1;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 420
x:;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.globl x;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.extern x;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.comm x,4;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.lcomm x,4;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 496
.word x;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 496
x=y;.ifnotdef foo;.word 1;.else;.word 2;.endif
  exit 0
  object 436
.ifc a,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a, a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "a","a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "a","b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc 'a','a';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifc a"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc "a";.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifc "a""
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifc "a",a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,"a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "a b","a b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a b,a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "a", "a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc A,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "","";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc ,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc "a","a" x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a,a x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifc a;b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifc a"
  msg p.s(3) : error: Unexpected end of line in expression, "b"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifnc a,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a,b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a, a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc "a","a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc "a","b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc 'a','a';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifnc a"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifnc "a";.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifnc "a""
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifnc "a",a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a,"a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc "a b","a b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a b,a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc "a", "a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc A,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc "","";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc ,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc "a","a" x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a,a x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnc a;b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifnc a"
  msg p.s(3) : error: Unexpected end of line in expression, "b"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifeqs a,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a,b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a, a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs "a","a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs "a","b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs 'a','a';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifeqs a"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeqs "a";.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifeqs "a""
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifeqs "a",a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a,"a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs "a b","a b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a b,a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs "a", "a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs A,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs "","";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs ,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs "a","a" x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a,a x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifeqs a;b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifeqs a"
  msg p.s(3) : error: Unexpected end of line in expression, "b"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.ifnes a,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a,b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a, a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes "a","a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes "a","b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes 'a','a';.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifnes a"
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifnes "a";.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifnes "a""
  msg p.s(4) : error: Unexpected .else, ".else"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.ifnes "a",a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a,"a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes "a b","a b";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a b,a b;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes "a", "a";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes A,a;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes "","";.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes ,;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes "a","a" x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a,a x;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.ifnes a;b;.word 1;.else;.word 2;.endif
  msg p.s(2) : error: Second string missing, ".ifnes a"
  msg p.s(3) : error: Unexpected end of line in expression, "b"
  msg p.s(5) : error: Unexpected .else, ".else"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.if 1;.if 0;.word 1;.else;.word 2;.endif;.endif
  exit 0
  object 420
.if 0;.if 1;.word 1;.else;.word 2;.endif;.else;.word 3;.endif
  exit 0
  object 420
.if 1;.else;.else;.endif
  exit 0
  object 352
.if 0;.else;.else;.word 1;.endif
  exit 0
  object 352
.if 1;.word 1
  exit 0
  object 420
.if 0;.word 1
  exit 0
  object 352
.if 0;.endif x
  msg p.s(3) : error: Unexpected text at end of line, ".endif x"
  exit 3
.if 1;.endif x
  msg p.s(3) : error: Unexpected text at end of line, ".endif x"
  exit 3
.if 1;.else x;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".else x"
  exit 3
.if 0;.else x;.word 1;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".else x"
  exit 3
.if 0;.elseif 1;.word 1;.endif
  exit 0
  object 352
.if 1;.elseif 1;.word 1;.endif
  msg p.s(3) : error: Unrecognised opcode ".elseif", ".elseif 1"
  exit 3
.elseif 1
  msg p.s(2) : error: Unrecognised opcode ".elseif", ".elseif 1"
  exit 3
.elseif
  msg p.s(2) : error: Unrecognised opcode ".elseif", ".elseif"
  exit 3
.if 0;.bogus;.endif
  exit 0
  object 352
.if 0;nop x y z;.endif
  exit 0
  object 352
.if 0;.macro;.endif
  msg p.s(3) : error: Unexpected end of file search for end of macro definition, ".endif"
  exit 3
.if 0;.if x;.endif;.endif
  exit 0
  object 352
.if 0;.endc
  exit 0
  object 352
.if 1;.endc
  exit 0
  object 352
.if 0;.elsec;.word 2;.endc
  exit 0
  object 420
.if 0;x:;.endif;.word x
  exit 0
  object 492
.if 0;x=4;.endif;.word x
  exit 0
  object 492
.if 0;.include "nofile";.endif
  exit 0
  object 352
.if 0;.end;.endif;.word 1
  exit 0
  object 420
.if 1;.end;.endif
  msg p.s(3) : error: Illegal name specified, ".end"
  exit 3
.if 0
  exit 0
  object 352
.word 1
  exit 0
  object 420
.endif
  msg p.s(2) : error: Unexpected .endif, ".endif"
  exit 3
.if 0;.word 1;.endif;.endif
  msg p.s(5) : error: Unexpected .endif, ".endif"
  exit 3
.endif;.endif
  msg p.s(2) : error: Unexpected .endif, ".endif"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
.else;.endif
  msg p.s(2) : error: Unexpected .else, ".else"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
.if 1;.word 1;.else;.word 2
  exit 0
  object 420
.if 0;.word 1;.else;.word 2
  exit 0
  object 420
x=1;.if x;.word 1;.endif
  exit 0
  object 420
x=0;.if x;.word 1;.endif
  exit 0
  object 352
.if y;.word 1;.endif;y=1
  msg p.s(2) : error: Constant integer expression required, ".if y"
  msg p.s(4) : error: Unexpected .endif, ".endif"
  exit 3
.if y-x;.endif;x:;y:
  msg p.s(2) : error: Constant integer expression required, ".if y-x"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
.if L2-L1;.endif;L1:;L2:
  msg p.s(2) : error: Constant integer expression required, ".if L2-L1"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
L1:;nop;L2:;.if L2-L1;.word 1;.endif
  exit 0
  object 460
.if 1;.if 1;.if 1;.word 1;.endif;.endif;.endif
  exit 0
  object 420
.IF 1;.WORD 1;.ENDIF
  exit 0
  object 420
.if 1 ;.word 1;.endif
  exit 0
  object 420
.if	1;.word 1;.endif
  exit 0
  object 420
.if1;.endif
  msg p.s(2) : error: Unrecognised opcode ".if1", ".if1"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
.if 1,;.endif
  msg p.s(2) : error: Unexpected text at end of line, ".if 1,"
  exit 3
.if 'ab';.word 1;.endif
  exit 0
  object 420
.if 0x100000000;.word 1;.endif
  exit 0
  object 352
.if 1/0;.word 1;.endif
  msg p.s(2) : error: Division by zero, ".if 1/0"
  msg p.s(4) : error: Unexpected .endif, ".endif"
  exit 3
.ifdef;.endif
  msg p.s(2) : error: Illegal name specified, ".ifdef"
  msg p.s(3) : error: Unexpected .endif, ".endif"
  exit 3
.ifc a,a;.endif
  exit 0
  object 352
.if 0;.else;.endif x
  msg p.s(4) : error: Unexpected text at end of line, ".endif x"
  exit 3
.if 0;.else;.word 1;.else;.word 2;.endif
  exit 0
  object 420
.if 1;.word 1;.else;.word 2;.else;.word 3;.endif
  exit 0
  object 420
.if 1;.word 1;.else;.word 2;.else;.word 3;.else;.word 4;.endif
  exit 0
  object 420
.if 0;.if 1;.word 1;.else;.word 2;.else;.word 5;.endif;.else;.word 3;.endif
  exit 0
  object 420
.if 0;.macro m;.word 5;.endm;.endif;m
  msg p.s(7) : error: Unrecognised opcode "m", "m"
  exit 3
.if 0;.macro m;.word 5;.endm;.endif
  exit 0
  object 352
.if 0;.endm;.endif
  msg p.s(3) : error: Not legal outside macro expansion, ".endm"
  exit 3
.if 0;.rept 2;.word 1;.endr;.endif
  exit 0
  object 352
.if 0;.rept 2;.word 1;.endif;.endr
  msg p.s(5) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  exit 3
.if 0;.endr;.endif
  msg p.s(3) : error: Expecting .else or .endif to match directive at p.s(2) but found .endr, ".endr"
  exit 3
.if 0;.irp x,1;.word x;.endr;.endif
  exit 0
  object 352
.if 0;.irpc x,1;.endif
  msg p.s(4) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  exit 3
.if 0;.exitm;.endif
  msg p.s(3) : error: Not legal outside macro expansion, ".exitm"
  exit 3
.if 0;.mexit;.endif
  msg p.s(3) : error: Not legal outside macro expansion, ".mexit"
  exit 3
.if 0;.ifdef;.endif
  exit 0
  object 352
.if 0;.ifdef 1;.endif
  exit 0
  object 352
.if 0;.ifc a;.endif
  exit 0
  object 352
.if 0;.ifeqs a;.endif
  exit 0
  object 352
.if 0;.if 1.5;.endif
  exit 0
  object 352
.if 0;.if;.endif
  exit 0
  object 352
.if 0;.if (;.endif
  exit 0
  object 352
.if 0;.ifndef;.endif
  exit 0
  object 352
.if 0;.endif x;.word 1
  msg p.s(3) : error: Unexpected text at end of line, ".endif x"
  exit 3
.if 1;.else x;.word 1;.endif
  msg p.s(3) : error: Unexpected text at end of line, ".else x"
  exit 3
.if 1;.if;.word 1;.endif;.word 2;.endif
  msg p.s(3) : error: Unexpected end of line in expression, ".if"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.if 1;.if 1.5;.word 1;.endif;.word 2;.endif
  msg p.s(3) : error: Constant integer expression required, ".if 1.5"
  msg p.s(7) : error: Unexpected .endif, ".endif"
  exit 3
.if 0;.purgem m;.endif
  exit 0
  object 352
.if 0;.err;.endif
  exit 0
  object 352
.if 0;.abort;.endif
  exit 0
  object 352
.if 0;.fail 1;.endif
  exit 0
  object 352
.if 0;.end;.endif
  exit 0
  object 352
.if 0;.section;.endif
  exit 0
  object 352
.if 0;.equ x;.endif
  exit 0
  object 352
.if 0;x=;.endif
  exit 0
  object 352
.if 0;.lcomm;.endif
  exit 0
  object 352
.if 0;.elsec;.word 1;.endc
  exit 0
  object 420
.if 0;.elsec;.word 1;.endif
  exit 0
  object 420
.if 0;.else;.word 1;.endc
  exit 0
  object 420
.ifne 0;.word 1;.elsec;.word 2;.endc
  exit 0
  object 420
.if 0;.ifeq;.endif
  exit 0
  object 352
.if 0;.iflt x;.endif
  exit 0
  object 352
.if 0;.ifeq x y;.endif
  exit 0
  object 352
.if 0;.ifdef x y;.endif
  exit 0
  object 352
.if 0;.ifc a b;.endif
  exit 0
  object 352
.if 0;.iff;.endif
  exit 0
  object 352
.if 0;.ifxx;.endif;.word 1
  exit 0
  object 420
.if 0;.ifnotdef;.endif
  exit 0
  object 352
.if 0;.ifnes;.endif
  exit 0
  object 352
.if 0;.ifnc;.endif
  exit 0
  object 352
.if 0;.endc x;.word 1
  msg p.s(3) : error: Unexpected text at end of line, ".endc x"
  exit 3
.if 1;.endc x;.word 1
  msg p.s(3) : error: Unexpected text at end of line, ".endc x"
  exit 3
.if 0;.ELSE;.word 1;.ENDIF
  exit 0
  object 420
.if 0;.Else;.word 1;.EndIf
  exit 0
  object 420
.if 0;.if 0;.else;.word 1;.endif;.endif
  exit 0
  object 352
.if 0;.ifdef x;.else;.word 1;.endif;.endif
  exit 0
  object 352
.if 0;.ifc a,a;.else;.word 1;.endif;.endif
  exit 0
  object 352
.if 0;.ifeqs a,a;.else;.word 1;.endif;.endif
  exit 0
  object 352
x:;.if 0;y:;.endif;.word y
  exit 0
  object 512
.if 0;"x";.endif
  msg p.s(3) : error: Syntax Error, ""x""
  exit 3
.if 0;nop;.endif;nop
  exit 0
  object 420
.if 0;.set reorder;.endif;nop;nop
  exit 0
  object 424
.if 0;.set noreorder;.endif
  exit 0
  object 352
.if 0;.ent f;.endif
  exit 0
  object 352
.if 0;x=$3;.endif;addu $2,x,$3
  msg p.s(5) : error: Illegal addressing mode, "addu $2,x,$3"
  exit 3
.if 0;.globl x;.endif;x:
  exit 0
  object 368
.if 0;.text;.endif
  exit 0
  object 352
.if 0;.data;.endif;.word 1
  exit 0
  object 420
.if 0;.ascii "a;b";.word 1;.endif
  exit 0
  object 352
.if 0;.ascii "a;.endif";.word 1;.endif;.word 2
  exit 0
  object 420
.if 0;.word 'a;.endif';.word 1;.endif;.word 2
  msg p.s(4) : error: Unexpected text at end of line, ".endif'"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
.if 0;.word 1 # .endif;.endif
  exit 0
  object 352
.if 0;  .endif;.word 1
  exit 0
  object 420
.if 0;x: .endif;.word 1
  exit 0
  object 420
.if 0;x:.endif;.word 1
  exit 0
  object 420
.if 0;x: .else;.word 1;.endif
  exit 0
  object 420
.if 1;x: .endif;.word 1
  exit 0
  object 436
.if 1;x: .else;.word 1;.endif
  exit 0
  object 368
x: .if 0;.word 1;.endif;.word x
  exit 0
  object 492
x: .if 1;.word 1;.endif;.word x
  exit 0
  object 496
.if 0;.include;.endif
  exit 0
  object 352
.if 0;.irp;.endif
  msg p.s(4) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  exit 3
.if 0;.rept;.endif
  msg p.s(4) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  exit 3
.if 0;.rept x;.endif
  msg p.s(4) : error: Expecting .endr to match directive at p.s(3) but found .endif, ".endif"
  exit 3
.if 0;.macro;.endif;.word 1
  msg p.s(3) : error: Unexpected end of file search for end of macro definition, ".word 1"
  exit 3
.if 0;.macro m;.endif
  msg p.s(3) : error: Unexpected end of file search for end of macro definition, ".endif"
  exit 3
