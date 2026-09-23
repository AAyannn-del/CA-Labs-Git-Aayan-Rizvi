.globl main

.data

array: .word 25, 64, 12, 90, 3
len:   .word 5

.text
main:
   
    la   x10, array            # x10 = base address of array
    lw   x11, len              # x11 = length (5)
    jal  x1, bubble            # Call bubble(array, 5)


    la   s0, array             # Pointer to array
    lw   s1, len               # Total count
    li   s2, 0                 # Loop index = 0

print_loop:
    bge  s2, s1, exit_program  # If index >= len, finish
    slli t0, s2, 2
    add  t0, s0, t0
    lw   a1, 0(t0)             # Load integer into a1 for printing

    li   a0, 1                 
    ecall

    
    li   a1, 32                # ASCII code for space ' '
    li   a0, 11                
    ecall

    addi s2, s2, 1
    j    print_loop

exit_program:
    li   a0, 10                
    ecall

bubble:
    beq  x10, x0, exit         # If a == NULL, return
    beq  x11, x0, exit         # If len == 0, return

    addi x5, x0, 0             # i = 0

outer_loop:
    bgeu x5, x11, exit         # If i >= len, done

    addi x6, x5, 0             # j = i

inner_loop:
    bgeu x6, x11, outer_next   # If j >= len, advance outer loop


    slli x7, x5, 2             # x7 = i * 4
    add  x7, x10, x7           # x7 = &a[i]
    lw   x28, 0(x7)            # x28 = a[i]


    slli x29, x6, 2            # x29 = j * 4
    add  x29, x10, x29         # x29 = &a[j]
    lw   x30, 0(x29)           # x30 = a[j]

    bge  x28, x30, no_swap


    sw   x30, 0(x7)            # a[i] = a[j]
    sw   x28, 0(x29)           # a[j] = temp

no_swap:
    addi x6, x6, 1             # j++
    j    inner_loop

outer_next:
    addi x5, x5, 1             # i++
    j    outer_loop

exit:
    jalr x0, 0(x1)             # Return to main