b 2f;j -0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j -0x8000"
  exit 3
.set nomacro;b 2f;j -0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j -0x8000"
  exit 3
b 2f;j -100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j -100"
  exit 3
.set nomacro;b 2f;j -100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j -100"
  exit 3
b 2f;j -8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j -8"
  exit 3
.set nomacro;b 2f;j -8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j -8"
  exit 3
b 2f;j -5;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "j -5"
  exit 3
.set nomacro;b 2f;j -5;2:
  msg p.s(4) : error: Macro expansion is disabled, "j -5"
  exit 3
b 2f;j -4;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "j -4"
  exit 3
.set nomacro;b 2f;j -4;2:
  msg p.s(4) : error: Macro expansion is disabled, "j -4"
  exit 3
b 2f;j -3;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "j -3"
  exit 3
.set nomacro;b 2f;j -3;2:
  msg p.s(4) : error: Macro expansion is disabled, "j -3"
  exit 3
b 2f;j -2;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "j -2"
  exit 3
.set nomacro;b 2f;j -2;2:
  msg p.s(4) : error: Macro expansion is disabled, "j -2"
  exit 3
b 2f;j -1;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "j -1"
  exit 3
.set nomacro;b 2f;j -1;2:
  msg p.s(4) : error: Macro expansion is disabled, "j -1"
  exit 3
b 2f;j 0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 0"
  exit 3
.set nomacro;b 2f;j 0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 0"
  exit 3
b 2f;j 1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 1"
  exit 3
.set nomacro;b 2f;j 1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 1"
  exit 3
b 2f;j 2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 2"
  exit 3
.set nomacro;b 2f;j 2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 2"
  exit 3
b 2f;j 3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 3"
  exit 3
.set nomacro;b 2f;j 3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 3"
  exit 3
b 2f;j 4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 4"
  exit 3
.set nomacro;b 2f;j 4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 4"
  exit 3
b 2f;j 8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 8"
  exit 3
.set nomacro;b 2f;j 8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 8"
  exit 3
b 2f;j 100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 100"
  exit 3
.set nomacro;b 2f;j 100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 100"
  exit 3
b 2f;j 0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 0x7ffc"
  exit 3
.set nomacro;b 2f;j 0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 0x7ffc"
  exit 3
b 2f;j 0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j 0x7fff"
  exit 3
.set nomacro;b 2f;j 0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j 0x7fff"
  exit 3
b 2f;jal -0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal -0x8000"
  exit 3
.set nomacro;b 2f;jal -0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal -0x8000"
  exit 3
b 2f;jal -100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal -100"
  exit 3
.set nomacro;b 2f;jal -100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal -100"
  exit 3
b 2f;jal -8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal -8"
  exit 3
.set nomacro;b 2f;jal -8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal -8"
  exit 3
b 2f;jal -5;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "jal -5"
  exit 3
.set nomacro;b 2f;jal -5;2:
  msg p.s(4) : error: Macro expansion is disabled, "jal -5"
  exit 3
b 2f;jal -4;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "jal -4"
  exit 3
.set nomacro;b 2f;jal -4;2:
  msg p.s(4) : error: Macro expansion is disabled, "jal -4"
  exit 3
b 2f;jal -3;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "jal -3"
  exit 3
.set nomacro;b 2f;jal -3;2:
  msg p.s(4) : error: Macro expansion is disabled, "jal -3"
  exit 3
b 2f;jal -2;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "jal -2"
  exit 3
.set nomacro;b 2f;jal -2;2:
  msg p.s(4) : error: Macro expansion is disabled, "jal -2"
  exit 3
b 2f;jal -1;2:
  msg p.s(3) : error: Macro expansion not allowed in a delay slot, "jal -1"
  exit 3
.set nomacro;b 2f;jal -1;2:
  msg p.s(4) : error: Macro expansion is disabled, "jal -1"
  exit 3
b 2f;jal 0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 0"
  exit 3
.set nomacro;b 2f;jal 0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 0"
  exit 3
b 2f;jal 1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 1"
  exit 3
.set nomacro;b 2f;jal 1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 1"
  exit 3
b 2f;jal 2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 2"
  exit 3
.set nomacro;b 2f;jal 2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 2"
  exit 3
b 2f;jal 3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 3"
  exit 3
.set nomacro;b 2f;jal 3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 3"
  exit 3
b 2f;jal 4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 4"
  exit 3
.set nomacro;b 2f;jal 4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 4"
  exit 3
b 2f;jal 8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 8"
  exit 3
