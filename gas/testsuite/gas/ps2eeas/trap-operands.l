teq $2,x
  exit 0
  object 460
teq $2,0x10000
  exit 0
  object 440
teq $2,y
  exit 0
  object 440
teq $2,0x8000
  exit 0
  object 440
teq $1,x
  msg p.s(4) : warning: Use of AT register, "teq $1,x"
  exit 0
  object 460
teq $2, x
  exit 0
  object 460
tne $2,x
  exit 0
  object 460
tne $2,0x10000
  exit 0
  object 440
tne $2,y
  exit 0
  object 440
tne $2,0x8000
  exit 0
  object 440
tne $1,x
  msg p.s(4) : warning: Use of AT register, "tne $1,x"
  exit 0
  object 460
tne $2, x
  exit 0
  object 460
tge $2,x
  exit 0
  object 460
tge $2,0x10000
  exit 0
  object 440
tge $2,y
  exit 0
  object 440
tge $2,0x8000
  exit 0
  object 440
tge $1,x
  msg p.s(4) : warning: Use of AT register, "tge $1,x"
  exit 0
  object 460
tge $2, x
  exit 0
  object 460
tgeu $2,x
  exit 0
  object 460
tgeu $2,0x10000
  exit 0
  object 440
tgeu $2,y
  exit 0
  object 440
tgeu $2,0x8000
  exit 0
  object 440
tgeu $1,x
  msg p.s(4) : warning: Use of AT register, "tgeu $1,x"
  exit 0
  object 460
tgeu $2, x
  exit 0
  object 460
tlt $2,x
  exit 0
  object 460
tlt $2,0x10000
  exit 0
  object 440
tlt $2,y
  exit 0
  object 440
tlt $2,0x8000
  exit 0
  object 440
tlt $1,x
  msg p.s(4) : warning: Use of AT register, "tlt $1,x"
  exit 0
  object 460
tlt $2, x
  exit 0
  object 460
tltu $2,x
  exit 0
  object 460
tltu $2,0x10000
  exit 0
  object 440
tltu $2,y
  exit 0
  object 440
tltu $2,0x8000
  exit 0
  object 440
tltu $1,x
  msg p.s(4) : warning: Use of AT register, "tltu $1,x"
  exit 0
  object 460
tltu $2, x
  exit 0
  object 460
teqi $2,x
  exit 0
  object 460
teqi $2,0x10000
  exit 0
  object 440
teqi $2,y
  exit 0
  object 440
teqi $2,4,5
  exit 0
  object 440
teqi $2,4($3)
  msg p.s(4) : error: Illegal addressing mode, "teqi $2,4($3)"
  exit 3
teqi $2, x
  exit 0
  object 460
tnei $2,x
  exit 0
  object 460
tnei $2,0x10000
  exit 0
  object 440
tnei $2,y
  exit 0
  object 440
tnei $2,4,5
  exit 0
  object 440
tnei $2,4($3)
  msg p.s(4) : error: Illegal addressing mode, "tnei $2,4($3)"
  exit 3
tnei $2, x
  exit 0
  object 460
tgei $2,x
  exit 0
  object 460
tgei $2,0x10000
  exit 0
  object 440
tgei $2,y
  exit 0
  object 440
tgei $2,4,5
  exit 0
  object 440
tgei $2,4($3)
  msg p.s(4) : error: Illegal addressing mode, "tgei $2,4($3)"
  exit 3
tgei $2, x
  exit 0
  object 460
tgeiu $2,x
  exit 0
  object 460
tgeiu $2,0x10000
  exit 0
  object 440
tgeiu $2,y
  exit 0
  object 440
tgeiu $2,4,5
  exit 0
  object 440
tgeiu $2,4($3)
  msg p.s(4) : error: Illegal addressing mode, "tgeiu $2,4($3)"
  exit 3
tgeiu $2, x
  exit 0
  object 460
tlti $2,x
  exit 0
  object 460
tlti $2,0x10000
  exit 0
  object 440
tlti $2,y
  exit 0
  object 440
tlti $2,4,5
  exit 0
  object 440
tlti $2,4($3)
  msg p.s(4) : error: Illegal addressing mode, "tlti $2,4($3)"
  exit 3
tlti $2, x
  exit 0
  object 460
tltiu $2,x
  exit 0
  object 460
tltiu $2,0x10000
  exit 0
  object 440
tltiu $2,y
  exit 0
  object 440
tltiu $2,4,5
  exit 0
  object 440
tltiu $2,4($3)
  msg p.s(4) : error: Illegal addressing mode, "tltiu $2,4($3)"
  exit 3
tltiu $2, x
  exit 0
  object 460
