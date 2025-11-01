.globl findPaymentsSum

findPaymentsSum:
    push %rbp
    mov %rsp, %rbp

    mov $0, %rax    # set up our output
    mov $0, %rbx    # used to track our current index

.loop: 
    cmp %rsi, %rbx      # compare our current index to the second function parameter (num of payments)
    jge .end        # if the index is greater, we jump to the end

    # copy the payment which is stored at:
    # the address of what the first function parameter is pointing to, offset by 8 bytes to reach the payments array
    # and scaled by 4 because each element takes up 4 bytes (int)
    mov 8(%rdi, %rbx, 4), %r12
    add %r12, %rax                  # add the payment to our total

    inc %rbx        # increment our index
    jmp .loop       # jump back to the start of the loop

.end:
    pop %rbp
    ret