.set nomacro;b 2f;jal 8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 8"
  exit 3
b 2f;jal 100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 100"
  exit 3
.set nomacro;b 2f;jal 100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 100"
  exit 3
b 2f;jal 0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 0x7ffc"
  exit 3
.set nomacro;b 2f;jal 0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 0x7ffc"
  exit 3
b 2f;jal 0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal 0x7fff"
  exit 3
.set nomacro;b 2f;jal 0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "jal 0x7fff"
  exit 3
b 2f;b -0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -0x8000"
  exit 3
.set nomacro;b 2f;b -0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -0x8000"
  exit 3
b 2f;b -100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -100"
  exit 3
.set nomacro;b 2f;b -100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -100"
  exit 3
b 2f;b -8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -8"
  exit 3
.set nomacro;b 2f;b -8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -8"
  exit 3
b 2f;b -5;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -5"
  exit 3
.set nomacro;b 2f;b -5;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -5"
  exit 3
b 2f;b -4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -4"
  exit 3
.set nomacro;b 2f;b -4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -4"
  exit 3
b 2f;b -3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -3"
  exit 3
.set nomacro;b 2f;b -3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -3"
  exit 3
b 2f;b -2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -2"
  exit 3
.set nomacro;b 2f;b -2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -2"
  exit 3
b 2f;b -1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b -1"
  exit 3
.set nomacro;b 2f;b -1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b -1"
  exit 3
b 2f;b 0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 0"
  exit 3
.set nomacro;b 2f;b 0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 0"
  exit 3
b 2f;b 1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 1"
  exit 3
.set nomacro;b 2f;b 1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 1"
  exit 3
b 2f;b 2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 2"
  exit 3
.set nomacro;b 2f;b 2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 2"
  exit 3
b 2f;b 3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 3"
  exit 3
.set nomacro;b 2f;b 3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 3"
  exit 3
b 2f;b 4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 4"
  exit 3
.set nomacro;b 2f;b 4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 4"
  exit 3
b 2f;b 8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 8"
  exit 3
.set nomacro;b 2f;b 8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 8"
  exit 3
b 2f;b 100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 100"
  exit 3
.set nomacro;b 2f;b 100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 100"
  exit 3
b 2f;b 0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 0x7ffc"
  exit 3
.set nomacro;b 2f;b 0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 0x7ffc"
  exit 3
b 2f;b 0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 0x7fff"
  exit 3
.set nomacro;b 2f;b 0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "b 0x7fff"
  exit 3
b 2f;bal -0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -0x8000"
  exit 3
.set nomacro;b 2f;bal -0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -0x8000"
  exit 3
b 2f;bal -100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -100"
  exit 3
.set nomacro;b 2f;bal -100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -100"
  exit 3
b 2f;bal -8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -8"
  exit 3
.set nomacro;b 2f;bal -8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -8"
  exit 3
b 2f;bal -5;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -5"
  exit 3
.set nomacro;b 2f;bal -5;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -5"
  exit 3
b 2f;bal -4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -4"
  exit 3
.set nomacro;b 2f;bal -4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -4"
  exit 3
b 2f;bal -3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -3"
  exit 3
.set nomacro;b 2f;bal -3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -3"
  exit 3
b 2f;bal -2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -2"
  exit 3
.set nomacro;b 2f;bal -2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -2"
  exit 3
b 2f;bal -1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal -1"
  exit 3
.set nomacro;b 2f;bal -1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal -1"
  exit 3
b 2f;bal 0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 0"
  exit 3
.set nomacro;b 2f;bal 0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 0"
  exit 3
b 2f;bal 1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 1"
  exit 3
.set nomacro;b 2f;bal 1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 1"
  exit 3
b 2f;bal 2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 2"
  exit 3
.set nomacro;b 2f;bal 2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 2"
  exit 3
b 2f;bal 3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 3"
  exit 3
.set nomacro;b 2f;bal 3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 3"
  exit 3
b 2f;bal 4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 4"
  exit 3
.set nomacro;b 2f;bal 4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 4"
  exit 3
b 2f;bal 8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 8"
  exit 3
.set nomacro;b 2f;bal 8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 8"
  exit 3
b 2f;bal 100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 100"
  exit 3
.set nomacro;b 2f;bal 100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 100"
  exit 3
b 2f;bal 0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 0x7ffc"
  exit 3
.set nomacro;b 2f;bal 0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 0x7ffc"
  exit 3
b 2f;bal 0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bal 0x7fff"
  exit 3
