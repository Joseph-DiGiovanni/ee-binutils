.globl a,b
  msg p.s(2) : error: Illegal name specified, ".globl a,b"
  exit 3
.globl a b
  exit 0
  object 388
.globl a b c
  msg p.s(2) : error: Unexpected text at end of line, ".globl a b c"
  exit 3
.globl a .text
  exit 0
  object 368
.globl a .data
  exit 0
  object 368
.globl a .rodata
  exit 0
  object 368
.globl a .sdata
  exit 0
  object 368
.globl a .lit8
  exit 0
  object 368
.globl a .foo
  exit 0
  object 388
.globl a,
  msg p.s(2) : error: Illegal name specified, ".globl a,"
  exit 3
.globl a, b
  msg p.s(2) : error: Illegal name specified, ".globl a, b"
  exit 3
.globl a ,b
  msg p.s(2) : error: Illegal name specified, ".globl a ,b"
  exit 3
.globl a 1
  msg p.s(2) : error: Illegal name specified, ".globl a 1"
  exit 3
.globl a )
  msg p.s(2) : error: Illegal name specified, ".globl a )"
  exit 3
.globl a b,c
  msg p.s(2) : error: Unexpected text at end of line, ".globl a b,c"
  exit 3
.globl .text
  exit 0
  object 352
.globl a	b
  exit 0
  object 388
.globl a b;a:;nop
  exit 0
  object 456
.globl a b;b:;nop
  exit 0
  object 456
.globl x;.globl y z;.data;x:;y:;z:;.word 1
  exit 0
  object 472
.globl a b;.data;.word b
  exit 0
  object 512
.globl a b;.globl b
  exit 0
  object 388
.globl a a
  exit 0
  object 368
.globl a b;b=3
  exit 0
  object 368
.globl a b;.extern b,4
  exit 0
  object 388
.weak a b
  msg p.s(2) : error: Unexpected text at end of line, ".weak a b"
  exit 3
.weak a,b
  exit 0
  object 388
.extern a b
  msg p.s(2) : error: Unexpected text at end of line, ".extern a b"
  exit 3
.extern a,b
  msg p.s(2) : error: Constant integer expression required, ".extern a,b"
  exit 3
.extern a 4
  msg p.s(2) : error: Unexpected text at end of line, ".extern a 4"
  exit 3
.extern a,4,5
  msg p.s(2) : error: Unexpected text at end of line, ".extern a,4,5"
  exit 3
.globl a $b
  exit 0
  object 388
.globl $a $b
  exit 0
  object 388
.weak $b
  exit 0
  object 368
.size $b,4
  exit 0
  object 368
.type $b,@object
  exit 0
  object 368
.weak $b;$b:;nop
  exit 0
  object 420
.globl a $b;.word $b
  exit 0
  object 512
.extern $b
  exit 0
  object 368
$b:;nop
  exit 0
  object 420
x=$b
  exit 0
  object 368
