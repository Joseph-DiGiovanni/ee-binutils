.float 7>>(0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".float 7>>(0.0*x)"
  exit 3
.word 7>>(0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*x)"
  exit 3
.word 7<<(0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".word 7<<(0.0*x)"
  exit 3
.word 7>>(x*0.0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(x*0.0)"
  exit 3
.word 7>>(0.0*x);x=1
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*x)"
  exit 3
.float 7>>(0*x)
  exit 0
  object 436
.word 7>>(0*x)
  exit 0
  object 436
.word 7>>(1.5*x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 7>>(0.0*bar)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*bar)"
  exit 3
.word 7>>(0.0/x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 7>>(0.0+x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 7>>(0.0&x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 7>>(0.0*x+1)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*x+1)"
  exit 3
.word 7>>(1+0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(1+0.0*x)"
  exit 3
.word (0.0*x)>>1
  msg p.s(2) : error: Can only shift integer values, ".word (0.0*x)>>1"
  exit 3
.word (0.0*x)<<1
  msg p.s(2) : error: Can only shift integer values, ".word (0.0*x)<<1"
  exit 3
.word 7>>(-(0.0*x))
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(-(0.0*x))"
  exit 3
.word 7>>(0.0*x*y)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*x*y)"
  exit 3
.word 7>>(0.0*%hi(x))
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*%hi(x))"
  exit 3
.word 7>>(0.0*.)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*.)"
  exit 3
.word 7>>(0.0*1f)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*1f)"
  exit 3
.word 7>>(0.0*x);.globl x
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*x)"
  exit 3
.word 7>>(1.0*x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 7>>(0.0*$3)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*$3)"
  exit 3
.word 7>>(x*0)
  exit 0
  object 436
