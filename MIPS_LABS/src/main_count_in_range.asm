# A main for trying count_in_range in MARS. Change the data and the arguments below,
# open this file, assemble it (not our_funcs.asm), and step into the call with F7.
# Or run it with: make run T=main_count_in_range.asm
.data
arr: .word 8, 1, -4, 9

.text
.globl main
main:
    la   $a0, arr               # a
    li   $a1, 4                 # n
    li   $a2, -4                # lo
    li   $a3, 8                 # hi
    jal  count_in_range
    move $a0, $v0               # print what came back
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "our_funcs.asm"
