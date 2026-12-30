global _start

section .data
prompt db "benfills@lab:~$ "
lenprompt equ $ - prompt

section .bss
wadah resb 128
lenwadah equ $ - wadah

section .text
_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt
    mov rdx, lenprompt
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, wadah
    mov rdx, lenwadah
    syscall

    cmp rax, 0
    jz exit

    lea rcx, [rax-1]
    xor rdx, rdx
    cmp byte [wadah+rcx], `\n`
    movzx rbx, byte [wadah+rcx]
    cmovz rbx, rdx
    mov byte [wadah+rcx], bl

    mov rdx, rax
    mov rax, 1
    mov rdi, 1
    syscall

    mov rbx, `exit`
    cmp qword [rsi], rbx
    mov qword [wadah], 0
    jnz _start

exit:
    mov rax, 60
    mov rdi, 0
    syscall
