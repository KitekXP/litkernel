.section .text.preinit

.global _start

.extern kmain
.extern __stack_top

_start:
        cli
        xor %rbp, %rbp

        mov %rdi, %r12
        mov %rsi, %r13

        lea __stack_top(%rip), %rsp
        cld

        mov %r12, %rdi
        mov %r13, %rsi

        call kmain


_halt:
        hlt
        jmp _halt
