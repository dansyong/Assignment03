.globl compareAges

compareAges:
    push %rbp 
    mov %rsp, %rbp

    mov $0, %rax    # set up our output, we default to 0
    # copy what the function parameters are pointing to
    # offset by 4 so that we reach the age not the id
    mov 4(%rdi), %rcx
    mov 4(%rsi), %rdx

.test:
    cmp %rcx, %rdx      # compare the two ages
    je .true            # if the ages are equal, we can jump to the true function
    jmp .end            # if the ages aren't equal, we jump to the end, no change to rax (stays 0)

.true:
    mov $1, %rax        # output becomes 1
    jmp .end

.end:
    pop %rbp
    ret