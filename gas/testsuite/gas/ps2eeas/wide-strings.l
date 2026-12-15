li $2,'abcdefghi'-'abcdefghi'
  exit 0
  object 420
li $2,'abcdefghi'-'abcdefgh'
  exit 0
  object 424
li $2,'abcdefghi'*0
  exit 0
  object 420
li $2,('abcdefghi'-'abcdefghi')+4
  exit 0
  object 420
li $2,'abcdefghi'>>8
  exit 0
  object 444
li $2,'abcdefghi'&0xff
  exit 0
  object 420
.word 'abcdefghi'
  msg p.s(2) : error: Value out of range, ".word 'abcdefghi'"
  exit 3
.word 'abcdefghi'-'abcdefghi'
  exit 0
  object 420
.word 'abcdefghi'&0xffff
  exit 0
  object 420
.dword 'abcdefghi'
  msg p.s(2) : error: Value out of range, ".dword 'abcdefghi'"
  exit 3
.byte 'abcdefghi'
  msg p.s(2) : error: Value out of range, ".byte 'abcdefghi'"
  exit 3
x='abcdefghi';.word x
  msg p.s(3) : error: Value out of range, ".word x"
  exit 3
x='abcdefghi';li $2,x-x
  exit 0
  object 420
lw $2,'abcdefghi'
  exit 0
  object 424
lw $2,'abcdefghi'($3)
  msg p.s(2) : error: Value out of range, "lw $2,'abcdefghi'($3)"
  exit 3
sw $2,'abcdefghi'
  exit 0
  object 424
la $2,'abcdefghi'($3)
  msg p.s(2) : error: Value out of range, "la $2,'abcdefghi'($3)"
  exit 3
lw $2,'abcdefgh'
  exit 0
  object 424
lw $2,'abcd'
  exit 0
  object 424
lw $2,'abcdefghij'
  exit 0
  object 424
li.s $f0,'abcdefgh'
  exit 0
  object 428
.float 'abcdefgh'
  exit 0
  object 420
beq $2,$3,'abcdefghi'
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,'abcdefgh'
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
j 'abcdefghi'
  msg p.s(2) : error: Value out of range, "j 'abcdefghi'"
  exit 3
j 'abcdefgh'
  msg p.s(2) : error: Value out of range, "j 'abcdefgh'"
  exit 3
b 'abcdefghi'
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bal 'abcdefghi'
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,'abcdefghi',1f;1:
  msg p.s(2) : error: Value out of range, "beq $2,'abcdefghi',1f"
  exit 3
li $2,0x0101010101010101
  exit 0
  object 444
li $2,0x6162636465666768
  exit 0
  object 444
li $2,'abcdefghi'-0x6162636465666768
  exit 0
  object 424
li $2,'abcdefghi'-0x6100000000000000
  exit 0
  object 424
li $2,'abcdefghi'>>16
  exit 0
  object 444
li $2,'abcdefghi'>>32
  exit 0
  object 436
li $2,'abcdefghi'>>63
  exit 0
  object 420
li $2,'abcdefghi'>>64
  exit 0
  object 420
li $2,'abcdefghi'^'abcdefghi'
  exit 0
  object 420
li $2,-'abcdefghi'
  msg p.s(2) : error: Value out of range, "li $2,-'abcdefghi'"
  exit 3
li $2,~'abcdefghi'
  exit 0
  object 424
li $2,'abcdefghi'<<0
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'<<0"
  exit 3
li $2,'abcdefghi'+0
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'+0"
  exit 3
li $2,'abcdefghij'>>16
  exit 0
  object 444
li $2,'abcdefghijklmnopq'>>72
  exit 0
  object 444
li $2,'abcdefghi'=='abcdefghi'
  exit 0
  object 420
li $2,'abcdefghi'>'abcdefgh'
  exit 0
  object 420
li $2,'abcdefghi'&0xffffffff
  exit 0
  object 424
beq $2,$3,4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,0x100000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,0x7fffffff
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,0x12345678abcd
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,-4
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b 0x100000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
bal 0x100000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
beq $2,$3,x;x=0x100000
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
li $2,'abcdefghi'*1
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'*1"
  exit 3
li $2,'abcdefghi'*2
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'*2"
  exit 3
li $2,'abcdefghi'+1
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'+1"
  exit 3
li $2,'abcdefghi'-0
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'-0"
  exit 3
li $2,'abcdefghi'&-1
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'&-1"
  exit 3
li $2,'abcdefghi'^0
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'^0"
  exit 3
li $2,'abcdefghi'>>0
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'>>0"
  exit 3
li $2,'abcdefghi'<<1
  msg p.s(2) : error: Value out of range, "li $2,'abcdefghi'<<1"
  exit 3
li $2,0+'abcdefghi'
  msg p.s(2) : error: Value out of range, "li $2,0+'abcdefghi'"
  exit 3
li $2,0-'abcdefghi'
  msg p.s(2) : error: Value out of range, "li $2,0-'abcdefghi'"
  exit 3
li $2,('abcdefghi')
  msg p.s(2) : error: Value out of range, "li $2,('abcdefghi')"
  exit 3
li $2,'abcdefghi'!=0
  exit 0
  object 420
li $2,'abcdefghi'&&1
  msg p.s(2) : error: Syntax error in expression, "li $2,'abcdefghi'&&1"
  exit 3
li $2,!'abcdefghi'
  exit 0
  object 420
li $2,0x0163646566676869
  exit 0
  object 444
li $2,0x100000000
  exit 0
  object 424
li $2,0x166676869
  exit 0
  object 436
li $2,0x6162636465
  exit 0
  object 436
li $2,0x61626364656667
  exit 0
  object 444
li $2,0x6162636465666768>>8
  exit 0
  object 444
li $2,0xc2
  exit 0
  object 420
li $2,'bcdefghi'-0x6100000000000000
  exit 0
  object 444
li $2,0x6263646566676869-0x6100000000000000
  exit 0
  object 444
li $2,'abcdefgh'-'abcdefgh'
  exit 0
  object 420