.set nomacro;b 2f;bal 0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bal 0x7fff"
  exit 3
b 2f;beq $2,$3,-0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-0x8000"
  exit 3
.set nomacro;b 2f;beq $2,$3,-0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-0x8000"
  exit 3
b 2f;beq $2,$3,-100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-100"
  exit 3
.set nomacro;b 2f;beq $2,$3,-100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-100"
  exit 3
b 2f;beq $2,$3,-8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-8"
  exit 3
.set nomacro;b 2f;beq $2,$3,-8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-8"
  exit 3
b 2f;beq $2,$3,-5;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-5"
  exit 3
.set nomacro;b 2f;beq $2,$3,-5;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-5"
  exit 3
b 2f;beq $2,$3,-4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-4"
  exit 3
.set nomacro;b 2f;beq $2,$3,-4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-4"
  exit 3
b 2f;beq $2,$3,-3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-3"
  exit 3
.set nomacro;b 2f;beq $2,$3,-3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-3"
  exit 3
b 2f;beq $2,$3,-2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-2"
  exit 3
.set nomacro;b 2f;beq $2,$3,-2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-2"
  exit 3
b 2f;beq $2,$3,-1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-1"
  exit 3
.set nomacro;b 2f;beq $2,$3,-1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,-1"
  exit 3
b 2f;beq $2,$3,0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0"
  exit 3
.set nomacro;b 2f;beq $2,$3,0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0"
  exit 3
b 2f;beq $2,$3,1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,1"
  exit 3
.set nomacro;b 2f;beq $2,$3,1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,1"
  exit 3
b 2f;beq $2,$3,2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,2"
  exit 3
.set nomacro;b 2f;beq $2,$3,2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,2"
  exit 3
b 2f;beq $2,$3,3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,3"
  exit 3
.set nomacro;b 2f;beq $2,$3,3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,3"
  exit 3
b 2f;beq $2,$3,4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,4"
  exit 3
.set nomacro;b 2f;beq $2,$3,4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,4"
  exit 3
b 2f;beq $2,$3,8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,8"
  exit 3
.set nomacro;b 2f;beq $2,$3,8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,8"
  exit 3
b 2f;beq $2,$3,100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,100"
  exit 3
.set nomacro;b 2f;beq $2,$3,100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,100"
  exit 3
b 2f;beq $2,$3,0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0x7ffc"
  exit 3
.set nomacro;b 2f;beq $2,$3,0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0x7ffc"
  exit 3
b 2f;beq $2,$3,0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0x7fff"
  exit 3
.set nomacro;b 2f;beq $2,$3,0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "beq $2,$3,0x7fff"
  exit 3
b 2f;bnel $2,$3,-0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-0x8000"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-0x8000"
  exit 3
b 2f;bnel $2,$3,-100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-100"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-100"
  exit 3
b 2f;bnel $2,$3,-8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-8"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-8"
  exit 3
b 2f;bnel $2,$3,-5;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-5"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-5;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-5"
  exit 3
b 2f;bnel $2,$3,-4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-4"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-4"
  exit 3
b 2f;bnel $2,$3,-3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-3"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-3"
  exit 3
b 2f;bnel $2,$3,-2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-2"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-2"
  exit 3
b 2f;bnel $2,$3,-1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-1"
  exit 3
.set nomacro;b 2f;bnel $2,$3,-1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,-1"
  exit 3
b 2f;bnel $2,$3,0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,0"
  exit 3
.set nomacro;b 2f;bnel $2,$3,0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,0"
  exit 3
b 2f;bnel $2,$3,1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,1"
  exit 3
.set nomacro;b 2f;bnel $2,$3,1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,1"
  exit 3
b 2f;bnel $2,$3,2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,2"
  exit 3
.set nomacro;b 2f;bnel $2,$3,2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,2"
  exit 3
b 2f;bnel $2,$3,3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,3"
  exit 3
.set nomacro;b 2f;bnel $2,$3,3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,3"
  exit 3
b 2f;bnel $2,$3,4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,4"
  exit 3
.set nomacro;b 2f;bnel $2,$3,4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,4"
  exit 3
b 2f;bnel $2,$3,8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,8"
  exit 3
.set nomacro;b 2f;bnel $2,$3,8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,8"
  exit 3
b 2f;bnel $2,$3,100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,100"
  exit 3
.set nomacro;b 2f;bnel $2,$3,100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,100"
  exit 3
b 2f;bnel $2,$3,0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,0x7ffc"
  exit 3
