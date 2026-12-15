
org 0x7C00
bits 16

%define ENDL 0x0D, 0x0A

start:
    jmp main

;
; Prints a string to the screen
; Params: 
;   - ds:si points to string
;
puts:
    ; save registers we will modify
    push si
    push ax

.loop:
    lodsb           ; loads next character in al
    or al, al       ; verify if next character is null
    jz .done

    mov ah, 0x0e
    mov bh, 0
    int 0x10

    jmp .loop        

.done:
    pop ax
    pop si
    ret

main:
    ; setup data segments, grows up from address 0
    mov ax, 0
    mov ds, ax
    mov es, ax

    ; setup stack, grows down from address 0x7C00
    mov ss, ax
    mov sp, 0x7C00

    ; print message
    mov si, msg_hello
    call puts

    cli

; Stop the cpu from executing beyond the end of our program
.halt:
    hlt
    jmp .halt


msg_hello: db 'hello world!', ENDL, 0

; add the signature for bios
times 510 -($-$$) db 0
dw 0AA55h
 
