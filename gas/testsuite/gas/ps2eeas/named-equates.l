x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo*z;y = x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=-foo;y=x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo*2;y=x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
y=foo*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
y=x;x=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo/2;y=x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo&3;y=x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo*2;.set y,x
  msg p.s(3) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern y;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.extern y;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.extern y;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.extern y,0;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.extern y,0;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,4;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.extern y,4;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.extern y,4;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,4;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.globl y;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.globl y;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.globl y;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.globl y;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.weak y;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.weak y;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.weak y;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weak y;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.comm y,4;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.comm y,4;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.comm y,4;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.comm y,4;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern x,0;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.extern x,0;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.extern x,0;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.extern x,0;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x,0;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.globl x;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.globl x;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.globl x;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=-foo;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.extern x;y=foo*2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.extern x;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.extern x;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern x;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.extern y,0;.extern x,0;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=-foo;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;y=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;.set y,x
  msg p.s(5) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.extern y,0;.extern x,0;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.extern y,0;.extern x,0;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*33*0x7fffffff;y = x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*z;y = x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=-foo;y=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;y=x;.word y
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;y=x;.word x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;.word y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;y=x+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;y=x;z=y
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;z=x;y=z
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;y=foo*2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo/2;y=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo&3;y=x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;.set y,x
  msg p.s(4) : error: Unrecognised option in .set directive, ".set y,x"
  exit 3
.lcomm y,4;x=foo*2;.equ y,x
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.lcomm y,4;x=foo*2;y=x;nop
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "y"
  exit 3
.type y,@object;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.type y,@object;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.type y,@object;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.size y,4;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.size y,4;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.size y,4;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.ifdef y;.endif;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.ifdef y;.endif;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.ifdef y;.endif;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.ifndef y;.endif;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.ifndef y;.endif;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.ifndef y;.endif;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
y=1;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
y=1;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
y=1;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.equ y,1;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.equ y,1;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.equ y,1;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.set y,1;x=foo*2;y=x
  msg p.s(2) : error: Unrecognised option in .set directive, ".set y,1"
  exit 3
.set y,1;x=-foo;y=x;.word y
  msg p.s(2) : error: Unrecognised option in .set directive, ".set y,1"
  exit 3
.set y,1;y=x;x=foo*2
  msg p.s(2) : error: Unrecognised option in .set directive, ".set y,1"
  exit 3
.globl z;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl z;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl z;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern z;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern z;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.extern z;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.type x,@object;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.type x,@object;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.type x,@object;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.size x,4;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.size x,4;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.size x,4;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.globl x;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.weak x;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.weak x;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.weak x;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.comm x,4;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.comm x,4;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.comm x,4;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
.weakext y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weakext y;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.weakext y;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "y"
  exit 3
.ent y;.end y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.ent y;.end y;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.ent y;.end y;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.frame y,0,$31;x=foo*2;y=x
  msg p.s(2) : error: Register required, ".frame y,0,$31"
  exit 3
.frame y,0,$31;x=-foo;y=x;.word y
  msg p.s(2) : error: Register required, ".frame y,0,$31"
  exit 3
.frame y,0,$31;y=x;x=foo*2
  msg p.s(2) : error: Register required, ".frame y,0,$31"
  exit 3
.globl y;.globl x;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.globl y;.globl x;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.globl y;.globl x;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "y"
  exit 3
.globl x;.globl y;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.globl x;.globl y;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.globl x;.globl y;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(6) : error: Failed to evaluate "x"
  exit 3
.data;y:;.text;x=foo*2;y=x
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "y"
  exit 3
.data;y:;.text;x=-foo;y=x;.word y
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "y"
  exit 3
.data;y:;.text;y=x;x=foo*2
  msg Second pass... patching
  msg p.s(7) : error: Failed to evaluate "y"
  exit 3
