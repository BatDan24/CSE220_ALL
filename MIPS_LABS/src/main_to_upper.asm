# A main for trying to_upper in MARS. Change the data and the arguments below,
# open this file, assemble it (not our_funcs.asm), and step into the call with F7.
# Or run it with: make run T=main_to_upper.asm
.data
text: .asciiz "MIPS is fun"

.text
.globl main
main:
    la   $a0, text              # s
    jal  to_upper
    move $a0, $v0               # print what came back
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    la   $a0, text              # print the string afterwards
    li   $v0, 4
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "our_funcs.asm"
