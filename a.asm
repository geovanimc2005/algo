section .data
    msg db "please ", 0xA
    len equ $ - msg
section .bss
    res resb 1
section .text
    global _start
_start:
    mov rax, 2 ; atribui 2 ao rax
    mov rbx, 4 ; atribui 4 ao rbx
    add rax, rbx ; soma os dois anteriores
    add rax, '0' ; 
    mov [res], al
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, len
    syscall
    mov rax, 1
    mov rdi, 1
    mov rsi, res
    mov rdx, 1
    syscall
    
    mov rax, 60
    mov rdi, 0
    syscall