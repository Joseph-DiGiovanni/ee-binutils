_f:;nop;f=_f;jal f
  exit 0
  object 500
_f:;nop;.globl f;f=_f;jal f
  exit 0
  object 500
_f:;nop;.weak f;f=_f;jal f
  exit 0
  object 500
_f:;nop;.weak f;f=_f
  exit 0
  object 436
_f:;nop;f=_f
  exit 0
  object 436
_f:;nop;f=_f;.word f
  exit 0
  object 496
_f:;nop;f=_f+4;.word f
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "f"
  exit 3
_f:;nop;f=_f+4
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "f"
  exit 3
f=_f;jal f
  exit 0
  object 496
f=_f;.globl f;jal f
  exit 0
  object 496
f=_f
  exit 0
  object 368
nop;x=.;.word x
  exit 0
  object 496
nop;x=.
  exit 0
  object 436
nop;x=.+4;.word x
  exit 0
  object 496
_f:;nop;f=_f;g=f;jal g
  exit 0
  object 500
_f:;nop;.set f,_f;jal f
  msg p.s(4) : error: Unrecognised option in .set directive, ".set f,_f"
  exit 3
_f:;nop;.equ f,_f;jal f
  exit 0
  object 500
.data;$L1:;.word 0;f=$L1;.word f
  exit 0
  object 480
_f:;nop;f=_f;b f
  exit 0
  object 456
_f:;nop;f=_f;lui $2,%hi(f);addiu $2,$2,%lo(f)
  exit 0
  object 508
x=5;.word x
  exit 0
  object 420
x=5;.globl x;.word x
  exit 0
  object 436
