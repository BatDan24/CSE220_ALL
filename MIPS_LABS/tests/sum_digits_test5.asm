# the largest positive word
.data
.text
.globl main
main:
    li   $a0, 2147483647
    li   $v0, -999
    jal  sum_digits
    move $a0, $v0
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "funcs.asm"
