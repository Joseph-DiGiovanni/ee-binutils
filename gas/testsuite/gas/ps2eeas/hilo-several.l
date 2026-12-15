lui $2,%hi(g);lui $3,%hi(g);lui $4,%hi(g);lw $2,%lo(g)($2);lw $3,%lo(g)($3)
  exit 0
  object 540
lui $2,%hi(g);lui $3,%hi(g);lw $2,%lo(g)($2)
  exit 0
  object 516
lw $2,%lo(g)($2);lui $2,%hi(g);lui $3,%hi(g)
  exit 0
  object 516
lui $2,%hi(g);jal x;lui $3,%hi(g);jal y;lw $2,%lo(g)($2)
  exit 0
  object 584
lui $2,%hi(g);jal x;lui $3,%hi(g);jal y;lw $2,%lo(g)($2);jal z;lw $2,%lo(g)($2)
  exit 0
  object 632
lui $2,%hi(g);jal x;lw $2,%lo(g)($2);lui $3,%hi(g);jal y;lui $3,%hi(g)
  exit 0
  object 596
lw $2,%lo(g)($2);jal x;lw $2,%lo(g)($2);lui $3,%hi(g);jal y;lui $3,%hi(g);jal y;lui $3,%hi(g)
  exit 0
  object 624
lui $2,%hi(g+4);lw $2,%lo(g)($2);lui $2,%hi(g)
  msg Second pass... patching
  msg p.s(4) : error: Could not pair all HI relocs with LOs
  exit 3
lui $2,%hi(g);lw $2,%lo(g+4)($2)
  msg Second pass... patching
  msg p.s(3) : error: Could not pair all HI relocs with LOs
  exit 3
lui $2,%hi(g);lui $3,%hi(h);jal x;lw $2,%lo(h)($2);lw $2,%lo(g)($2)
  exit 0
  object 580
