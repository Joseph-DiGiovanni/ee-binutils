.frame $f31,8,$31;.end f
  msg p.s(4) : error: Illegal frame register specified, ".frame $f31,8,$31"
  exit 3
.frame $sp,8,$f31;.end f
  msg p.s(4) : error: Illegal return register specified, ".frame $sp,8,$f31"
  exit 3
.frame $f32,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $f32,8,$31"
  exit 3
.frame $sp,8,$f32;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$f32"
  exit 3
.frame $fcc0,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $fcc0,8,$31"
  exit 3
.frame $sp,8,$fcc0;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$fcc0"
  exit 3
.frame $f,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $f,8,$31"
  exit 3
.frame $sp,8,$f;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$f"
  exit 3
.frame $fx,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $fx,8,$31"
  exit 3
.frame $sp,8,$fx;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$fx"
  exit 3
.frame $F0,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $F0,8,$31"
  exit 3
.frame $sp,8,$F0;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$F0"
  exit 3
.frame $vi1,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $vi1,8,$31"
  exit 3
.frame $sp,8,$vi1;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$vi1"
  exit 3
.frame $f01,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $f01,8,$31"
  exit 3
.frame $sp,8,$f01;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$f01"
  exit 3
.frame -1,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame -1,8,$31"
  exit 3
.frame $sp,8,-1;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,-1"
  exit 3
.frame (,8,$31;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame (,8,$31"
  exit 3
.frame $sp,8,(;.end f
  msg p.s(4) : error: Unexpected end of line in expression, ".frame $sp,8,("
  exit 3
.frame ),8,$31;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame ),8,$31"
  exit 3
.frame $sp,8,);.end f
  msg p.s(4) : error: Syntax error in expression, ".frame $sp,8,)"
  exit 3
.frame +,8,$31;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame +,8,$31"
  exit 3
.frame $sp,8,+;.end f
  msg p.s(4) : error: Unexpected end of line in expression, ".frame $sp,8,+"
  exit 3
.frame ~,8,$31;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame ~,8,$31"
  exit 3
.frame $sp,8,~;.end f
  msg p.s(4) : error: Unexpected end of line in expression, ".frame $sp,8,~"
  exit 3
.frame 'a',8,$31;.end f
  msg p.s(4) : error: Register required, ".frame 'a',8,$31"
  exit 3
.frame $sp,8,'a';.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,'a'"
  exit 3
.frame "a",8,$31;.end f
  msg p.s(4) : error: Register required, ".frame "a",8,$31"
  exit 3
.frame $sp,8,"a";.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,"a""
  exit 3
.frame :,8,$31;.end f
  msg p.s(4) : error: Unexpected text at end of line, ".frame :,8,$31"
  exit 3
.frame $sp,8,:;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame $sp,8,:"
  exit 3
.frame #,8,$31;.end f
  msg p.s(4) : error: Unexpected end of line in expression, ".frame"
  exit 3
.frame $sp,8,#;.end f
  msg p.s(4) : error: Unexpected end of line in expression, ".frame $sp,8,"
  exit 3
.frame /,8,$31;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame /,8,$31"
  exit 3
.frame $sp,8,/;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame $sp,8,/"
  exit 3
.frame $,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $,8,$31"
  exit 3
.frame $sp,8,$;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$"
  exit 3
.frame $$,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $$,8,$31"
  exit 3
.frame $sp,8,$$;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$$"
  exit 3
.frame $-1,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $-1,8,$31"
  exit 3
.frame $sp,8,$-1;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$-1"
  exit 3
.frame .,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame .,8,$31"
  exit 3
.frame $sp,8,.;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,."
  exit 3
.frame $f0x,8,$31;.end f
  msg p.s(4) : error: Register required, ".frame $f0x,8,$31"
  exit 3
.frame $sp,8,$f0x;.end f
  msg p.s(4) : error: Register required, ".frame $sp,8,$f0x"
  exit 3
.frame $f0 ,8,$31;.end f
  msg p.s(4) : error: Illegal frame register specified, ".frame $f0 ,8,$31"
  exit 3
.frame $sp,8,$f0 ;.end f
  msg p.s(4) : error: Illegal return register specified, ".frame $sp,8,$f0"
  exit 3
.frame \$f0,8,8,$31;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame \$f0,8,8,$31"
  exit 3
.frame $sp,8,\$f0,8;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame $sp,8,\$f0,8"
  exit 3
.frame $sp,,$31;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame $sp,,$31"
  exit 3
.frame $sp,8,,;.end f
  msg p.s(4) : error: Syntax error in expression, ".frame $sp,8,,"
  exit 3
.frame $sp 8,$31;.end f
  msg p.s(4) : error: Missing / misplaced comma, ".frame $sp 8,$31"
  exit 3