.set nomacro;b 2f;bnel $2,$3,0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,0x7ffc"
  exit 3
b 2f;bnel $2,$3,0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,0x7fff"
  exit 3
.set nomacro;b 2f;bnel $2,$3,0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bnel $2,$3,0x7fff"
  exit 3
b 2f;bgez $2,-0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-0x8000"
  exit 3
.set nomacro;b 2f;bgez $2,-0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-0x8000"
  exit 3
b 2f;bgez $2,-100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-100"
  exit 3
.set nomacro;b 2f;bgez $2,-100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-100"
  exit 3
b 2f;bgez $2,-8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-8"
  exit 3
.set nomacro;b 2f;bgez $2,-8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-8"
  exit 3
b 2f;bgez $2,-5;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-5"
  exit 3
.set nomacro;b 2f;bgez $2,-5;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-5"
  exit 3
b 2f;bgez $2,-4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-4"
  exit 3
.set nomacro;b 2f;bgez $2,-4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-4"
  exit 3
b 2f;bgez $2,-3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-3"
  exit 3
.set nomacro;b 2f;bgez $2,-3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-3"
  exit 3
b 2f;bgez $2,-2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-2"
  exit 3
.set nomacro;b 2f;bgez $2,-2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-2"
  exit 3
b 2f;bgez $2,-1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,-1"
  exit 3
.set nomacro;b 2f;bgez $2,-1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,-1"
  exit 3
b 2f;bgez $2,0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,0"
  exit 3
.set nomacro;b 2f;bgez $2,0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,0"
  exit 3
b 2f;bgez $2,1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,1"
  exit 3
.set nomacro;b 2f;bgez $2,1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,1"
  exit 3
b 2f;bgez $2,2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,2"
  exit 3
.set nomacro;b 2f;bgez $2,2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,2"
  exit 3
b 2f;bgez $2,3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,3"
  exit 3
.set nomacro;b 2f;bgez $2,3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,3"
  exit 3
b 2f;bgez $2,4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,4"
  exit 3
.set nomacro;b 2f;bgez $2,4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,4"
  exit 3
b 2f;bgez $2,8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,8"
  exit 3
.set nomacro;b 2f;bgez $2,8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,8"
  exit 3
b 2f;bgez $2,100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,100"
  exit 3
.set nomacro;b 2f;bgez $2,100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,100"
  exit 3
b 2f;bgez $2,0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,0x7ffc"
  exit 3
.set nomacro;b 2f;bgez $2,0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,0x7ffc"
  exit 3
b 2f;bgez $2,0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bgez $2,0x7fff"
  exit 3
.set nomacro;b 2f;bgez $2,0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bgez $2,0x7fff"
  exit 3
b 2f;bc0f -0x8000;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -0x8000"
  exit 3
.set nomacro;b 2f;bc0f -0x8000;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -0x8000"
  exit 3
b 2f;bc0f -100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -100"
  exit 3
.set nomacro;b 2f;bc0f -100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -100"
  exit 3
b 2f;bc0f -8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -8"
  exit 3
.set nomacro;b 2f;bc0f -8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -8"
  exit 3
b 2f;bc0f -5;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -5"
  exit 3
.set nomacro;b 2f;bc0f -5;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -5"
  exit 3
b 2f;bc0f -4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -4"
  exit 3
.set nomacro;b 2f;bc0f -4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -4"
  exit 3
b 2f;bc0f -3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -3"
  exit 3
.set nomacro;b 2f;bc0f -3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -3"
  exit 3
b 2f;bc0f -2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -2"
  exit 3
.set nomacro;b 2f;bc0f -2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -2"
  exit 3
b 2f;bc0f -1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f -1"
  exit 3
.set nomacro;b 2f;bc0f -1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f -1"
  exit 3
b 2f;bc0f 0;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 0"
  exit 3
.set nomacro;b 2f;bc0f 0;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 0"
  exit 3
b 2f;bc0f 1;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 1"
  exit 3
.set nomacro;b 2f;bc0f 1;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 1"
  exit 3
b 2f;bc0f 2;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 2"
  exit 3
.set nomacro;b 2f;bc0f 2;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 2"
  exit 3
b 2f;bc0f 3;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 3"
  exit 3
.set nomacro;b 2f;bc0f 3;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 3"
  exit 3
b 2f;bc0f 4;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 4"
  exit 3
.set nomacro;b 2f;bc0f 4;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 4"
  exit 3
b 2f;bc0f 8;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 8"
  exit 3
