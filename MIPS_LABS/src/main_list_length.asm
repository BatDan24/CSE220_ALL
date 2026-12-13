# A main for trying list_length in MARS. Change the data and the arguments below,
# open this file, assemble it (not list.asm), and step into the call with F7.
# Or run it with: make run T=main_list_length.asm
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
    la   $a0, f1                # head
    jal  list_length
    move $a0, $v0               # print what came back
    li   $v0, 1
    syscall
    li   $a0, '\n'
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall

.include "list.asm"
