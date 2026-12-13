# Recitation 9: sum an array of words. Prints 13.
        .data
arr:    .word 3, -7, 12, 5, 0

        .text
main:   la   $a0, arr
        li   $a1, 5
        jal  sum_array
        move $a0, $v0
        li   $v0, 1
        syscall
        li   $a0, '\n'
        li   $v0, 11
        syscall
        li   $v0, 10
        syscall

# sum_array($a0 = array, $a1 = n) -> $v0, the sum. A leaf, so no stack frame.
# Element i is at base + 4i: sll by 2 gives i * 4.
sum_array:
        li   $v0, 0               # sum
        li   $t0, 0               # i
sa_loop:
        bge  $t0, $a1, sa_done
        sll  $t1, $t0, 2          # i * 4
        add  $t1, $a0, $t1        # &a[i]
        lw   $t2, 0($t1)
        add  $v0, $v0, $t2
        addi $t0, $t0, 1
        j    sa_loop
sa_done:
        jr   $ra
