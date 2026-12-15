qmtc2 x,$vf1;1:
  exit 0
  object 436
qmfc2 x,$vf1;1:
  exit 0
  object 436
ctc2 x,$vi1;1:
  exit 0
  object 436
cfc2 x,$vi1;1:
  exit 0
  object 436
qmtc2.i x,$vf1;1:
  exit 0
  object 436
qmfc2.ni x,$vf1;1:
  exit 0
  object 436
mtc1 x,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 x,$f0"
  exit 3
ctc1 x,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 x,$31"
  exit 3
addu x,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu x,$3,$4"
  exit 3
addu $2,x,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,x,$4"
  exit 3
addu $2,$3,x;1:
  exit 0
  object 508
lw x,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw x,0($3)"
  exit 3
lw $2,0(x);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0(x)"
  exit 3
qmtc2 5,$vf1;1:
  exit 0
  object 420
qmfc2 5,$vf1;1:
  exit 0
  object 420
ctc2 5,$vi1;1:
  exit 0
  object 420
cfc2 5,$vi1;1:
  exit 0
  object 420
qmtc2.i 5,$vf1;1:
  exit 0
  object 420
qmfc2.ni 5,$vf1;1:
  exit 0
  object 420
mtc1 5,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 5,$f0"
  exit 3
ctc1 5,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 5,$31"
  exit 3
addu 5,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu 5,$3,$4"
  exit 3
addu $2,5,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,5,$4"
  exit 3
addu $2,$3,5;1:
  exit 0
  object 420
lw 5,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw 5,0($3)"
  exit 3
lw $2,0(5);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0(5)"
  exit 3
qmtc2 $f1,$vf1;1:
  exit 0
  object 420
qmfc2 $f1,$vf1;1:
  exit 0
  object 420
ctc2 $f1,$vi1;1:
  exit 0
  object 420
cfc2 $f1,$vi1;1:
  exit 0
  object 420
qmtc2.i $f1,$vf1;1:
  exit 0
  object 420
qmfc2.ni $f1,$vf1;1:
  exit 0
  object 420
mtc1 $f1,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $f1,$f0"
  exit 3
ctc1 $f1,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 $f1,$31"
  exit 3
addu $f1,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $f1,$3,$4"
  exit 3
addu $2,$f1,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$f1,$4"
  exit 3
addu $2,$3,$f1;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$3,$f1"
  exit 3
lw $f1,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw $f1,0($3)"
  exit 3
lw $2,0($f1);1:
  msg p.s(2) : error: Illegal base register specified, "lw $2,0($f1)"
  exit 3
qmtc2 $f31,$vf1;1:
  exit 0
  object 420
qmfc2 $f31,$vf1;1:
  exit 0
  object 420
ctc2 $f31,$vi1;1:
  exit 0
  object 420
cfc2 $f31,$vi1;1:
  exit 0
  object 420
qmtc2.i $f31,$vf1;1:
  exit 0
  object 420
qmfc2.ni $f31,$vf1;1:
  exit 0
  object 420
mtc1 $f31,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $f31,$f0"
  exit 3
ctc1 $f31,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 $f31,$31"
  exit 3
addu $f31,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $f31,$3,$4"
  exit 3
addu $2,$f31,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$f31,$4"
  exit 3
addu $2,$3,$f31;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$3,$f31"
  exit 3
lw $f31,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw $f31,0($3)"
  exit 3
lw $2,0($f31);1:
  msg p.s(2) : error: Illegal base register specified, "lw $2,0($f31)"
  exit 3
qmtc2 $vf1,$vf1;1:
  exit 0
  object 440
qmfc2 $vf1,$vf1;1:
  exit 0
  object 440
ctc2 $vf1,$vi1;1:
  exit 0
  object 440
cfc2 $vf1,$vi1;1:
  exit 0
  object 440
qmtc2.i $vf1,$vf1;1:
  exit 0
  object 440
qmfc2.ni $vf1,$vf1;1:
  exit 0
  object 440
