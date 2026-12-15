x=$3;addu $2,$3,x
  exit 0
  object 420
x=$3;addu $2,x,$4
  exit 0
  object 420
x=$3;addu x,$2,$4
  exit 0
  object 420
x=$3;addu x,x,x
  exit 0
  object 420
x=$3;addu $2,x
  exit 0
  object 420
x=$3;addiu $2,x,5
  exit 0
  object 420
x=$3;addiu x,$2,5
  exit 0
  object 420
x=$3;lw $2,0(x)
  exit 0
  object 420
x=$3;lw $2,(x)
  exit 0
  object 420
x=$3;lw $2,4(x)
  exit 0
  object 420
x=$3;lw x,4($2)
  exit 0
  object 420
x=$3;sw x,4($2)
  exit 0
  object 420
x=$3;jr x
  exit 0
  object 420
x=$3;jalr x
  exit 0
  object 420
x=$3;jalr $2,x
  exit 0
  object 420
x=$3;mult x,$2
  exit 0
  object 420
x=$3;mfhi x
  exit 0
  object 420
x=$3;beq x,$2,1f;nop;1:
  exit 0
  object 424
x=$3;beq $2,x,1f;nop;1:
  exit 0
  object 424
x=$3;bnez x,1f;nop;1:
  exit 0
  object 424
x=$3;li x,5
  exit 0
  object 420
x=$3;la x,y
  exit 0
  object 504
x=$3;move x,$2
  exit 0
  object 420
x=$3;move $2,x
  exit 0
  object 420
x=$3;not $2,x
  exit 0
  object 420
x=$3;neg $2,x
  exit 0
  object 420
x=$3;sll $2,x,3
  exit 0
  object 420
x=$3;sll $2,$3,x
  exit 0
  object 420
x=$3;sllv $2,$4,x
  exit 0
  object 420
x=$3;mul $2,$4,x
  exit 0
  object 424
x=$3;div $2,$4,x
  exit 0
  object 456
x=$3;div $0,$4,x
  exit 0
  object 420
x=$3;.word x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;li $2,x
  msg p.s(3) : error: Illegal addressing mode, "li $2,x"
  exit 3
x=$3;addu $2,$3,x+1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;addu $2,$3,x+0
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;addu $2,$3,(x)
  msg p.s(3) : error: Illegal addressing mode, "addu $2,$3,(x)"
  exit 3
x=$3;y=x;addu $2,$3,y
  exit 0
  object 420
x=$3;y=x+1;addu $2,$3,y
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "y"
  exit 3
x=$3;addu $2,$3,x;x=$4;addu $2,$3,x
  exit 0
  object 424
x=$3;x=5;addu $2,$3,x
  exit 0
  object 420
x=5;x=$3;addu $2,$3,x
  exit 0
  object 420
x=$sp;addu $2,$3,x
  exit 0
  object 420
x=$fp;addu $2,$3,x
  exit 0
  object 420
x=$s8;addu $2,$3,x
  exit 0
  object 420
x=$03;addu $2,$3,x
  exit 0
  object 420
x=$31;addu $2,$3,x
  exit 0
  object 420
x=$0;addu $2,$3,x
  exit 0
  object 420
x=$1;addu $2,$3,x
  msg p.s(3) : warning: Use of AT register, "addu $2,$3,x"
  exit 0
  object 420
x=$at;addu $2,$3,x
  msg p.s(3) : warning: Use of AT register, "addu $2,$3,x"
  exit 0
  object 420
x=$f3;addu $2,$3,x
  msg p.s(3) : error: Illegal addressing mode, "addu $2,$3,x"
  exit 3
x=$3;add.s $f1,$f2,x
  msg p.s(3) : error: Illegal addressing mode, "add.s"
  exit 3
x=$f3;add.s $f1,$f2,x
  exit 0
  object 420
x=$f3;add.s x,$f2,$f1
  exit 0
  object 420
x=$f3;lwc1 x,4($2)
  exit 0
  object 420
x=$f3;mtc1 $2,x
  exit 0
  object 420
x=$f3;mfc1 $2,x
  exit 0
  object 420
x=$3;mtc1 x,$f2
  exit 0
  object 420
x=$f3;mov.s $f1,x
  exit 0
  object 420
