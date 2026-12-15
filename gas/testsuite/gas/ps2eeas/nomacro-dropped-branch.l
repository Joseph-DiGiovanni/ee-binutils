nop;blah: bc2f blah;nop;bc2fl blah;nop;bc2t blah;nop;bc2tl blah;nop
  msg p.s(5) : error: Macro expansion is disabled, "blah: bc2f blah"
  msg p.s(7) : error: Macro expansion is disabled, "bc2fl blah"
  msg p.s(9) : error: Macro expansion is disabled, "bc2t blah"
  msg p.s(11) : error: Macro expansion is disabled, "bc2tl blah"
  exit 3
blah: bc2f blah;nop;bc2fl blah;nop;bc2t blah;nop;bc2tl blah;nop
  exit 0
  object 488
nop;blah: bc2f blah;nop;nop;nop;nop;bc2fl blah;nop
  msg p.s(5) : error: Macro expansion is disabled, "blah: bc2f blah"
  msg p.s(10) : error: Macro expansion is disabled, "bc2fl blah"
  exit 3
nop;blah: bc2f blah;nop;nop;nop;nop;nop;bc2fl blah;nop
  msg p.s(5) : error: Macro expansion is disabled, "blah: bc2f blah"
  exit 3
nop;blah: bgez $2,blah;nop;bgez $3,blah;nop
  msg p.s(5) : error: Macro expansion is disabled, "blah: bgez $2,blah"
  msg p.s(7) : error: Macro expansion is disabled, "bgez $3,blah"
  exit 3
nop;blah: nop;bgez $2,blah;nop;.set macro;bgez $3,blah;nop
  msg p.s(6) : error: Macro expansion is disabled, "bgez $2,blah"
  exit 3
