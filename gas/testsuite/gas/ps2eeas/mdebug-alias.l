.stabs "a",36,0,0,u1;.stabs "b",36,0,0,u2
  msg Second pass... patching
  msg p.s(4) : error: Could not calculate value for stab record
  exit 3
L: nop;.stabs "a",36,0,0,L+4;.stabs "b",36,0,0,u2
  msg Second pass... patching
  msg p.s(5) : error: Could not calculate value for stab record
  exit 3
.stabs "b",36,0,0,u2;L: nop;.stabs "a",36,0,0,L+4
  msg Second pass... patching
  msg p.s(5) : error: Could not calculate value for stab record
  exit 3
X = L;L: nop;.stabs "e",38,0,0,X;nop;nop
  msg Second pass... patching
  msg p.s(8) : error: Symbol X, set to another symbol, cannot be written to .mdebug
  exit 3
X = L;L: nop
  msg Second pass... patching
  msg p.s(5) : error: Symbol X, set to another symbol, cannot be written to .mdebug
  exit 3
.weak f;f = _f;_f: nop
  msg Second pass... patching
  msg p.s(6) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
f = _f;_f: nop;jal f;nop
  msg Second pass... patching
  msg p.s(5) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
.globl f;f = _f;_f: nop
  msg Second pass... patching
  msg p.s(6) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
.weak f;f = _f;_f: nop;jal f;.data;.word 0;.word _f;.text;nop
  msg Second pass... patching
  msg p.s(9) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
.weak f;f = _f;_f: nop;.data;.word _f;.text;jal _f;nop
  msg Second pass... patching
  msg p.s(7) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
.weak f;f = _f;_f: nop;.data;.word _f;.word 1;.text;nop
  msg Second pass... patching
  msg p.s(7) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
f = _f;_f: nop;jal _f;b _f;nop;nop
  msg Second pass... patching
  msg p.s(6) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
f = _f;_f: nop;jal _f;.word _f-g;g: nop;nop
  msg Second pass... patching
  msg p.s(6) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
f = _f;_f: nop;jal _f;.data;.word 0;.sdata;.word _f;.rdata;.word _f;nop;nop
  msg Second pass... patching
  msg p.s(9) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
f = _f;_f: nop;jal _f;lw $2,%lo(_f)($3);nop
  msg Second pass... patching
  msg p.s(6) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
f = _f;.section .foo;.word _f;.text;_f: nop;jal _f;nop
  msg Second pass... patching
  msg p.s(5) : error: Symbol f, set to another symbol, cannot be written to .mdebug
  exit 3
