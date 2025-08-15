cmake_minimum_required(VERSION 4.0)
project(BT1)

set(CMAKE_CXX_STANDARD 20)

add_executable(BT1 fibonacci_dequy.cpp
        fibonacci_vonglap.cpp
        fibonacci_dequy_dp.cpp)
