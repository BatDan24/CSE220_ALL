#include <stdio.h>

#include "hw1.h"

int main(void) {
    const char *final_state = "xoxxoxoxxxoxxxoxoooxxoxxxoooxo";
    int num_rows = 5, num_cols = 6;

    char *medium = generate_medium(final_state, num_rows, num_cols);
    if (medium == NULL) {
        printf("generate_medium returned NULL\n");
        return 0;
    }
    for (int i = 0; i < num_rows; i++) {
        for (int j = 0; j < num_cols; j++)
            printf("%c ", medium[i * num_cols + j]);
        printf("\n");
    }
    return 0;
}
