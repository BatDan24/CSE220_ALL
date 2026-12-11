#ifndef TESTS_UTILS_H
#define TESTS_UTILS_H

#include <string>

extern "C" {
#include "hw1.h"
}

void assert_arrays_equal(char exp_array[MAX_ROWS][MAX_COLS], char act_array[MAX_ROWS][MAX_COLS]);
void randomize_board(char grid[MAX_ROWS][MAX_COLS], int seed);
void copy_state_to_board(char grid[MAX_ROWS][MAX_COLS], const char *state, int num_rows, int num_cols);

std::string load_file(const std::string &filename);
int run_command(const std::string &command);    // returns the command's exit status

#endif // TESTS_UTILS_H