x=$vf3;vadd.xyz $vf1,$vf2,x
  msg p.s(3) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
x=vf3;vadd.xyz $vf1,$vf2,x
  msg p.s(3) : error: Illegal addressing mode, "vadd.xyz"
  exit 3
x=$vi3;viadd $vi1,$vi2,x
  msg p.s(3) : error: Constant operand required, "viadd $vi1,$vi2,x"
  exit 3
x=$3;qmfc2 x,$vf1
  exit 0
  object 420
x=$3;mtc0 x,$12
  exit 0
  object 420
x=$12;mtc0 $2,x
  exit 0
  object 420
x=$3;pextlw $2,x,$4
  exit 0
  object 420
x=$3;y=$4;addu $2,x,y
  exit 0
  object 420
x=$3;.globl x;addu $2,$3,x
  exit 0
  object 420
x=$3;.extern x;addu $2,$3,x
  exit 0
  object 420
.globl x;x=$3;addu $2,$3,x
  exit 0
  object 420
x:;x=$3;addu $2,$3,x
  exit 0
  object 420
x=$3;x:;addu $2,$3,x
  msg p.s(3) : error: Label x multiply defined, "x:"
  exit 3
x=$3;.set x,4;addu $2,$3,x
  msg p.s(3) : error: Unrecognised option in .set directive, ".set x,4"
  exit 3
x=$3;.equ x,4
  exit 0
  object 352
.set x,$3;addu $2,$3,x
  msg p.s(2) : error: Unrecognised option in .set directive, ".set x,$3"
  exit 3
.equ x,$3;addu $2,$3,x
  msg p.s(2) : warning: Setting x to a register is normally only supported by directive .equr., ".equ x,$3"
  msg p.s(2) : warning:     .equr is available when -sn is used on the command line., ".equ x,$3"
  exit 0
  object 420
x=$3
  exit 0
  object 352
x=$3;.globl x
  exit 0
  object 352
x=$3;.size x,4
  exit 0
  object 352
x=y;y=$3;addu $2,$3,x
  exit 0
  object 420
y=$3;addu $2,$3,y
  exit 0
  object 420
x=y;y=$f3;add.s $f1,$f2,x
  exit 0
  object 420
x=y;y=$3;lw $2,0(x)
  exit 0
  object 420
x=y;y=$3;addu x,$3,$4
  exit 0
  object 420
addu $2,$3,x;x=$3
  msg Second pass... patching
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  msg p.s(2) : error: Required relocation can't be represented in ELF format
  exit 3
lw $2,0(x);x=$3
  msg p.s(2) : error: Error in base register specification, "lw $2,0(x)"
  exit 3
x=y;addu $2,$3,x;y=$3
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;x
  msg p.s(3) : error: Unrecognised opcode "x", "x"
  exit 3
x=$3;addu $2,$3,X
  exit 0
  object 508
x=$3;nor $2,$3,x
  exit 0
  object 420
x=$3;and $2,$3,x
  exit 0
  object 420
x=$3;and $2,x
  exit 0
  object 420
x=$3;teq x,$2
  exit 0
  object 420
x=$3;teq $2,x
  exit 0
  object 420
x=$3;sw $2,x
  msg p.s(3) : error: Illegal addressing mode, "sw $2,x"
  exit 3
x=$3;lw $2,x
  msg p.s(3) : error: Illegal addressing mode, "lw $2,x"
  exit 3
x=$3;b x
  msg p.s(3) : error: Illegal addressing mode, "b x"
  exit 3
x=$3;j x
  exit 0
  object 420
x=$3;jal x
  exit 0
  object 420
x=$3;bal x
  msg p.s(3) : error: Illegal addressing mode, "bal x"
  exit 3
x=$3;cache 1,0(x)
  exit 0
  object 420
x=$3;.word x+1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;.word x-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;li $2,x-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;y=4;li $2,x-y
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;.byte x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;.space x
  msg p.s(3) : error: Constant integer expression required, ".space x"
  exit 3
x=$3;.align x
  msg p.s(3) : error: Constant integer expression required, ".align x"
  exit 3
x=$3;addiu $2,$3,x
  msg p.s(3) : error: Illegal addressing mode, "addiu $2,$3,x"
  exit 3
x=$3;ori $2,$3,x
  msg p.s(3) : error: Illegal addressing mode, "ori $2,$3,x"
  exit 3
