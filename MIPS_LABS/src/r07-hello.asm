# Recitation 7, Part 1: Hello, MARS.
# Assemble (F3), then run it all (F5) or one instruction at a time (F7).
        .data
hello:  .asciiz "Hello, MIPS!\n"

        .text
main:   li   $v0, 4          # syscall 4: print the string at $a0
        la   $a0, hello
        syscall
        li   $v0, 10         # syscall 10: exit
        syscall
