main:
    li   a0, 0x200          # destination address (x[])
    li   a1, 0x100          # source address (y[])

    li   t0, 72             # ASCII for 'H'
    li   t1, 105            # ASCII for 'i'
    li   t2, 33             # ASCII for '!'
    sb   t0, 0(a1)          # store 'H'
    sb   t1, 1(a1)          # store 'i'
    sb   t2, 2(a1)          # store '!'
    sb   zero, 3(a1)        # null terminator '\0'

    jal  ra, Gothen         # call strcpy function

    lbu  s0, 0(a0)          #  'H'
    lbu  s1, 1(a0)          #  'i'
    lbu  s2, 2(a0)          #  '!'
    lbu  s3, 3(a0)          #  0
    j    end

Gothen:
    li   t0, 0              # i = 0

    inloop:
        add  t1, t0, a1     # address of y[i]
        lbu  t2, 0(t1)      # load byte y[i]
        add  t3, t0, a0     # address of x[i]
        sb   t2, 0(t3)      # x[i] = y[i]
        beq  t2, zero, exitloop  # stop if we copied '\0'
        addi t0, t0, 1      # i++
        j    inloop         

    exitloop:
        jalr x0, 0(ra)      

end:
    j    end                