x=$3;slti $2,$3,x
  msg p.s(3) : error: Illegal addressing mode, "slti $2,$3,x"
  exit 3
x=$3;addu $2,$3,-x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;lw $2,x($4)
  msg p.s(3) : error: Illegal addressing mode, "lw $2,x($4)"
  exit 3
x=$f3;lw $2,x($4)
  msg p.s(3) : error: Illegal index register specified, "lw $2,x($4)"
  exit 3
x=$3;addu $2,$3, x
  exit 0
  object 420
x=$3;addu $2,$3,x 
  exit 0
  object 420
x=$3;addu $2,$3,x y
  msg p.s(3) : error: Unexpected text at end of line, "addu $2,$3,x y"
  exit 3
x=$3;addu $2, x ,$4
  exit 0
  object 420
x=$3;lw $2,0( x )
  exit 0
  object 420
x=$3;lw $2,0(x )
  exit 0
  object 420
x=$3;lw $2,0( x)
  exit 0
  object 420
r.a=$3;addu $2,$3,r.a
  exit 0
  object 420
_r=$3;addu $2,$3,_r
  exit 0
  object 420
r1=$3;addu $2,$3,r1
  exit 0
  object 420
Q=$3;vdiv Q,$vf1x,$vf2y
  exit 0
  object 420
I=$3;vaddi.xyz $vf1,$vf2,I
  exit 0
  object 420
ACC=$3;vadda.xyz ACC,$vf2,$vf3
  exit 0
  object 420
R=$3;vrget.xyz $vf1,R
  exit 0
  object 420
vf1=$3;vadd.xyz vf1,$vf2,$vf3
  exit 0
  object 420
x=$3;vadd.xyz $vf1,$vf2,$vf3x
  msg p.s(3) : error: Field specifiers must match, "vadd.xyz"
  exit 3
x=$3;vaddx.xyz $vf1,$vf2,$vf3x
  exit 0
  object 420
x=$3;vadd.x $vf1,$vf2,$vf3
  exit 0
  object 420
x=$3;vmfir.x $vf1,x
  msg p.s(3) : error: Illegal register usage, "vmfir.x"
  exit 3
x=$3;vmtir x,$vf1x
  msg p.s(3) : error: Illegal register usage, "vmtir x,$vf1x"
  exit 3
x=$3;vilwr.x $vi1,(x)
  msg p.s(3) : error: Illegal register usage, "vilwr.x"
  exit 3
x=$3;cfc2 $2,x
  exit 0
  object 420
x=$3;ctc2 x,$vi1
  exit 0
  object 420
x=$3;qmtc2 x,$vf1
  exit 0
  object 420
x=$f3;qmtc2 x,$vf1
  exit 0
  object 420
x=$3;lqc2 $vf1,0(x)
  exit 0
  object 420
x=$3;sqc2 $vf1,0(x)
  exit 0
  object 420
x=$3;mfc0 $2,x
  exit 0
  object 420
x=$3;mfc0 x,$12
  exit 0
  object 420
x=$3;mtsab x,4
  exit 0
  object 420
x=$3;mtsah x,4
  exit 0
  object 420
x=$3;pmfhl.lw x
  exit 0
  object 420
x=$3;pmthi x
  exit 0
  object 420
x=$3;mfsa x
  exit 0
  object 420
x=$3;syscall x
  msg p.s(3) : error: Illegal addressing mode, "syscall x"
  exit 3
x=$3;break x
  msg p.s(3) : error: Illegal addressing mode, "break x"
  exit 3
x=$3;cache x,0($2)
  msg p.s(3) : error: Illegal addressing mode, "cache x,0($2)"
  exit 3
x=$3;teq $2,$3,x
  msg p.s(3) : error: Illegal addressing mode, "teq $2,$3,x"
  exit 3
x=$3;tge $2,x
  exit 0
  object 420
x=$3;tgei $2,x
  msg p.s(3) : error: Illegal addressing mode, "tgei $2,x"
  exit 3
x=$3;sync x
  msg p.s(3) : error: Unexpected text at end of line, "sync x"
  exit 3
x=$3;dsll $2,x,4
  exit 0
  object 420
x=$3;dsll32 $2,x,4
  exit 0
  object 420