mtc1 $vf1,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $vf1,$f0"
  exit 3
ctc1 $vf1,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 $vf1,$31"
  exit 3
addu $vf1,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $vf1,$3,$4"
  exit 3
addu $2,$vf1,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$vf1,$4"
  exit 3
addu $2,$3,$vf1;1:
  exit 0
  object 512
lw $vf1,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw $vf1,0($3)"
  exit 3
lw $2,0($vf1);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0($vf1)"
  exit 3
qmtc2 $vi1,$vf1;1:
  exit 0
  object 440
qmfc2 $vi1,$vf1;1:
  exit 0
  object 440
ctc2 $vi1,$vi1;1:
  exit 0
  object 440
cfc2 $vi1,$vi1;1:
  exit 0
  object 440
qmtc2.i $vi1,$vf1;1:
  exit 0
  object 440
qmfc2.ni $vi1,$vf1;1:
  exit 0
  object 440
mtc1 $vi1,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $vi1,$f0"
  exit 3
ctc1 $vi1,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 $vi1,$31"
  exit 3
addu $vi1,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $vi1,$3,$4"
  exit 3
addu $2,$vi1,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$vi1,$4"
  exit 3
addu $2,$3,$vi1;1:
  exit 0
  object 512
lw $vi1,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw $vi1,0($3)"
  exit 3
lw $2,0($vi1);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0($vi1)"
  exit 3
qmtc2 1f,$vf1;1:
  exit 0
  object 420
qmfc2 1f,$vf1;1:
  exit 0
  object 420
ctc2 1f,$vi1;1:
  exit 0
  object 420
cfc2 1f,$vi1;1:
  exit 0
  object 420
qmtc2.i 1f,$vf1;1:
  exit 0
  object 420
qmfc2.ni 1f,$vf1;1:
  exit 0
  object 420
mtc1 1f,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 1f,$f0"
  exit 3
ctc1 1f,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 1f,$31"
  exit 3
addu 1f,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu 1f,$3,$4"
  exit 3
addu $2,1f,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,1f,$4"
  exit 3
addu $2,$3,1f;1:
  exit 0
  object 492
lw 1f,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw 1f,0($3)"
  exit 3
lw $2,0(1f);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0(1f)"
  exit 3
qmtc2 $fcc0,$vf1;1:
  exit 0
  object 440
qmfc2 $fcc0,$vf1;1:
  exit 0
  object 440
ctc2 $fcc0,$vi1;1:
  exit 0
  object 440
cfc2 $fcc0,$vi1;1:
  exit 0
  object 440
qmtc2.i $fcc0,$vf1;1:
  exit 0
  object 440
qmfc2.ni $fcc0,$vf1;1:
  exit 0
  object 440
mtc1 $fcc0,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $fcc0,$f0"
  exit 3
ctc1 $fcc0,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 $fcc0,$31"
  exit 3
addu $fcc0,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $fcc0,$3,$4"
  exit 3
addu $2,$fcc0,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$fcc0,$4"
  exit 3
addu $2,$3,$fcc0;1:
  exit 0
  object 512
lw $fcc0,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw $fcc0,0($3)"
  exit 3
lw $2,0($fcc0);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0($fcc0)"
  exit 3
qmtc2 x+4,$vf1;1:
  exit 0
  object 436
qmfc2 x+4,$vf1;1:
  exit 0
  object 436
ctc2 x+4,$vi1;1:
  exit 0
  object 436
cfc2 x+4,$vi1;1:
  exit 0
  object 436
qmtc2.i x+4,$vf1;1:
  exit 0
  object 436
qmfc2.ni x+4,$vf1;1:
  exit 0
  object 436
mtc1 x+4,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 x+4,$f0"
  exit 3
ctc1 x+4,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 x+4,$31"
  exit 3
addu x+4,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu x+4,$3,$4"
  exit 3
addu $2,x+4,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,x+4,$4"
  exit 3
addu $2,$3,x+4;1:
  exit 0
  object 508
