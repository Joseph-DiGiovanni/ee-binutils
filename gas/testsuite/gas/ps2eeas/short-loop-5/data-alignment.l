.byte 256,1+*2
  msg p.s(2) : error: Value out of range, ".byte 256,1+*2"
  exit 3
.byte 256,x x
  msg p.s(2) : error: Value out of range, ".byte 256,x x"
  exit 3
.byte 256,2>>0.0
  msg p.s(2) : error: Value out of range, ".byte 256,2>>0.0"
  exit 3
.byte 256,1.5|1
  msg p.s(2) : error: Value out of range, ".byte 256,1.5|1"
  exit 3
.byte 1,256,1+*2
  msg p.s(2) : error: Value out of range, ".byte 1,256,1+*2"
  exit 3
.half 0x10000,1+*2
  msg p.s(2) : error: Value out of range, ".half 0x10000,1+*2"
  exit 3
.half 0x10000,~1.5
  msg p.s(2) : error: Value out of range, ".half 0x10000,~1.5"
  exit 3
.word 0x100000000,1+*2
  msg p.s(2) : error: Value out of range, ".word 0x100000000,1+*2"
  exit 3
.word 0x123456789abcdef,1 x
  msg p.s(2) : error: Value out of range, ".word 0x123456789abcdef,1 x"
  exit 3
.word 0x123456789abcdef,'a'%1e10
  msg p.s(2) : error: Value out of range, ".word 0x123456789abcdef,'a'%1e10"
  exit 3
.dword 0x10000000000000000,1+*2
  msg p.s(2) : error: Value out of range, ".dword 0x10000000000000000,1+*2"
  exit 3
.byte -129,1+*2
  msg p.s(2) : error: Value out of range, ".byte -129,1+*2"
  exit 3
.byte 'abcdefghi',1+*2
  msg p.s(2) : error: Value out of range, ".byte 'abcdefghi',1+*2"
  exit 3
.byte 256 x
  msg p.s(2) : error: Value out of range, ".byte 256 x"
  exit 3
.byte 256 , 1+*2
  msg p.s(2) : error: Value out of range, ".byte 256 , 1+*2"
  exit 3
.half 1e10,1.5|1
  msg p.s(2) : error: Value out of range, ".half 1e10,1.5|1"
  exit 3
.byte 1.5e10,1+*2
  msg p.s(2) : error: Value out of range, ".byte 1.5e10,1+*2"
  exit 3
.byte 1,2,3,256,4+*2,5
  msg p.s(2) : error: Value out of range, ".byte 1,2,3,256,4+*2,5"
  exit 3
.ascii "a";.byte 256,1+*2
  msg p.s(3) : error: Value out of range, ".byte 256,1+*2"
  exit 3
.byte 1;b .
  exit 0
  object 440
.byte 1;b .-4
  exit 0
  object 436
.byte 1;bgezal $3,.-4
  exit 0
  object 436
.byte 1;bgezal $3,.
  exit 0
  object 440
.byte 1;bal .
  exit 0
  object 440
.byte 1;j .
  exit 0
  object 480
.byte 1;jal .
  exit 0
  object 480
.byte 1;la $2,.
  exit 0
  object 492
.byte 1;addiu $2,$3,.
  exit 0
  object 496
.byte 1;lw $2,.
  exit 0
  object 492
.byte 1;beq $2,$3,.
  exit 0
  object 440
.byte 1;bnez $2,.
  exit 0
  object 440
.half 1;b .
  exit 0
  object 440
.byte 1,2,3;b .
  exit 0
  object 440
.byte 1;x=.;b x
  exit 0
  object 456
.byte 1;b .+0
  exit 0
  object 440
.byte 1;.set reorder;b .
  exit 0
  object 444
.byte 1;.set reorder;bgezal $3,.
  exit 0
  object 444
.asciiz "\101";bgezal $3,.-4
  exit 0
  object 436
.asciiz "\101";.size x,4;bgezal $3,.-4
  exit 0
  object 452
.byte 1;x=.+0;b x
  exit 0
  object 456
.byte 3;x=.;nop;b x
  exit 0
  object 456
.byte 2;x=.;nop;b x
  exit 0
  object 456
.byte 1;x=.;beq $2,$3,x
  exit 0
  object 456
.byte 1;x=.;bal x
  exit 0
  object 456
.byte 1;x=.;bnez $2,x
  exit 0
  object 456
.byte 1;x=.;blt $2,$3,x
  exit 0
  object 456
.half 1;x=.;b x
  exit 0
  object 456