x=$3;dsll $2,$4,x
  exit 0
  object 420
x=$3;rol $2,$4,x
  exit 0
  object 432
x=$3;seq $2,$4,x
  exit 0
  object 424
x=$3;sge $2,$4,x
  exit 0
  object 424
x=$3;bgt $2,x,1f;nop;1:
  exit 0
  object 428
x=$3;bgt x,$2,1f;nop;1:
  exit 0
  object 428
x=$3;blt x,5,1f;nop;1:
  exit 0
  object 428
x=$3;ulw $2,0(x)
  exit 0
  object 424
x=$3;ulw x,0($4)
  exit 0
  object 424
x=$3;abs $2,x
  exit 0
  object 428
x=$3;mult $2,x,$4
  exit 0
  object 420
x=$3;mult x,$4
  exit 0
  object 420
x=$3;mul x,$4,$5
  exit 0
  object 424
x=$3;divu $2,x
  exit 0
  object 428
x=$3;add.s $f1,x,$f2
  msg p.s(3) : error: Illegal addressing mode, "add.s"
  exit 3
x=$f3;cvt.s.w $f1,x
  exit 0
  object 420
x=$f3;c.eq.s $f1,x
  exit 0
  object 420
x=$f3;li.s x,1.5
  exit 0
  object 424
x=$f3;l.s x,0($2)
  exit 0
  object 420
x=$f3;s.s x,0($2)
  exit 0
  object 420
x=$f3;swc1 x,0($2)
  exit 0
  object 420
x=$f3;lwc1 $f1,0(x)
  msg p.s(3) : error: Illegal base register specified, "lwc1 $f1,0(x)"
  exit 3
x=$f3;mtc1 x,$f2
  msg p.s(3) : error: Illegal addressing mode, "mtc1 x,$f2"
  exit 3
x=$f3;ctc1 $2,x
  exit 0
  object 420
x=$f3;cfc1 $2,x
  exit 0
  object 420
x=$f31;ctc1 $2,x
  exit 0
  object 420
x=$31;ctc1 $2,x
  exit 0
  object 420
x=$3;madd.s $f1,$f2,x
  msg p.s(3) : error: Illegal addressing mode, "madd.s"
  exit 3
x=$f3;madd.s $f1,$f2,x
  exit 0
  object 420
x=$f3;adda.s x,$f2
  exit 0
  object 420
x=$3;lui x,5
  exit 0
  object 420
x=$3;lui $2,x
  msg p.s(3) : error: Illegal addressing mode, "lui $2,x"
  exit 3
x=$3;la $2,4(x)
  exit 0
  object 420
x=$3;la $2,y(x)
  exit 0
  object 508
x=$3;li.s $f1,x
  msg p.s(3) : error: Illegal addressing mode, "li.s"
  exit 3
x=$3;jalr x,$4
  exit 0
  object 420
x=$31;jalr x
  msg p.s(3) : error: The source and return address registers are the same, "jalr x"
  exit 3
x=$3;jr (x)
  msg p.s(3) : error: Illegal addressing mode, "jr (x)"
  exit 3
x=$3;j (x)
  msg p.s(3) : error: Illegal addressing mode, "j (x)"
  exit 3
x=$3;jalr (x)
  msg p.s(3) : error: Illegal addressing mode, "jalr (x)"
  exit 3
x=$3;nop x
  msg p.s(3) : error: Unexpected text at end of line, "nop x"
  exit 3
x=$3;addu $2,$3,$4,x
  msg p.s(3) : error: Illegal addressing mode, "addu $2,$3,$4,x"
  exit 3
x=$3;y=x;z=y;addu $2,$3,z
  exit 0
  object 420
z=y;y=x;x=$3;addu $2,$3,z
  exit 0
  object 420
x=$3;.set noat;addu $2,$3,x
  exit 0
  object 420
x=$1;.set noat;addu $2,$3,x
  exit 0
  object 420
x=$1;lw $2,0(x)
  msg p.s(3) : warning: Use of AT register, "lw $2,0(x)"
  exit 0
  object 420
x=$at;sw $2,4(x)
  msg p.s(3) : warning: Use of AT register, "sw $2,4(x)"
  exit 0
  object 420
x=$1;li x,5
  msg p.s(3) : warning: Use of AT register, "li x,5"
  exit 0
  object 420
