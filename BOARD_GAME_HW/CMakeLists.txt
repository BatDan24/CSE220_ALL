# cmake -S . -B build
# cmake --build build
# ./build/run_all_tests --gtest_filter=solver_tests.*
#
# Tests must be run from this directory: they read tests/game/ and run ./build/hw1_game.

cmake_minimum_required(VERSION 3.10)
project(hw1 LANGUAGES C CXX)
set(IMPL_DIR "src" CACHE STRING "Directory containing hw1.c and hw1_game.c")

set(CMAKE_C_STANDARD 11)
set(CMAKE_CXX_STANDARD 14)
include_directories(include tests/include)

set(WARNINGS -Wall -Wextra -Wshadow -Wpedantic -Wdouble-promotion -Wformat=2 -Wundef -Werror)
set(SANITIZERS -fsanitize=address -fsanitize=undefined)

# Part 1: the interactive game
add_executable(hw1_game ${IMPL_DIR}/hw1.c ${IMPL_DIR}/hw1_game.c)
target_compile_options(hw1_game PUBLIC -g ${WARNINGS})

add_executable(hw1_game_asan ${IMPL_DIR}/hw1.c ${IMPL_DIR}/hw1_game.c)
target_compile_options(hw1_game_asan PUBLIC -g ${SANITIZERS} ${WARNINGS})
target_link_options(hw1_game_asan PUBLIC ${SANITIZERS})

# Parts 2 and 3: scratch programs for trying out solve() and generate_medium()
add_executable(hw1_solver ${IMPL_DIR}/hw1.c src/hw1_solver.c)
target_compile_options(hw1_solver PUBLIC -g ${WARNINGS})

add_executable(hw1_generator ${IMPL_DIR}/hw1.c src/hw1_generator.c)
target_compile_options(hw1_generator PUBLIC -g ${WARNINGS})

# Sample tests for all three parts, in one executable
file(GLOB TEST_SOURCES tests/src/unit_tests_*.cpp)
add_executable(run_all_tests ${TEST_SOURCES} tests/src/tests_utils.cpp ${IMPL_DIR}/hw1.c)
target_compile_options(run_all_tests PUBLIC -g ${WARNINGS})
target_link_libraries(run_all_tests PUBLIC gtest gtest_main pthread)
