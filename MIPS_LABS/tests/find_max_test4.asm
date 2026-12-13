# maximum at the end
.data
arr: .word 1, 2, 3, 9
.text
.globl main
main:
    la   $a0, arr
    li   $a1, 4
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
