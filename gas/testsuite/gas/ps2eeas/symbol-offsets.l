.data;.word 0;c:;.word 1;.text;lw $2,c+4
  exit 0
  object 576
.data;.word 0;.globl c;c:;.word 1;.text;lw $2,c+4
  exit 0
  object 576
.data;.word 0;c:;.word 1;.text;la $2,c+4
  exit 0
  object 576
.data;.word 0;c:;.word 1;.text;lw $2,%lo(c+4)($3)
  exit 0
  object 564
.data;.word 0;c:;.word 1;.text;lui $2,%hi(c+4);lw $2,%lo(c+4)($2)
  exit 0
  object 576
.data;.word 0;c:;.word 1;.text;lw $2,c
  exit 0
  object 576
