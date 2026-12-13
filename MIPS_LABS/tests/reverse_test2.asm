# even length
.data
arr: .word 1, 2, 3, 4
.text
.globl main
main:
    la   $a0, arr
    li   $a1, 4
    jal  reverse
    la   $t0, arr
    li   $t1, 0
drv_pr:
    li   $t2, 4
    beq  $t1, $t2, drv_done
    sll  $t2, $t1, 2
    add  $t2, $t0, $t2
    lw   $a0, 0($t2)
    li   $v0, 1
    syscall
    li   $a0, ' '
    li   $v0, 11
    syscall
    addi $t1, $t1, 1
    j    drv_pr
drv_done:
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "funcs.asm"
