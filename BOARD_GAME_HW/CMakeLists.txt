# cmake -S . -B build
# cmake --build build

cmake_minimum_required(VERSION 3.10)
project(hw1 LANGUAGES C)
set(IMPL_DIR "src" CACHE STRING "Directory containing hw1.c and hw1_game.c")

set(CMAKE_C_STANDARD 11)
include_directories(include)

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
