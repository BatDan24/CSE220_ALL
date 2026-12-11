cmake_minimum_required(VERSION 3.10)
project(playground LANGUAGES C)
set(CMAKE_C_STANDARD 11)

add_executable(add add.c)
add_executable(square square.c)
target_compile_options(add PUBLIC -Wall -Wextra)
target_compile_options(square PUBLIC -Wall -Wextra)

add_executable(debug2 debug2.c)
target_compile_options(debug2 PUBLIC -Wall -Wextra -g)
