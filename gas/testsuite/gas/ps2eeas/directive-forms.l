.local foo
  msg p.s(2) : error: Unrecognised opcode ".local", ".local foo"
  exit 3
.local
  msg p.s(2) : error: Unrecognised opcode ".local", ".local"
  exit 3
.align 16
  msg p.s(2) : error: Alignment boundary 65536 too large, ".align 16"
  exit 3
.align 15
  exit 0
  object 352
.align 14
  exit 0
  object 352
.align 31
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".align 31"
  exit 3
.align 32
  exit 0
  object 352
.align -1
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".align -1"
  exit 3
.align -2
  msg p.s(2) : error: Alignment boundary 1073741824 too large, ".align -2"
  exit 3
.align 0x80000000
  exit 0
  object 352
.align 3,1
  exit 0
  object 352
.word *
  exit 0
  object 476
.word *+4
  exit 0
  object 476
.word 1+*2
  msg p.s(2) : error: Unexpected text at end of line, ".word 1+*2"
  exit 3
.word 1*
  msg p.s(2) : error: Unexpected end of line in expression, ".word 1*"
  exit 3
li $2,*
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
x=*
  exit 0
  object 368
.space 2,256
  msg p.s(2) : error: Value out of range, ".space 2,256"
  exit 3
.space 2,-129
  msg p.s(2) : error: Value out of range, ".space 2,-129"
  exit 3
.space 2,255
  exit 0
  object 420
.space 2,-128
  exit 0
  object 420
.space 2,x
  msg Second pass... patching
  msg p.s(2) : error: Relocation patch cannot be represented in ELF file format
  exit 3
.space 2,0x100000000
  msg p.s(2) : error: Value out of range, ".space 2,0x100000000"
  exit 3
.byte 1/0xffffffff
  exit 0
  object 420
.byte 0xffffffff
  msg p.s(2) : error: Value out of range, ".byte 0xffffffff"
  exit 3
.byte -1
  exit 0
  object 420
.byte 256
  msg p.s(2) : error: Value out of range, ".byte 256"
  exit 3
.byte 0x12345678-7
  msg p.s(2) : error: Value out of range, ".byte 0x12345678-7"
  exit 3
.byte 1000
  msg p.s(2) : error: Value out of range, ".byte 1000"
  exit 3
.byte -129
  msg p.s(2) : error: Value out of range, ".byte -129"
  exit 3
.half 0x10000
  msg p.s(2) : error: Value out of range, ".half 0x10000"
  exit 3
.half -0x8001
  msg p.s(2) : error: Value out of range, ".half -0x8001"
  exit 3
.half 0xffff8000
  msg p.s(2) : error: Value out of range, ".half 0xffff8000"
  exit 3
.byte 0xffffff80
  msg p.s(2) : error: Value out of range, ".byte 0xffffff80"
  exit 3
remu $2,$3,4
  exit 0
  object 428
.set mips3
  msg p.s(2) : error: Unexpected text at end of line, ".set mips3"
  exit 3
.set mips4
  msg p.s(2) : error: Unexpected text at end of line, ".set mips4"
  exit 3
.set mips1
  msg p.s(2) : error: Unexpected text at end of line, ".set mips1"
  exit 3
.set mips2
  msg p.s(2) : error: Unexpected text at end of line, ".set mips2"
  exit 3
.set mips5
  msg p.s(2) : error: Unrecognised mips version, ".set mips5"
  exit 3
.set push
  exit 0
  object 352
.set volatile
  exit 0
  object 352
.set nobopt
  exit 0
  object 352
.set bopt
  msg p.s(2) : error: Branch optimisation not supportee, ".set bopt"
  exit 3
.set foo
  msg p.s(2) : error: Unrecognised option in .set directive, ".set foo"
  exit 3
.gpword 1000
  msg p.s(2) : error: .gpword not implemented, ".gpword 1000"
  exit 3
.gpword x
  msg p.s(2) : error: .gpword not implemented, ".gpword x"
  exit 3
.gpword
  msg p.s(2) : error: .gpword not implemented, ".gpword"
  exit 3
.word 1.5<<2
  msg p.s(2) : error: Can only shift integer values, ".word 1.5<<2"
  exit 3
