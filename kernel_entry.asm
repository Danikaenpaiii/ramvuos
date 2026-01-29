BITS 16
GLOBAL _start
EXTERN kernel_main

_start:
    cli
    call kernel_main
.hang:
    hlt
    jmp .hang
