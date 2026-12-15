x=x;.word x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=x+0;.word x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=x+1;.word x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=y;y=x;.word x
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=y+1;y=x;.word y
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., ".word y"
  exit 3
x=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;li $2,x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "li $2,x"
  exit 3
x=x;lw $2,x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "lw $2,x"
  exit 3
x=x;j x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "j x"
  exit 3
x=x;.word 1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=-x;.word x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=x*2;.word x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=x;.space x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".space x"
  exit 3
x=x;.globl x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=%lo(x);.word x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
z=x;x=x;.word z
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., ".word z"
  exit 3
x=x;addiu $2,$3,x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "addiu $2,$3,x"
  exit 3
x=x;lui $2,%hi(x)
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "lui $2,%hi(x)"
  exit 3
x=x;.word x,x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x,x"
  exit 3
x=x;.word x;.word x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word x"
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=x;x=x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "x=x"
  exit 3
x=x;y=x;.word 1
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "y=x"
  exit 3
x=x;.word 1+x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".word 1+x"
  exit 3
x=x;.float x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".float x"
  exit 3
x=x;.byte x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".byte x"
  exit 3
x=x;beq $2,$3,x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "beq $2,$3,x"
  exit 3
x=x;vcallms x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "vcallms x"
  exit 3
x=x;.align x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., ".align x"
  exit 3
x=x;break x
  msg p.s(3) : error: Expression is self-referencing. In infinite loop., "break x"
  exit 3
x=x;.word y;y=x
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., "y=x"
  exit 3
a=b;b=c;c=a;.word a
  msg p.s(5) : error: Expression is self-referencing. In infinite loop., ".word a"
  exit 3
