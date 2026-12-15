x=y*2;y=x+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y*2;y=x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y+1;y=x+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y;y=x+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y*2;y=x+1;z=x+2
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., "z=x+2"
  exit 3
x=y*2;y=x+1;.word y
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., ".word y"
  exit 3
x=y*2;y=x+1;z=w+1
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y*2;y=x+1;.word z;z=w+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y-2;y=x+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y+1;y=x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
y=x+1;x=y*2
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
y=x+1;x=y*2;z=w+3
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y*2;y=x+1;.globl y
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y*2;y=x+1;lw $2,y
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., "lw $2,y"
  exit 3
y=x+1;x=y+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
z=y+1;x=y*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y+1;y=3
  exit 0
  object 352
x=y+1;y:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+1;.word x;y:
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y+1;y=3;.word x
  exit 0
  object 420
x=y+1;y=z;z=4
  exit 0
  object 352
x=y+1;y=z+1;z=4
  exit 0
  object 352
x=y+1;y=z+1;z=4;.word x
  exit 0
  object 420
x=y+1;y=z;z:
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y+1;y=3*w;w=2
  exit 0
  object 352
x=y+1;y=3*w
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
x=y+1;y=w-v;w:;v:
  exit 0
  object 388
x=y+1;y=w-v;w:;nop;v:;.word x
  exit 0
  object 460
x=a*2;a=x;.word z;z=w+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;x=a*2;a=x;z=w+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "z"
  exit 3
.word z;z=w+1;x=a*2;a=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "z"
  exit 3
.word z;z=w+1;.word x;x=a*2;a=x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=a*2;a=x;.word 1/0
  msg p.s(4) : error: Division by zero, ".word 1/0"
  exit 3
x=a*2;a=x;b=c;c=b
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=a;a=x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=a;a=x;.word x
  msg p.s(4) : error: Expression is self-referencing. In infinite loop., ".word x"
  exit 3
x=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;.word 0
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;.word w;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word w;w=v+1;x=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
.word w;nop;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
nop;.word w;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
w=v+1;.word w
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
w=v+1;nop;.word w
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "w"
  exit 3
.word w;w=v+1;.word w
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "w"
  exit 3
x=x;w=v+1;.word w
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
w=v+1;x=x;.word w
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "w"
  exit 3
.word w;x=x;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
w=v+1;.word w;x=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
w=v+1;.word w;nop;x=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;nop;.word w;nop;x=x;w=v+1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "w"
  exit 3
x=x;nop;nop;.word w;nop;w=v+1
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;nop;.word w;nop;w=v+1;nop
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;nop;.word w;nop;.word u;w=v+1
  msg Second pass... patching
  msg p.s(7) : error: Expression is self-referencing. In infinite loop.
  exit 3
v=x+1;x=x;nop;.word 0
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
v=x+1;x=x;nop;.word v
  msg p.s(5) : error: Expression is self-referencing. In infinite loop., ".word v"
  exit 3
x=x;nop;.word u;nop;.word v
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;lw $2,u;nop;nop
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;j u;nop;nop
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;b u;nop;nop
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;.word u;y=y;.word t
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
w=v+1;.word w;nop;.word w
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "w"
  exit 3
w=v+1;.word w;nop;.word w;nop
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "w"
  exit 3
.word a;.word b;b=v+1;a=u+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "a"
  exit 3
b=v+1;a=u+1;.word a;.word b
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "b"
  exit 3
b=v+1;a=u+1;.word a;nop;.word b
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "b"
  exit 3
b=v+1;a=u+1;.word a;nop
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "b"
  exit 3
nop;b u;nop
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
nop;b u;nop;b t;nop
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
nop;b u;nop;.word w;w=v+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "w"
  exit 3
nop;b u;nop;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
w=v+1;nop;b u;nop
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "w"
  exit 3
nop;b u;nop;x=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
nop;b u;nop;x=x;.word 0
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
nop;b u;nop;x=x;.word z
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;nop;b u;nop;x=x
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;b u;nop;.word z
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;b u;nop;.word z;.word 0
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;nop;b u;nop;.word z;nop;nop
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word a;.word b;b=v*2;a=u*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "a"
  exit 3