.byte 1<<(0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".byte 1<<(0.0*x)"
  exit 3
.dword 1<<(0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".dword 1<<(0.0*x)"
  exit 3
.half 1<<(0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".half 1<<(0.0*x)"
  exit 3
.word 7>>(0.0*x-x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 7>>(0e0*x)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0e0*x)"
  exit 3
.word 7>>(0.5*0*x)
  exit 0
  object 436
.word 7>>(0*0.5*x)
  exit 0
  object 436
.word 7>>(x*0*0.5)
  exit 0
  object 436
li $2,7>>(0.0*x)
  msg p.s(2) : error: Shift count must be an integer, "li $2,7>>(0.0*x)"
  exit 3
.word 0*%hi(x)
  exit 0
  object 436
.word %hi(x)*0
  exit 0
  object 436
.word 0.0*%hi(x)
  exit 0
  object 436
.word %hi(x)*0.0
  exit 0
  object 436
.word 7>>(0*%hi(x))
  exit 0
  object 436
.word 7>>(%hi(x)*0)
  exit 0
  object 436
.word 7>>(%hi(x)*0.0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(%hi(x)*0.0)"
  exit 3
.word 7>>(%lo(x)*0.0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(%lo(x)*0.0)"
  exit 3
.word 7>>(0.0*%lo(x))
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*%lo(x))"
  exit 3
.word 7>>(0.0*%hi(1))
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*%hi(1))"
  exit 3
.float 0.0*x
  exit 0
  object 436
.float x*0.0
  exit 0
  object 436
.float 0*x
  exit 0
  object 436
.double 0.0*x
  exit 0
  object 444
.word 7>>(0.0*x*0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*x*0)"
  exit 3
.word 7>>(0*x*0.0)
  exit 0
  object 436
.word 7>>(x*0*0.0)
  exit 0
  object 436
.word 7>>(x*0.0*0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(x*0.0*0)"
  exit 3
.word 7>>((0.0*x)*1)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>((0.0*x)*1)"
  exit 3
.word 7>>(1*(0.0*x))
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(1*(0.0*x))"
  exit 3
.word 7>>((0.0*x)/1)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>((0.0*x)/1)"
  exit 3
.word 0.0*x>>1
  exit 0
  object 436
.word (x*0.0)%2
  msg p.s(2) : error: Can't use remainder operator with floating point operands, ".word (x*0.0)%2"
  exit 3
.word (x*0.0)|2
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word (x*0.0)|2"
  exit 3
.word 7>>(0.0*x==0)
  exit 0
  object 436
.word 7>>((0.0*x)-0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>((0.0*x)-0)"
  exit 3
.word 0.0*x - 1
  exit 0
  object 436
.word 2.5 + 0.0*x
  exit 0
  object 436
.word (0.0*x)+2.5
  exit 0
  object 436
.word 7>>(x*-0.0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(x*-0.0)"
  exit 3
.word 7>>(-0.0*x)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(-0.0*x)"
  exit 3
.word 7>>(0.0*(x+1))
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*(x+1))"
  exit 3
.word 7>>(0.0*(1+x))
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*(1+x))"
  exit 3
.word 7>>(0.0*'a')
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*'a')"
  exit 3
.word 7>>(0.0*'abcdefghi')
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*'abcdefghi')"
  exit 3
.word 7>>(0*0.0)
  exit 0
  object 420
li.s $f1,0.0*x
  exit 0
  object 436
li $2,0.0*x+3
  exit 0
  object 436
.word 7>>(0.0*x),7>>(x*0)
  msg p.s(2) : error: Shift count must be an integer, ".word 7>>(0.0*x),7>>(x*0)"
  exit 3
.word 0.0*x+1.5
  exit 0
  object 436
.word 7>>(x*z);z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 7>>(z*x);z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 7>>(bar*z);z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word bar+(7>>(bar*z));z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word bar+(7>>(z*bar));z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word bar+(7>>(z*bar));z=0
  exit 0
  object 496
.word bar*z;z=0.0
  exit 0
  object 440
.word z*bar;z=0.0
  exit 0
  object 440
.word (bar*z)|1;z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word bar+((bar*z)|1);z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word bar+((z*bar)|1);z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.word bar+((z*bar)|1);z=0
  exit 0
  object 496
.word bar+((bar*z)%2);z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Can't use remainder operator with floating point operands
  exit 3
.float bar*z;z=0.0
  exit 0
  object 440
.word t;t=7>>(x*0.0)
  msg p.s(3) : error: Shift count must be an integer, "t=7>>(x*0.0)"
  exit 3
.word t;t=x*0.0;x=1
  exit 0
  object 420
x=7>>(y*0.0)
  msg p.s(2) : error: Shift count must be an integer, "x=7>>(y*0.0)"
  exit 3
.word 7>>t;t=x*0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 7>>t;t=0.0*bar
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 1<<(0.0*x);x=0.0
  msg p.s(2) : error: Shift count must be an integer, ".word 1<<(0.0*x)"
  exit 3
.word 1<<(x*y);x=0.0;y=bar
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word 1<<(y*x);x=0.0;y=bar
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word %lo(z)-65536+bar+0x123456789abcdef,0xffffffff*1b,z;z=0b101<<0x123456789abcdef << -33
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword y - +0xffff8000,31|(.)*'a'>'ab','a'>1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+0x123456789,%hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(x)*2,bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.dword y - +0xffff8000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.dword y - +0xffff8000,%hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.dword %hi(x)*2,y - +0xffff8000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x123456789;.word %hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(x)*2;.word bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Value out of range
  exit 3
.half bar+0x12345,%hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half %hi(x)*2,bar+0x12345
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.byte %hi(x)*2,bar+0x123
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word .*2,bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x123456789,.*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word %hi(x)*2,y+0x100000000;y=bar
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.word 1b*2,bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x123456789,%hi(x)*2,bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.word %hi(x)*2,bar+0x123456789,%hi(y)*2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.data;.word %hi(x)*2;.text;.word bar+0x123456789
  msg Second pass... patching
  msg p.s(5) : error: Value out of range
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.text;.word %hi(x)*2;.data;.word bar+0x123456789
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(5) : error: Value out of range
  exit 3
.data;.word bar+0x123456789;.text;.word %hi(x)*2
  msg Second pass... patching
  msg p.s(5) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Value out of range
  exit 3
.word bar+0x123456789,t;t=%hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t,bar+0x123456789;t=%hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word bar+0x123456789,1.5*x;x=bar
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+0x123456789,x*2;x=%hi(y)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.word bar+0x123456789;.float %hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.float 1.5,%hi(x)*2;.word bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Value out of range
  exit 3
.word bar+0x123456789,7>>(x*z);z=0.0
  msg Second pass... patching
  msg p.s(2) : error: Shift count must be an integer
  exit 3
.word bar+0x123456789,%hi(x)*2,1/0
  msg p.s(2) : error: Division by zero, ".word bar+0x123456789,%hi(x)*2,1/0"
  exit 3
.word 1/z,%hi(x)*2;z=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word %hi(x)*2,1/z;z=0
  msg Second pass... patching
  msg p.s(2) : error: Division by zero
  exit 3
.word bar+0x123456789,%hi(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lui $2,%hi(x)*2;.word bar+0x123456789
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Value out of range
  exit 3
.word bar+0x123456789;lui $2,%hi(x)*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.word bar+0x123456789;lw $2,%hi(x)*2($3)
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.dword bar+0x123456789,%lo(x)|1
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.half bar+0x10000,%lo(x)|1,bar+0x10000
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x123456789,.-x*2
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x*2,bar+0x123456789;x=.
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Value out of range
  exit 3
.word bar+0x123456789,x*2;x=.
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.byte 0.0 | %lo(1e10)+0xffff + x+,bar,%hi(x - 32&&-1);.double -.
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".byte 0.0 | %lo(1e10)+0xffff + x+,bar,%hi(x - 32&&-1)"
  exit 3
.byte 0.0 | %lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".byte 0.0 | %lo(1e10)"
  exit 3
.byte 0.0 | %lo(1e10)+0xffff
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".byte 0.0 | %lo(1e10)+0xffff"
  exit 3
.byte 0.0 | %lo(1e10)+0xffff + x
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".byte 0.0 | %lo(1e10)+0xffff + x"
  exit 3
.byte 0.0 | %lo(1e10)+0xffff + x+
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".byte 0.0 | %lo(1e10)+0xffff + x+"
  exit 3
.word 0.0 | %lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 0.0 | %lo(1e10)"
  exit 3
.word 0.0 | %lo(1)
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word 0.0 | %lo(1)"
  exit 3
.word 0.0 | %lo(x)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0.0 | %hi(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 0.0 | %hi(1e10)"
  exit 3
.word 1.5 | %lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5 | %lo(1e10)"
  exit 3
.word %lo(1e10) | 1.5
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word %lo(1e10) | 1.5"
  exit 3
.word %lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word %lo(1e10)"
  exit 3
.word %lo(1e10)+1
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word %lo(1e10)+1"
  exit 3
.word 1 | %lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1 | %lo(1e10)"
  exit 3
.word 0.0 | %lo(1.5)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 0.0 | %lo(1.5)"
  exit 3
.word 0.0 & %lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 0.0 & %lo(1e10)"
  exit 3
.word 0.0 ^ %lo(1e10)+x
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 0.0 ^ %lo(1e10)+x"
  exit 3
.word 0.0 | %lo(1e10)+x
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 0.0 | %lo(1e10)+x"
  exit 3
.word 0.0 | x+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0.0 | 1+x
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word 0.0 | 1+x"
  exit 3
.word 0.0 | x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 1.5 | x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word x | 1.5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0.0 | %lo(1e10)+0xffff+x+1
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 0.0 | %lo(1e10)+0xffff+x+1"
  exit 3
.word 0.0 | %lo(x)+1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 0.0 | %hi(x)+x
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 1/0|1.5
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word 1/0|1.5"
  exit 3
.word 1.5|(1/0)
  msg p.s(2) : error: Division by zero, ".word 1.5|(1/0)"
  exit 3
.word 1.5<<(1/0)
  msg p.s(2) : error: Division by zero, ".word 1.5<<(1/0)"
  exit 3
.word (1/0)<<1.5
  msg p.s(2) : error: Division by zero, ".word (1/0)<<1.5"
  exit 3
.word 1.5%(1/0)
  msg p.s(2) : error: Division by zero, ".word 1.5%(1/0)"
  exit 3
.word 1.5|%lo(1e10),2
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5|%lo(1e10),2"
  exit 3
.word 2,1.5|%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 2,1.5|%lo(1e10)"
  exit 3
.word 1.5<<%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5<<%lo(1e10)"
  exit 3
.word 1.5%%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5%%lo(1e10)"
  exit 3
.word %lo(1e10)<<1
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word %lo(1e10)<<1"
  exit 3
.word 1<<%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1<<%lo(1e10)"
  exit 3
.word 1.5|-%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5|-%lo(1e10)"
  exit 3
.word 1.5|~%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5|~%lo(1e10)"
  exit 3
.word 1.5|(%lo(1e10))
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5|(%lo(1e10))"
  exit 3
.word 1.5|(%lo(1e10)+1)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5|(%lo(1e10)+1)"
  exit 3
.word 1.5|%lo(1e10)*1.5
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5|%lo(1e10)*1.5"
  exit 3
.float 1.5|%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".float 1.5|%lo(1e10)"
  exit 3
li $2,1.5|%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, "li $2,1.5|%lo(1e10)"
  exit 3
x=1.5|%lo(1e10)
  msg p.s(2) : error: Cannot perform operation on a floating point value, "x=1.5|%lo(1e10)"
  exit 3
.word 1.5 | 1.5 | %lo(1e10)
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word 1.5 | 1.5 | %lo(1e10)"
  exit 3
.word 1.5 | (1.5 | %lo(1e10))
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5 | (1.5 | %lo(1e10))"
  exit 3
.word 1.5 | %x
  msg p.s(2) : error: Error in binary constant, ".word 1.5 | %x"
  exit 3
.word 1.5 | 'ab
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word 1.5 | 'ab"
  exit 3
.word 1.5 |
  msg p.s(2) : error: Unexpected end of line in expression, ".word 1.5 |"
  exit 3
.word 1.5 | %hi(2.5)
  msg p.s(2) : error: Cannot perform operation on a floating point value, ".word 1.5 | %hi(2.5)"
  exit 3
.octa x;x=1e19
  exit 0
  object 436
.octa x;x=-1e19
  exit 0
  object 436
.octa x;x=1.5
  exit 0
  object 436
.octa x;x=-1.5
  exit 0
  object 436
.octa x;x=1e30
  exit 0
  object 436
.octa x;x=-1e30
  exit 0
  object 436
.octa x;x=1e40
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa x;x=4294967296.0
  exit 0
  object 436
.octa x;x=18446744073709551616.0
  exit 0
  object 436
.octa x;x=9223372036854775808.0
  exit 0
  object 436
.octa x;x=-9223372036854775808.0
  exit 0
  object 436
.octa x;x=2147483648.0
  exit 0
  object 436
.octa x;x=-2147483649.0
  exit 0
  object 436
.octa x+1;x=1e19
  exit 0
  object 436
.octa x-1;x=1e19
  exit 0
  object 436
.octa x*2;x=1e19
  exit 0
  object 436
.octa 1e19
  exit 0
  object 436
.octa -1e19
  exit 0
  object 436
.octa 1e30
  exit 0
  object 436
.dword x;x=1e19
  exit 0
  object 428
.dword x;x=-1e19
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.word x;x=1e19
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa x;x=y;y=1e19
  exit 0
  object 436
.octa x;x=1e19+1
  exit 0
  object 436
.octa x;x=0.0
  exit 0
  object 436
.octa x;x=-0.0
  exit 0
  object 436
.octa x;x=1e300
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa x;x=-1e300
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa x+1;x=1.5
  exit 0
  object 436
.octa x+1;x=-1.5
  exit 0
  object 436
.octa x-1;x=-1.5
  exit 0
  object 436
.octa x+0x100000000;x=1.5
  exit 0
  object 436
.octa x+1;x=4294967296.0
  exit 0
  object 436
.octa x+1;x=1e30
  exit 0
  object 436
.octa x*1;x=1e19
  exit 0
  object 436
.octa -x;x=1e19
  exit 0
  object 436
.octa -x;x=-1e19
  exit 0
  object 436
.octa -x;x=1.5
  exit 0
  object 436
.octa x+1.5;x=1e19
  exit 0
  object 436
.octa 1+x;x=1e19
  exit 0
  object 436
.octa x;x=3.4e38
  exit 0
  object 436
.octa x;x=3.402823669209384e38
  exit 0
  object 436
.octa x;x=-3.4e38
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa x;x=3.5e38
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa 2*x;x=1e19
  exit 0
  object 436
.octa x/1;x=1e19
  exit 0
  object 436
.octa x+y;x=1e19;y=1
  exit 0
  object 436
.octa x;x=y+1;y=1e19
  exit 0
  object 436
.octa x+1;x=1e19;.globl x
  exit 0
  object 452
.dword x+1;x=1.5
  exit 0
  object 428
.dword x-1;x=-1.5
  exit 0
  object 428
.dword x+1;x=1e19
  exit 0
  object 428
.octa x+1;x=2
  exit 0
  object 436
.octa x+1;x=0x10000000000000000
  exit 0
  object 436
.octa ~x;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.octa x|0;x=1.5
  msg Second pass... patching
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value
  exit 3
.octa x+0;x=1e19
  exit 0
  object 436
.octa x;x=1.5e19
  exit 0
  object 436
.octa x;x=-1.5e19
  exit 0
  object 436
.octa x;x=1e20
  exit 0
  object 436
.octa x;x=-1e20
  exit 0
  object 436
.octa x;x=-1e10
  exit 0
  object 436
.octa x;x=1e10
  exit 0
  object 436
.octa x;x=-1.7e38
  exit 0
  object 436
.octa x;x=-1.8e38
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa x;x=-1.7014118346046923e38
  exit 0
  object 436
.octa x;x=-1.701411834604692e38
  exit 0
  object 436
.octa x;x=-2e38
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa x;x=-3e38
  msg Second pass... patching
  msg p.s(2) : error: Value out of range
  exit 3
.octa -3.4e38
  msg p.s(2) : error: Value out of range, ".octa -3.4e38"
  exit 3
.octa -1.8e38
  msg p.s(2) : error: Value out of range, ".octa -1.8e38"
  exit 3
.octa -2e38
  msg p.s(2) : error: Value out of range, ".octa -2e38"
  exit 3
.octa x;x=1.7014118346046923e38
  exit 0
  object 436
.octa x;x=-170141183460469231731687303715884105728.0
  exit 0
  object 436
.octa x;x=-170141183460469212842221372237303250944.0
  exit 0
  object 436
