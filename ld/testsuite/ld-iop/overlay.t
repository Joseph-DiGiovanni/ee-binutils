ENTRY (__start)
PHDRS
{
  text PT_LOAD FILEHDR PHDRS;
  data PT_LOAD;
}
SECTIONS
{
  . = 0x10000 + SIZEOF_HEADERS;
  .text : { *(.text) } :text
  OVERLAY 0x20000 :
  {
    .one { main.o(.sdata) }
    .two { data.o(.sdata) }
  } :data
  .rest : { *(.data) *(.sbss) *(.scommon) *(COMMON) }
  _gp = 0x20100;
  PROVIDE (und = SIZEOF (.one) + ADDR (.two));
  /DISCARD/ : { *(.reginfo) }
}
