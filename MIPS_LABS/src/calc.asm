# Part 1: Two Numbers. Keep these strings; the tests match them exactly.
.data
prompt: .asciiz "Enter an integer: \n"
s_sum:  .asciiz "sum = "
s_diff: .asciiz "\ndifference = "
s_and:  .asciiz "\nand = "
s_or:   .asciiz "\nor = "
s_xor:  .asciiz "\nxor = "
nl:     .asciiz "\n"

.text
.globl main
main:
    # Read two integers, then print their sum, difference, and, or, and xor.
    li   $v0, 10
    syscall
