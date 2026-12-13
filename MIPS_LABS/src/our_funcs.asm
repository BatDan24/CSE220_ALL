# Part 7: Find the Bugs.
# Each function below has the C it was translated from above it. The C is correct. The
# assembly has two bugs per function, ten in all, and each is a mistake people really make
# in MIPS. Fix the assembly so it does what the C does and follows the calling convention.
# Change as little as you can. No main in this file: the tests call these labels.
.text
.globl index_of
.globl to_upper
.globl square
.globl sum_of_squares
.globl count_in_range
.globl power

# int index_of(int a[], int n, int key) {
#     for (int i = 0; i < n; i++)
#         if (a[i] == key)
#             return i;
#     return -1;
# }
# Arguments: $a0 = a, $a1 = n, $a2 = key. Returns: $v0.
index_of:
    li   $v0, 0                 # i
io_loop:
    bge  $v0, $a1, io_done
    add  $t0, $a0, $v0          # &a[i]
    lw   $t1, 0($t0)
    beq  $t1, $a2, io_done
    addi $v0, $v0, 1
    j    io_loop
io_done:
    jr   $ra

# int to_upper(char *s) {
#     int count = 0;
#     for (int i = 0; s[i] != '\0'; i++) {
#         if (s[i] >= 'a' && s[i] <= 'z') {
#             s[i] = s[i] - 32;
#             count++;
#         }
#     }
#     return count;
# }
# Arguments: $a0 = s. Returns: $v0, how many letters it changed. Changes s in place.
to_upper:
    li   $v0, 0                 # count
tu_loop:
    lb   $t0, 0($a0)            # s[i]
    beqz $t0, tu_done
    li   $t1, 'a'
    blt  $t0, $t1, tu_next
    li   $t1, 'z'
    bge  $t0, $t1, tu_next
    addi $t0, $t0, -32
    sw   $t0, 0($a0)
    addi $v0, $v0, 1
tu_next:
    addi $a0, $a0, 1
    j    tu_loop
tu_done:
    jr   $ra

# int square(int x) {
#     return x * x;
# }
# Arguments: $a0 = x. Returns: $v0. This one is correct.
square:
    move $t1, $a0
    mul  $v0, $t1, $t1
    jr   $ra

# int sum_of_squares(int n) {
#     int sum = 0;
#     for (int i = 1; i <= n; i++)
#         sum += square(i);
#     return sum;
# }
# Arguments: $a0 = n. Returns: $v0. Must call square.
sum_of_squares:
    addi $sp, $sp, -8
    sw   $s0, 4($sp)
    sw   $s1, 0($sp)
    move $s1, $a0               # n
    li   $t1, 0                 # sum
    li   $s0, 1                 # i
ss_loop:
    bgt  $s0, $s1, ss_done
    move $a0, $s0
    jal  square
    add  $t1, $t1, $v0
    addi $s0, $s0, 1
    j    ss_loop
ss_done:
    move $v0, $t1
    lw   $s1, 0($sp)
    lw   $s0, 4($sp)
    addi $sp, $sp, 8
    jr   $ra

# int count_in_range(int a[], int n, int lo, int hi) {
#     int count = 0;
#     for (int i = 0; i < n; i++)
#         if (lo <= a[i] && a[i] <= hi)
#             count++;
#     return count;
# }
# Arguments: $a0 = a, $a1 = n, $a2 = lo, $a3 = hi. Returns: $v0.
count_in_range:
    li   $s0, 0                 # count
    li   $s1, 0                 # i
cr_loop:
    bge  $s1, $a1, cr_done
    sll  $t0, $s1, 2
    add  $t0, $a0, $t0          # &a[i]
    lw   $t1, 0($t0)
    ble  $t1, $a2, cr_next
    bgt  $t1, $a3, cr_next
    addi $s0, $s0, 1
cr_next:
    addi $s1, $s1, 1
    j    cr_loop
cr_done:
    move $v0, $s0
    jr   $ra

# int power(int base, int exp) {
#     if (exp == 0)
#         return 1;
#     return base * power(base, exp - 1);
# }
# Arguments: $a0 = base, $a1 = exp (exp >= 0). Returns: $v0. Must be recursive.
power:
    addi $sp, $sp, -8
    sw   $ra, 8($sp)
    sw   $a0, 0($sp)            # base, needed after the call
    bnez $a1, pw_rec
    li   $v0, 1
    jr   $ra
pw_rec:
    addi $a1, $a1, -1
    jal  power                  # $v0 = power(base, exp - 1)
    lw   $a0, 0($sp)
    lw   $ra, 8($sp)
    addi $sp, $sp, 8
    mul  $v0, $a0, $v0
    jr   $ra
