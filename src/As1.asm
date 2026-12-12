section .data 

    byte_value      db  0x2A
    word_value      dw  0x1234
    dword_value     dd  0x12345678
    qword_value     dq  0x1122334455667788
    first_number    dq  125
    second_number   dq  8
    signed_number   dq  -37

    MULTIPLIER      equ 3

section .bss
    ;Task 2 for B
    stored_byte     resq 1
    stored_word     resq 1
    stored_dword    resq 1
    stored_qword    resq 1
    stored_first    resq 1
    stored_second   resq 1
    
    ; C part
    sum_result      resq 1DDDD
    sub_result      resq 1
    mul_result      resq 1
    div_quotient    resq 1
    div_remainder   resq 1
    signed_result   resq 1
    


section .text
global main
main:
    mov rbp, rsp; for correct debugging  
    ;Task 1 for B
    movzx   rax, byte [byte_value]
    movzx   rbx, word [word_value]
    mov     ecx, dword [dword_value]
    mov     rdx, qword [qword_value]
    mov     r8,  qword [first_number]
    mov     r9,  qword [second_number]

    ; Task 2 for B
    mov     [stored_byte],   rax
    mov     [stored_word],   rbx
    mov     [stored_dword],  rcx
    mov     [stored_qword],  rdx
    mov     [stored_first],  r8
    mov     [stored_second], r9
    
    ; C part
    
    mov     rax, [first_number]
    add     rax, [second_number] ; add means plus
    mov     [sum_result], rax

    mov     rax, [first_number]
    sub     rax, [second_number] ; minus
    mov     [sub_result], rax

    mov     rax, [first_number]
    imul    rax, [second_number] ; imul sounds goofy but okay
    mov     [mul_result], rax

    xor     rdx, rdx
    mov     rax, [first_number]
    mov     rbx, [second_number]
    div     rbx
    mov     [div_quotient],  rax
    mov     [div_remainder], rdx

    mov     rax, [signed_number] ; negative number
    add     rax, [second_number]
    mov     [signed_result], rax
    
    xor     eax, eax   
    ret              
