#include <string>

#include "gtest/gtest.h"
#include "tests_utils.h"

class generate_medium_tests : public testing::Test {};

// Checks that `puzzle` is a medium-difficulty version of `final_state`:
// it agrees with final_state, solve() completes it to exactly final_state,
// and replacing any remaining token with '-' makes the heuristic fail.
static void expect_medium_board(const char *puzzle, const char *final_state, int num_rows, int num_cols) {
    ASSERT_NE(nullptr, puzzle);
    std::string medium(puzzle);
    int n = num_rows * num_cols;
    ASSERT_EQ((size_t)n, medium.size()) << "generate_medium returned a string of the wrong length";

    for (int i = 0; i < n; i++) {
        ASSERT_TRUE(medium[i] == '-' || medium[i] == final_state[i])
            << "Cell (" << i / num_cols << ", " << i % num_cols << ") is '" << medium[i]
            << "' but the final board has '" << final_state[i] << "'";
    }

    int num_x, num_o;
    ASSERT_EQ(FOUND_SOLUTION, solve(medium.c_str(), num_rows, num_cols, &num_x, &num_o))
        << "solve() could not solve the generated board " << medium;
    for (int i = 0; i < n; i++)
        ASSERT_EQ(final_state[i], board[i / num_cols][i % num_cols])
            << "The generated board solves to a different board at (" << i / num_cols << ", " << i % num_cols << ")";

    for (int i = 0; i < n; i++) {
        if (medium[i] == '-')
            continue;
        std::string fewer = medium;
        fewer[i] = '-';
        EXPECT_NE(FOUND_SOLUTION, solve(fewer.c_str(), num_rows, num_cols, &num_x, &num_o))
            << "The token at (" << i / num_cols << ", " << i % num_cols << ") is not needed, so the board is not medium difficulty";
    }
}

static void test_generate(const char *final_state, int num_rows, int num_cols) {
    char *puzzle = generate_medium(final_state, num_rows, num_cols);
    ASSERT_NE(nullptr, puzzle);
    std::string copy(puzzle);   // solve() is allowed to reuse the returned buffer
    expect_medium_board(copy.c_str(), final_state, num_rows, num_cols);
}

TEST_F(generate_medium_tests, board4x4) {
    test_generate("oxooxxxooooxoxox", 4, 4);
}

TEST_F(generate_medium_tests, board4x6) {
    test_generate("oxoxxxxoxxoxxxxoxooooxxx", 4, 6);
}

TEST_F(generate_medium_tests, board5x5) {
    test_generate("xoxxxooxoxoooxooxooxxooxx", 5, 5);
}

TEST_F(generate_medium_tests, board6x5) {
    test_generate("xxoxoxxxoxxoxxxoxoooooxxxooxox", 6, 5);
}

TEST_F(generate_medium_tests, board3x8) {
    test_generate("xxxooxooooxxoooxxxxoxooo", 3, 8);
}

TEST_F(generate_medium_tests, board6x6) {
    test_generate("xoxxoxxooxxxoooxoxoxooxoxxxoxoxxxoxo", 6, 6);
}

// A final board that contains a four-in-a-row is not a valid starting point
TEST_F(generate_medium_tests, final_board_four_in_a_row) {
    EXPECT_EQ(nullptr, generate_medium("xxxxoooxxoxooxoo", 4, 4));
}

// A final board that contains an invalid character is not a valid starting point
TEST_F(generate_medium_tests, final_board_invalid_character) {
    EXPECT_EQ(nullptr, generate_medium("oxooxxxoo?oxoxox", 4, 4));
}
