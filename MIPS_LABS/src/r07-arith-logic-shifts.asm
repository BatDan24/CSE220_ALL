# Recitation 7, Part 4: arithmetic, logic and shifts.
# Step through it with F7. Each line overwrites $t2, so watch it change.
        .text
main:   li   $t0, 0xF0000000
        li   $t1, 0x0FF00000

        add  $t2, $t0, $t1     # $t2 = $t0 + $t1
        addi $t2, $t0, -5      # immediate: a 16-bit signed constant
        sub  $t2, $t0, $t1
        and  $t2, $t0, $t1     # keep the bits both have: test whether bits are set
        or   $t2, $t0, $t1     # set bits
        xor  $t2, $t0, $t1     # flip bits
        andi $t2, $t0, 0xFF    # immediates for logic are zero-extended
        sll  $t2, $t0, 3       # shift left 3: times 8
        srl  $t2, $t0, 4       # shift right, filling with zeros: 0x0F000000
        sra  $t2, $t0, 4       # shift right, filling with copies of the sign bit: 0xFF000000

        li   $v0, 10
        syscall
