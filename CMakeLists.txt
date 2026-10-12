cmake_minimum_required(VERSION 3.20)

project(fast_compiler_level_recovery LANGUAGES CXX)

# Point CMake at the same LLVM installation as `opt` and `clang++`:
#   cmake -S . -B build -DLLVM_DIR="$(llvm-config --cmakedir)"
find_package(LLVM REQUIRED CONFIG)

list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")
include(AddLLVM)

message(STATUS "Found LLVM ${LLVM_PACKAGE_VERSION}")
message(STATUS "Using LLVMConfig.cmake from ${LLVM_DIR}")

include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})

add_llvm_pass_plugin(HelloPass
    passes/HelloPass.cpp
)

add_llvm_pass_plugin(DualModularRedundancy
    passes/DualModularRedundancy.cpp
)

add_llvm_pass_plugin(TripleModularRedundancy
    passes/TripleModularRedundancy.cpp
)

target_compile_features(HelloPass PRIVATE cxx_std_17)
target_compile_features(DualModularRedundancy PRIVATE cxx_std_17)
target_compile_features(TripleModularRedundancy PRIVATE cxx_std_17)
