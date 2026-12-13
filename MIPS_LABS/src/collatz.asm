# Part 4: Collatz. Keep these strings; the tests match them exactly.
.data
prompt: .asciiz "Enter n: \n"
steps:  .asciiz "\nsteps: "
nl:     .asciiz "\n"

.text
.globl main
main:
    # Read n. Until it is 1, halve it when even and replace it with 3n + 1 when odd.
    # Print each new value followed by a space, then the number of steps.
    li   $v0, 10
    syscall
