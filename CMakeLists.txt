cmake_minimum_required(VERSION 3.20)
project(stm32h753_hello C ASM)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(MCU_FLAGS
    -mcpu=cortex-m7
    -mthumb
    -mfpu=fpv5-d16
    -mfloat-abi=hard
)

add_executable(${PROJECT_NAME}
    src/main.c
    startup_stm32h753.s
)

target_compile_options(${PROJECT_NAME} PRIVATE
    ${MCU_FLAGS}
    -O0 -g3 -Wall -ffunction-sections -fdata-sections
)

# ВНИМАНИЕ: nosys.specs здесь НЕ дублируем — он уже в toolchain-файле
target_link_options(${PROJECT_NAME} PRIVATE
    ${MCU_FLAGS}
    -T${CMAKE_SOURCE_DIR}/linker.ld
    -Wl,--gc-sections
    -Wl,-Map=${PROJECT_NAME}.map
    --specs=nano.specs
)