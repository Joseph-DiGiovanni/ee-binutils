SECTIONS { .text : { *(EXCLUDE_FILE(min.o) .text) *(.text) } }
