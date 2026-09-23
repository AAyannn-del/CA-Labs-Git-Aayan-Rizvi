.globl main

.text
main:
    addi a0, x0, 3         # First argument a = 3 (in x10 / a0)
    addi a1, x0, 4         # Second argument b = 4 (in x11 / a1)
    jal  ra, sum_of_squares # Call sum_of_squares, saves return address to ra (x1)

    addi a1, a0, 0         # Copy result from a0 to a1 for printing
    addi a0, x0, 1         
    ecall                  # Print 25 (since 3^2 + 4^2 = 9 + 16 = 25)

    addi a0, x0, 10        
    ecall


sum_of_squares:
    addi sp, sp, -8        # Make room for 2 words (8 bytes)
    sw   ra, 4(sp)         # Preserve return address (ra / x1)
    sw   a1, 0(sp)         # Preserve argument b (a1 / x11)


    jal  ra, square        # Call square(a) -> result returns in a0

    addi t0, a0, 0         # t0 = square(a)
    lw   a0, 0(sp)         # Retrieve original 'b' from stack into a0
    sw   t0, 0(sp)         # Save square(a) onto the stack in place of b

    jal  ra, square        # Call square(b) -> result returns in a0

    lw   t0, 0(sp)         # Restore square(a) from stack
    add  a0, t0, a0        # a0 = square(a) + square(b)

    lw   ra, 4(sp)         # Restore caller's return address
    addi sp, sp, 8         # Free stack frame
    jalr x0, 0(ra)         # Return to main

square:
    mul  a0, a0, a0        # a0 = num * num
    jalr x0, 0(ra)         # Return to caller