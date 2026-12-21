	.extern ext4,4
	.extern ext8,8
	.extern ext9,9
	.extern ext64,64
	.comm com4,4
	.comm com8,8
	.comm com100,100
	.lcomm lcom4,4
	.lcomm lcom100,100
	.sdata
here:	.word 5
	.data
there:	.word 6
	.rdata
	.align 3
ro:	.double 1.0
	.text
	.globl start
	.ent start
start:
	lw $2,ext4
	lw $2,ext8+4
	lw $2,ext9
	sw $2,ext64($4)
	la $4,ext4
	la $4,ext64
	lw $5,com4
	lw $5,com8
	lw $5,com100
	sw $5,lcom4
	sw $5,lcom100
	la $6,here
	la $6,there
	lb $7,here+1
	lb $7,there+1
	l.d $f0,ro
	li.s $f2,2.5
	li.d $f4,2.5
	jal start
	j $31
	.end start
