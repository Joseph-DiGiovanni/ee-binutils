mfps $17,0x100000000
  msg p.s(2) : error: Value out of range, "mfps $17,0x100000000"
  exit 3
mfps $17,0x1ffffffff
  msg p.s(2) : error: Value out of range, "mfps $17,0x1ffffffff"
  exit 3
mfps $17,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "mfps $17,0x7fffffffffffffff"
  exit 3
mtps $17,0x100000000
  msg p.s(2) : error: Value out of range, "mtps $17,0x100000000"
  exit 3
mtps $17,0x1ffffffff
  msg p.s(2) : error: Value out of range, "mtps $17,0x1ffffffff"
  exit 3
mtps $17,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "mtps $17,0x7fffffffffffffff"
  exit 3
mfpc $2,0x100000000
  msg p.s(2) : error: Value out of range, "mfpc $2,0x100000000"
  exit 3
mfpc $2,0x1ffffffff
  msg p.s(2) : error: Value out of range, "mfpc $2,0x1ffffffff"
  exit 3
mfpc $2,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "mfpc $2,0x7fffffffffffffff"
  exit 3
mtpc $2,0x100000000
  msg p.s(2) : error: Value out of range, "mtpc $2,0x100000000"
  exit 3
mtpc $2,0x1ffffffff
  msg p.s(2) : error: Value out of range, "mtpc $2,0x1ffffffff"
  exit 3
mtpc $2,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "mtpc $2,0x7fffffffffffffff"
  exit 3
break 0x100000000
  msg p.s(2) : error: Value out of range, "break 0x100000000"
  exit 3
break 0x1ffffffff
  msg p.s(2) : error: Value out of range, "break 0x1ffffffff"
  exit 3
break 0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "break 0x7fffffffffffffff"
  exit 3
break 0x100000000,1
  msg p.s(2) : error: Value out of range, "break 0x100000000,1"
  exit 3
break 0x1ffffffff,1
  msg p.s(2) : error: Value out of range, "break 0x1ffffffff,1"
  exit 3
break 0x7fffffffffffffff,1
  msg p.s(2) : error: Value out of range, "break 0x7fffffffffffffff,1"
  exit 3
break 1,0x100000000
  msg p.s(2) : error: Value out of range, "break 1,0x100000000"
  exit 3
break 1,0x1ffffffff
  msg p.s(2) : error: Value out of range, "break 1,0x1ffffffff"
  exit 3
break 1,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "break 1,0x7fffffffffffffff"
  exit 3
syscall 0x100000000
  msg p.s(2) : error: Value out of range, "syscall 0x100000000"
  exit 3
syscall 0x1ffffffff
  msg p.s(2) : error: Value out of range, "syscall 0x1ffffffff"
  exit 3
syscall 0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "syscall 0x7fffffffffffffff"
  exit 3
cache 0x100000000,0($3)
  msg p.s(2) : error: Value out of range, "cache 0x100000000,0($3)"
  exit 3
cache 0x1ffffffff,0($3)
  msg p.s(2) : error: Value out of range, "cache 0x1ffffffff,0($3)"
  exit 3
cache 0x7fffffffffffffff,0($3)
  msg p.s(2) : error: Value out of range, "cache 0x7fffffffffffffff,0($3)"
  exit 3
rol $2,$3,0
  exit 0
  object 428
rol $2,$3,0x100000000
  msg p.s(2) : error: Value out of range, "rol $2,$3,0x100000000"
  exit 3
rol $2,$3,0x1ffffffff
  msg p.s(2) : error: Value out of range, "rol $2,$3,0x1ffffffff"
  exit 3
rol $2,$3,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "rol $2,$3,0x7fffffffffffffff"
  exit 3
ror $2,$3,0
  exit 0
  object 428
ror $2,$3,0x100000000
  msg p.s(2) : error: Value out of range, "ror $2,$3,0x100000000"
  exit 3
ror $2,$3,0x1ffffffff
  msg p.s(2) : error: Value out of range, "ror $2,$3,0x1ffffffff"
  exit 3
ror $2,$3,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "ror $2,$3,0x7fffffffffffffff"
  exit 3
teq $2,$3,0x100000000
  msg p.s(2) : error: Value out of range, "teq $2,$3,0x100000000"
  exit 3
