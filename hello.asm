section .data
    msg db "Hello World!", 10
    len equ $ - msg

section .text
    global _start

_start:
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, msg        ; адрес на текста
    mov rdx, len        ; дължина
    syscall

    mov rax, 60         ; sys_exit
    xor rdi, rdi        ; код 0
    syscall