lw x+4,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw x+4,0($3)"
  exit 3
lw $2,0(x+4);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0(x+4)"
  exit 3
qmtc2 -1,$vf1;1:
  exit 0
  object 420
qmfc2 -1,$vf1;1:
  exit 0
  object 420
ctc2 -1,$vi1;1:
  exit 0
  object 420
cfc2 -1,$vi1;1:
  exit 0
  object 420
qmtc2.i -1,$vf1;1:
  exit 0
  object 420
qmfc2.ni -1,$vf1;1:
  exit 0
  object 420
mtc1 -1,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 -1,$f0"
  exit 3
ctc1 -1,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 -1,$31"
  exit 3
addu -1,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu -1,$3,$4"
  exit 3
addu $2,-1,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,-1,$4"
  exit 3
addu $2,$3,-1;1:
  exit 0
  object 420
lw -1,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw -1,0($3)"
  exit 3
lw $2,0(-1);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0(-1)"
  exit 3
qmtc2 $f32,$vf1;1:
  exit 0
  object 440
qmfc2 $f32,$vf1;1:
  exit 0
  object 440
ctc2 $f32,$vi1;1:
  exit 0
  object 440
cfc2 $f32,$vi1;1:
  exit 0
  object 440
qmtc2.i $f32,$vf1;1:
  exit 0
  object 440
qmfc2.ni $f32,$vf1;1:
  exit 0
  object 440
mtc1 $f32,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 $f32,$f0"
  exit 3
ctc1 $f32,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 $f32,$31"
  exit 3
addu $f32,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $f32,$3,$4"
  exit 3
addu $2,$f32,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,$f32,$4"
  exit 3
addu $2,$3,$f32;1:
  exit 0
  object 512
lw $f32,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw $f32,0($3)"
  exit 3
lw $2,0($f32);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0($f32)"
  exit 3
qmtc2 ACC,$vf1;1:
  exit 0
  object 440
qmfc2 ACC,$vf1;1:
  exit 0
  object 440
ctc2 ACC,$vi1;1:
  exit 0
  object 440
cfc2 ACC,$vi1;1:
  exit 0
  object 440
qmtc2.i ACC,$vf1;1:
  exit 0
  object 440
qmfc2.ni ACC,$vf1;1:
  exit 0
  object 440
mtc1 ACC,$f0;1:
  msg p.s(2) : error: Illegal addressing mode, "mtc1 ACC,$f0"
  exit 3
ctc1 ACC,$31;1:
  msg p.s(2) : error: Illegal addressing mode, "ctc1 ACC,$31"
  exit 3
addu ACC,$3,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu ACC,$3,$4"
  exit 3
addu $2,ACC,$4;1:
  msg p.s(2) : error: Illegal addressing mode, "addu $2,ACC,$4"
  exit 3
addu $2,$3,ACC;1:
  exit 0
  object 512
lw ACC,0($3);1:
  msg p.s(2) : error: Illegal addressing mode, "lw ACC,0($3)"
  exit 3
lw $2,0(ACC);1:
  msg p.s(2) : error: Error in base register specification, "lw $2,0(ACC)"
  exit 3
qmtc2 $fp,$vf1;1:
  exit 0
  object 420
qmfc2 $fp,$vf1;1:
  exit 0
  object 420
ctc2 $fp,$vi1;1:
  exit 0
  object 420
cfc2 $fp,$vi1;1:
  exit 0
  object 420
qmtc2.i $fp,$vf1;1:
  exit 0
  object 420
qmfc2.ni $fp,$vf1;1:
  exit 0
  object 420
mtc1 $fp,$f0;1:
  exit 0
  object 420
ctc1 $fp,$31;1:
  exit 0
  object 420
addu $fp,$3,$4;1:
  exit 0
  object 420
addu $2,$fp,$4;1:
  exit 0
  object 420
addu $2,$3,$fp;1:
  exit 0
  object 420
lw $fp,0($3);1:
  exit 0
  object 420
lw $2,0($fp);1:
  exit 0
  object 420