x=$3;.set nomacro;addu $2,$3,x
  exit 0
  object 420
x=$3;.set reorder;addu $2,$3,x;addu x,$4,$5
  exit 0
  object 424
x=$3;lw x,0($2);addu $2,$3,x
  exit 0
  object 424
.set reorder;x=$f3;mtc1 $2,x;add.s $f1,x,x
  exit 0
  object 428
x=$3;addu $2,$3,x;y=x;addu $2,$3,y
  exit 0
  object 424
X=$3;addu $2,$3,X
  exit 0
  object 420
x=$3;addu $2,$3,x;.word x
  msg Second pass... patching
  msg p.s(4) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;b 1f;addu $2,$3,x;1:
  exit 0
  object 424
.set noreorder;x=$3;b 1f;addu $2,$3,x;1:
  exit 0
  object 424
x=$3;mul $2,x
  exit 0
  object 424
x=$3;mul $2,x,5
  exit 0
  object 428
x=$3;li $2,5;addu $2,x,x
  exit 0
  object 424
vf1=$3;addu $2,$3,vf1
  exit 0
  object 420
vf1=$3;qmfc2 $2,vf1
  exit 0
  object 420
vf1=$3;qmfc2 vf1,$vf2
  exit 0
  object 420
vi1=$3;cfc2 $2,vi1
  exit 0
  object 420
vi1=$3;ctc2 $2,vi1
  exit 0
  object 420
vi1=$3;ctc2 vi1,$vi2
  exit 0
  object 420
vf1=$3;lqc2 vf1,0($2)
  exit 0
  object 420
vf1=$3;lqc2 $vf2,0(vf1)
  exit 0
  object 420
q=$3;addu $2,$3,q
  exit 0
  object 420
Q=$3;addu $2,$3,Q
  exit 0
  object 420
acc=$3;addu $2,$3,acc
  exit 0
  object 420
I=$3;addu $2,$3,I
  exit 0
  object 420
R=$3;addu $2,$3,R
  exit 0
  object 420
vf32=$3;addu $2,$3,vf32
  exit 0
  object 420
vf32=$3;vadd.xyz $vf1,$vf2,vf32
  msg p.s(3) : error: Illegal register usage, "vadd.xyz"
  exit 3
vfx=$3;vadd.xyz $vf1,$vf2,vfx
  msg p.s(3) : error: Illegal register usage, "vadd.xyz"
  exit 3
accx=$3;vaddax.xyz accx,$vf2,$vf3
  exit 0
  object 420
Qx=$3;vdiv Qx,$vf1x,$vf2y
  msg p.s(3) : error: Illegal register usage, "vdiv Qx,$vf1x,$vf2y"
  exit 3
ix=$3;vaddi.xyz $vf1,$vf2,ix
  msg p.s(3) : error: Illegal register usage, "vaddi.xyz"
  exit 3
vf1x=$3;vadd.x $vf1,$vf2,vf1x
  exit 0
  object 420
vi1=$3;viadd vi1,$vi2,$vi3
  exit 0
  object 420
vi1=$3;vilwr.x vi1,($vi2)
  exit 0
  object 420
vi1=$3;vilwr.x $vi1,(vi1)
  exit 0
  object 420
x=$3;viadd $vi1,$vi2,x
  msg p.s(3) : error: Illegal register usage, "viadd $vi1,$vi2,x"
  exit 3
x=$f3;viadd $vi1,$vi2,x
  msg p.s(3) : error: Illegal register usage, "viadd $vi1,$vi2,x"
  exit 3
x=$3;vmtir $vi1,x
  msg p.s(3) : error: Illegal register usage, "vmtir $vi1,x"
  exit 3
x=$3;viswr.x $vi1,(x)
  msg p.s(3) : error: Illegal register usage, "viswr.x"
  exit 3
x=$3;vsqi $vf1,(x++)
  msg p.s(3) : error: Syntax error in expression, "vsqi $vf1,(x++)"
  exit 3
x=$3;vlqd $vf1,(--x)
  msg p.s(3) : error: Illegal addressing mode, "vlqd $vf1,(--x)"
  exit 3
x=$3;qmfc2.i x,$vf1
  exit 0
  object 420
x=$3;qmfc2.ni x,$vf1
  exit 0
  object 420
