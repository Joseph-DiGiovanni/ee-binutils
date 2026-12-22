OUTPUT_ARCH(mips)
ENTRY(_start)
MEMORY { ram : ORIGIN = 0x100000, LENGTH = 0x100000
  spr (w) : ORIGIN = 0x70000000, LENGTH = 0x400 }
SECTIONS
{
  .text 0x100000 : { *(.text) *(.text.*) *(.gnu.linkonce.t*) } > ram =0xffffffff
  _gp = 0x100400;
  .rodata : { *(.rodata) *(.rdata) FILL(0x1234) . = . + 6; } > ram
  .data ALIGN(64) : { _d = .; *(.data) CREATE_OBJECT_SYMBOLS BYTE(1) SHORT(2) LONG(_d) SQUAD(-1) QUAD(5) } > ram
  .sdata : { *(.sdata) *(.lit4) } > ram
  .ovl : AT(0x180000) { *(mysec) } > spr
  .sbss (NOLOAD) : { *(.sbss) *(.scommon) } > ram
  .bss (NOLOAD) : { *(.bss) *(COMMON) }
  _load = LOADADDR(.ovl); _sz = SIZEOF(.data); _ad = ADDR(.bss);
  end = .;
  _end = .;
  .rel.dyn : { *(.rel.dyn) } > ram
  /DISCARD/ : { *(.reginfo) *(.comment) }
}
