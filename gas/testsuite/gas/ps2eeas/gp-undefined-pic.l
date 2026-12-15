.lcomm x,4;la $2,x;x=y
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;.globl y
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'y'
  exit 3
.lcomm x,4;la $2,x;x=y;.extern y
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;.extern y,4
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;.weak y
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;.comm y,4
  exit 0
  object 556
.lcomm x,8;la $2,x+4;x=y
  exit 0
  object 568
.lcomm x,8;la $2,x+4;x=y;.globl y
  exit 0
  object 568
.lcomm x,4;lw $2,x;x=y
  exit 0
  object 556
.lcomm x,4;lw $2,x;x=y;.globl y
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'y'
  exit 3
.lcomm x,4;sw $2,x;x=y;.globl y
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'y'
  exit 3
.lcomm x,4;la $2,x;x=y;.globl y;y:
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;y=z
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;y=z;.globl z
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'z'
  exit 3
.extern x,4;la $2,x
  exit 0
  object 492
.extern x,8;la $2,x+4
  exit 0
  object 504
.lcomm x,4;la $2,x;.globl x
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;.weak y;.type y,@object
  exit 0
  object 556
.lcomm x,4;la $2,x;x=y;y=x
  msg Second pass... patching
  msg p.s(3) : error: Expression is self-referencing. In infinite loop.
  exit 3
.lcomm x,4;la $2,x;la $3,x;x=y;.globl y
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'y'
  msg p.s(4) : error: Undefined local label 'y'
  exit 3
.lcomm x,4;la $2,x;x=y;.globl y;.globl y
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'y'
  exit 3
.sdata;x:;.word 0;.text;la $2,x;x=y;.globl y
  msg Second pass... patching
  msg p.s(6) : error: Undefined local label 'y'
  exit 3
.lcomm x,4;la $2,x;.globl y;x=y
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'y'
  exit 3
.lcomm x,4;.globl y;la $2,x;x=y
  msg Second pass... patching
  msg p.s(4) : error: Undefined local label 'y'
  exit 3
.extern x,4;la $2,x;x=y;.globl y
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'y'
  exit 3
.gpword 3
  msg p.s(2) : error: .gpword not implemented, ".gpword 3"
  exit 3
.gpword
  msg p.s(2) : error: .gpword not implemented, ".gpword"
  exit 3
.gpword 1,2
  msg p.s(2) : error: .gpword not implemented, ".gpword 1,2"
  exit 3
.gpword y+
  msg p.s(2) : error: .gpword not implemented, ".gpword y+"
  exit 3
.gpword x junk
  msg p.s(2) : error: .gpword not implemented, ".gpword x junk"
  exit 3
x: .gpword 3
  msg p.s(2) : error: .gpword not implemented, "x: .gpword 3"
  exit 3
.data;.gpword 3
  msg p.s(3) : error: .gpword not implemented, ".gpword 3"
  exit 3
b 1f;.gpword 3;1:
  msg p.s(3) : error: .gpword not implemented, ".gpword 3"
  exit 3
.set nomacro;.gpword 3
  msg p.s(3) : error: .gpword not implemented, ".gpword 3"
  exit 3
.lcomm x,4;.gpword x;x=3
  msg p.s(3) : error: .gpword not implemented, ".gpword x"
  exit 3
.byte 1;.gpword 3;.word 1
  msg p.s(3) : error: .gpword not implemented, ".gpword 3"
  exit 3
.cpload $25
  msg p.s(2) : error: .cpload not implemented, ".cpload $25"
  exit 3
.cprestore 4
  msg p.s(2) : error: .cprestore not implemented, ".cprestore 4"
  exit 3
.cpadd $2
  msg p.s(2) : error: .cpadd not implemented, ".cpadd $2"
  exit 3
.cplocal $2
  msg p.s(2) : error: Unrecognised opcode ".cplocal", ".cplocal $2"
  exit 3
.gpword "a"
  msg p.s(2) : error: .gpword not implemented, ".gpword "a""
  exit 3
.GPWORD 3
  msg p.s(2) : error: .gpword not implemented, ".gpword 3"
  exit 3
