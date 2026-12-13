# Recitation 8: the shape of a loop.
# The same while (i < n) { sum += i; i++; } two ways, with i in $t0, n in $s0 and sum in $s1.
# Both print 10 for n = 5. Count the branches each one runs as you step through it.
        .text
main:   li   $s0, 5              # n

# Test at the top: two branches per pass
        li   $t0, 0              # i
        li   $s1, 0              # sum
loop1:  bge  $t0, $s0, done1
        add  $s1, $s1, $t0
        addi $t0, $t0, 1
        j    loop1
done1:  move $a0, $s1
        jal  print

# Test at the bottom: one branch per pass, plus a guard for zero passes
        li   $t0, 0
        li   $s1, 0
        bge  $t0, $s0, done2
loop2:  add  $s1, $s1, $t0
        addi $t0, $t0, 1
        blt  $t0, $s0, loop2
done2:  move $a0, $s1
        jal  print

        li   $v0, 10
        syscall

# Prints the integer in $a0, then a newline.
print:  li   $v0, 1
        syscall
        li   $a0, '\n'
        li   $v0, 11
        syscall
        jr   $ra
