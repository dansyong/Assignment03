.globl compareAges
.text
compareAges:
    push %rbp
    mov %rsp, %rbp

    mov $0, %rax
    mov (%rdi), %rcx
    mov (%rsi), %rdx

.test:

    cmp %rcx, %rdx
    je .true
    jmp .end

.true:
    mov $1, %rax
    jmp .end

.end:
    pop %rbp
    ret