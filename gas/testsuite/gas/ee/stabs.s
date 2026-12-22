	.file	1 "stabs.c"
	.stabs	"stabs.c",100,0,0,$Ltext0
	.text
$Ltext0:
	.stabs	"int:t1=r1;-2147483648;2147483647;",128,0,0,0
	.stabs	"char:t2=r2;0;127;",128,0,0,0
	.align	2
	.globl	add
	.ent	add
add:
	.stabs	"add:F1",36,0,0,add
	.stabs	"a:P1",64,0,0,4
	.stabs	"b:P1",64,0,0,5
	.frame	$sp,0,$31
	.stabn	68,0,3,$LM1
$LM1:
	addu	$2,$4,$5
	.stabn	68,0,4,$LM2
$LM2:
	j	$31
	.end	add
$Lscope0:
	.stabs	"",36,0,0,$Lscope0-add
