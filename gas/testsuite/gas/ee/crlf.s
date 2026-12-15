	.text
	.set noreorder
	addu $2,$3,$4
foo:	.word 1
	.ascii "ab"
	or $5,$6,$7
	this line is not assembled
	bogus $1
