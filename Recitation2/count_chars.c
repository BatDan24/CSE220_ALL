#include <assert.h>
#include <stdio.h>
#include <stdlib.h>

int count_chars(const char *str) {
    assert(str != NULL);       // a caller passing NULL is a bug in the caller
    int n = 0;
    while (str[n] != '\0') n++;
    return n;
}

// ./count_chars hello prints 5. With no argument, argv[1] is NULL and the assert fails.
int main(int argc, char *argv[]) {
    (void) argc;
    printf("%d\n", count_chars(argv[1]));
    return EXIT_SUCCESS;
}
