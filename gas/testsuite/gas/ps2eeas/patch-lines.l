bar = z + %lo(.)
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "bar"
  exit 3
nop;bar = z + %lo(.)
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "bar"
  exit 3
bgezl $15,0x100;bar = z + %lo(.)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "bar"
  exit 3
beq $2,$3,0x100;bar = z + %lo(.)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "bar"
  exit 3
b 0x100;bar = z + %lo(.)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "bar"
  exit 3
b 0x100;nop;bar = z + %lo(.)
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "bar"
  exit 3
bar = z + %lo(.);nop
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "bar"
  exit 3
bar = z + %lo(.);b 0x100
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "bar"
  exit 3
bar = z + %lo(.);b 0x100;nop
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "bar"
  exit 3
x=y>='\n';blezl $25,0x100;.set noat
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';blezl $25,0x100
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';blezl $25,0x100;nop
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';nop;nop
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';b 0x100;nop;nop
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';nop;b 0x100;nop
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';b x;nop
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';b y;nop
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';j 0x100;nop
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';beq $2,$3,0x100
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';b 0x104
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
x=y>='\n';.word 1;b 0x100;.word 2
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
.dword 7 << .+33 - foo;L1 = foo<<!'ab';.ascii "x","y"
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
L1 = foo<<!'ab';nop
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "L1"
  exit 3
.word 1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "L1"
  exit 3
.dword 1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "L1"
  exit 3
.dword 7 << .+33 - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword 7 << foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword 7 - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word 7 - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word foo;L1 = foo<<!'ab';nop
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword 7 << . - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword . - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword 1 << foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword 7 << .;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword .+33 - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word 7 << .+33 - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word .+33 - foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word .-foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word foo-.;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word 7<<(.-foo);L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word 7<<.;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word .;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.word .+1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.half .-foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.byte .-foo;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "L1"
  exit 3
.dword 7 << .+33 - foo
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b:;.word .-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(10) : error: Failed to evaluate "L1"
  exit 3
b:;.half .-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(10) : error: Failed to evaluate "L1"
  exit 3
b:;.dword .-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(10) : error: Failed to evaluate "L1"
  exit 3
b:;.word .-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half .-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword .-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word .-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half .-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword .-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word .-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half .-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword .-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word .-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half .-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword .-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word b-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(10) : error: Failed to evaluate "L1"
  exit 3
b:;.half b-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(10) : error: Failed to evaluate "L1"
  exit 3
b:;.dword b-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(10) : error: Failed to evaluate "L1"
  exit 3
b:;.word b-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half b-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword b-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word b-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half b-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword b-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word b-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half b-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword b-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word b-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half b-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword b-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word a-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half a-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword a-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word a-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half a-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword a-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word a-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half a-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword a-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word a-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half a-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword a-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word a-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half a-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword a-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word u-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half u-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword u-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word u-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half u-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword u-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word u-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half u-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword u-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word u-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half u-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword u-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word u-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half u-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword u-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word k-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half k-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword k-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word k-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half k-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword k-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word k-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half k-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword k-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word k-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half k-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword k-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word k-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half k-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword k-d;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word d-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half d-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword d-.;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word d-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half d-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword d-b;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word d-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half d-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword d-a;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word d-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half d-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword d-u;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.word d-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.half d-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
b:;.dword d-k;a:;.data;d:;.text;k=1;L1 = foo<<!'ab'
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "L1"
  exit 3
.byte L1 >> 'ab'*-0x8000,63 > 31*1f;x:;.equ x,!y;L1 = 1e10*'a' ^ 32 & 0x100000000
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.byte L1 >> 2;L1 = 1e10*'a' ^ 32 & 0x100000000
  exit 0
  object 420
.byte L1 >> 2;L1 = 1e10*'a' ^ 32
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.byte L1 >> 2;L1 = 1e10
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.byte L1 >> 2;L1 = 1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.byte L1 >> 2;L1 = 1e10 & 1
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1e10 & 1"
  exit 3
.byte L1;L1 = 1e10 & 1
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1e10 & 1"
  exit 3
.word L1;L1 = 1e10 ^ 32
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1e10 ^ 32"
  exit 3
.word L1;L1 = 1.5 ^ 32
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1.5 ^ 32"
  exit 3
.word L1;L1 = 1.5 & 1
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1.5 & 1"
  exit 3
.word L1;L1 = 1.5 | 1
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1.5 | 1"
  exit 3
.word L1;L1 = 1.5 << 1
  msg p.s(3) : error: Can only shift integer values, "L1 = 1.5 << 1"
  exit 3
.word L1;L1 = 1.5 % 1
  msg p.s(3) : error: Can't use remainder operator with floating point operands, "L1 = 1.5 % 1"
  exit 3
.word L1 >> 2;L1 = 1.5 & 1
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1.5 & 1"
  exit 3
.byte L1 >> 2;x:;.equ x,!y;L1 = 1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.byte L1 >> 2;.equ x,!y;L1 = 1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.byte L1;x:;.equ x,!y;L1 = 1.5
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "x"
  exit 3
.word 1;x:;.equ x,!y
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "x"
  exit 3
x:;.equ x,!y
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=!y
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "x"
  exit 3
.word L1;L1=1.5&1;x=!y
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1=1.5&1"
  exit 3
.word L1 >> 2;L1 = 1.5*0
  exit 0
  object 420
.word (1.5*0) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 0*1.5
  exit 0
  object 420
.word (0*1.5) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1.5*0.0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1.5*0.0) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (1.5*0.0) >> 2"
  exit 3
.word L1 >> 2;L1 = 0.0*1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (0.0*1.5) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (0.0*1.5) >> 2"
  exit 3