x=$3;cfc2.i x,$vi1
  exit 0
  object 420
x=$3;bc2t x
  msg p.s(3) : error: Illegal addressing mode, "bc2t x"
  exit 3
x=$3;bc1f x
  msg p.s(3) : error: Illegal addressing mode, "bc1f x"
  exit 3
x=$3;vcallms x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;y=x;x=$4;addu $2,$3,y
  exit 0
  object 420
x=$3;y=x;x=$f4;addu $2,$3,y
  exit 0
  object 420
x=$3;y=x;x=5;addu $2,$3,y
  exit 0
  object 420
x=$f3;y=x;x=$4;add.s $f1,$f2,y
  exit 0
  object 420
x=y;y=$3;addu $2,$3,x;y=$4;addu $2,$3,x
  exit 0
  object 424
x=y;y=$3;addu $2,$3,x;y=$f4;addu $2,$3,x
  exit 0
  object 424
x=y;y=$3;addu $2,$3,x;y=5;addu $2,$3,x
  exit 0
  object 424
x=($3);addu $2,$3,x
  exit 0
  object 420
x=(y);y=$3;addu $2,$3,x
  exit 0
  object 420
x=y+0;y=$3;addu $2,$3,x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=%lo(y);y=$3;addu $2,$3,x
  msg Second pass... patching
  msg p.s(4) : error: Failed to evaluate "x"
  exit 3
x=$3;.word 0;addu $2,$3,x
  exit 0
  object 424
x=$3;y:;addu $2,$3,x
  exit 0
  object 436
x=$3;.data;.text;addu $2,$3,x
  exit 0
  object 420
x=$3;lw $2,%lo(x)($4)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;li $2,%hi(x)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;addiu $2,$3,x*2
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;li $2,(x)
  msg p.s(3) : error: Illegal addressing mode, "li $2,(x)"
  exit 3
x=$3;li $2,~x
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;j x+4
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;lw $2,x+4($4)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;li $2,'x'
  exit 0
  object 420
x=$3;.ascii "x"
  exit 0
  object 420
x=$3;addu $2,$3,$x
  exit 0
  object 508
lo=$3;li $2,%lo(y)
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;li $2,x>>1
  msg Second pass... patching
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  msg p.s(3) : error: Required relocation can't be represented in ELF format
  exit 3
x=$3;addu $2,$3,x;addu $2,$3,x
  exit 0
  object 424
x=$3;addu $2 , $3 , x
  exit 0
  object 420
x=$3;b 1f;nop;1:;addu $2,x,x
  exit 0
  object 428
x=$3;mtc1 $2,$f4;add.s $f1,$f4,$f2
  exit 0
  object 424
x=$f4;.set reorder;mtc1 $2,x;add.s $f1,x,$f2
  exit 0
  object 428
.set reorder;x=$4;mtc1 x,$f4;add.s $f1,$f4,$f2
  exit 0
  object 428
.set reorder;x=$3;mult x,$2;mflo $4
  exit 0
  object 424
.set reorder;x=$3;lw x,0($2);addu $4,x,x
  exit 0
  object 424
.set reorder;x=$3;div x,$4;mflo $2
  exit 0
  object 456
x=y;y=$3;y=$4;addu $2,$3,x
  exit 0
  object 420
x=y;y=$3;y=5;addu $2,$3,x
  exit 0
  object 420
x=y;y=5;y=$3;addu $2,$3,x
  exit 0
  object 420
x=y;y=5;li $2,x;y=6;li $2,x
  exit 0
  object 424
x=y;y=5;y=6;li $2,x
  exit 0
  object 420
x=y;y=$3;li $2,5;y=$4;addu $2,$3,x
  exit 0
  object 424
x=y;y=$3;z=x;y=$4;addu $2,$3,z
  exit 0
  object 420
x=y;y=$3;.equ z,x
  msg p.s(4) : warning: Setting z to a register is normally only supported by directive .equr., ".equ z,x"
  msg p.s(4) : warning:     .equr is available when -sn is used on the command line., ".equ z,x"
  exit 0
  object 352
x=y;y=$3;.equ z,x;y=$4;addu $2,$3,x
  msg p.s(4) : warning: Setting z to a register is normally only supported by directive .equr., ".equ z,x"
  msg p.s(4) : warning:     .equr is available when -sn is used on the command line., ".equ z,x"
  exit 0
  object 420
