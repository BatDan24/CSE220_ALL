#include <cstring>

#include "gtest/gtest.h"
#include "tests_utils.h"

class solver_tests : public testing::Test {};

// Fills the board with random characters, then solves initial_state. Checks the return
// value, the piece counts, and that the final board is exp_final with every cell outside
// the num_rows x num_cols area left alone.
static void test_solve(const char *initial_state, int num_rows, int num_cols, int seed,
                       int exp_result, int exp_num_x, int exp_num_o, const char *exp_final) {
    int act_num_x = -1, act_num_o = -1;
    char exp_board[MAX_ROWS][MAX_COLS];
    randomize_board(board, seed);
    memcpy(exp_board, board, sizeof(exp_board));
    copy_state_to_board(exp_board, exp_final, num_rows, num_cols);

    int act_result = solve(initial_state, num_rows, num_cols, &act_num_x, &act_num_o);
    EXPECT_EQ(exp_result, act_result);
    EXPECT_EQ(exp_num_x, act_num_x);
    EXPECT_EQ(exp_num_o, act_num_o);
    assert_arrays_equal(exp_board, board);
}

// For invalid boards only the return value is defined.
static void test_solve_result(const char *initial_state, int num_rows, int num_cols, int seed, int exp_result) {
    int act_num_x = -1, act_num_o = -1;
    randomize_board(board, seed);
    EXPECT_EQ(exp_result, solve(initial_state, num_rows, num_cols, &act_num_x, &act_num_o));
}

// Easy boards: most pieces are already placed
TEST_F(solver_tests, easy4x4) {
    test_solve("o-oo-x-oo-oxoxox", 4, 4, 201, FOUND_SOLUTION, 7, 9, "oxooxxxooooxoxox");
}

TEST_F(solver_tests, easy4x6) {
    test_solve("oxoxx-x-xx-xxxx-x-o-oxxx", 4, 6, 202, FOUND_SOLUTION, 15, 9, "oxoxxxxoxxoxxxxoxooooxxx");
}

TEST_F(solver_tests, easy5x5) {
    test_solve("--xxxoo-oxooo--o-ooxxoox-", 5, 5, 203, FOUND_SOLUTION, 12, 13, "xoxxxooxoxoooxooxooxxooxx");
}

TEST_F(solver_tests, easy6x5) {
    test_solve("xx-xoxxxox--x-xox-ooo-xxxoo--x", 6, 5, 204, FOUND_SOLUTION, 17, 13, "xxoxoxxxoxxoxxxoxoooooxxxooxox");
}

TEST_F(solver_tests, easy3x8) {
    test_solve("xxx-o-oooox-ooo-xxx--ooo", 3, 8, 205, FOUND_SOLUTION, 11, 13, "xxxooxooooxxoooxxxxoxooo");
}

// Medium board: the heuristic has to be applied several times
TEST_F(solver_tests, medium6x6) {
    test_solve("-----x-o-xxxo-----o--o-oxx-o-oxxx--o", 6, 6, 206, FOUND_SOLUTION, 20, 16, "xoxxoxxooxxxoooxoxoxooxoxxxoxoxxxoxo");
}

// The heuristic can't place anything, so the board is unchanged
TEST_F(solver_tests, empty_board) {
    test_solve("----------------", 4, 4, 207, HEURISTICS_FAILED, 0, 0, "----------------");
}

TEST_F(solver_tests, too_few_pieces) {
    test_solve("x----o------o--x------x--o----o----x", 6, 6, 208, HEURISTICS_FAILED, 4, 4, "x----o------o--x------x--o----o----x");
}

// Initial board invalid: contains a four-in-a-row
TEST_F(solver_tests, fourX_in_row) {
    test_solve_result("oxxxxo--o-x-o-x---o-", 4, 5, 209, INITIAL_BOARD_FOUR_IN_A_ROW);
}

TEST_F(solver_tests, fourO_in_col) {
    test_solve_result("o-x-o--xo-x-o----x--", 5, 4, 210, INITIAL_BOARD_FOUR_IN_A_ROW);
}

TEST_F(solver_tests, fourX_in_diag) {
    test_solve_result("x-o---x-o---x-o---x-----o", 5, 5, 211, INITIAL_BOARD_FOUR_IN_A_ROW);
}

TEST_F(solver_tests, fourO_in_antidiag) {
    test_solve_result("---o---o-x-o--xo----x----", 5, 5, 212, INITIAL_BOARD_FOUR_IN_A_ROW);
}

// Initial board invalid: contains a character other than x, o or -
TEST_F(solver_tests, invalid_symbol) {
    test_solve_result("xo-ox-a--o-xo--x", 4, 4, 213, INITIAL_BOARD_INVALID_CHARACTERS);
}

// An invalid character is reported even when there is also a four-in-a-row
TEST_F(solver_tests, invalid_symbol_and_four) {
    test_solve_result("xxxx-o-?o----o--", 4, 4, 214, INITIAL_BOARD_INVALID_CHARACTERS);
}

// The top-right cell can be neither x (xxxx across) nor o (oooo down)
TEST_F(solver_tests, no_solution) {
    test_solve_result("xxx----o---o---o", 4, 4, 215, INITIAL_BOARD_NO_SOLUTION);
}
