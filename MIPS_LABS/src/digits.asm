# Part 5: Digits. Keep these strings; the tests match them exactly.
.data
prompt:    .asciiz "Enter n: \n"
count_msg: .asciiz "\ncount = "
sum_msg:   .asciiz "\nsum = "
nl:        .asciiz "\n"

.text
.globl main
main:
    # Read n. Print its digits in reverse, then how many there are and their sum.
    li   $v0, 10
    syscall
