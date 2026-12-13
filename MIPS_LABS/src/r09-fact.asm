# Recitation 9: recursive factorial. Prints 120.
# Put the Data Segment on the stack (choose current $sp in its menu) and step through it with
# F7. One frame appears per call, and leaves as each call returns.
        .text
main:   li   $a0, 5
        jal  fact
        move $a0, $v0
        li   $v0, 1
        syscall
        li   $a0, '\n'
        li   $v0, 11
        syscall
        li   $v0, 10
        syscall

# int fact(int n) { return n < 2 ? 1 : n * fact(n - 1); }
fact:   addi $sp, $sp, -8
        sw   $ra, 4($sp)
        sw   $a0, 0($sp)          # n is needed after the recursive call
        li   $t0, 2
        bge  $a0, $t0, recurse
        li   $v0, 1               # base case
        addi $sp, $sp, 8
        jr   $ra
recurse:
        addi $a0, $a0, -1
        jal  fact                 # $v0 = fact(n - 1)
        lw   $a0, 0($sp)          # get n back
        lw   $ra, 4($sp)
        addi $sp, $sp, 8
        mul  $v0, $a0, $v0
        jr   $ra
