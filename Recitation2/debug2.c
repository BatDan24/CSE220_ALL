// debug2.c
#include <stdio.h>
#include <stdlib.h>

int factorial(int num);

int main(int argc, char *argv[]) {
    int value, result;
    printf("Enter a positive number: ");
    scanf("%d", &value);
    result = factorial(value);                       // line 11
    printf("The result of %d! is %d\n", value, result);
    return EXIT_SUCCESS;
}

int factorial(int num) {
    if (num <= 1) {                                   // line 17
        return 1;
    }
    return num * factorial(num - 1);
}
