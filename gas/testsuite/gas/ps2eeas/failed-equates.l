x=1+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;x:;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.equ x,1+;x:
  msg p.s(2) : error: Unexpected end of line in expression, ".equ x,1+"
  exit 3
.equiv x,1+;x:
  msg p.s(2) : error: Unexpected end of line in expression, ".equiv x,1+"
  exit 3
.set x,1+;x:
  msg p.s(2) : error: Unrecognised option in .set directive, ".set x,1+"
  exit 3
x=(1;x:
  msg p.s(2) : error: Missing / misplaced ')' in expression, "x=(1"
  exit 3
x=1/0;x:
  msg p.s(2) : error: Division by zero, "x=1/0"
  exit 3
x=1+*2;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=y+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=y+"
  exit 3
x=1 junk;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=1+;.word x
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.word x;x=2
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;x=2;.word x
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.globl x
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.comm x,4
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.lcomm x,4
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.word x;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;la $2,x
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;li $2,x
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1/0;.word x
  msg p.s(2) : error: Division by zero, "x=1/0"
  exit 3
x=1/0;li $2,x
  msg p.s(2) : error: Division by zero, "x=1/0"
  exit 3
x=1+*2;li $2,x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=x+;li $2,x
  msg p.s(2) : error: Unexpected end of line in expression, "x=x+"
  exit 3
x=x>>-4&&1b;pref x,0($13)
  msg p.s(2) : error: Syntax error in expression, "x=x>>-4&&1b"
  msg p.s(3) : error: Hint code must be a constant, "pref x,0($13)"
  exit 3
x=x+;pref x,0($13)
  msg p.s(2) : error: Unexpected end of line in expression, "x=x+"
  msg p.s(3) : error: Hint code must be a constant, "pref x,0($13)"
  exit 3
x=1+;pref x,0($13)
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(3) : error: Hint code must be a constant, "pref x,0($13)"
  exit 3
x=1+;.word x+1
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.equ x,3
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.equiv x,3
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;x=x+1
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;y=x;.word y
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.if x;.endif
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(3) : error: Constant integer expression required, ".if x"
  msg p.s(4) : error: Unexpected .endif, ".endif"
  exit 3
x=1+;.ifdef x;.word 1;.endif
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1 junk;.word x
  exit 0
  object 420
x=(1;.word x
  msg p.s(2) : error: Missing / misplaced ')' in expression, "x=(1"
  exit 3
.equ x,(1;.word x
  msg p.s(2) : error: Missing / misplaced ')' in expression, ".equ x,(1"
  exit 3
x:;x=1+
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1;x=1+;.word x
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1;x=1+;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
x=$3;x=1+;addu $2,x,$4
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.size x,4
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.type x,@object
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1.5+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=1.5+"
  exit 3
x="ab"+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x="ab"+"
  exit 3
x='a'+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x='a'+"
  exit 3
x='abcdefghi';x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=0x123456789abcdef0123456789abcdef01;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=1.5|1;x:
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, "x=1.5|1"
  exit 3
x=1<<1.5;x:
  msg p.s(2) : error: Shift count must be an integer, "x=1<<1.5"
  exit 3
x=1%0;x:
  msg p.s(2) : error: Remainder by zero, "x=1%0"
  exit 3
x=%hi(1+);x:
  msg p.s(2) : error: Syntax error in expression, "x=%hi(1+)"
  exit 3
x=$3+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=$3+"
  exit 3
x=.+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=.+"
  exit 3
x=1+;x=1+;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1 1;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=1+1 junk;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=1;x=1+;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1;x=2+;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Unexpected end of line in expression, "x=2+"
  exit 3
x=1;x=(2;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Missing / misplaced ')' in expression, "x=(2"
  exit 3
x=1;x=2/0;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Division by zero, "x=2/0"
  exit 3
x=1;x=2 junk;.if x-1;.word 1/0;.endif
  msg p.s(5) : error: Division by zero, ".word 1/0"
  exit 3
x=1;x='abcdefghi';.if x-1;.word 1/0;.endif
  msg p.s(5) : error: Division by zero, ".word 1/0"
  exit 3
x=1;x=1.5|1;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "x=1.5|1"
  exit 3
x=1;x=1<<1.5;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Shift count must be an integer, "x=1<<1.5"
  exit 3
x=1;x=0x123456789abcdef0123456789abcdef01;.if x-1;.word 1/0;.endif
  msg p.s(5) : error: Division by zero, ".word 1/0"
  exit 3
x=1;x=2+*3;.if x-1;.word 1/0;.endif
  msg p.s(4) : error: Constant integer expression required, ".if x-1"
  msg p.s(5) : error: Division by zero, ".word 1/0"
  msg p.s(6) : error: Unexpected .endif, ".endif"
  exit 3
x=1;x=;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Unexpected end of line in expression, "x="
  exit 3
x=;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x="
  exit 3
x=1;.equ x,2+;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Unexpected end of line in expression, ".equ x,2+"
  exit 3
x=1;.equiv x,2+;.if x-1;.word 1/0;.endif
  msg p.s(3) : error: Unexpected end of line in expression, ".equiv x,2+"
  exit 3
.equiv x,2+;.equiv x,3;.if x-3;.word 1/0;.endif
  msg p.s(2) : error: Unexpected end of line in expression, ".equiv x,2+"
  exit 3
x=1.5;x=2+;.float x
  msg p.s(3) : error: Unexpected end of line in expression, "x=2+"
  exit 3
x=$3;x=2+;addu $2,x,$4
  msg p.s(3) : error: Unexpected end of line in expression, "x=2+"
  exit 3
x="ab";x=2+;.ascii "\x"
  msg p.s(3) : error: Unexpected end of line in expression, "x=2+"
  msg p.s(4) : error: Missing hex digits in escape sequence in string, ".ascii "\x""
  exit 3
.irp y,a;x=1;x=\y+;.endr;x:
  msg p.s(4) : error: Unexpected end of line in expression, "x=a+"
  msg p.s(6) : error: Label x multiply defined, "x:"
  exit 3
.globl x;x=1+;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
.comm x,4;x=1+;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.comm x,4;x=1+;.lcomm x,4
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(4) : error: Label x multiply defined, ".lcomm x,4"
  exit 3
.lcomm x,4;x=1+;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.word x;x=1+;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
.extern x;x=1+;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
.weak x;x=1+;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
y=1;x=y;x=1+;x:
  msg p.s(4) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(5) : error: Label x multiply defined, "x:"
  exit 3
y:;x=y;x=1+;x:
  msg p.s(4) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(5) : error: Label x multiply defined, "x:"
  exit 3
x=y;x=1+;y=2;x:
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(5) : error: Label x multiply defined, "x:"
  exit 3
x=x;x:
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
.set x,1;x=1+;x:
  msg p.s(2) : error: Unrecognised option in .set directive, ".set x,1"
  msg p.s(3) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;x=2;.if x-2;.word 1/0;.endif
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.size x,4;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  exit 3
x=1+;.ent x;x:
  msg p.s(2) : error: Unexpected end of line in expression, "x=1+"
  msg p.s(5) : error: Missing .end directive at end of file, "x:"
  exit 3
.lcomm bar,0;.comm bar,16,8
  exit 0
  object 436
.lcomm bar,0;.comm bar,16
  exit 0
  object 436
.lcomm bar,4;.comm bar,16,8
  exit 0
  object 436
.lcomm bar,4;.comm bar,16
  exit 0
  object 436
.lcomm bar,0;.comm bar,0
  exit 0
  object 436
.lcomm bar,0;.lcomm bar,4
  msg p.s(3) : error: Label bar multiply defined, ".lcomm bar,4"
  exit 3
.lcomm bar,4;.lcomm bar,4
  msg p.s(3) : error: Label bar multiply defined, ".lcomm bar,4"
  exit 3
.lcomm bar,0;.lcomm bar,0
  msg p.s(3) : error: Label bar multiply defined, ".lcomm bar,0"
  exit 3
.comm bar,4;.lcomm bar,0
  msg p.s(3) : error: Label bar multiply defined, ".lcomm bar,0"
  exit 3
.comm bar,4;.lcomm bar,4
  msg p.s(3) : error: Label bar multiply defined, ".lcomm bar,4"
  exit 3
.comm bar,4;.comm bar,8
  exit 0
  object 372
.comm bar,8;.comm bar,4
  exit 0
  object 372
.comm bar,4,8;.comm bar,4,16
  exit 0
  object 372
.comm bar,0;.comm bar,4
  exit 0
  object 372
.lcomm bar,0;.comm bar,16,8;la $2,bar
  exit 0
  object 560
.lcomm bar,0;.comm bar,16,8;.word bar
  exit 0
  object 560
.lcomm bar,0;.comm bar,16,8 junk
  msg p.s(3) : error: Unexpected text at end of line, ".comm bar,16,8 junk"
  exit 3
.lcomm bar,0;.comm bar,16,8,4
  msg p.s(3) : error: Unexpected text at end of line, ".comm bar,16,8,4"
  exit 3
.lcomm bar,0;.comm bar,16,
  msg p.s(3) : error: Unexpected end of line in expression, ".comm bar,16,"
  exit 3
.lcomm bar,0;.comm bar,
  msg p.s(3) : error: Unexpected end of line in expression, ".comm bar,"
  exit 3
.lcomm bar,0;.comm bar
  msg p.s(3) : error: Missing / misplaced comma, ".comm bar"
  exit 3
.lcomm bar,0;bar:
  msg p.s(3) : error: Label bar multiply defined, "bar:"
  exit 3
.lcomm bar,4;bar:
  msg p.s(3) : error: Label bar multiply defined, "bar:"
  exit 3
.lcomm bar,0;bar=4
  exit 0
  object 416
.lcomm bar,0;.globl bar
  exit 0
  object 436
.lcomm bar,0;.extern bar,4
  exit 0
  object 436
.lcomm bar,0;.extern bar
  exit 0
  object 436
.extern bar,4;.comm bar,8
  exit 0
  object 372
.extern bar,4;.lcomm bar,8
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,8;.lcomm bar,0
  msg p.s(4) : error: Label bar multiply defined, ".lcomm bar,0"
  exit 3
.lcomm bar,0;.comm bar,16,3
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,0
  exit 0
  object 436
.lcomm bar,0;.comm bar,-1
  exit 0
  object 436
.lcomm bar,0;.comm bar,x
  msg p.s(3) : error: Constant integer expression required, ".comm bar,x"
  exit 3
.lcomm bar,0,8;.comm bar,16,8
  exit 0
  object 436
.data;.lcomm bar,0;.comm bar,16,8
  exit 0
  object 436
.lcomm bar,0;.word 1;.comm bar,16,8
  exit 0
  object 500
.lcomm bar,0;.lcomm x,4;.comm bar,16,8
  exit 0
  object 452
bar:;.comm bar,16,8
  exit 0
  object 372
.word 0;bar:;.comm bar,16,8
  exit 0
  object 440
.lcomm bar,0;.comm bar,16,8;.comm bar,4
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,8;.comm bar,32
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,8;bar:
  msg p.s(4) : error: Label bar multiply defined, "bar:"
  exit 3
.lcomm bar,0;.size bar,4;.comm bar,16
  exit 0
  object 436
.lcomm bar,0;.weak bar;.comm bar,16
  exit 0
  object 436
bar=4;.comm bar,16,8
  exit 0
  object 352
bar=4;.comm bar,16,8 junk
  msg p.s(3) : error: Unexpected text at end of line, ".comm bar,16,8 junk"
  exit 3
bar=4;.comm bar,16,
  msg p.s(3) : error: Unexpected end of line in expression, ".comm bar,16,"
  exit 3
.lcomm bar,0;.comm bar,16,x
  msg p.s(3) : error: Constant integer expression required, ".comm bar,16,x"
  exit 3
.lcomm bar,0;.comm bar,16,-1
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,1/0
  msg p.s(3) : error: Division by zero, ".comm bar,16,1/0"
  exit 3
.lcomm bar,0;.comm bar,16,"bss"
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,"data"
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,"x"
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,8 ,
  msg p.s(3) : error: Unexpected text at end of line, ".comm bar,16,8 ,"
  exit 3
.lcomm bar,0;.comm bar,16,  8
  exit 0
  object 436
.lcomm bar,0;.comm bar,16,8+
  msg p.s(3) : error: Unexpected end of line in expression, ".comm bar,16,8+"
  exit 3
.lcomm bar,0;.comm bar,16,$3
  msg p.s(3) : error: Constant integer expression required, ".comm bar,16,$3"
  exit 3
.comm bar,16,3
  exit 0
  object 372
.comm bar,16,-1
  exit 0
  object 372
.comm bar,16,x
  msg p.s(2) : error: Constant integer expression required, ".comm bar,16,x"
  exit 3
.comm bar,16,"bss"
  exit 0
  object 372
.comm bar,16,8 junk
  msg p.s(2) : error: Unexpected text at end of line, ".comm bar,16,8 junk"
  exit 3
bar:;.comm bar,16,8 junk
  msg p.s(3) : error: Unexpected text at end of line, ".comm bar,16,8 junk"
  exit 3
bar:;.comm bar,16,(1
  msg p.s(3) : error: Missing / misplaced ')' in expression, ".comm bar,16,(1"
  exit 3
.lcomm bar,0;.comm bar,16,1.5
  msg p.s(3) : error: Constant integer expression required, ".comm bar,16,1.5"
  exit 3
.lcomm bar,0;.comm bar,16,'a'
  exit 0
  object 436
.comm bar,16,1.5
  msg p.s(2) : error: Constant integer expression required, ".comm bar,16,1.5"
  exit 3
.comm bar,16,0x100000000
  exit 0
  object 372
.comm bar,16,0x123456789
  exit 0
  object 372
.comm bar,16,"bss" junk
  msg p.s(2) : error: Unexpected text at end of line, ".comm bar,16,"bss" junk"
  exit 3
.comm bar,16,.data
  msg p.s(2) : error: Constant integer expression required, ".comm bar,16,.data"
  exit 3
.comm bar,16,"abcde"
  exit 0
  object 372
.comm bar,16,'abcdefghi'
  exit 0
  object 372
.local bar;.comm bar,16,"x"
  msg p.s(2) : error: Unrecognised opcode ".local", ".local bar"
  exit 3
.local bar;.comm bar,16,3
  msg p.s(2) : error: Unrecognised opcode ".local", ".local bar"
  exit 3
.local bar;.comm bar,16,-1
  msg p.s(2) : error: Unrecognised opcode ".local", ".local bar"
  exit 3
.local bar;.comm bar,16,8
  msg p.s(2) : error: Unrecognised opcode ".local", ".local bar"
  exit 3
.comm bar,16,8;.comm bar,16,"x"
  exit 0
  object 372
.comm bar,16,;.word 1
  msg p.s(2) : error: Unexpected end of line in expression, ".comm bar,16,"
  exit 3
.comm bar,16,,
  msg p.s(2) : error: Syntax error in expression, ".comm bar,16,,"
  exit 3
.comm bar,16,8,
  msg p.s(2) : error: Unexpected text at end of line, ".comm bar,16,8,"
  exit 3
.comm bar,-1,8
  exit 0
  object 372
.comm bar,16,-0x80000000
  exit 0
  object 372
.weak bar;.comm bar,16,"y"
  exit 0
  object 372
.comm bar,16,y;y=4
  msg p.s(2) : error: Constant integer expression required, ".comm bar,16,y"
  exit 3
.comm bar,16,.
  msg p.s(2) : error: Constant integer expression required, ".comm bar,16,."
  exit 3
.comm bar,16,1f;1:
  msg p.s(2) : error: Constant integer expression required, ".comm bar,16,1f"
  exit 3
