#include <stdio.h>

#include "hw1.h"

int main(void) {
    const char *initial_state = "x-xx-x-xxx--xx-----xx--x--oo--";
    int num_rows = 5, num_cols = 6;
    int num_x, num_o;

    int result = solve(initial_state, num_rows, num_cols, &num_x, &num_o);
    printf("solve returned %d (x: %d, o: %d)\n", result, num_x, num_o);
    for (int i = 0; i < num_rows; i++) {
        for (int j = 0; j < num_cols; j++)
            printf("%c ", board[i][j]);
        printf("\n");
    }
    return 0;
}
