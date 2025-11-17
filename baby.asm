;este codigo apenas serve para escrever uma mensagem deste tipo
section .data
    msg db "geovani rocks", 0xA ; eu tinha este apelido na infancia até hoje não sei o porque...
    len equ $ - msg
section .text
    global _start
_start:
    mov rax, 1 ; função para ligar o output
    mov rdi, 1 ; iniciar o indice
    mov rsi, msg ; o que mostrar
    mov rdx, len ; tamanho da mensagem
    syscall      ; executar a mensagem
    mov rax, 60 ; saida
    mov rdi, 0 ; e fechar a abertura
    syscall ; executar esta ultima instrução