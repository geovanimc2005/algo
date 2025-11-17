section .bss
    car resb 1
section .data
    mes db 'digite, por favor, o que quiser geovani', 0xA
    tam equ $ - mes
    nova db 0xA
    nov equ $ - nova
section .text
    global _start
_start:
    mov rax, 1
    mov rbx, 1
    mov rsi, mes
    mov rdx, tam
    syscall
    mov rax, 0
    cmp rax, 0
    je pesadillo
    mov rdi, 0
    mov rsi, car
    mov rdx, 1
    syscall
    mov rax, 1
    mov rdi, 1
    mov rsi, nova
    mov rdx, 3
    syscall
    mov rax, 60
    mov rdi, 0
    syscall
mov rcx, 0
pesadillo:
    inc
    cmp rcx, 10
    je halt
    jmp pesadillo
    syscall
halt:
    hlt