cmake_minimum_required(VERSION 3.20)

project(fast_compiler_level_recovery LANGUAGES CXX)

# Requires LLVM 20 or newer and must match the `opt` and `clang` used at runtime.
# Point CMake at that installation:
#   cmake -S . -B build -DLLVM_DIR="$(llvm-config --cmakedir)"
find_package(LLVM REQUIRED CONFIG)
string(REGEX MATCH "^[0-9]+" LLVM_PACKAGE_MAJOR "${LLVM_PACKAGE_VERSION}")
if(NOT LLVM_PACKAGE_MAJOR OR LLVM_PACKAGE_MAJOR LESS 20)
    message(FATAL_ERROR "LLVM 20 or newer is required (found ${LLVM_PACKAGE_VERSION})")
endif()

list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")
include(AddLLVM)

message(STATUS "Found LLVM ${LLVM_PACKAGE_VERSION}")
message(STATUS "Using LLVMConfig.cmake from ${LLVM_DIR}")

include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})

add_llvm_pass_plugin(DualModularRedundancy
    passes/DualModularRedundancy.cpp
)

add_llvm_pass_plugin(TripleModularRedundancy
    passes/TripleModularRedundancy.cpp
)

add_llvm_pass_plugin(TMRForceCrash
    passes/TMRForceCrash.cpp
)

add_llvm_pass_plugin(SelectiveTMR
    passes/SelectiveTMR.cpp
    includes/PropagationMetaData.cpp
)

# All passes using the map must link the same shared instance.
add_library(FCLRMapping SHARED includes/Mapping.cpp)
target_compile_features(FCLRMapping PUBLIC cxx_std_17)
target_include_directories(FCLRMapping PUBLIC includes)

add_llvm_pass_plugin(AssemblyMapping
    passes/AssemblyMapping.cpp
)

add_llvm_pass_plugin(MCATiming
    passes/MCATiming.cpp
)

add_llvm_pass_plugin(SelectiveTMRWorkflow
    passes/SelectiveTMRWorkflow.cpp
    includes/PropagationMetaData.cpp
)

target_compile_features(SelectiveTMR PRIVATE cxx_std_17)
target_compile_features(DualModularRedundancy PRIVATE cxx_std_17)
target_compile_features(TripleModularRedundancy PRIVATE cxx_std_17)
target_compile_features(TMRForceCrash PRIVATE cxx_std_17)
target_include_directories(SelectiveTMR PRIVATE includes)

target_compile_features(SelectiveTMRWorkflow PRIVATE cxx_std_17)
target_compile_features(AssemblyMapping PRIVATE cxx_std_17)
target_compile_features(MCATiming PRIVATE cxx_std_17)

target_include_directories(SelectiveTMRWorkflow PRIVATE includes)
target_link_libraries(AssemblyMapping PRIVATE FCLRMapping)
target_link_libraries(MCATiming PRIVATE FCLRMapping)
target_link_libraries(SelectiveTMR PRIVATE FCLRMapping)
target_link_libraries(SelectiveTMRWorkflow PRIVATE FCLRMapping)
target_include_directories(MCATiming PRIVATE includes)
