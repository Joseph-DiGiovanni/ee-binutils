.word t;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=z+bar;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z;z=bar
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar-z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar*z;z=1
  exit 0
  object 496
.word t;t=bar+1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z;z=0
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;z=1;t=bar+z
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=a+z;z=1;a:
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=a+z;a:;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t+1;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar+z);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z+1;z=1
  exit 0
  object 496
.word t;t=z+1;z=bar
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=u;u=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
lw $2,t;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
la $2,t;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.half t;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.dword t;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word bar+z;z=1
  exit 0
  object 496
.word t;t=bar+z;z=1;.globl t
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z;z=1.5
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z;z=y;y=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=1b+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
t=bar+z;z=1;.word t
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "t"
  exit 3
z=1;t=bar+z;.word t
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "t"
  exit 3
.word t;t=x+z;x=1;z=1
  exit 0
  object 420
.word t;t=z+y;z=1;y=bar
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z-0;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z+0;z=1
  exit 0
  object 496
.word t;t=bar+(z+1);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar+1)+z;z=1
  exit 0
  object 496
.word t;t=bar+z*1;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z;z=1;.word t
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z-1;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar-z+1;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z+0.0;z=1
  exit 0
  object 496
.word t;t=bar+z+1.5;z=1
  exit 0
  object 496
.word t;t=-bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+-z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+$3
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar|z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+z;z=1;bar=2
  exit 0
  object 420
.word t;t=bar+z;z=1;bar:
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=a-b;a:;b:
  exit 0
  object 456
.word t;t=b-a;a:;nop;b:
  exit 0
  object 460
.word t;t=z-y;z=1;y=1
  exit 0
  object 420
li $2,t;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word 4;.word t;t=bar+z;z=1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+(z-1);z=2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(z+1)+bar;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar-(z+1);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+(1+z);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word bar+(z+1);z=1
  exit 0
  object 496
.word t;t=bar+(z+0);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+(z-0);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar+z)+(1);z=1
  exit 0
  object 496
.word t;t=(bar+1)+(z+1);z=1
  exit 0
  object 496
.word t;t=bar+(z+1)+1;z=1
  exit 0
  object 496
.word t;t=a+(z+1);z=1;a:
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=a+(z+1);a:;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+(z+1);z=bar
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(z+1)-bar;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+(z*2);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar+(z+1.5);z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar-(z-1);z=2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar-1)+z;z=2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar+1)-z;z=2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar+1)+z;z=2
  exit 0
  object 496
.word t;t=(bar-1)-z;z=2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=1+bar+z;z=1
  exit 0
  object 496
.word t;t=1+(bar+z);z=1
  exit 0
  object 496
.word t;t=(bar+z)+(w+1);z=1;w=1
  exit 0
  object 496
.word t;t=(bar+z)+(w);z=1;w=1
  exit 0
  object 496
.word t;t=(bar+z)+w;z=1;w=1
  exit 0
  object 496
.word t;t=bar+z+w;z=1;w=1
  exit 0
  object 496
.word t;t=(bar*1)+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(z+bar)+1;z=1
  exit 0
  object 496
.word t;t=(1+bar)+z;z=1
  exit 0
  object 496
.word t;t=(z+bar)+w;z=1;w=1
  exit 0
  object 496
.word t;t=(bar+z)-w;z=1;w=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar+1+1)+z;z=1
  exit 0
  object 496
.word t;t=(bar+(1))+z;z=1
  exit 0
  object 496
.word t;t=(+bar)+z;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=(bar+z)+(w-1);z=1;w=1
  exit 0
  object 496
.word t;t=(z+1)+(bar+1);z=1
  exit 0
  object 496
.word t;t=(z+w)+bar;z=1;w=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar*z;z=0
  exit 0
  object 440
.word t;t=z*bar;z=1
  exit 0
  object 496
.word t;t=z*bar;z=0
  exit 0
  object 440
.word t;t=bar/z;z=1
  exit 0
  object 496
.word t;t=bar*z+1;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t+1;t=bar*z;z=1
  exit 0
  object 496
.word t;t=bar*z;z=1;.globl t
  exit 0
  object 496
.word t;t=bar*z;z=2
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=a*z;z=1;a:
  exit 0
  object 492
.word t;t=bar*z;z=1.0
  exit 0
  object 496
.word t;t=bar*z;z=y;y=1
  exit 0
  object 496
t=bar*z;z=1;.word t
  exit 0
  object 496
.word t;t=(bar*z);z=1
  exit 0
  object 496
.word t;t=bar*z*z;z=1
  exit 0
  object 496
.word t;t=bar*z*1;z=1
  exit 0
  object 496
lw $2,t;t=bar*z;z=1
  exit 0
  object 508
la $2,t;t=bar*z;z=1
  exit 0
  object 508
.half t;t=bar*z;z=1
  exit 0
  object 496
.word t;t=bar*z;z=1;.word t
  exit 0
  object 508
.word t;t=u;u=bar*z;z=1
  exit 0
  object 496
.word t;t=bar*z-0;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
.word t;t=bar*z+0;z=1
  msg Second pass... patching
  msg p.s(2) : error: Failed to evaluate "t"
  exit 3
t=bar*z;z=1
  exit 0
  object 372
t=bar+z;z=1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "t"
  exit 3
t=bar*z+1;z=1
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "t"
  exit 3
t=bar+1
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=bar*z;z=0
  exit 0
  object 372
t=bar*2
  msg Second pass... patching
  msg p.s(3) : error: Failed to evaluate "t"
  exit 3
t=bar*z;z=1;.globl t
  exit 0
  object 372
t=bar+z;z=1;.globl t
  msg Second pass... patching
  msg p.s(5) : error: Failed to evaluate "t"
  exit 3
t=bar*z;.word t;z=1
  exit 0
  object 496
t=bar*z;z=1;.word t+1
  exit 0
  object 496
t=bar*z;z=1;u=t;.word u
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;lw $2,bar*z;z=1
  exit 0
  object 496
.set nomacro;lw $2,bar;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;lw $2,bar+z;z=1;.globl bar
  exit 0
  object 496
.set nomacro;lw $2,bar*z;.globl bar;z=1
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;.globl bar;lw $2,bar*z;z=1
  msg Second pass... patching
  msg p.s(4) : error: Undefined local label 'bar'
  exit 3
.set nomacro;sw $2,bar*z;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;lw $2,bar*z($3);z=1;.globl bar
  exit 0
  object 496
.set nomacro;addiu $2,$3,bar*z;z=1;.globl bar
  exit 0
  object 496
.set nomacro;lw $2,z*bar;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;lw $2,bar/z;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;lw $2,bar*z;z=0;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
.set nomacro;lw $2,bar*z;z=1;.extern bar
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.extern bar,4
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.comm bar,4
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.weak bar
  exit 0
  object 496
.set nomacro;lw $2,bar*z;z=1;.globl bar;bar:
  exit 0
  object 496
.set nomacro;lw $2,t;t=bar*z;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
lw $2,bar*z;z=1;.globl bar
  exit 0
  object 508
.set nomacro;lb $2,bar*z;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;lwc1 $f2,bar*z;z=1;.globl bar
  msg Second pass... patching
  msg p.s(3) : error: Undefined local label 'bar'
  exit 3
.set nomacro;la $2,bar*z;z=1;.globl bar
  msg p.s(3) : error: Macro expansion is disabled, "la $2,bar*z"
  exit 3
