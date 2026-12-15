.section .lit4;.word 1
  exit 0
  object 420
.section .lit4,"a";.word 1;.byte 2
  exit 0
  object 424
.section .lit8,"aw";.word 1
  exit 0
  object 428
.section .lit8;x: .word 1;.text;lw $2,x
  exit 0
  object 564
.section .lit4;x: .word 1;.text;la $2,x
  exit 0
  object 560
.section .lit4,"",@progbits
  exit 0
  object 416
.section .foo,"a"
  exit 0
  object 416
.section .data
  exit 0
  object 416
.section .lit4;.word 2;.section .lit8;.word 1;.sdata;.word 3;.data;.word 4;.rodata;.word 5;.bss;.space 4;.sbss;.space 4;.text;nop;.section .foo,"aw";.word 6
  exit 0
  object 944
