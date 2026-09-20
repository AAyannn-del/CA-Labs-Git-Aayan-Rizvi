main:
    # load arguments: g=4, h=3, i=2, j=1
    li x10, 4
    li x11, 3
    li x12, 2
    li x13, 1

    li x18, 10
    li x19, 20
    li x20, 30

    jal x1, calee      # call leaf_example
    j out

calee:
    addi sp, sp, -12
    sw x18, 0(sp)      # save old x18
    sw x19, 4(sp)      # save old x19
    sw x20, 8(sp)      # save old x20

    li x20, 0
    add x18, x10, x11  # x18 = g + h
    add x19, x12, x13  # x19 = i + j
    sub x20, x18, x19  # f = (g + h) - (i + j)

    mv x10, x20        # put return value f into x10

    lw x20, 8(sp)
    lw x19, 4(sp)
    lw x18, 0(sp)
    addi sp, sp, 12    # cleaning the stack

    jalr x0, 0(x1)     # return back to main

out:
end:
    j end               