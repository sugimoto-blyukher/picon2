cmake_minimum_required(VERSION 3.16)

set(WAMR_ROOT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../wamr")
if(NOT EXISTS "${WAMR_ROOT_DIR}/build-scripts/runtime_lib.cmake")
    message(FATAL_ERROR
        "WAMR is missing. Run git submodule update --init -- picon_edge/native/wamr.")
endif()

project(wamr_runtime LANGUAGES C ASM)

if(ANDROID)
    if(NOT ANDROID_ABI STREQUAL "arm64-v8a")
        message(FATAL_ERROR "The supported Android ABI is arm64-v8a.")
    endif()
    set(WAMR_BUILD_PLATFORM android)
    set(WAMR_BUILD_TARGET AARCH64)
    set(platform_libraries android log)
elseif(CMAKE_SYSTEM_NAME STREQUAL "Linux"
        AND CMAKE_SYSTEM_PROCESSOR STREQUAL "x86_64"
        AND CMAKE_SIZEOF_VOID_P EQUAL 8)
    set(WAMR_BUILD_PLATFORM linux)
    set(WAMR_BUILD_TARGET X86_64)
    find_package(Threads REQUIRED)
    set(platform_libraries Threads::Threads)
else()
    message(FATAL_ERROR "Supported targets are Linux x86_64 and Android arm64-v8a.")
endif()

set(WAMR_BUILD_INTERP 1)
set(WAMR_BUILD_FAST_INTERP 1)
set(WAMR_BUILD_AOT 0)
set(WAMR_BUILD_JIT 0)
set(WAMR_BUILD_FAST_JIT 0)
set(WAMR_BUILD_LIBC_BUILTIN 0)
set(WAMR_BUILD_LIBC_WASI 0)
set(WAMR_BUILD_LIBC_UVWASI 0)
set(WAMR_BUILD_LIB_WASI_THREADS 0)
set(WAMR_BUILD_WASI_NN 0)

include("${WAMR_ROOT_DIR}/build-scripts/runtime_lib.cmake")

add_library(iwasm SHARED ${WAMR_RUNTIME_LIB_SOURCE})
target_link_libraries(iwasm PRIVATE m dl ${platform_libraries})