.word 5%1.5
  msg p.s(2) : error: Can't use remainder operator with floating point operands, ".word 5%1.5"
  exit 3
.word 1.5%2
  msg p.s(2) : error: Can't use remainder operator with floating point operands, ".word 1.5%2"
  exit 3
.word 1.5&1
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word 1.5&1"
  exit 3
.word ~1.5
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".word ~1.5"
  exit 3
.word .
  exit 0
  object 476
.word .+4
  exit 0
  object 476
li $2,.
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
x=.
  exit 0
  object 368
.word 1+.2
  exit 0
  object 492
nop;.word *
  exit 0
  object 480
nop;.word .
  exit 0
  object 480
.word *-.
  exit 0
  object 420
.word **2
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word 2**
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
.word * *
  msg p.s(2) : error: Unexpected end of line in expression, ".word * *"
  exit 3
li $2,*+4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,*
  exit 0
  object 488
b *
  exit 0
  object 440
b *+8
  exit 0
  object 420
.word (*)
  exit 0
  object 476
x=*+4;.word x
  exit 0
  object 492
.data;.word *;.word *
  exit 0
  object 488
.word 1;.word *
  exit 0
  object 480
.set mips3 x
  msg p.s(2) : error: Unrecognised mips version, ".set mips3 x"
  exit 3
.set mips3,x
  msg p.s(2) : error: Unrecognised mips version, ".set mips3,x"
  exit 3
.set mips6
  msg p.s(2) : error: Unrecognised mips version, ".set mips6"
  exit 3
.set mips0
  msg p.s(2) : error: Unexpected text at end of line, ".set mips0"
  exit 3
.set mips
  msg p.s(2) : error: Unrecognised mips version, ".set mips"
  exit 3
.set mipsx
  msg p.s(2) : error: Unrecognised mips version, ".set mipsx"
  exit 3
.set bopt x
  msg p.s(2) : error: Unrecognised option in .set directive, ".set bopt x"
  exit 3
.set nobopt x
  msg p.s(2) : error: Unrecognised option in .set directive, ".set nobopt x"
  exit 3
.set mips16
  msg p.s(2) : error: Unrecognised mips version, ".set mips16"
  exit 3
.set nomips16
  msg p.s(2) : error: Unrecognised option in .set directive, ".set nomips16"
  exit 3
.set mips3;nop
  msg p.s(2) : error: Unexpected text at end of line, ".set mips3"
  exit 3
.align 31;nop
  msg p.s(2) : error: Alignment boundary -2147483648 too large, ".align 31"
  exit 3
.align 32;nop
  exit 0
  object 420
.align 33;nop
  exit 0
  object 420
.align 0x80000000;nop
  exit 0
  object 420
.align 64
  exit 0
  object 352
.align 35;nop
  exit 0
  object 428
.align -32;nop
  exit 0
  object 420
.align -31
  exit 0
  object 352
.align -17
  exit 0
  object 352
.align -16
  msg p.s(2) : error: Alignment boundary 65536 too large, ".align -16"
  exit 3
.align 16;nop
  msg p.s(2) : error: Alignment boundary 65536 too large, ".align 16"
  exit 3
.align x
  msg p.s(2) : error: Constant integer expression required, ".align x"
  exit 3
.align x;x=4
  msg p.s(2) : error: Constant integer expression required, ".align x"
  exit 3
.space 3,256
  msg p.s(2) : error: Value out of range, ".space 3,256"
  exit 3
.space 1,256
  msg p.s(2) : error: Value out of range, ".space 1,256"
  exit 3
.space 0,256
  msg p.s(2) : error: Value out of range, ".space 0,256"
  exit 3
.fill 2,1,256
  msg p.s(2) : error: Value out of range, ".fill 2,1,256"
  exit 3
.space 2,1.5
  exit 0
  object 420
.word 1.5>>1
  msg p.s(2) : error: Can only shift integer values, ".word 1.5>>1"
  exit 3
.local x,y
  msg p.s(2) : error: Unrecognised opcode ".local", ".local x,y"
  exit 3
.local 1
  msg p.s(2) : error: Unrecognised opcode ".local", ".local 1"
  exit 3
.word 1;.local x;.word 2
  msg p.s(3) : error: Unrecognised opcode ".local", ".local x"
  exit 3
