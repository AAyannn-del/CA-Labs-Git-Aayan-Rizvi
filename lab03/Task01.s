
main:
    addi x10, x0, 12       # First argument (a = 12), loaded into x10 (a0)
    addi x11, x0, 12       # Second argument (b = 12), loaded into x11 (a1)

    jal x1, sum            # Jump to 'sum' and save return address in x1 (ra)

    addi x11, x10, 0       # Move the returned sum from x10 into x11 to print it
    li x10, 1              
    ecall                  

    j Exit                 

sum:
    add x10, x11, x10      # x10 = x11 + x10 
    jalr x0, 0(x1)         # Return back to caller

Exit:
end:
    j end                 