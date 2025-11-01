.globl sumOfPowers

sumOfPowers:
    push %rbp
    mov %rsp, %rbp
    
    mov $0, %rax    # rax acts as our return, which is the sum, initialize to 0
    mov $1, %rcx    # rcx is used to track our current number, we start at 1

.loop:
    cmp %rdi, %rcx  # compare the number passed in the function parameter to the current number
    jg .end     # if we have that the current number is greater, jump to the end function

    # otherwise, we continue
    mov %rcx, %rdx      # copy the index number to a different register
    imul %rdx, %rdx     # multiply the number by itself and save it to the same register
    add %rdx, %rax      # add number to the resulting sum saved in rax

    inc %rcx    # increment the current number
    jmp .loop   # jump to the start of the loop

.end:
    pop %rbp
    ret