.set nomacro;b 2f;bc0f 8;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 8"
  exit 3
b 2f;bc0f 100;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 100"
  exit 3
.set nomacro;b 2f;bc0f 100;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 100"
  exit 3
b 2f;bc0f 0x7ffc;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 0x7ffc"
  exit 3
.set nomacro;b 2f;bc0f 0x7ffc;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 0x7ffc"
  exit 3
b 2f;bc0f 0x7fff;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "bc0f 0x7fff"
  exit 3
.set nomacro;b 2f;bc0f 0x7fff;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "bc0f 0x7fff"
  exit 3
b 2f;j -6;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j -6"
  exit 3
b 2f;j -7;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "j -7"
  exit 3
b 2f;jal -6;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal -6"
  exit 3
b 2f;jal -7;2:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "jal -7"
  exit 3
.set nomacro;b 2f;j -6;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j -6"
  exit 3
.set nomacro;b 2f;j -7;2:
  msg p.s(4) : error: Instruction is not allowed in a delay slot, "j -7"
  exit 3
j -1
  exit 0
  object 436
j -5
  exit 0
  object 420
j -6
  exit 0
  object 420
j -7
  exit 0
  object 420
b -1
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b -5
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
b -6
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
jal 0x10000;b 1f;nop;1:
  msg p.s(2) : error: Value out of range, "jal 0x10000"
  exit 3
j 0x10000;b 1f;nop;1:
  msg p.s(2) : error: Value out of range, "j 0x10000"
  exit 3
jal -0x8001;b 1f;nop;1:
  msg p.s(2) : error: Value out of range, "jal -0x8001"
  exit 3
jal 0x10000;nop;1:
  msg p.s(2) : error: Value out of range, "jal 0x10000"
  exit 3
jal 0x10000
  msg p.s(2) : error: Value out of range, "jal 0x10000"
  exit 3
j 0x123456789
  msg p.s(2) : error: Value out of range, "j 0x123456789"
  exit 3
.set reorder;jal 0x10000;b 1f;1:
  msg p.s(3) : error: Value out of range, "jal 0x10000"
  exit 3
.set reorder;jal 0x10000;lw $2,0($3);addu $4,$2,$2
  msg p.s(3) : error: Value out of range, "jal 0x10000"
  exit 3
1:;jal 0x10000;b 1b
  msg p.s(3) : error: Value out of range, "jal 0x10000"
  exit 3
jal 0x8000;jal 4
  msg p.s(2) : error: Value out of range, "jal 0x8000"
  exit 3
jal 0x7fff;b 1f;nop;1:
  msg p.s(3) : error: Instruction is not allowed in a delay slot, "b 1f"
  exit 3
.set nomacro;jal 0x10000;b 1f;nop;1:
  msg p.s(3) : error: Value out of range, "jal 0x10000"
  exit 3
b 2f;jal 0x10000;2:
  msg p.s(3) : error: Value out of range, "jal 0x10000"
  exit 3
b 2f;j 0x10000;2:
  msg p.s(3) : error: Value out of range, "j 0x10000"
  exit 3
jal 1.5;nop
  msg p.s(2) : error: Operand out of range, "jal 1.5"
  exit 3
jal 1e10;nop
  msg p.s(2) : error: Value out of range, "jal 1e10"
  exit 3
x = +1e10;jal x,$3
  msg p.s(3) : error: Illegal addressing mode, "jal x,$3"
  exit 3
x = +1e10;jal x
  msg p.s(3) : error: Value out of range, "jal x"
  exit 3
x = 1.5;jal x
  msg p.s(3) : error: Operand out of range, "jal x"
  exit 3
jal 1.5
  msg p.s(2) : error: Operand out of range, "jal 1.5"
  exit 3
jal 1e10
  msg p.s(2) : error: Value out of range, "jal 1e10"
  exit 3
jal 1.5,$3
  msg p.s(2) : error: Illegal addressing mode, "jal 1.5,$3"
  exit 3
jal 1.5 x
  msg p.s(2) : error: Operand out of range, "jal 1.5 x"
  exit 3
jal 1.5 $3
  msg p.s(2) : error: Operand out of range, "jal 1.5 $3"
  exit 3
jal 1.5($3)
  msg p.s(2) : error: Illegal addressing mode, "jal 1.5($3)"
  exit 3
jal 1.5,
  msg p.s(2) : error: Unexpected end of line in expression, "jal 1.5,"
  exit 3
j 1.5,$3
  msg p.s(2) : error: Illegal addressing mode, "j 1.5,$3"
  exit 3
