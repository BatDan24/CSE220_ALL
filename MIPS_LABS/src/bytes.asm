# Part 2: Byte Explorer. Keep these words.
.data
w:  .word 0x12345678
w2: .word 0x89ABCDEF

.text
.globl main
main:
    # Print the four bytes of w with lbu, a blank line, then the four bytes of w2 with lb.
    li   $v0, 10
    syscall
