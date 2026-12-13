# Recitation 7, Part 2: loads, stores and endianness.
# Step through it with F7 and watch $t1 in the Registers pane, and w in the Data Segment.
        .data
w:      .word 0x12345678     # bytes at w, w+1, w+2, w+3: 78 56 34 12
pad:    .word 0
x:      .word 0x89ABCDEF     # bytes at x, x+1, x+2, x+3: EF CD AB 89
out:    .word 0

        .text
main:   la   $t0, w
        la   $t2, out
        lw   $t1, 8($t0)     # load the word (4 bytes) at $t0 + 8, which is x
        sw   $t1, 0($t2)     # store a word, into out

        lb   $t1, 1($t0)     # load a byte, sign-extended: 0x00000056
        lh   $t1, 2($t0)     # load a halfword (2 bytes), sign-extended: 0x00001234

        la   $t0, x          # every byte of x has its top bit set
        lh   $t1, 2($t0)     # sign-extended: 0xFFFF89AB
        lhu  $t1, 2($t0)     # load a halfword, zero-extended: 0x000089AB
        lb   $t1, 1($t0)     # sign-extended: 0xFFFFFFCD
        lbu  $t1, 1($t0)     # load a byte, zero-extended: 0x000000CD

        la   $t0, w
        sb   $t1, 3($t0)     # store the low byte of $t1: w becomes 0xCD345678

        li   $v0, 10
        syscall
