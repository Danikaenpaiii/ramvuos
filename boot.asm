BITS 16
ORG 0x7C00

KERNEL_ADDR equ 0x1000
KERNEL_SECTORS equ 4

start:
    mov [BOOT_DRIVE], dl

    mov ah, 0x02        ; read sectors
    mov al, KERNEL_SECTORS
    mov ch, 0x00
    mov dh, 0x00
    mov cl, 0x02        ; sector 2
    mov dl, [BOOT_DRIVE]
    mov bx, KERNEL_ADDR
    int 0x13

    jc disk_error

    jmp KERNEL_ADDR

disk_error:
    mov ah, 0x0E
    mov al, 'E'
    int 0x10
    jmp $

BOOT_DRIVE db 0

times 510-($-$$) db 0
dw 0xAA55

