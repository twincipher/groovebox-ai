cmake_minimum_required(VERSION 3.16)
project(groovebox_firmware LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)

add_executable(groovebox_firmware
  src/main.cpp
)

# TODO: link to JACK/PipeWire libs when added
