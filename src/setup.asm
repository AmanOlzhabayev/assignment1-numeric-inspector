; Assignment 1 - Environment Setup
; Architecture: x86-64
; Assembler: NASM

section .data
    test_value dq 42

section .bss
    test_copy resq 1

section .text
global main

main:
    push rbp
    mov rbp, rsp

    mov rax, [test_value]
    mov [test_copy], rax

    xor eax, eax
    pop rbp
    ret
