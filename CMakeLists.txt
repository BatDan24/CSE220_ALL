cmake_minimum_required(VERSION 3.10)
project(CSE220_ALL LANGUAGES C CXX)

# Each subfolder is also a standalone CMake project and can be built on its own:
#   cd Recitation2 && cmake -B build . && cmake --build build
add_subdirectory(HW0)
add_subdirectory(Recitation2)
