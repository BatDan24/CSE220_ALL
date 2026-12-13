# A main for trying insert_after in MARS. Change the data and the arguments below,
# open this file, assemble it (not list.asm), and step into the call with F7.
# Or run it with: make run T=main_insert_after.asm
.data
# The list kiwi <-> fig <-> kumquat, and a spare node, persimmons. Change any of it.
f1:  .word f2, 0                # next, prev
     .byte 'k', 0, 0, 0
     .word 5
     .asciiz "kiwi"
     .space 7
f2:  .word f3, f1
     .byte 'f', 0, 0, 0
     .word 12
     .asciiz "fig"
     .space 8
f3:  .word 0, f2
     .byte 'k', 0, 0, 0
     .word -1
     .asciiz "kumquat"
     .space 4
fx:  .word 0, 0
     .byte 'p', 0, 0, 0
     .word 42
     .asciiz "persimmons"
     .space 1

.text
.globl main
main:
    la   $a0, f1                # n
    la   $a1, fx                # new_node
    jal  insert_after
    la   $a0, f1                # print the list afterwards
    jal  show_list
    li   $v0, 10
    syscall

# Prints the list from $a0 forward, one node per line as "tag value name", then the
# names from the last node back to the first, on one line.
show_list:
    move $t6, $a0
    move $t7, $zero
sl_loop:
    beqz $t6, sl_back
    lb   $a0, 8($t6)
    li   $v0, 11
    syscall
    li   $a0, ' '
    li   $v0, 11
    syscall
    lw   $a0, 12($t6)
    li   $v0, 1
    syscall
    li   $a0, ' '
    li   $v0, 11
    syscall
    addi $a0, $t6, 16
    li   $v0, 4
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    move $t7, $t6
    lw   $t6, 0($t6)
    j    sl_loop
sl_back:
    beqz $t7, sl_done
    addi $a0, $t7, 16
    li   $v0, 4
    syscall
    li   $a0, ' '
    li   $v0, 11
    syscall
    lw   $t7, 4($t7)
    j    sl_back
sl_done:
    li   $a0, '\n'
    li   $v0, 11
    syscall
    jr   $ra

.include "list.asm"
