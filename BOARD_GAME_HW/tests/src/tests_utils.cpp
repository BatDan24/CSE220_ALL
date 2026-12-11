#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <sstream>
#include <sys/wait.h>

#include "gtest/gtest.h"
#include "tests_utils.h"

void assert_arrays_equal(char exp_array[MAX_ROWS][MAX_COLS], char act_array[MAX_ROWS][MAX_COLS]) {
    for (int i = 0; i < MAX_ROWS; i++) {
        for (int j = 0; j < MAX_COLS; j++) {
            if (exp_array[i][j] != act_array[i][j])
                ERROR("Mismatch at row %d, col %d: expected %c, got %c", i, j, exp_array[i][j], act_array[i][j]);
            ASSERT_EQ(exp_array[i][j], act_array[i][j]);
        }
    }
}

// Fills every cell with a random printable character, so writes outside the
// num_rows x num_cols area show up as mismatches.
void randomize_board(char grid[MAX_ROWS][MAX_COLS], int seed) {
    srand(seed);
    for (int i = 0; i < MAX_ROWS; i++)
        for (int j = 0; j < MAX_COLS; j++)
            grid[i][j] = rand() % 95 + 32;
}

void copy_state_to_board(char grid[MAX_ROWS][MAX_COLS], const char *state, int num_rows, int num_cols) {
    for (int i = 0; i < num_rows; i++)
        for (int j = 0; j < num_cols; j++)
            grid[i][j] = state[i * num_cols + j];
}

std::string load_file(const std::string &filename) {
    std::ifstream file(filename);
    if (!file) {
        ERROR("Could not open file %s", filename.c_str());
        return "";
    }
    std::stringstream buffer;
    buffer << file.rdbuf();
    return buffer.str();
}

int run_command(const std::string &command) {
    int status = system(command.c_str());
    return WIFEXITED(status) ? WEXITSTATUS(status) : -1;
}