teq $2,$3,0x1ffffffff
  msg p.s(2) : error: Value out of range, "teq $2,$3,0x1ffffffff"
  exit 3
teq $2,$3,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "teq $2,$3,0x7fffffffffffffff"
  exit 3
teq $2,$3,0x10000000000000000
  msg p.s(2) : error: Value out of range, "teq $2,$3,0x10000000000000000"
  exit 3
teq $2,$3,0x123456789abcdef0123
  msg p.s(2) : error: Value out of range, "teq $2,$3,0x123456789abcdef0123"
  exit 3
sll $2,$3,0x100000000
  msg p.s(2) : error: Value out of range, "sll $2,$3,0x100000000"
  exit 3
sll $2,$3,0x1ffffffff
  msg p.s(2) : error: Value out of range, "sll $2,$3,0x1ffffffff"
  exit 3
sll $2,$3,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "sll $2,$3,0x7fffffffffffffff"
  exit 3
dsll $2,$3,0x100000000
  msg p.s(2) : error: Value out of range, "dsll $2,$3,0x100000000"
  exit 3
dsll $2,$3,0x1ffffffff
  msg p.s(2) : error: Value out of range, "dsll $2,$3,0x1ffffffff"
  exit 3
dsll $2,$3,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "dsll $2,$3,0x7fffffffffffffff"
  exit 3
dsll32 $2,$3,0x100000000
  msg p.s(2) : error: Value out of range, "dsll32 $2,$3,0x100000000"
  exit 3
dsll32 $2,$3,0x1ffffffff
  msg p.s(2) : error: Value out of range, "dsll32 $2,$3,0x1ffffffff"
  exit 3
dsll32 $2,$3,0x7fffffffffffffff
  msg p.s(2) : error: Value out of range, "dsll32 $2,$3,0x7fffffffffffffff"
  exit 3
pref 0x100000000,0($3)
  msg p.s(2) : error: Value out of range, "pref 0x100000000,0($3)"
  exit 3
pref 0x1ffffffff,0($3)
  msg p.s(2) : error: Value out of range, "pref 0x1ffffffff,0($3)"
  exit 3
pref 0x7fffffffffffffff,0($3)
  msg p.s(2) : error: Value out of range, "pref 0x7fffffffffffffff,0($3)"
  exit 3
vcallms -1
  exit 0
  object 420
viaddi $vi1,$vi2,0xffffffffffffffff
  msg p.s(2) : error: Value out of range, "viaddi $vi1,$vi2,0xffffffffffffffff"
  exit 3
vilwr.x $vi1,(0x10000000000000000)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
vilwr.x $vi1,(0x123456789abcdef0123)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
vilwr.x $vi1,(-0x123456789abcdef0123)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
mtsab $2,0x10000000000000000
  msg p.s(2) : error: Value out of range, "mtsab $2,0x10000000000000000"
  exit 3
mtsab $2,0x123456789abcdef0123
  msg p.s(2) : error: Value out of range, "mtsab $2,0x123456789abcdef0123"
  exit 3
mtsab $2,-0x123456789abcdef0123
  msg p.s(2) : error: Value out of range, "mtsab $2,-0x123456789abcdef0123"
  exit 3
mtsah $2,0x10000000000000000
  msg p.s(2) : error: Value out of range, "mtsah $2,0x10000000000000000"
  exit 3
mtsah $2,0x123456789abcdef0123
  msg p.s(2) : error: Value out of range, "mtsah $2,0x123456789abcdef0123"
  exit 3
mtsah $2,-0x123456789abcdef0123
  msg p.s(2) : error: Value out of range, "mtsah $2,-0x123456789abcdef0123"
  exit 3
vcallms -7
  exit 0
  object 420
viaddi $vi1,$vi2,0xfffffffffffffff0
  msg p.s(2) : error: Value out of range, "viaddi $vi1,$vi2,0xfffffffffffffff0"
  exit 3
teq $2,$3,0x10000000000000001
  msg p.s(2) : error: Value out of range, "teq $2,$3,0x10000000000000001"
  exit 3
teq $2,$3,0x20000000000000000
  msg p.s(2) : error: Value out of range, "teq $2,$3,0x20000000000000000"
  exit 3
teq $2,$3,-0x10000000000000000
  msg p.s(2) : error: Value out of range, "teq $2,$3,-0x10000000000000000"
  exit 3
