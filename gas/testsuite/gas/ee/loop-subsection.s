# Loops back to a label of another subsection.
	.text	1
near:
	addu	$3,$3,1
	nop
	nop
far:
	.space	40
end:

	.text
	nop
	bne	$2,$4,near
	nop
	bne	$2,$4,far
	bne	$2,$4,end
	nop
