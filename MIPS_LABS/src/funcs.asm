# Part 6. No main in this file: the tests call these labels.
.text
.globl find_max
.globl count_char
.globl sum_digits
.globl reverse

# Function: find_max
# Arguments:
#   $a0 - address of a word array
#   $a1 - n, the number of elements (n >= 1)
# Returns:
#   $v0 - the largest element
find_max:
    jr   $ra

# Function: count_char
# Arguments:
#   $a0 - address of a null-terminated string
#   $a1 - the character to count
# Returns:
#   $v0 - how many times the character appears
count_char:
    jr   $ra

# Function: sum_digits
# Arguments:
#   $a0 - n, a non-negative integer
# Returns:
#   $v0 - 0 when n is 0, otherwise n % 10 + sum_digits(n / 10)
sum_digits:
    jr   $ra

# Function: reverse
# Arguments:
#   $a0 - address of a word array
#   $a1 - n, the number of elements
# Returns: void. Reverses the array in place.
reverse:
    jr   $ra