viswr.x $vi1,(0x10000000000000000)
  msg p.s(2) : error: Illegal addressing mode, "viswr.x"
  exit 3
vilwr.x $vi1,0x10000000000000000($vi2)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
vlqi.xyzw $vf1,(0x10000000000000000)
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyzw"
  exit 3
mtsab $2,0x10000000000000000;nop
  msg p.s(2) : error: Value out of range, "mtsab $2,0x10000000000000000"
  exit 3
mtsab $3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "mtsab $3,0x10000000000000000,1"
  exit 3
rol $2,$4,0
  exit 0
  object 428
x=0xfffffffffffffff0;viaddi $vi1,$vi2,0xfffffffffffffff0+0
  msg p.s(3) : error: Value out of range, "viaddi $vi1,$vi2,0xfffffffffffffff0+0"
  exit 3
x=0xfffffffffffffff0;viaddi $vi1,$vi2,(0xfffffffffffffff0)
  msg p.s(3) : error: Value out of range, "viaddi $vi1,$vi2,(0xfffffffffffffff0)"
  exit 3
x=0xfffffffffffffff0;viaddi $vi1,$vi2,0xfffffffffffffff0|0
  msg p.s(3) : error: Value out of range, "viaddi $vi1,$vi2,0xfffffffffffffff0|0"
  exit 3
x=0xfffffffffffffff0;viaddi $vi1,$vi2,x
  msg p.s(3) : error: Value out of range, "viaddi $vi1,$vi2,x"
  exit 3
x=0xfffffffffffffff0;viaddi $vi1,$vi2,0xffffffffffffffff*1
  msg p.s(3) : error: Value out of range, "viaddi $vi1,$vi2,0xffffffffffffffff*1"
  exit 3
x=0xfffffffffffffff0;viaddi $vi1,$vi2,0xfffffffffffffff0/1
  msg p.s(3) : error: Value out of range, "viaddi $vi1,$vi2,0xfffffffffffffff0/1"
  exit 3
viaddi $vi1,$vf2,0x10000000000000000
  msg p.s(2) : error: Illegal addressing mode, "viaddi $vi1,$vf2,0x10000000000000000"
  exit 3
viaddi $vi1,0x10000000000000000,$vi2
  msg p.s(2) : error: Illegal addressing mode, "viaddi $vi1,0x10000000000000000,$vi2"
  exit 3
viaddi 0x10000000000000000,$vi1,$vi2
  msg p.s(2) : error: Illegal addressing mode, "viaddi 0x10000000000000000,$vi1,$vi2"
  exit 3
vadd.xyz $vf1,$vf2,0x10000000000000000
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz $vf1,0x10000000000000000,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vadd.xyz 0x10000000000000000,$vf1,$vf2
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
vsqrt Q,0x10000000000000000
  msg p.s(2) : error: Illegal addressing mode, "vsqrt Q,0x10000000000000000"
  exit 3
vmula.xyz ACC,$vf1,0x10000000000000000
  msg p.s(2) : error: Illegal addressing mode, "vmula.xyz"
  exit 3
vilwr.x $vi1,0x10000000000000000
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
vilwr.x 0x10000000000000000,($vi1)
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
vlqi.xyzw $vf1,($vi1++),0x10000000000000000
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyzw"
  exit 3
vlqi.xyzw $vf1,0x10000000000000000
  msg p.s(2) : error: Illegal addressing mode, "vlqi.xyzw"
  exit 3
vilwr.x $vi1,('abcdefghi')
  msg p.s(2) : error: Illegal addressing mode, "vilwr.x"
  exit 3
vadd.xyz $vf1,$vf2,'abcdefghi'
  msg p.s(2) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
addiu $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$3,0x10000000000000000,1"
  exit 3
sll $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "sll $2,$3,0x10000000000000000,1"
  exit 3
mtsab $2,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "mtsab $2,0x10000,1"
  exit 3
mtsab $2,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "mtsab $2,0x10000000000000000,$3"
  exit 3
mtsab $2,(0x10000000000000000)
  msg p.s(2) : error: Value out of range, "mtsab $2,(0x10000000000000000)"
  exit 3
mtsab $2,0x10000000000000000 x
  msg p.s(2) : error: Value out of range, "mtsab $2,0x10000000000000000 x"
  exit 3
