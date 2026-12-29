global _start

section .data
prompt db "benfills@VadlanMilan:~$ "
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

    mov rdx, rax
    mov rax, 1
    mov rdi, 1
    syscall

    mov rbx, 0x0000000A74697865
    cmp qword [rsi], rbx
    mov qword [wadah], 0
    jnz _start
    mov rax, 60
    mov rdi, 0
    syscall
