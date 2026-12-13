# Recitation 8: the shape of an if.
# Change the values of a and b, then step through it with F7 to see which branch it takes.
        .text
main:   li   $s0, 3              # a
        li   $s1, 3              # b

# if (a == b) { x = 1; } else { x = 2; }     a in $s0, b in $s1, x in $s2
        bne  $s0, $s1, else      # not equal: skip the then-part
        li   $s2, 1
        j    endif
else:   li   $s2, 2
endif:
        move $a0, $s2            # print x
        li   $v0, 1
        syscall
        li   $a0, '\n'
        li   $v0, 11
        syscall
        li   $v0, 10
        syscall
