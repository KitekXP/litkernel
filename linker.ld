ENTRY(_start)

MEMORY {
    code  (rx) : ORIGIN = 0xffffffff80000000, LENGTH = 16M
    const (r)  : ORIGIN = 0xffffffff81000000, LENGTH = 16M
    vars  (rw) : ORIGIN = 0xffffffff82000000, LENGTH = 16M

    stack (rw) : ORIGIN = 0xffffffff83000000, LENGTH = 200M
}

PHDRS {
    executable PT_LOAD FLAGS(5) ALIGN(16K); /* R-X */
    readonly   PT_LOAD FLAGS(4) ALIGN(16K); /* R-- */
    readwrite  PT_LOAD FLAGS(6) ALIGN(16K); /* RW- */
}

SECTIONS {
    .limine_requests : {
        . = ALIGN(16K);
        __limine_start = .;
        KEEP(*(.limine_requests_start))
        KEEP(*(.limine_requests))
        KEEP(*(.limine_requests_end))
        . = ALIGN(16K);
        __limine_end = .;
    } > const :readonly

    .text : {
        . = ALIGN(16K);
        __text_start = .;
        *(.text.preinit)
        *(.text*)
        . = ALIGN(16K);
        __text_end = .;
    } > code :executable

    .rodata : {
        . = ALIGN(16K);
        __rodata_start = .;
        *(.rodata*)
        . = ALIGN(16K);
        __rodata_end = .;
    } > const :readonly

    .data : {
        . = ALIGN(16K);
        __data_start = .;
        *(.data*)
        . = ALIGN(16K);
        __data_end = .;
    } > vars :readwrite

    .bss : {
        . = ALIGN(16K);
        __bss_start = .;
        *(COMMON)
        *(.bss*)
        . = ALIGN(16K);
        __bss_end = .;
    } > vars :readwrite

    .stack (NOLOAD) : {
        . = ALIGN(16K);
        __stack_bottom = .;
        . = . + 200M
        . = ALIGN(16K);
        __stack_top = .;
    } > stack :stack

    /DISCARD/ : {
        *(.comment)
        *(.eh_frame)
        *(.note*)
        *(.interp)
        *(.dynamic)
        *(.dynsym)
        *(.dynstr)
        *(.gnu.hash)
    }
}
