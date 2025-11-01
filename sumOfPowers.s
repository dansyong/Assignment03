.globl sumOfPowers
.text
sumOfPowers:
    push %rbp
    mov %rsp, %rbp
    
    mov $0, %rax
    mov $1, %rcx

.loop:
    cmp %rdi, %rcx
    ja .end

    mov %rcx, %rdx
    imul %rdx, %rdx
    add %rdx, %rax

    inc %rcx
    jmp .loop

.end:
    pop %rbp
    ret