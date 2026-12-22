	.text
	.globl weakdef
weakdef: nop
	nop
	.weak  table
	.data
	.globl w2
w2:	.word weakdef,table,nowhere2
	.weak nowhere2
