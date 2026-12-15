li.d $f4,1.0
  exit 0
  object 424
li.d $f4,0.0
  exit 0
  object 420
li.d $f4,0.1
  exit 0
  object 564
.set noat;li.d $f4,0.1
  msg p.s(3) : error: Assembler does not have AT register available, "li.d"
  exit 3