.word L1 >> 2;L1 = 0.0*3
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (0.0*3) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (0.0*3) >> 2"
  exit 3
.word L1 >> 2;L1 = 3*0.0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (3*0.0) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (3*0.0) >> 2"
  exit 3
.word L1 >> 2;L1 = 1.5*(1-1)
  exit 0
  object 420
.word (1.5*(1-1)) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 0*1e10
  exit 0
  object 420
.word (0*1e10) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1e10*0
  exit 0
  object 420
.word (1e10*0) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = -1.5*0
  exit 0
  object 420
.word (-1.5*0) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1.5*-0
  exit 0
  object 420
.word (1.5*-0) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 0.0*0.0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (0.0*0.0) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (0.0*0.0) >> 2"
  exit 3
.word L1 >> 2;L1 = 0.0*0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (0.0*0) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (0.0*0) >> 2"
  exit 3
.word L1 >> 2;L1 = 0*0.0
  exit 0
  object 420
.word (0*0.0) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1.5*0+1
  exit 0
  object 420
.word (1.5*0+1) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1.5/1
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1.5/1) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (1.5/1) >> 2"
  exit 3
.word L1 >> 2;L1 = 1.5*1
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1.5*1) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (1.5*1) >> 2"
  exit 3
.word L1 >> 2;L1 = 1*1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1*1.5) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (1*1.5) >> 2"
  exit 3
.word L1 >> 2;L1 = 1.0*3
  exit 0
  object 420
.word (1.0*3) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 3*1.0
  exit 0
  object 420
.word (3*1.0) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1.5*0x100000000*0
  exit 0
  object 420
.word (1.5*0x100000000*0) >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1.5-1.5
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1.5-1.5) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (1.5-1.5) >> 2"
  exit 3
.word L1 >> 2;L1 = 0.0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (0.0) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (0.0) >> 2"
  exit 3
.word L1 >> 2;L1 = 1.5*0x10000000000000000
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word (1.5*0x10000000000000000) >> 2
  msg p.s(2) : error: Can only shift integer values, ".word (1.5*0x10000000000000000) >> 2"
  exit 3
.dword 1e10*'a' ^ 32 & 0x100000000
  exit 0
  object 428
.dword 1e10*'a' ^ 32
  exit 0
  object 428
.dword 1e10*'a'
  exit 0
  object 428
.dword L1;L1 = 1e10*'a' ^ 32 & 0x100000000
  exit 0
  object 428
.dword L1;L1 = 1e10*'a' ^ 32
  exit 0
  object 428
.dword L1;L1 = 1e10*'a'
  exit 0
  object 428
.dword L1;L1 = 1.5 & 0x100000000
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1.5 & 0x100000000"
  exit 3
.dword L1;L1 = 2 * 1.5 & 0x100000000
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 2 * 1.5 & 0x100000000"
  exit 3
.dword L1;L1 = 1e10*97 & 0x100000000
  exit 0
  object 428
.dword L1;L1 = 1e10*97 ^ 32 & 0x100000000
  exit 0
  object 428
.dword L1;L1 = 1e10*2 ^ 32 & 0x100000000
  exit 0
  object 428
.dword L1;L1 = 1e10 ^ 32 & 0x100000000
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 1e10 ^ 32 & 0x100000000"
  exit 3
.dword L1;L1 = 1e10*2 ^ 32
  exit 0
  object 428
.dword L1;L1 = 1e10*2 & 0x100000000
  exit 0
  object 428
.dword L1;L1 = 1e10*2 & 1
  exit 0
  object 428
.dword L1;L1 = 3*1.5 & 1
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 3*1.5 & 1"
  exit 3
.word L1;L1 = 3*1.5 & 1
  msg p.s(3) : error: Cannot perform bitwise operation on a floating point value, "L1 = 3*1.5 & 1"
  exit 3
.dword 3*1.5 & 1
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".dword 3*1.5 & 1"
  exit 3
.dword 3*1.5 ^ 1
  msg p.s(2) : error: Cannot perform bitwise operation on a floating point value, ".dword 3*1.5 ^ 1"
  exit 3
.dword 1.5*3 & 1
  exit 0
  object 428
.word L1 >> 2;L1 = 1e10*2 & 1
  exit 0
  object 420
.word (1e10*2 & 1) >> 2
  exit 0
  object 420
L1 = 1e10*2 & 1;.word L1 >> 2
  exit 0
  object 420
.word L1 >> 2;L1 = 1e10*2 & 0x100000000
  exit 0
  object 420
.word L1 >> 2;L1 = 1e10*2 | 0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word L1 >> 2;L1 = 1e10*2 ^ 0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word L1 >> 2;L1 = 1e10*2 + 0
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word L1 >> 2;L1 = 1e10*2
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word L1 << 2;L1 = 1e10*2 & 1
  exit 0
  object 420
.word L1 + 2;L1 = 1e10*2 & 1
  exit 0
  object 420
.word L1 | 2;L1 = 1e10*2 & 1
  exit 0
  object 420
.word L1 % 2;L1 = 1e10*2 & 1
  exit 0
  object 420
.word 2 >> L1;L1 = 1e10*2 & 1
  exit 0
  object 420
.float L1;L1 = 1e10*2 & 1
  exit 0
  object 420
.word L1 >> 2;L1 = 1.5*3 & 1
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
.word L1 >> 2;L1 = 1e10*2 < 1
  exit 0
  object 420
.word L1 >> 2;L1 = (1e10*2) / 3
  msg Second pass... patching
  msg p.s(2) : error: Can only shift integer values
  exit 3
