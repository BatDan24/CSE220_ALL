#include <string>
#include <sys/stat.h>

#include "gtest/gtest.h"
#include "tests_utils.h"

class game_tests : public testing::Test {
    void SetUp() override {
        mkdir("tests/output", 0700);
    }
};

// Runs ./build/hw1_game with the arguments in tests/game/<name>.args and the input in
// tests/game/<name>.in, then compares its output with tests/game/<name>.out.
static void test_game(const std::string &name) {
    std::string args = load_file("tests/game/" + name + ".args");
    ASSERT_FALSE(args.empty()) << "Could not read tests/game/" << name << ".args. Run the tests from the project directory.";
    args.erase(args.find_last_not_of("\n") + 1);

    std::string actual_file = "tests/output/" + name + ".out";
    std::string command = "timeout 10 ./build/hw1_game " + args + " < tests/game/" + name + ".in > " + actual_file;
    EXPECT_EQ(0, run_command(command)) << "hw1_game did not exit with status 0 (124 means it timed out)";

    std::string expected = load_file("tests/game/" + name + ".out");
    std::string actual = load_file(actual_file);
    EXPECT_EQ(expected, actual) << "Output differs. Compare with: diff tests/game/" << name << ".out " << actual_file;
}

TEST_F(game_tests, quit) { test_game("quit"); }
TEST_F(game_tests, simple_moves) { test_game("simple_moves"); }
TEST_F(game_tests, invalid_input) { test_game("invalid_input"); }
TEST_F(game_tests, occupied) { test_game("occupied"); }
TEST_F(game_tests, four_in_a_row) { test_game("four_in_a_row"); }
TEST_F(game_tests, fill_board) { test_game("fill_board"); }
TEST_F(game_tests, whitespace) { test_game("whitespace"); }
