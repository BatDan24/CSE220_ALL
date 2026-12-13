# sample array: 3, -7, 12, 5, 0
.data
arr: .word 3, -7, 12, 5, 0
.text
.globl main
main:
    la   $a0, arr
    li   $a1, 5
    li   $v0, -999
    jal  find_max
    move $a0, $v0
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "funcs.asm"
