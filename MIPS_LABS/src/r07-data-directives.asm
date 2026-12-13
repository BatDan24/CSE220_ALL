# Recitation 7, Part 3: data directives.
# Assemble it and read the Data Segment. Check the ASCII box to see the strings.
        .data
count:  .word 7               # one 32-bit word
list:   .word 3, -1, 4        # three words, one after another
flags:  .byte 1, 0, 1         # three bytes
name:   .asciiz "Ada"         # 'A' 'd' 'a' and a terminating 0: 4 bytes
raw:    .ascii "Ada"          # 3 bytes, no terminating 0
buf:    .space 16             # 16 bytes of zeros
        .align 2              # pad to the next multiple of 4 (2 to the power 2)
last:   .word 99              # aligned, so lw can load it

        .text
main:   lw   $t0, last
        li   $v0, 10
        syscall
