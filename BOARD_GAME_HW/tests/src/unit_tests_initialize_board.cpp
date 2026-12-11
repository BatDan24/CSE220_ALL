#include <cstring>

#include "gtest/gtest.h"
#include "tests_utils.h"

class initialize_board_tests : public testing::Test {};

// Fills the board with random characters, initializes it, and checks that only
// the num_rows x num_cols cells in the upper-left corner changed.
static void test_initialize(const char *initial_state, int num_rows, int num_cols, int seed) {
    char exp_board[MAX_ROWS][MAX_COLS];
    randomize_board(board, seed);
    memcpy(exp_board, board, sizeof(exp_board));
    copy_state_to_board(exp_board, initial_state, num_rows, num_cols);

    initialize_board(initial_state, num_rows, num_cols);
    assert_arrays_equal(exp_board, board);
}

TEST_F(initialize_board_tests, board4x4) {
    test_initialize("x--o----o--x----", 4, 4, 101);
}

TEST_F(initialize_board_tests, board4x5) {
    test_initialize("x-o--o-x---x-o--o-x-", 4, 5, 102);
}

TEST_F(initialize_board_tests, board3x8) {
    test_initialize("xxx-o-oooox-ooo-xxx--ooo", 3, 8, 103);
}

TEST_F(initialize_board_tests, board6x2) {
    test_initialize("xo-x--oxo--o", 6, 2, 104);
}

TEST_F(initialize_board_tests, empty5x5) {
    test_initialize("-------------------------", 5, 5, 105);
}
