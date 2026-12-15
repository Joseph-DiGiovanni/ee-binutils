x=b-a;a:;nop;.align 4;b:;li $2,x
  exit 0
  object 484
a:;nop;.align 4;b:;li $2,b-a
  exit 0
  object 484
a:;nop;.align 4;b:;x=b-a;li $2,x
  exit 0
  object 484
x=b-a;a:;nop;.align 4;b:;.word x
  exit 0
  object 484
x=a-b;a:;nop;.align 4;b:;li $2,x
  exit 0
  object 484
x=b-a;a:;nop;.align 3;b:;addiu $2,$3,x
  exit 0
  object 468
x=b-a;a:;nop;.align 4;b:;lw $2,x($3)
  exit 0
  object 484
x=b-a;a:;nop;.align 4;b:;li $2,x+0x10000
  exit 0
  object 484
x=b-a;a:;nop;.align 4;b:;li $2,x*0x1000
  exit 0
  object 484
.data;a:;.word 0;.align 4;b:;.text;li $2,b-a
  exit 0
  object 544
x=b-a;.data;a:;.word 0;.align 4;b:;.text;li $2,x
  exit 0
  object 544
x=b-a;a:;nop;.align 4;b:;nop;li $2,x;.align 5
  exit 0
  object 500
a:;nop;.fill 3,4,0;b:;li $2,b-a
  exit 0
  object 472
a:;nop;.align 4;b:;beq $2,b-a,1f;nop;1:
  exit 0
  object 484
a:;nop;.align 4;b:;andi $2,$3,b-a
  exit 0
  object 484
a:;nop;.align 4;b:;andi $2,$3,a-b
  exit 0
  object 484
a:;la $2,u;b:;li $2,b-a
  exit 0
  object 544
a:;lw $2,u;b:;li $2,b-a
  exit 0
  object 544
a:;li $2,0x12345;b:;li $2,b-a
  exit 0
  object 464
a:;nop;.align 4;b:;.space b-a
  exit 0
  object 484
a:;nop;.align 4;b:;.fill b-a,1,1
  exit 0
  object 484
a:;nop;.align 4;b:;.if b-a-16;.word 1;.endif
  exit 0
  object 468
.sdata;a:;.word 0;.align 3;b:;.text;li $2,b-a
  exit 0
  object 532
a:;nop;.align 4;b:;li $2,%lo(b-a)
  exit 0
  object 484
a:;nop;.align 4;b:;li $2,%hi(b-a)
  exit 0
  object 484
a:;nop;.data;.word 0;.text;.align 4;b:;li $2,b-a
  exit 0
  object 548
x=b-a;a:;nop;.align 4;b:;y=x;li $2,y
  exit 0
  object 484
a:;nop;.align 4;b:;nop;x=b-a;.word 0;.align 3;c:;li $2,c-a+x
  exit 0
  object 500
a:;nop;.align 4;b:;nop;x=.-a;li $2,x
  exit 0
  object 484
a:;b 1f;nop;.align 4;1:;li $2,1b-a
  exit 0
  object 468
.align 4;nop;a:;nop;.align 3;b:;li $2,b-a
  exit 0
  object 468
nop;a:;.align 2;b:;li $2,b-a
  exit 0
  object 460
a:;.half 1;.align 2;b:;li $2,b-a
  exit 0
  object 460
a:;.byte 1;.align 3;b:;li $2,b-a
  exit 0
  object 468
a:;.byte 1;.balign 8;b:;li $2,b-a
  exit 0
  object 468
