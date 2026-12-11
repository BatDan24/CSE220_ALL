#ifndef __HW1_H
#define __HW1_H

#include <stdio.h>

#define INFO(...) do {fprintf(stderr, "[          ] [ INFO ] "); fprintf(stderr, __VA_ARGS__); fprintf(stderr, "\n"); fflush(stderr);} while(0)
#define ERROR(...) do {fprintf(stderr, "[          ] [ ERR  ] "); fprintf(stderr, __VA_ARGS__); fprintf(stderr, "\n"); fflush(stderr);} while(0)

#define MAX_ROWS 20
#define MAX_COLS 20

// Return values of solve()
#define FOUND_SOLUTION 1
#define HEURISTICS_FAILED 0
#define INITIAL_BOARD_FOUR_IN_A_ROW -1
#define INITIAL_BOARD_INVALID_CHARACTERS -2
#define INITIAL_BOARD_NO_SOLUTION -3

extern char board[MAX_ROWS][MAX_COLS];

void initialize_board(const char *initial_state, int num_rows, int num_cols);
int solve(const char *initial_state, int num_rows, int num_cols, int *num_x, int *num_o);
char *generate_medium(const char *final_state, int num_rows, int num_cols);

#endif // __HW1_H
