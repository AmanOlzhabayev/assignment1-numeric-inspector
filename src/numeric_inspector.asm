; Assignment 1 - Numeric Data Inspector
; Architecture: x86-64
; Assembler: NASM
section .data

    ; Variables with different data sizes
    byte_value      db 0x2A
    word_value      dw 0x1234
    dword_value     dd 0x12345678
    qword_value     dq 0x1122334455667788

    ; Numbers for arithmetic operations
    first_number    dq 125
    second_number   dq 8
    signed_number   dq -37

    ; Constant
    MULTIPLIER equ 3


section .bss

    ; Copies of values loaded from memory
    copy_byte       resq 1
    copy_word       resq 1
    copy_dword      resq 1
    copy_qword      resq 1
    copy_first      resq 1
    copy_second     resq 1
    copy_signed     resq 1

    ; Arithmetic results
    add_result      resq 1
    sub_result      resq 1
    mul_result      resq 1
    div_quotient    resq 1
    div_remainder   resq 1
    signed_result   resq 1


section .text

global main

main:
   push rbp
    mov rbp, rsp; 
    push rbx
    ; PART B - TASK 1
    ; Load values from memory into registers

    movzx rax, byte [byte_value]
    mov [copy_byte], rax

    movzx rax, word [word_value]
    mov [copy_word], rax

    mov eax, dword [dword_value]
    mov [copy_dword], rax

    mov rax, qword [qword_value]
    mov [copy_qword], rax

    mov rax, [first_number]
    mov [copy_first], rax

    mov rax, [second_number]
    mov [copy_second], rax

    mov rax, [signed_number]
    mov [copy_signed], rax


    ; PART C - TASK 1
    ; Addition: 125 + 8 = 133

    mov rax, [first_number]
    mov rbx, [second_number]
    add rax, rbx
    mov [add_result], rax


    ; PART C - TASK 2
    ; Subtraction: 125 - 8 = 117

    mov rax, [first_number]
    mov rbx, [second_number]
    sub rax, rbx
    mov [sub_result], rax


    ; PART C - TASK 3
    ; Multiplication: 125 * 8 = 1000

    mov rax, [first_number]
    mov rbx, [second_number]
    imul rax, rbx
    mov [mul_result], rax


    ; PART C - TASK 4
    ; Unsigned division: 125 / 8
    ; Quotient = 15, Remainder = 5

    mov rax, [first_number]
    mov rbx, [second_number]
    xor rdx, rdx
    div rbx

    mov [div_quotient], rax
    mov [div_remainder], rdx


    ; PART C - SIGNED ARITHMETIC
    ; -37 + 8 = -29

    mov rax, [signed_number]
    mov rbx, [second_number]
    add rax, rbx
    mov [signed_result], rax


    ; End of program
    xor eax, eax
    pop rbx
    mov rsp, rbp
    pop rbp
    ret
