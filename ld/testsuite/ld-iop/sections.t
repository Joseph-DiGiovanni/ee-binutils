ENTRY (__start)
MEMORY
{
  boot : ORIGIN = 0x100, LENGTH = 0x100
  ram (w) : ORIGIN = 0x8000, LENGTH = 128K
}
SECTIONS
{
  .text : { *(.text) } > boot
  .data : AT (0x300)
  {
    first = .;
    _gp = . + 0x100;
    *(.data)
    *(.sdata)
    . = ALIGN (16);
    BYTE (1); SHORT (2); LONG (3);
  } > ram = 0x1234
  .bss : { *(.sbss) *(.scommon) *(COMMON) } > ram
  last = .;
}
