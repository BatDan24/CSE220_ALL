# Part 3: Shifts. Keep these strings; the tests match them exactly.
.data
prompt: .asciiz "Enter n: \n"
s_10n:  .asciiz "10n = "
s_n4:   .asciiz "\nn/4 = "
nl:     .asciiz "\n"

.text
.globl main
main:
    # Read n. Print 10n as 8n + 2n, and n/4 rounded down, using shifts and add.
    li   $v0, 10
    syscall