mtsah $2,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "mtsah $2,0x10000000000000000,1"
  exit 3
tge $2,$3,0x10000000000000000
  msg p.s(2) : error: Value out of range, "tge $2,$3,0x10000000000000000"
  exit 3
tne $2,$3,0x10000000000000001
  msg p.s(2) : error: Value out of range, "tne $2,$3,0x10000000000000001"
  exit 3
tlt $2,$3,0x10000000000000000
  msg p.s(2) : error: Value out of range, "tlt $2,$3,0x10000000000000000"
  exit 3
mfps $2,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "mfps $2,0x10000000000000000,1"
  exit 3
syscall 0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "syscall 0x10000000000000000,1"
  exit 3
li $2,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "li $2,0x10000000000000000,1"
  exit 3
li $2,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "li $2,0x10000000000000000,$3"
  exit 3
dli $2,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "dli $2,0x10000000000000000,1"
  exit 3
dli $2,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "dli $2,0x10000000000000000,$3"
  exit 3
lw $2,0x10000000000000000($3),1
  msg p.s(2) : error: Illegal addressing mode, "lw $2,0x10000000000000000($3),1"
  exit 3
lw $2,0x10000000000000000($3),$3
  msg p.s(2) : error: Illegal addressing mode, "lw $2,0x10000000000000000($3),$3"
  exit 3
la $2,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "la $2,0x10000000000000000,1"
  exit 3
la $2,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "la $2,0x10000000000000000,$3"
  exit 3
addiu $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "addiu $2,$3,0x10000000000000000,$3"
  exit 3
addi $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "addi $2,$3,0x10000000000000000,1"
  exit 3
addi $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "addi $2,$3,0x10000000000000000,$3"
  exit 3
daddiu $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "daddiu $2,$3,0x10000000000000000,1"
  exit 3
daddiu $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "daddiu $2,$3,0x10000000000000000,$3"
  exit 3
ori $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "ori $2,$3,0x10000000000000000,1"
  exit 3
ori $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "ori $2,$3,0x10000000000000000,$3"
  exit 3
andi $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "andi $2,$3,0x10000000000000000,1"
  exit 3
andi $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "andi $2,$3,0x10000000000000000,$3"
  exit 3
slti $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "slti $2,$3,0x10000000000000000,1"
  exit 3
slti $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "slti $2,$3,0x10000000000000000,$3"
  exit 3
sltiu $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "sltiu $2,$3,0x10000000000000000,1"
  exit 3
sltiu $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "sltiu $2,$3,0x10000000000000000,$3"
  exit 3
lui $2,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "lui $2,0x10000000000000000,1"
  exit 3
lui $2,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "lui $2,0x10000000000000000,$3"
  exit 3
lui $2,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "lui $2,0x10000,1"
  exit 3
sll $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "sll $2,$3,0x10000000000000000,$3"
  exit 3
mtsab $2,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "mtsab $2,0x10000000000000000,1"
  exit 3
mfps $2,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "mfps $2,0x10000000000000000,$3"
  exit 3
mfps $2,0x10000,1
  msg p.s(2) : error: Illegal addressing mode, "mfps $2,0x10000,1"
  exit 3
syscall 0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "syscall 0x10000000000000000,$3"
  exit 3
break 1,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "break 1,0x10000000000000000,1"
  exit 3
break 1,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "break 1,0x10000000000000000,$3"
  exit 3
j 0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "j 0x10000000000000000,1"
  exit 3
j 0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "j 0x10000000000000000,$3"
  exit 3
bne $2,0x10000000000000000,L,1
  msg p.s(2) : error: Illegal addressing mode, "bne $2,0x10000000000000000,L,1"
  exit 3
bne $2,0x10000000000000000,L,$3
  msg p.s(2) : error: Illegal addressing mode, "bne $2,0x10000000000000000,L,$3"
  exit 3
add $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "add $2,$3,0x10000000000000000,1"
  exit 3
add $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "add $2,$3,0x10000000000000000,$3"
  exit 3
mul $2,$3,0x10000000000000000,1
  msg p.s(2) : error: Illegal addressing mode, "mul $2,$3,0x10000000000000000,1"
  exit 3
mul $2,$3,0x10000000000000000,$3
  msg p.s(2) : error: Illegal addressing mode, "mul $2,$3,0x10000000000000000,$3"
  exit 3