b=v*2;a=u*2;.word a;nop;.word b
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "b"
  exit 3
a=u*2;b=v+1;.word a;nop;.word b
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "a"
  exit 3
b=v+1;a=u*2;.word a;nop;.word b
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "b"
  exit 3
.word z;x=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
b u;nop;x=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
b u;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word z;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
.word z;nop;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
nop;.word z;w=v+1;.word 0
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
lw $2,u;x=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=x;lw $2,u
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.float u;nop;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
w=v+1;.float u
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
.float u;x=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
.bss;.word 1;.text;w=v+1
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "w"
  exit 3
.bss;.word 1;.text;x=x
  msg Second pass... patching
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word 1;w=v+1;.bss;.word 1
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "w"
  exit 3
zz=v+1;aa=u+1;.word 0
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
aa=v+1;zz=u+1;.word 0
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "aa"
  exit 3
.globl aa;zz=v+1;aa=u+1;.word 0
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "aa"
  exit 3
.extern aa;zz=v+1;aa=u+1;.word 0
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "aa"
  exit 3
.comm aa,4;zz=v+1;mm=u+1;.word aa
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word mm;zz=v+1;mm=u+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "mm"
  exit 3
.word zz;.word mm;zz=v+1;mm=u+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "zz"
  exit 3
.word 1f;zz=v+1;1:
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.data;.word t
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.data;.word t;.text;.word u;zz=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "zz"
  exit 3
.data;.word t;.text;.word u;.data;nop;zz=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.sdata;.word t
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.rdata;.word t;.text;nop
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.bss;.space 4;.text;nop
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u*2;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
.word u*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word u*2;nop;x=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
.float 1.0;nop;w=v+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "w"
  exit 3
nop;.float 1.0;w=v+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "w"
  exit 3
nop;.float u;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.float u+1;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.double u;w=v+1;.word 0
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.double 1.0;w=v+1;.word 0
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "w"
  exit 3
b 1f;.space 0x40000;1:;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
b 1f;.space 0x40000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,$3,u;nop;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
.word 1f-2f;1:;2:;nop;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
nop;.word 1f-2f;1:;2:;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.word 1f-2f;2:;1:;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.word 2f-1f;1:;2:;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.word 2f-1f;1:;.word u;2:;w=v+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "w"
  exit 3
nop;.half u;nop;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.byte u;nop;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.byte 1;nop;w=v+1
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "w"
  exit 3
nop;la $2,u;nop;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;li $2,u;nop;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
nop;.dword u;nop;w=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "w"
  exit 3
x=y*1;y:;.word x
  exit 0
  object 492
x=y*1;.word x
  exit 0
  object 492
x=y*2;y:;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=1*y;y:;.word x
  exit 0
  object 492
x=y/1;y:;.word x
  exit 0
  object 492
x=y<<0;y:;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=(y);y:;.word x
  exit 0
  object 492
x=+y;y:;.word x
  exit 0
  object 492
x=y+0;.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y-0;.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y+1-1;.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y*1+0;.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.word y*1
  exit 0
  object 492
.word y+0
  exit 0
  object 492
.word y*1;y:
  exit 0
  object 492
x=y*1;y=4;.word x
  exit 0
  object 420
x=y*3;y=4;.word x
  exit 0
  object 420
x=y*1
  exit 0
  object 368
x=y*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y+0
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=(y*2)*3
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=(y*2)*3;.word x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=(y*2)+(z*3)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=-(y*2)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=(y+1)*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y*2+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y*2+1;y=3;.word x
  exit 0
  object 420
x=(y*2)*3;y=1;.word x
  exit 0
  object 420
.word (y*2)*3;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word (y*2)*3;w=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "w"
  exit 3
.word z;.word x;.word u;z=w+1;x=a*2;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;.word x;.word u;z=w+1;x=a;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;nop;.word u;z=w+1;x=a;a=x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "z"
  exit 3
