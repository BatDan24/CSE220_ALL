# character that does not appear
.data
text: .asciiz "mississippi"
.text
.globl main
main:
    la   $a0, text
    li   $a1, 'z'
    li   $v0, -999
    jal  count_char
    move $a0, $v0
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "funcs.asm"
