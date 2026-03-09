set(CMAKE_CROSSCOMPILING 1)
set(CMAKE_SYSTEM_PROCESSOR ARM)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
set(CMAKE_SYSTEM_NAME Generic)

set(COMPILER_PREFIX arm-none-eabi-)

find_program(CMAKE_C_COMPILER   NAMES ${COMPILER_PREFIX}gcc       )
find_program(CMAKE_ASM_COMPILER NAMES ${COMPILER_PREFIX}gcc       )
find_program(CMAKE_CXX_COMPILER NAMES ${COMPILER_PREFIX}g++       )
find_program(CMAKE_AR           NAMES ${COMPILER_PREFIX}gcc-ar    )
find_program(CMAKE_RANLIB       NAMES ${COMPILER_PREFIX}gcc-ranlib)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_EXTENSIONS OFF)

add_compile_options(
    -mcpu=cortex-m3
    -ffunction-sections
    -fdata-sections
    $<$<COMPILE_LANGUAGE:CXX>:-fno-rtti>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>

    -Wall
    -Wpedantic
    -Wno-psabi
    -Wno-error=deprecated-declarations

    -g
    -fstack-protector-strong
)

add_compile_definitions(
    $<$<CONFIG:Debug>:DEBUG>
    $<$<CONFIG:Release>:NDEBUG>
)

add_link_options(
    LINKER:--build-id=none
    LINKER:-gc-sections
    -g
    -mcpu=cortex-m3
)

set(CMAKE_NO_SYSTEM_FROM_IMPORTED ON)
