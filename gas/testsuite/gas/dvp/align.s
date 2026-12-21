; The nops before mpg and direct, and the labels that move with an insn
; that is aligned.
	flush
	direct *
	.word 1
	.enddirect
	flush
	flush
	direct *
	.word 1,2,3,4
	.enddirect
	flush
	mpg 0,*
	nop nop
	.endmpg
one:
	gifimage
	.endgif
	flush
not_moved:
two:
	dmaend
	.word 0
three:
	dmacnt *
	flush
four:
	direct *
	.enddirect
	.enddmadata
	.word one,not_moved,two,three,four
five:
	.globl five
	gifimage
	.endgif
	flush
six:
	.section .other
	.previous
	dmaend
	.byte 1
	mpg 2,*
	.word 1
in:	nop b in
	nop nop
	.endmpg
$local:
	gifimage
	.endgif
	.word $local,in,_$in
