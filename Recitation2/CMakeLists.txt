cmake_minimum_required(VERSION 3.10)
project(playground LANGUAGES C)
set(CMAKE_C_STANDARD 11)

add_executable(add add.c)
add_executable(square square.c)
target_compile_options(add PUBLIC -Wall -Wextra)
target_compile_options(square PUBLIC -Wall -Wextra)

add_executable(debug2 debug2.c)
target_compile_options(debug2 PUBLIC -Wall -Wextra -g)

add_executable(count_chars count_chars.c)
target_compile_options(count_chars PUBLIC -Wall -Wextra -g)

foreach(lab average pi greet)
    add_executable(${lab} ${lab}.c)
    target_compile_options(${lab} PUBLIC -Wall -Wextra -g)
endforeach()
