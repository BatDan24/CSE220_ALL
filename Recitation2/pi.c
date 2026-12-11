#include <stdio.h>
#include <stdlib.h>

void show(float *num) {
    printf("My number: %f\n", *num);
}

void release(float **wat) {
    free(*wat);
    *wat = NULL;
}

int main(void) {
    float *pi = malloc(sizeof(float));
    *pi = 3.14;
    show(pi);
    *pi = *pi / 2.0;
    show(pi);
    release(&pi);
    show(pi);
    return 0;
}
