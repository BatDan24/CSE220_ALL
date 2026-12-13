.data
arr: .word 3, -7, 12, 5, 0
text: .asciiz "mississippi"
saved_v: .word 0, 0, 0
stack_before: .word 0
unpreserved_registers_msg: .asciiz "$s registers are not preserved"
unpreserved_sp_msg: .asciiz "stack contents are not preserved"
unpreserved_sp_reg_msg: .asciiz "stack pointer was not preserved"

.text
.globl main
main:
    li   $s0, 0xDEADBEEF
    li   $s1, 0x59A90FC2
    li   $s2, 0x12345678
    li   $s3, 0xCAFEBABE
    li   $s4, 0x0BADF00D
    li   $s5, 0x89ABCDEF
    li   $s6, 0x00C0FFEE
    li   $s7, 0xFFFF1111

    li   $t2, 0xAAAA5555
    addi $sp, $sp, -12
    sw   $t2, 8($sp)
    sw   $t2, 4($sp)
    sw   $t2, 0($sp)
    la   $t0, stack_before
    sw   $sp, 0($t0)

    la   $a0, arr
    li   $a1, 5
    li   $v0, -999
    jal  find_max
    la   $t0, saved_v
    sw   $v0, 0($t0)
    jal  drv_check

    la   $a0, text
    li   $a1, 's'
    li   $v0, -999
    jal  count_char
    la   $t0, saved_v
    sw   $v0, 4($t0)
    jal  drv_check

    li   $a0, 4096
    li   $v0, -999
    jal  sum_digits
    la   $t0, saved_v
    sw   $v0, 8($t0)
    jal  drv_check

    la   $a0, arr
    li   $a1, 5
    jal  reverse
    jal  drv_check

    addi $sp, $sp, 12

    la   $s0, saved_v
    li   $s1, 0
drv_nums:
    li   $t0, 3
    beq  $s1, $t0, drv_arr
    sll  $t0, $s1, 2
    add  $t0, $s0, $t0
    lw   $a0, 0($t0)
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    addi $s1, $s1, 1
    j    drv_nums
drv_arr:
    la   $s0, arr
    li   $s1, 0
drv_words:
    li   $t0, 5
    beq  $s1, $t0, drv_done
    sll  $t0, $s1, 2
    add  $t0, $s0, $t0
    lw   $a0, 0($t0)
    li   $v0, 1
    syscall
    li   $a0, ' '
    li   $v0, 11
    syscall
    addi $s1, $s1, 1
    j    drv_words
drv_done:
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

drv_check:
    li   $t3, 0xDEADBEEF
    bne  $s0, $t3, drv_fail_reg
    li   $t3, 0x59A90FC2
    bne  $s1, $t3, drv_fail_reg
    li   $t3, 0x12345678
    bne  $s2, $t3, drv_fail_reg
    li   $t3, 0xCAFEBABE
    bne  $s3, $t3, drv_fail_reg
    li   $t3, 0x0BADF00D
    bne  $s4, $t3, drv_fail_reg
    li   $t3, 0x89ABCDEF
    bne  $s5, $t3, drv_fail_reg
    li   $t3, 0x00C0FFEE
    bne  $s6, $t3, drv_fail_reg
    li   $t3, 0xFFFF1111
    bne  $s7, $t3, drv_fail_reg

    la   $t0, stack_before
    lw   $t3, 0($t0)
    bne  $sp, $t3, drv_fail_sp

    li   $t2, 0xAAAA5555
    lw   $t4, 0($sp)
    bne  $t4, $t2, drv_fail_stack
    lw   $t4, 4($sp)
    bne  $t4, $t2, drv_fail_stack
    lw   $t4, 8($sp)
    bne  $t4, $t2, drv_fail_stack
    jr   $ra

drv_fail_reg:
    li   $v0, 4
    la   $a0, unpreserved_registers_msg
    syscall
    li   $v0, 10
    syscall
drv_fail_stack:
    li   $v0, 4
    la   $a0, unpreserved_sp_msg
    syscall
    li   $v0, 10
    syscall
drv_fail_sp:
    li   $v0, 4
    la   $a0, unpreserved_sp_reg_msg
    syscall
    li   $v0, 10
    syscall

.data
.asciiz "This is Professor Benz's extra space that is being used for preserving memory contents to avoid losing data"
.include "funcs.asm"
