.extern y,0;lw $2,y
  exit 0
  object 504
.extern y,-1;lw $2,y
  exit 0
  object 504
.extern y,0x80000000;lw $2,y
  exit 0
  object 504
.extern y,0x7fffffff;lw $2,y
  exit 0
  object 504
.extern y,8;lw $2,y
  exit 0
  object 504
.extern y,9;lw $2,y
  exit 0
  object 504
.extern y,0;lw $2,y;y=4
  msg Second pass... patching
  msg p.s(3) : warning: Patching high word with zero, would a 16 bit instruction be better here ?
  exit 0
  object 424
.extern y,0;lw $2,y;.data;y:
  msg p.s(5) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 504
.extern y,0;lw $2,y;.sbss;y:
  exit 0
  object 504
.extern y,0;lw $2,y;.comm y,4
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,4"
  exit 0
  object 504
.extern y,0;lw $2,y;.comm y,16
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,16"
  exit 0
  object 504
.extern y,0;lw $2,y+4;y:
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 504
.extern y,-1;lw $2,y;.comm y,4
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,4"
  exit 0
  object 504
.extern y,0;la $2,y
  exit 0
  object 504
.extern y,-1;la $2,y
  exit 0
  object 504
.extern y,0;sw $2,y
  exit 0
  object 504
.extern y,0;lw $2,y;.extern y,4
  exit 0
  object 504
.extern y;lw $2,y;y:
  exit 0
  object 504
.extern y;lw $2,y
  exit 0
  object 504
.extern y,4;lw $2,y;.bss;y:
  exit 0
  object 504
.extern y,4;lw $2,y;.comm y,16
  exit 0
  object 504
.extern y,9;lw $2,y;.sbss;y:
  msg p.s(5) : warning: Symbol y previously assumed to be in section .bss, "y:"
  exit 0
  object 504
.extern y,9;lw $2,y;.comm y,4
  exit 0
  object 504
.extern y,0;.word y
  exit 0
  object 492
.extern y,-1;.word y
  exit 0
  object 492
.extern y,0;.comm y,4;.comm y,16
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,4"
  exit 0
  object 368
.extern y,9;.comm y,16;.comm y,4
  exit 0
  object 368
.extern y,0;.comm y,16 x
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,16 x"
  msg p.s(3) : error: Unexpected text at end of line, ".comm y,16 x"
  exit 3
.extern y,0;.comm y,16,8 x
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,16,8 x"
  msg p.s(3) : error: Unexpected text at end of line, ".comm y,16,8 x"
  exit 3
.extern y,0;.comm y,16,3
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,16,3"
  exit 0
  object 368
.extern y,0;.lcomm y,16 x
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".lcomm y,16 x"
  msg p.s(3) : error: Unexpected text at end of line, ".lcomm y,16 x"
  exit 3
.extern y,0;.lcomm y,16,8
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".lcomm y,16,8"
  exit 0
  object 432
.extern y,0;.lcomm y,16,3
  msg p.s(3) : error: Alignment boundary (3) must be a power of 2, ".lcomm y,16,3"
  exit 3
.extern y,0x100000004;lw $2,y
  exit 0
  object 504
.extern y,0x100000004;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, "y:"
  exit 0
  object 368
.extern y,0x10000000c;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, "y:"
  exit 0
  object 368
.extern y,0xffffffff;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;.comm y,-1
  exit 0
  object 368
.extern y,9;.comm y,-1
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, ".comm y,-1"
  exit 0
  object 368
.extern y,9;.lcomm y,-1
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, ".lcomm y,-1"
  exit 0
  object 432
.extern y,9;.comm y,0x80000000
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, ".comm y,0x80000000"
  exit 0
  object 368
.extern y,9;.lcomm y,0x80000000
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, ".lcomm y,0x80000000"
  exit 0
  object 432
.extern y,4;.comm y,0x100000010
  exit 0
  object 368
.extern y,0;.comm y,8
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,8"
  exit 0
  object 368
.extern y,0;.comm y,9
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".comm y,9"
  exit 0
  object 368
.extern y,0;.lcomm y,8
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".lcomm y,8"
  exit 0
  object 432
.extern y,0;.lcomm y,9
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, ".lcomm y,9"
  exit 0
  object 432
.extern y,4;.extern y,9;y:
  msg p.s(4) : warning: Symbol y previously assumed to be in section .bss, "y:"
  exit 0
  object 368
.extern y,4 ;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, "y:"
  exit 0
  object 368
.extern y,4 x;y:
  msg p.s(2) : error: Unexpected text at end of line, ".extern y,4 x"
  msg p.s(3) : warning: Symbol y previously assumed to be in section .bss, "y:"
  exit 3
.extern y,x;y:
  msg p.s(2) : error: Constant integer expression required, ".extern y,x"
  exit 3
.extern y,4;.extern y,x;y:
  msg p.s(3) : error: Constant integer expression required, ".extern y,x"
  msg p.s(4) : warning: Symbol y previously assumed to be in section .bss, "y:"
  exit 3
.extern y,;y:
  msg p.s(2) : error: Unexpected end of line in expression, ".extern y,"
  exit 3
.extern y,4;.weak y;.comm y,16
  exit 0
  object 368
.extern y,4;.globl y;.comm y,16
  exit 0
  object 368
.extern y,4;.comm y,16;.extern y,4
  exit 0
  object 368
.extern y,0;.globl y;.data;y:
  msg p.s(5) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;.sdata;y=.;y:
  msg p.s(5) : error: Label y multiply defined, "y:"
  exit 3
.extern y,0;x=y;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.extern y,0;y=x;x:
  exit 0
  object 368
