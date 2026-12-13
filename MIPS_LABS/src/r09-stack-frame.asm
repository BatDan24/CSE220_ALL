# Recitation 9: a stack frame.
# Step through it with F7. Watch $sp go down by 12 and come back, and $s0 and $s1 get their
# old values back after f returns.
        .text
main:   li   $s0, 1              # the caller's values
        li   $s1, 2
        jal  f
        li   $v0, 10             # $s0 is 1 and $s1 is 2 again
        syscall

f:      addi $sp, $sp, -12       # room for three words
        sw   $ra, 8($sp)         # f calls other functions, so save $ra
        sw   $s0, 4($sp)         # f uses $s0 and $s1, so save the caller's values
        sw   $s1, 0($sp)
        # ... the body, which may jal other functions ...
        li   $s0, 100
        li   $s1, 200
        lw   $s1, 0($sp)
        lw   $s0, 4($sp)
        lw   $ra, 8($sp)
        addi $sp, $sp, 12
        jr   $ra
