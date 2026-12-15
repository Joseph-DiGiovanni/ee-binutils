nop;blah: mtc1 $2,$f3;add.s $f3,$f3,$f4;nop;nop;nop;bgez $2,blah
  msg p.s(5) : error: Macro expansion is disabled, "add.s"
  msg p.s(9) : error: Macro expansion is disabled, "bgez $2,blah"
  exit 3
nop;blah: mtc1 $2,$f3;add.s $f3,$f3,$f4;nop;nop;bgez $2,blah
  msg p.s(5) : error: Macro expansion is disabled, "add.s"
  msg p.s(8) : error: Macro expansion is disabled, "bgez $2,blah"
  exit 3
nop;blah: mtc1 $2,$f3;add.s $f3,$f3,$f4;nop;nop;nop;nop;bgez $2,blah
  msg p.s(5) : error: Macro expansion is disabled, "add.s"
  exit 3