.extern y,4;lw $2,y;.comm y,4
  exit 0
  object 504
.extern y,9;lw $2,y;.comm y,16
  exit 0
  object 504
.extern y,0;.extern z,9;la $2,y;la $3,z;.word y,z
  exit 0
  object 572
.extern y,0;.rdata;y:
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;.text;.sbss;.text;y:
  msg p.s(6) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;1:;y=1b
  exit 0
  object 352
.extern y,0;lw $2,y
  exit 0
  object 492
.extern y,-1;lw $2,y
  exit 0
  object 492
.extern y,0x80000000;lw $2,y
  exit 0
  object 492
.extern y,0x7fffffff;lw $2,y
  exit 0
  object 504
.extern y,8;lw $2,y
  exit 0
  object 492
.extern y,9;lw $2,y
  exit 0
  object 492
.extern y,0;lw $2,y;y=4
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.extern y,0;lw $2,y;.data;y:
  msg p.s(5) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 492
.extern y,0;lw $2,y;.sbss;y:
  exit 0
  object 492
.extern y,0;lw $2,y;.comm y,4
  exit 0
  object 492
.extern y,0;lw $2,y;.comm y,16
  exit 0
  object 492
.extern y,0;lw $2,y+4;y:
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 504
.extern y,-1;lw $2,y;.comm y,4
  exit 0
  object 492
.extern y,0;la $2,y
  exit 0
  object 492
.extern y,-1;la $2,y
  exit 0
  object 492
.extern y,0;sw $2,y
  exit 0
  object 492
.extern y,0;lw $2,y;.extern y,4
  exit 0
  object 492
.extern y;lw $2,y;y:
  exit 0
  object 504
.extern y;lw $2,y
  exit 0
  object 504
.extern y,4;lw $2,y;.bss;y:
  msg p.s(5) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 492
.extern y,4;lw $2,y;.comm y,16
  exit 0
  object 492
.extern y,9;lw $2,y;.sbss;y:
  exit 0
  object 492
.extern y,9;lw $2,y;.comm y,4
  exit 0
  object 492
.extern y,0;.word y
  exit 0
  object 492
.extern y,-1;.word y
  exit 0
  object 492
.extern y,0;.comm y,4;.comm y,16
  exit 0
  object 368
.extern y,9;.comm y,16;.comm y,4
  exit 0
  object 368
.extern y,0;.comm y,16 x
  msg p.s(3) : error: Unexpected text at end of line, ".comm y,16 x"
  exit 3
.extern y,0;.comm y,16,8 x
  msg p.s(3) : error: Unexpected text at end of line, ".comm y,16,8 x"
  exit 3
.extern y,0;.comm y,16,3
  exit 0
  object 368
.extern y,0;.lcomm y,16 x
  msg p.s(3) : error: Unexpected text at end of line, ".lcomm y,16 x"
  exit 3
.extern y,0;.lcomm y,16,8
  exit 0
  object 432
.extern y,0;.lcomm y,16,3
  msg p.s(3) : error: Alignment boundary (3) must be a power of 2, ".lcomm y,16,3"
  exit 3
.extern y,0x100000004;lw $2,y
  exit 0
  object 492
.extern y,0x100000004;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0x10000000c;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0xffffffff;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;.comm y,-1
  exit 0
  object 368
.extern y,9;.comm y,-1
  exit 0
  object 368
.extern y,9;.lcomm y,-1
  exit 0
  object 432
.extern y,9;.comm y,0x80000000
  exit 0
  object 368
.extern y,9;.lcomm y,0x80000000
  exit 0
  object 432
.extern y,4;.comm y,0x100000010
  exit 0
  object 368
.extern y,0;.comm y,8
  exit 0
  object 368
.extern y,0;.comm y,9
  exit 0
  object 368
.extern y,0;.lcomm y,8
  exit 0
  object 432
.extern y,0;.lcomm y,9
  exit 0
  object 432
.extern y,4;.extern y,9;y:
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,4 ;y:
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,4 x;y:
  msg p.s(2) : error: Unexpected text at end of line, ".extern y,4 x"
  msg p.s(3) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 3
.extern y,x;y:
  msg p.s(2) : error: Constant integer expression required, ".extern y,x"
  exit 3
.extern y,4;.extern y,x;y:
  msg p.s(3) : error: Constant integer expression required, ".extern y,x"
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 3
.extern y,;y:
  msg p.s(2) : error: Unexpected end of line in expression, ".extern y,"
  exit 3
.extern y,4;.weak y;.comm y,16
  exit 0
  object 368
.extern y,4;.globl y;.comm y,16
  exit 0
  object 368
.extern y,4;.comm y,16;.extern y,4
  exit 0
  object 368
.extern y,0;.globl y;.data;y:
  msg p.s(5) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;.sdata;y=.;y:
  msg p.s(5) : error: Label y multiply defined, "y:"
  exit 3
.extern y,0;x=y;x:
  msg p.s(4) : error: Label x multiply defined, "x:"
  exit 3
.extern y,0;y=x;x:
  exit 0
  object 368
.extern y,4;lw $2,y;.comm y,4
  exit 0
  object 492
.extern y,9;lw $2,y;.comm y,16
  exit 0
  object 492
.extern y,0;.extern z,9;la $2,y;la $3,z;.word y,z
  exit 0
  object 548
.extern y,0;.rdata;y:
  msg p.s(4) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;.text;.sbss;.text;y:
  msg p.s(6) : warning: Symbol y previously assumed to be in section .sbss, "y:"
  exit 0
  object 368
.extern y,0;1:;y=1b
  exit 0
  object 352
