.globl findSalariesSum

findSalariesSum:
    push %rbp
    mov %rsp, %rbp

    mov $0, %rax    # set up our output
    mov $0, %rbx    # used to track our current index

.loop:
    cmp %rsi, %rbx      # compare the current index to the second function parameter (size of array employees)
    jge .end            # if we're greater than or equal to the size, jump to the end

    # this is the scale factor of mov, but we are restricted to moving by 1, 2, 4, or 8 so we do it separately
    # we need to scale by 12 because each employee is 12 bytes (8 byte char + 4 byte int)
    mov %rbx, %rcx      # copy the index to a new register
    imul $12, %rcx      # multiply the index by 12

    mov 8(%rdi, %rcx), %r13     # move the salary into a different register, offset by 8 to skip past the char array
    add %r13, %rax      # add the salary to the total

    inc %rbx        # increment the index
    jmp .loop       # jump to the start of the loop

.end:
    pop %rbp
    ret