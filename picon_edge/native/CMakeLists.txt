cmake_minimum_required(VERSION 3.16)

project(wamr_bridge LANGUAGES C CXX ASM)

set(WAMR_ROOT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/wamr")

set(WAMR_BUILD_PLATFORM "linux")
set(WAMR_BUILD_TARGET "X86_64")

set(WAMR_BUILD_INTERP 1)
set(WAMR_BUILD_FAST_INTERP 1)

set(WAMR_BUILD_AOT 0)
set(WAMR_BUILD_JIT 0)
set(WAMR_BUILD_FAST_JIT 0)

set(WAMR_BUILD_LIBC_BUILTIN 0)
set(WAMR_BUILD_LIBC_WASI 0)

include(
    ${WAMR_ROOT_DIR}/build-scripts/runtime_lib.cmake
)

add_library(wamr_bridge SHARED
    wamr_bridge.c
    ${WAMR_RUNTIME_LIB_SOURCE}
)

target_include_directories(wamr_bridge PRIVATE
    ${WAMR_ROOT_DIR}/core/iwasm/include
)

find_package(Threads REQUIRED)

target_link_libraries(wamr_bridge PRIVATE
    m
    dl
    Threads::Threads
)