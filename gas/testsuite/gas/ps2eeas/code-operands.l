break 0xfffff
  exit 0
  object 420
break -1
  msg p.s(2) : error: Value out of range, "break -1"
  exit 3
break 0x100000
  msg p.s(2) : error: Illegal operand value, "break 0x100000"
  exit 3
break 1,1023
  exit 0
  object 420
break 1,1024
  exit 0
  object 420
break 1,0xfffff
  exit 0
  object 420
break 1,0x100000
  msg p.s(2) : error: Illegal operand value, "break 1,0x100000"
  exit 3
break 1,-1
  msg p.s(2) : error: Value out of range, "break 1,-1"
  exit 3
break 1024,1
  msg p.s(2) : error: Illegal operand value, "break 1024,1"
  exit 3
break -1,1
  msg p.s(2) : error: Value out of range, "break -1,1"
  exit 3
break x
  msg p.s(2) : error: Operand must be a constant, "break x"
  exit 3
break x,1
  msg p.s(2) : error: Operand must be a constant, "break x,1"
  exit 3
break 1,x
  msg p.s(2) : error: Operand must be a constant, "break 1,x"
  exit 3
syscall 0xfffff
  exit 0
  object 420
syscall 0x100000
  msg p.s(2) : error: Illegal operand value, "syscall 0x100000"
  exit 3
syscall -1
  msg p.s(2) : error: Value out of range, "syscall -1"
  exit 3
syscall x
  msg p.s(2) : error: Operand must be a constant, "syscall x"
  exit 3
teq $2,$3,1023
  exit 0
  object 420
teq $2,$3,0x400
  msg p.s(2) : error: Illegal operand value, "teq $2,$3,0x400"
  exit 3
tge $2,$3,-1
  msg p.s(2) : error: Value out of range, "tge $2,$3,-1"
  exit 3
tgeu $2,$3,x
  msg p.s(2) : error: Code must be a constant, "tgeu $2,$3,x"
  exit 3
cache 31,0($2)
  exit 0
  object 420
cache 32,0($2)
  msg p.s(2) : error: Illegal operand value, "cache 32,0($2)"
  exit 3
cache -1,0($2)
  msg p.s(2) : error: Value out of range, "cache -1,0($2)"
  exit 3
cache x,0($2)
  msg p.s(2) : error: Operand must be a constant, "cache x,0($2)"
  exit 3