.word z;lw $2,x;.word u;z=w+1;x=a;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;.word x+1;.word u;z=w+1;x=a;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word u;zz=v+1;.space 4;nop
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.data;.space 4
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.bss;.space 4
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.bss;.space 4;.text;.word t
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.data;.byte 1;.space 4;.byte 2
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.align 4;nop
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.data;.align 4;.word 1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.bss;.align 4
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.sbss;.space 4
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.comm c,4
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;zz=v+1;.lcomm c,4
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "zz"
  exit 3
.word u;x=x;.bss;.space 4
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.data;.space 4;.text;.word u;zz=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "zz"
  exit 3
.word x;.word u;z=w+1;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word u;.word x;x=a;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;.word x;.word u;z=w+1;x=a;a=x;b=b
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word y;.word u;x=a;a=x;y=b;b=y
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
z=w+1;.word x;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word u;x=a;a=x;z=w+1
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;.word u;z=w+1;x=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "z"
  exit 3
x=x;.word z;.word u;z=w+1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word z;.word u;z=w+1;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word x;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;nop;.word x;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;nop;.word x+1;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;.word u;z=w+1;.word x;x=a;a=x
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;.word u;z=w+1;.word x;nop;x=a;a=x
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word z;.word u;z=w+1;.word x;.word t;x=a;a=x
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  msg p.s(6) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
nop;.word x;x=a;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
nop;1:;2:;.word 2b-1b;zz=v+1
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "zz"
  exit 3
.word u;nop;1:;2:;.word 2b-1b;zz=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;nop;.space 4;zz=v+1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "zz"
  exit 3
.word u;nop;.space 0;zz=v+1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "zz"
  exit 3
.word u;nop;.byte 1;.space 3;zz=v+1;.align 3
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "zz"
  exit 3
.word u;.float 1.5;zz=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;.float u;zz=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "zz"
  exit 3
.word u;.space u;zz=v+1;u=4
  msg p.s(3) : error: Constant integer expression required, ".space u"
  exit 3
.word u;.space x;zz=v+1;x=4
  msg p.s(3) : error: Constant integer expression required, ".space x"
  exit 3
.word u;.space 2,x;zz=v+1;x=4
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "zz"
  exit 3
.float u;.word u;zz=v+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "zz"
  exit 3
.word u;.ascii "a";zz=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;.asciiz "";zz=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;.half 1;.space 2;zz=v+1;.data;.byte 1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "zz"
  exit 3
.word u;.bss;.byte 0;zz=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;.bss;.word 0;zz=v+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "zz"
  exit 3
.word u;.section .foo;.space 4;zz=v+1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "zz"
  exit 3
.word x;.word k;.word u;k=3;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word m;.word u;m=n;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word m;.word u;m=n+1;n=3;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word m;.word u;m=n*2;n=3;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word m;.word u;m=n*2;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word m;.word u;m:;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word m+1;.word u;m=n;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word 1f;.word u;1:;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word u+1;.word t;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
beq $2,$3,1f;.space 0x40000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,$3,1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,$3,1f;nop;.space 0x1fff8;1:
  exit 0
  object 131488
beq $2,$3,1b;nop
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
1:;.space 0x20000;beq $2,$3,1b;nop
  msg p.s(4) : error: Value out of range, "beq $2,$3,1b"
  exit 3
1:;.space 0x1fffc;beq $2,$3,1b;nop
  exit 0
  object 131492
b 1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
bal 1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beql $2,$3,1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
bc1t 1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beqz $2,1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
blt $2,$3,1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.space 2,u
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.word x;.space 4;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.space 4;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.float u;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.float u;.word t;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.data;.space 4;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.data;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
.data;.word x;.text;.word u;x=a;a=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.word x;.word u;.word t;.space 4;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
b 1f;.space 0x40000;1:;.word u*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word u*2;b 1f;.space 0x40000;1:
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
b 1f;.space 0x40000;1:;x=x
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
x=1+y;y:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y-1;y:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y*1;y:
  exit 0
  object 368
