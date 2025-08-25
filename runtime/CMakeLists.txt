cmake_minimum_required(VERSION 3.16)
project(groovebox_runtime LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)

add_library(groovebox_runtime STATIC
  src/runtime.cpp
)
target_include_directories(groovebox_runtime PUBLIC include)
