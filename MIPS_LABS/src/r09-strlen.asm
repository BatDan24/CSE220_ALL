# Recitation 9: strlen. Prints 11.
        .data
text:   .asciiz "mississippi"

        .text
main:   la   $a0, text
        jal  strlen
        move $a0, $v0
        li   $v0, 1
        syscall
        li   $a0, '\n'
        li   $v0, 11
        syscall
        li   $v0, 10
        syscall

# strlen($a0 = string) -> $v0, the number of bytes before the terminating 0.
strlen: move $v0, $zero
sl_loop:
        lb   $t0, 0($a0)
        beqz $t0, sl_done
        addi $v0, $v0, 1
        addi $a0, $a0, 1
        j    sl_loop
sl_done:
        jr   $ra