j 1.5
  msg p.s(2) : error: Operand out of range, "j 1.5"
  exit 3
j 1.5 x
  msg p.s(2) : error: Operand out of range, "j 1.5 x"
  exit 3
jal $31,1.5
  msg p.s(2) : error: Illegal addressing mode, "jal $31,1.5"
  exit 3
jal 1.5,1.5
  msg p.s(2) : error: Illegal addressing mode, "jal 1.5,1.5"
  exit 3
x=1.5;j x,$3
  msg p.s(3) : error: Illegal addressing mode, "j x,$3"
  exit 3
x=1.5;jal x+1,$3
  msg p.s(3) : error: Illegal addressing mode, "jal x+1,$3"
  exit 3
jal -1.5,$3
  msg p.s(2) : error: Illegal addressing mode, "jal -1.5,$3"
  exit 3
jal %hi(x),$3
  msg p.s(2) : error: Illegal addressing mode, "jal %hi(x),$3"
  exit 3
jal %hi(1.5),$3
  msg p.s(2) : error: Cannot perform operation on a floating point value, "jal %hi(1.5),$3"
  exit 3
jal %hi(1.5)
  msg p.s(2) : error: Cannot perform operation on a floating point value, "jal %hi(1.5)"
  exit 3
b 2f;jal 1.5,$3;2:
  msg p.s(3) : error: Illegal addressing mode, "jal 1.5,$3"
  exit 3
b 2f;jal 1.5;2:
  msg p.s(3) : error: Operand out of range, "jal 1.5"
  exit 3
.set nomacro;jal 1.5,$3
  msg p.s(3) : error: Illegal addressing mode, "jal 1.5,$3"
  exit 3
.set nomacro;jal 1.5
  msg p.s(3) : error: Operand out of range, "jal 1.5"
  exit 3
jalr 1.5,$3
  msg p.s(2) : error: Illegal addressing mode, "jalr 1.5,$3"
  exit 3
jal 1.5,$3,$4
  msg p.s(2) : error: Illegal addressing mode, "jal 1.5,$3,$4"
  exit 3
jal 1.5 , $3
  msg p.s(2) : error: Illegal addressing mode, "jal 1.5 , $3"
  exit 3
jal 32767.5
  msg p.s(2) : error: Operand out of range, "jal 32767.5"
  exit 3
jal 32768.5
  msg p.s(2) : error: Value out of range, "jal 32768.5"
  exit 3
jal -32768.5
  msg p.s(2) : error: Value out of range, "jal -32768.5"
  exit 3
jal -32769.5
  msg p.s(2) : error: Value out of range, "jal -32769.5"
  exit 3
jal 4.0
  msg p.s(2) : error: Operand out of range, "jal 4.0"
  exit 3
jal 1e5
  msg p.s(2) : error: Value out of range, "jal 1e5"
  exit 3
jal -1e10
  msg p.s(2) : error: Value out of range, "jal -1e10"
  exit 3
jal 1e10 x
  msg p.s(2) : error: Value out of range, "jal 1e10 x"
  exit 3
jal 1e10,$3
  msg p.s(2) : error: Illegal addressing mode, "jal 1e10,$3"
  exit 3
jal 0.0
  msg p.s(2) : error: Operand out of range, "jal 0.0"
  exit 3
jal 1e30
  msg p.s(2) : error: Value out of range, "jal 1e30"
  exit 3
j 4.0
  msg p.s(2) : error: Operand out of range, "j 4.0"
  exit 3
b 2f;jal 1e10;2:
  msg p.s(3) : error: Value out of range, "jal 1e10"
  exit 3
b 2f;jal 1.5 x;2:
  msg p.s(3) : error: Operand out of range, "jal 1.5 x"
  exit 3
jal 1.5;b 1f;nop;1:
  msg p.s(2) : error: Operand out of range, "jal 1.5"
  exit 3
jal 1e10;b 1f;nop;1:
  msg p.s(2) : error: Value out of range, "jal 1e10"
  exit 3
jal 0x10000 x;b 1f;nop;1:
  msg p.s(2) : error: Value out of range, "jal 0x10000 x"
  exit 3
jal 1.5 x;b 1f;nop;1:
  msg p.s(2) : error: Operand out of range, "jal 1.5 x"
  exit 3
x=-32768.5;jal x
  msg p.s(3) : error: Value out of range, "jal x"
  exit 3
x=1e10;jal x x
  msg p.s(3) : error: Value out of range, "jal x x"
  exit 3
