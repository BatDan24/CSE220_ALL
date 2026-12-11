#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "hw1.h"

char board[MAX_ROWS][MAX_COLS] = {0};

void initialize_board(const char *initial_state, int num_rows, int num_cols) {
    (void)initial_state;
    (void)num_rows;
    (void)num_cols;
}

int solve(const char *initial_state, int num_rows, int num_cols, int *num_x, int *num_o) {
    (void)initial_state;
    (void)num_rows;
    (void)num_cols;
    *num_x = 0;
    *num_o = 0;
    return HEURISTICS_FAILED;
}

char *generate_medium(const char *final_state, int num_rows, int num_cols) {
    (void)final_state;
    (void)num_rows;
    (void)num_cols;
    return NULL;
}