x=y;z=x;y=$3;addu $2,$3,z
  exit 0
  object 420
x=y;y=$3;addu $2,$3,x;y=$4;addu $2,$3,y
  exit 0
  object 424
x=y;y=$3;.word 0;y=$4;addu $2,$3,x
  exit 0
  object 424
x=y;y=z;z=$3;addu $2,$3,x;z=$4;addu $2,$3,x
  exit 0
  object 424
x=y;y=$3;lw $2,0(x);y=$4;lw $2,0(x)
  exit 0
  object 424
vdiv $3,$vf1x,$vf2y
  msg p.s(2) : error: Illegal register usage, "vdiv $3,$vf1x,$vf2y"
  exit 3
vaddi.xyz $vf1,$vf2,$3
  msg p.s(2) : error: Illegal register usage, "vaddi.xyz"
  exit 3
vadda.xyz $3,$vf2,$vf3
  msg p.s(2) : error: Illegal register usage, "vadda.xyz"
  exit 3
vrget.xyz $vf1,$3
  msg p.s(2) : error: Illegal register usage, "vrget.xyz"
  exit 3
vadd.xyz $3,$vf2,$vf3
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
vmfir.x $vf1,$3
  msg p.s(2) : error: Illegal register usage, "vmfir.x"
  exit 3
vmtir $3,$vf1x
  msg p.s(2) : error: Illegal register usage, "vmtir $3,$vf1x"
  exit 3
vilwr.x $vi1,($3)
  msg p.s(2) : error: Illegal register usage, "vilwr.x"
  exit 3
vmfir.x $vf1,$f3
  msg p.s(2) : error: Illegal register usage, "vmfir.x"
  exit 3
vadd.xyz $vf1,$vf2,$f3
  msg p.s(2) : error: Illegal register usage, "vadd.xyz"
  exit 3
q=$3;vdiv q,$vf1x,$vf2y
  exit 0
  object 420
i=$3;vaddi.xyz $vf1,$vf2,i
  exit 0
  object 420
acc=$3;vadda.xyz acc,$vf2,$vf3
  exit 0
  object 420
r=$3;vrget.xyz $vf1,r
  exit 0
  object 420
x=$3;vrget.xyz $vf1,x
  msg p.s(3) : error: Illegal register usage, "vrget.xyz"
  exit 3
x=$3;vrinit x,$vf1x
  msg p.s(3) : error: Illegal register usage, "vrinit x,$vf1x"
  exit 3
x=$f3;vrinit R,x
  msg p.s(3) : error: Illegal register usage, "vrinit R,x"
  exit 3
x=$3;vilwr.x $vi1,x
  msg p.s(3) : error: Illegal register usage, "vilwr.x"
  exit 3
x=$3;vilwr.x $vi1,(x)x
  msg p.s(3) : error: Illegal register usage, "vilwr.x"
  exit 3
x=$3;viaddi $vi1,$vi2,x
  msg p.s(3) : error: Illegal register usage, "viaddi $vi1,$vi2,x"
  exit 3
x=$3;vcallmsr x
  msg p.s(3) : error: Illegal register usage, "vcallmsr x"
  exit 3
vf1=$f3;vadd.xyz vf1,$vf2,$vf3
  exit 0
  object 420
x=$3;vadd.xyz x,$vf2,$vf3
  msg p.s(3) : error: Illegal register usage, "vadd.xyz"
  exit 3
x=$3;viadd x,$vi2,$vi3
  msg p.s(3) : error: Illegal register usage, "viadd x,$vi2,$vi3"
  exit 3
x=$3;vmove.xyz x,$vf2
  msg p.s(3) : error: Illegal register usage, "vmove.xyz"
  exit 3
x=$3;vnop x
  msg p.s(3) : error: Unexpected text at end of line, "vnop x"
  exit 3
x=$3;vwaitq x
  msg p.s(3) : error: Unexpected text at end of line, "vwaitq x"
  exit 3
x=$3;vabs.xyz $vf1,x
  msg p.s(3) : error: Illegal register usage, "vabs.xyz"
  exit 3
x=$3;vabs.xyz $vf1,xxyz
  msg p.s(3) : error: Illegal addressing mode, "vabs.xyz"
  exit 3