x=y+0;y:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=(y+1)-1;y:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+1;y=z+0;z:
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
x=y+0;y=z+1;z:
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
x=-y;y:
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y-z;y:;nop;z:
  exit 0
  object 456
x=y-z;y:;.data;z:
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
x=y+1;y=4;.word x
  exit 0
  object 420
x=1+y;y=4;.word x
  exit 0
  object 420
x=y;y=4;.word x
  exit 0
  object 420
x=y;y=z+1;z=4;.word x
  exit 0
  object 420
x=y;y=z+1;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
x=y;.word x;y=z+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
x=y+1;y=x-1
  msg Second pass... patching
  msg p.s(4) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=y+1;y=z;z=x
  msg Second pass... patching
  msg p.s(5) : error: Expression is self-referencing. In infinite loop.
  exit 3
x=1;x=x+1
  exit 0
  object 352
x=y+1;.globl x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y+1;.globl y
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
beq $2,$3,1f;nop;.space 0x20000;1:;beq $2,$3,2f;nop;.space 0x20000;2:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(6) : error: Value out of range
  exit 3
beq $2,$3,1f;nop;.space 0x20000;1:;.word u*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word u*2;beq $2,$3,1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
beq $2,$3,1f;nop;.space 0x20000;1:;b u
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,$3,1f;nop;.space 0x20000;1:;.word 1f;1:;.word 1b
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,$3,x;nop;.space 0x20000;x:
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
beq $2,$3,x;nop;.space 0x20000;x:;.globl x
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
x:;.space 0x20000;beq $2,$3,x;nop
  msg p.s(4) : error: Value out of range, "beq $2,$3,x"
  exit 3
x:;.space 0x20000;beq $2,$3,x+4;nop
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x:;.space 0x1fffc;beq $2,$3,x+4;nop
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x:;.space 0x20000;beq $2,$3,x;nop;beq $2,$3,x;nop
  msg p.s(4) : error: Value out of range, "beq $2,$3,x"
  msg p.s(6) : error: Value out of range, "beq $2,$3,x"
  exit 3
x:;.space 0x20000;b x;nop
  msg p.s(4) : error: Value out of range, "b x"
  exit 3
x:;.space 0x20000;bal x;nop
  msg p.s(4) : error: Value out of range, "bal x"
  exit 3
x:;.space 0x20000;bne $2,$3,x;nop
  msg p.s(4) : error: Value out of range, "bne $2,$3,x"
  exit 3
x:;.space 0x20000;beql $2,$3,x;nop
  msg p.s(4) : error: Value out of range, "beql $2,$3,x"
  exit 3
x:;.space 0x20000;blt $2,$3,x;nop
  msg p.s(4) : error: Value out of range, "blt $2,$3,x"
  exit 3
x:;.space 0x20000;bgt $2,10,x;nop
  msg p.s(4) : error: Value out of range, "bgt $2,10,x"
  exit 3
x:;.space 0x20000;beqz $2,x;nop
  msg p.s(4) : error: Value out of range, "beqz $2,x"
  exit 3
x:;.space 0x20000;bc1f x;nop
  msg p.s(4) : error: Value out of range, "bc1f x"
  exit 3
x:;.space 0x20000;bc2f x;nop
  msg p.s(4) : error: Value out of range, "bc2f x"
  exit 3
x:;.data;.text;.space 0x20000;beq $2,$3,x;nop
  msg p.s(6) : error: Value out of range, "beq $2,$3,x"
  exit 3
.data;x:;.text;beq $2,$3,x;nop
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,1f;nop;.space 0x20000;1:;x=x
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
x=x;beq $2,$3,1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.word x;beq $2,$3,1f;nop;.space 0x20000;1:;x=a;a=x
  msg Second pass... patching
  msg p.s(2) : error: Expression is self-referencing. In infinite loop.
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
beq $2,$3,1f;nop;.space 0x20000;1:;.float u
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.float u;beq $2,$3,1f;nop;.space 0x20000;1:
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
.data;beq $2,$3,1f;nop;.space 0x20000;1:;.text;nop
  msg Second pass... patching
  msg p.s(3) : error: Value out of range
  exit 3
