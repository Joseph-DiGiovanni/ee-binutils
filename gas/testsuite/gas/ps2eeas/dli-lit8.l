dli $2,r
  exit 0
  object 620
dli $2,r+4
  exit 0
  object 620
.set nomacro;dli $2,r
  exit 0
  object 620
.set nomacro;dli $2,r+4
  exit 0
  object 620
.set nomacro;dli $2,4
  exit 0
  object 420
.set nomacro;dli $2,0x12345
  msg p.s(3) : error: Macro expansion is disabled, "dli $2,0x12345"
  exit 3
.set nomacro;dli $2,%hi(r)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;dli $2,r-r
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;.set noat;dli $2,r
  exit 0
  object 620
.set nomacro;dli $3,r;dli $4,r
  exit 0
  object 652
.set nomacro;dla $2,r
  msg p.s(3) : error: Macro expansion is disabled, "dla $2,r"
  exit 3
dla $2,r
  exit 0
  object 620
dla $2,r+0x10000
  exit 0
  object 620
dla $2,r($3)
  exit 0
  object 508
dla $2,4
  exit 0
  object 420
dla $2,%lo(r)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dla $2,r-r
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dli $2,%lo(r)
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
dli $2,r;.data;r:
  exit 0
  object 620
.data;r:;.text;dla $2,r
  exit 0
  object 620
.data;.word 1;r:;.text;dli $2,r
  exit 0
  object 692
.sdata;r:;.text;dli $2,r
  exit 0
  object 620
.set noreorder;dli $2,r;nop
  exit 0
  object 628
dli $2,r;lw $3,0($2)
  exit 0
  object 628
