	.file	1 "stab.c"
gcc2_compiled.:
	.text
	.stabs	"/tmp/dir/",100,0,0,Ltext0
	.stabs	"stab.c",100,0,0,Ltext0
Ltext0:
	.stabs	"int:t(0,1)=r(0,1);-2147483648;2147483647;",128,0,0,0
	.stabs	"char:t(0,2)=r(0,2);0;127;",128,0,0,0
	.stabs	"unsigned int:t(0,4)=r(0,4);0000000000000;0037777777777;",128,0,0,0
	.stabs	"long long int:t(0,6)=r(0,1);01000000000000000000000;0777777777777777777777;",128,0,0,0
	.stabs	"float:t(0,12)=r(0,1);4;0;",128,0,0,0
	.stabs	"void:t(0,15)=(0,15)",128,0,0,0
	.stabs	"node:T(0,16)=s12next:(0,17)=*(0,16),0,32;val:(0,1),32,32;name:(0,18)=ar(0,1);0;3;(0,2),64,32;;",128,0,0,0
	.stabs	"color:T(0,19)=ered:0,green:1,blue:5,;",128,0,0,0
	.stabs	"node_t:t(0,20)=(0,16)",128,0,3,0
	.align	3
	.globl	addone
	.ent	addone
	.stabs	"addone:F(0,1)",36,0,7,addone
	.stabs	"x:p(0,1)",160,0,6,0
	.stabs	"y:P(0,1)",64,0,6,5
addone:
	.frame	$sp,0,$31
	.stabn	68,0,8,LM1
LM1:	addu	$2,$4,$5
	.stabn	68,0,9,LM2
LM2:	j	$31
	.end	addone
	.stabs	"z:r(0,1)",64,0,8,2
	.stabn	192,0,0,LBB1
LBB1:
	.stabn	224,0,0,LBE1
LBE1:
	.stabs	"counter:S(0,1)",38,0,3,counter
	.stabs	"glob:G(0,17)",32,0,2,0
	.data
counter:	.word	0
	.globl	glob
glob:	.word	0
	.text
	.stabs	"",100,0,0,$Letext
$Letext:
