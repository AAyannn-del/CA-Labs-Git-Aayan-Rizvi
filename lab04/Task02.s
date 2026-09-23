.globl main

.text
main:
    addi a0, x0, 5         # Set argument num = 5 (in x10 / a0)
    jal  ra, ntri          # Call ntri(5), save return address into ra (x1)

    addi a1, a0, 0         # Move result from a0 to a1 for printing
    addi a0, x0, 1         # ecall service code 1: print integer
    ecall                  # Environment call to print integer in a1

    addi a0, x0, 10        # ecall service code 10: program exit
    ecall


ntri:
    
    addi sp, sp, -8        # Allocate 8 bytes on the stack for 2 words
    sw   ra, 4(sp)         # Preserve return address (ra / x1)
    sw   a0, 0(sp)         # Preserve caller's argument num (a0 / x10)

    
    addi t0, x0, 1         # t0 = 1
    bgt  a0, t0, L1        # If num > 1, jump to recursive case L1

    addi a0, x0, 1         # Return value = 1
    addi sp, sp, 8         # Deallocate stack frame
    jalr x0, 0(ra)         # Return to caller


L1:
    addi a0, a0, -1        # Set argument for next call: num - 1
    jal  ra, ntri          # Recursive call: ntri(num - 1)


    addi t1, a0, 0         # t1 = result of ntri(num - 1)
    lw   a0, 0(sp)         # Restore original num from stack
    lw   ra, 4(sp)         # Restore original return address from stack
    addi sp, sp, 8         # Deallocate stack frame (pop 8 bytes)

    add  a0, a0, t1        # a0 = num + ntri(num - 1)
    jalr x0, 0(ra)         # Return to caller