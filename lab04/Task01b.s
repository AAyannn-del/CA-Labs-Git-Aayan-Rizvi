.globl main

.text
main:

    addi x10, x0, 5       # Set input argument n = 5 (in x10 / a0)
    jal  x1, fact_iter     # Call fact_iter(5), link return address into x1 (ra)

    addi a1, x10, 0        # Move computed result from x10 to a1 for printing
    addi a0, x0, 1         # ecall service 1: print integer
    ecall                  # Prints 120 (5! = 120)

    addi a0, x0, 10        # ecall service 10: exit
    ecall

fact_iter:
    addi x5, x0, 1         # acc = 1 (using temporary register x5 for acc)

loop:
    ble  x10, x0, exit     # while (n <= 0) break -> exit loop
    mul  x5, x5, x10       # acc = acc * n
    addi x10, x10, -1      # n = n - 1
    beq  x0, x0, loop      # unconditional jump back to loop

exit:
    addi x10, x5, 0        # move return value into x10 (return acc)
    jalr x0, 0(x1)         # return to caller