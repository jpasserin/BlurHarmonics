# CMake build for Windows, as an alternative to meson.
#   cmake -S . -B build_2026 -G "Visual Studio 18 2026" -A x64 -T v143 -DMAYA_VERSION=2026
#   cmake --build build_2026 --config Release
cmake_minimum_required(VERSION 3.20)
project(harmonics CXX)
include(${CMAKE_CURRENT_LIST_DIR}/cmake/MayaPlugin.cmake)
set(SRC_DIR ${CMAKE_CURRENT_LIST_DIR})
add_library(harmonics SHARED
  ${SRC_DIR}/src/lib/harmonicSolver.cpp
  ${SRC_DIR}/src/maya/harmonicsNode.cpp
  ${SRC_DIR}/src/maya/mapData.cpp
  ${SRC_DIR}/src/maya/pluginMain.cpp)
target_include_directories(harmonics PRIVATE ${SRC_DIR}/src/lib ${SRC_DIR}/src/maya)
maya_plugin(harmonics)
