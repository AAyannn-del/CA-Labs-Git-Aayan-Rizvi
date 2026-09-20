main:
    li   a0, 0x100      # base address of array v[]
    li   a1, 0          # index k = 0

    li   t0, 10         # test value 1
    li   t1, 20         # test value 2
    sw   t0, 0(a0)      # put 10 in v[0]
    sw   t1, 4(a0)      # put 20 in v[1]

    jal  ra, swapping   # call the swap function

    lw   s0, 0(a0)      # check new v[0] 
    lw   s1, 4(a0)      # check new v[1] 
    j    end            # skip to the end

swapping:
    slli t1, a1, 2      # k * 4 to get byte offset
    add  t1, a0, t1     # address of v[k]
    lw   t0, 0(t1)      # temp = v[k]
    lw   t2, 4(t1)      # load v[k+1]
    sw   t2, 0(t1)      # v[k] = v[k+1]
    sw   t0, 4(t1)      # v[k+1] = temp
    jalr x0, 0(ra)      # returining

end:
    j    end            