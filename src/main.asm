
org 0x7C00
bits 16

main:
    cli

; Stop the cpu from executing beyond the end of our program
.halt:
    hlt
    jmp .halt

; add the signature for bios
times 510 -($-$$) db 0
dw 0AA55h