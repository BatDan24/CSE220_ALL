# A main for trying sum_of_squares in MARS. Change the data and the arguments below,
# open this file, assemble it (not our_funcs.asm), and step into the call with F7.
# Or run it with: make run T=main_sum_of_squares.asm
.data

.text
.globl main
main:
    li   $a0, 4                 # n
    jal  sum_of_squares
    move $a0, $v0               # print what came back
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "our_funcs.asm"
