OUTPUT_FORMAT("elf32-littlemips")
ENTRY(_start)
PHDRS { text PT_LOAD FILEHDR PHDRS; data PT_LOAD FLAGS(7); note PT_NOTE; }
SECTIONS {
  . = 0x100000 + SIZEOF_HEADERS;
  .text : { *(.text) } :text
  .rodata : { *(.rodata) *(.rdata) }
  .data 0x100200 : { *(.data) } :data
  _gp = . + 0x7ff0;
  .sdata : { *(.sdata) }
  .sbss : { *(.sbss) *(.scommon) }
  .bss : { *(.bss) *(COMMON) }
  .n : { *(.comment) } :note
  end = .;
}
