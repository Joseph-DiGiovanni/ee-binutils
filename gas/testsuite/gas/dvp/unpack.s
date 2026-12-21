; Unpack formats, flags, addresses and the length for the data, with every
; relation of the cycle register's wl and cl.
	unpack v4_32,0,*	; before any stcycl: the last one counts
	.word 1,2,3,4
	.endunpack
	stcycl 1,1
	unpack[r] s_32,791,*
	.space 48
	.endunpack
	unpack[u] s_16,511,*
	.space 48
	.endunpack
	unpack s_8,796,*
	.space 48
	.endunpack
	unpack v2_32,446,*
	.space 48
	.endunpack
	unpack[i] v2_16,295,*
	.space 48
	.endunpack
	unpack[m] v2_8,345,*
	.space 48
	.endunpack
	unpack[u] v3_32,147,*
	.space 48
	.endunpack
	unpack[imru] v3_16,603,*
	.space 48
	.endunpack
	unpack[u] v3_8,254,*
	.space 48
	.endunpack
	unpack[i] v4_32,129,*
	.space 48
	.endunpack
	unpack[u] v4_16,749,*
	.space 48
	.endunpack
	unpack[i] v4_8,911,*
	.space 48
	.endunpack
	unpack[m] v4_5,419,*
	.space 48
	.endunpack
	stcycl 4,4
	unpack[imru] s_32,112,*
	.space 48
	.endunpack
	unpack[m] s_16,279,*
	.space 48
	.endunpack
	unpack[i] s_8,690,*
	.space 48
	.endunpack
	unpack[imru] v2_32,444,*
	.space 48
	.endunpack
	unpack[imru] v2_16,84,*
	.space 48
	.endunpack
	unpack v2_8,923,*
	.space 48
	.endunpack
	unpack[r] v3_32,2,*
	.space 48
	.endunpack
	unpack[i] v3_16,466,*
	.space 48
	.endunpack
	unpack[r] v3_8,311,*
	.space 48
	.endunpack
	unpack[imru] v4_32,562,*
	.space 48
	.endunpack
	unpack[r] v4_16,353,*
	.space 48
	.endunpack
	unpack[u] v4_8,145,*
	.space 48
	.endunpack
	unpack[m] v4_5,1007,*
	.space 48
	.endunpack
	stcycl 1,4
	unpack s_32,659,*
	.space 48
	.endunpack
	unpack s_16,167,*
	.space 48
	.endunpack
	unpack[m] s_8,220,*
	.space 48
	.endunpack
	unpack[u] v2_32,307,*
	.space 48
	.endunpack
	unpack[imru] v2_16,997,*
	.space 48
	.endunpack
	unpack v2_8,441,*
	.space 48
	.endunpack
	unpack[r] v3_32,442,*
	.space 48
	.endunpack
	unpack[m] v3_16,831,*
	.space 48
	.endunpack
	unpack[m] v3_8,324,*
	.space 48
	.endunpack
	unpack[i] v4_32,96,*
	.space 48
	.endunpack
	unpack v4_16,45,*
	.space 48
	.endunpack
	unpack[u] v4_8,661,*
	.space 48
	.endunpack
	unpack[i] v4_5,62,*
	.space 48
	.endunpack
	stcycl 4,1
	unpack[imru] s_32,262,*
	.space 48
	.endunpack
	unpack s_16,815,*
	.space 48
	.endunpack
	unpack[u] s_8,538,*
	.space 48
	.endunpack
	unpack[imru] v2_32,25,*
	.space 48
	.endunpack
	unpack[u] v2_16,457,*
	.space 48
	.endunpack
	unpack[u] v2_8,749,*
	.space 48
	.endunpack
	unpack[i] v3_32,996,*
	.space 48
	.endunpack
	unpack[m] v3_16,615,*
	.space 48
	.endunpack
	unpack v3_8,354,*
	.space 48
	.endunpack
	unpack[imru] v4_32,28,*
	.space 48
	.endunpack
	unpack[imru] v4_16,113,*
	.space 48
	.endunpack
	unpack[r] v4_8,487,*
	.space 48
	.endunpack
	unpack[u] v4_5,374,*
	.space 48
	.endunpack
	stcycl 4,2
	unpack s_32,812,*
	.space 48
	.endunpack
	unpack[imru] s_16,734,*
	.space 48
	.endunpack
	unpack[imru] s_8,964,*
	.space 48
	.endunpack
	unpack[r] v2_32,254,*
	.space 48
	.endunpack
	unpack[u] v2_16,68,*
	.space 48
	.endunpack
	unpack[u] v2_8,37,*
	.space 48
	.endunpack
	unpack v3_32,213,*
	.space 48
	.endunpack
	unpack v3_16,1011,*
	.space 48
	.endunpack
	unpack[m] v3_8,951,*
	.space 48
	.endunpack
	unpack[imru] v4_32,81,*
	.space 48
	.endunpack
	unpack[i] v4_16,521,*
	.space 48
	.endunpack
	unpack[r] v4_8,930,*
	.space 48
	.endunpack
	unpack[m] v4_5,200,*
	.space 48
	.endunpack
	stcycl 4,3
	unpack[m] s_32,973,*
	.space 48
	.endunpack
	unpack[i] s_16,1011,*
	.space 48
	.endunpack
	unpack[imru] s_8,594,*
	.space 48
	.endunpack
	unpack v2_32,32,*
	.space 48
	.endunpack
	unpack[imru] v2_16,746,*
	.space 48
	.endunpack
	unpack v2_8,604,*
	.space 48
	.endunpack
	unpack[u] v3_32,538,*
	.space 48
	.endunpack
	unpack[imru] v3_16,664,*
	.space 48
	.endunpack
	unpack v3_8,1013,*
	.space 48
	.endunpack
	unpack[i] v4_32,679,*
	.space 48
	.endunpack
	unpack[i] v4_16,1013,*
	.space 48
	.endunpack
	unpack[imru] v4_8,469,*
	.space 48
	.endunpack
	unpack[m] v4_5,302,*
	.space 48
	.endunpack
	stcycl 8,3
	unpack[r] s_32,850,*
	.space 48
	.endunpack
	unpack[m] s_16,104,*
	.space 48
	.endunpack
	unpack[i] s_8,619,*
	.space 48
	.endunpack
	unpack[u] v2_32,414,*
	.space 48
	.endunpack
	unpack[r] v2_16,228,*
	.space 48
	.endunpack
	unpack[i] v2_8,668,*
	.space 48
	.endunpack
	unpack[i] v3_32,125,*
	.space 48
	.endunpack
	unpack[imru] v3_16,103,*
	.space 48
	.endunpack
	unpack[i] v3_8,282,*
	.space 48
	.endunpack
	unpack v4_32,816,*
	.space 48
	.endunpack
	unpack[i] v4_16,817,*
	.space 48
	.endunpack
	unpack v4_8,730,*
	.space 48
	.endunpack
	unpack v4_5,1003,*
	.space 48
	.endunpack
	stcycl 0,1
	unpack[m] s_32,1,*
	.space 48
	.endunpack
	unpack s_16,568,*
	.space 48
	.endunpack
	unpack[r] s_8,49,*
	.space 48
	.endunpack
	unpack[r] v2_32,321,*
	.space 48
	.endunpack
	unpack[u] v2_16,419,*
	.space 48
	.endunpack
	unpack[u] v2_8,143,*
	.space 48
	.endunpack
	unpack[m] v3_32,745,*
	.space 48
	.endunpack
	unpack[m] v3_16,871,*
	.space 48
	.endunpack
	unpack[u] v3_8,479,*
	.space 48
	.endunpack
	unpack[r] v4_32,87,*
	.space 48
	.endunpack
	unpack[r] v4_16,884,*
	.space 48
	.endunpack
	unpack[r] v4_8,451,*
	.space 48
	.endunpack
	unpack[m] v4_5,80,*
	.space 48
	.endunpack
	stcycl 0,0
	unpack[r] s_32,732,*
	.space 48
	.endunpack
	unpack[r] s_16,611,*
	.space 48
	.endunpack
	unpack[r] s_8,304,*
	.space 48
	.endunpack
	unpack[imru] v2_32,598,*
	.space 48
	.endunpack
	unpack[i] v2_16,255,*
	.space 48
	.endunpack
	unpack[r] v2_8,193,*
	.space 48
	.endunpack
	unpack[imru] v3_32,524,*
	.space 48
	.endunpack
	unpack[i] v3_16,784,*
	.space 48
	.endunpack
	unpack[imru] v3_8,860,*
	.space 48
	.endunpack
	unpack[r] v4_32,462,*
	.space 48
	.endunpack
	unpack v4_16,447,*
	.space 48
	.endunpack
	unpack[u] v4_8,528,*
	.space 48
	.endunpack
	unpack[imru] v4_5,318,*
	.space 48
	.endunpack
	stcycl 4,0
	unpack[r] s_32,673,*
	.space 48
	.endunpack
	unpack[i] s_16,709,*
	.space 48
	.endunpack
	unpack[m] s_8,237,*
	.space 48
	.endunpack
	unpack[imru] v2_32,492,*
	.space 48
	.endunpack
	unpack[m] v2_16,160,*
	.space 48
	.endunpack
	unpack[i] v2_8,1,*
	.space 48
	.endunpack
	unpack[m] v3_32,138,*
	.space 48
	.endunpack
	unpack[u] v3_16,678,*
	.space 48
	.endunpack
	unpack v3_8,253,*
	.space 48
	.endunpack
	unpack[i] v4_32,356,*
	.space 48
	.endunpack
	unpack[r] v4_16,323,*
	.space 48
	.endunpack
	unpack[m] v4_8,268,*
	.space 48
	.endunpack
	unpack[m] v4_5,940,*
	.space 48
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 1
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 2
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 3
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 4
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 5
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 6
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 7
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 8
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 9
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 10
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 11
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 12
	.endunpack
	stcycl 1,1
	unpack v3_8,0,*
	.space 13
	.endunpack
	unpack V4_32,0x3ff,1
	.word 1,2,3,4
	.endunpack
	unpack v4_32,foo,1
	.word 1,2,3,4
	.endunpack
	foo=5
	unpack[r] 4,1,v4_32,1,*
	.word 1,2,3,4
	.endunpack
	unpack 1,1,s_8,1,*
	.byte 1,2,3
	.endunpack