ld $2,0x10000000000000000($3),1
  msg p.s(2) : error: Illegal addressing mode, "ld $2,0x10000000000000000($3),1"
  exit 3
ld $2,0x10000000000000000($3),$3
  msg p.s(2) : error: Illegal addressing mode, "ld $2,0x10000000000000000($3),$3"
  exit 3
cache 1,0x10000000000000000($3),1
  msg p.s(2) : error: Illegal addressing mode, "cache 1,0x10000000000000000($3),1"
  exit 3
cache 1,0x10000000000000000($3),$3
  msg p.s(2) : error: Illegal addressing mode, "cache 1,0x10000000000000000($3),$3"
  exit 3
cache 1,0x10000($3),1
  msg p.s(2) : error: Illegal addressing mode, "cache 1,0x10000($3),1"
  exit 3
pref 1,0x10000000000000000($3),1
  msg p.s(2) : error: Illegal addressing mode, "pref 1,0x10000000000000000($3),1"
  exit 3
pref 1,0x10000000000000000($3) x
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,0x10000000000000000($3) x"
  exit 3
pref 1,0x10000000000000000($3),$3
  msg p.s(2) : error: Illegal addressing mode, "pref 1,0x10000000000000000($3),$3"
  exit 3
pref 1,0x10000000000000000($3)
  exit 0
  object 420
pref 1,0x100000000($3) x
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,0x100000000($3) x"
  exit 3
pref 1,0x100008000($3)
  exit 0
  object 420
pref 1,-0x80000001($3) x
  msg p.s(2) : error: Unexpected text at end of line, "pref 1,-0x80000001($3) x"
  exit 3
pref 1,0x123456789abcdef0123($3)
  exit 0
  object 420
pref 1,0x80008000($3)
  exit 0
  object 420
pref 1,0x10000ffff($3)
  exit 0
  object 420
pref 1,0xffffffffffff8000($3)
  exit 0
  object 420
pref 1,-0x80000001($3)
  exit 0
  object 420
pref 1,0x10000000000008000($3)
  exit 0
  object 420
pref 1,0x10000000000010000($3)
  exit 0
  object 420
pref 1,-0x80008000($3)
  exit 0
  object 420
pref 1,-0xffff8000($3)
  exit 0
  object 420
daddi $11,$31,0x80000000
  exit 0
  object 424
daddi $11,$31,0xffffffff
  exit 0
  object 424
daddi $11,$31,0x8000ffff
  exit 0
  object 428
daddi $11,$31,0x80000001
  exit 0
  object 428
daddi $11,$31,0xffff8000
  exit 0
  object 424
daddiu $11,$31,0x80000000
  exit 0
  object 424
daddiu $11,$31,0xffffffff
  exit 0
  object 424
daddiu $11,$31,0x8000ffff
  exit 0
  object 428
daddiu $11,$31,0x80000001
  exit 0
  object 428
daddiu $11,$31,0xffff8000
  exit 0
  object 424
dadd $11,$31,0x80000000
  exit 0
  object 424
dadd $11,$31,0xffffffff
  exit 0
  object 424
dadd $11,$31,0x8000ffff
  exit 0
  object 428
dadd $11,$31,0x80000001
  exit 0
  object 428
dadd $11,$31,0xffff8000
  exit 0
  object 424
daddu $11,$31,0x80000000
  exit 0
  object 424
daddu $11,$31,0xffffffff
  exit 0
  object 424
daddu $11,$31,0x8000ffff
  exit 0
  object 428
daddu $11,$31,0x80000001
  exit 0
  object 428
daddu $11,$31,0xffff8000
  exit 0
  object 424
dsub $11,$31,0x80000000
  exit 0
  object 424
dsub $11,$31,0xffffffff
  exit 0
  object 424
dsub $11,$31,0x8000ffff
  exit 0
  object 428
dsub $11,$31,0x80000001
  exit 0
  object 428
dsub $11,$31,0xffff8000
  exit 0
  object 424
dsubu $11,$31,0x80000000
  exit 0
  object 424
dsubu $11,$31,0xffffffff
  exit 0
  object 424
dsubu $11,$31,0x8000ffff
  exit 0
  object 428
dsubu $11,$31,0x80000001
  exit 0
  object 428
dsubu $11,$31,0xffff8000
  exit 0
  object 424
