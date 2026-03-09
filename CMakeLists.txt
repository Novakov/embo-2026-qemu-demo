cmake_minimum_required(VERSION 3.27)

project(EmboDemos ASM C CXX)

add_link_options(
    -T${CMAKE_SOURCE_DIR}/src/link.ld
    -specs=rdimon.specs
)

add_executable(hello_world)
target_sources(hello_world PRIVATE src/hello_world.cpp src/startup.S)

add_executable(embo_calc)
target_sources(embo_calc PRIVATE src/embo_calc.cpp src/startup.S)

add_executable(embo_calc_mem)
target_sources(embo_calc_mem PRIVATE src/embo_calc_mem.cpp src/startup.S)

add_executable(embo_calc_mem_irq)
target_sources(embo_calc_mem_irq PRIVATE src/embo_calc_mem_irq.cpp src/startup.S)
