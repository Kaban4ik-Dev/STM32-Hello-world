set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(TOOLCHAIN arm-none-eabi)
set(CMAKE_C_COMPILER   ${TOOLCHAIN}-gcc)
set(CMAKE_ASM_COMPILER ${TOOLCHAIN}-gcc)
set(CMAKE_CXX_COMPILER ${TOOLCHAIN}-g++)
set(CMAKE_OBJCOPY      ${TOOLCHAIN}-objcopy)
set(CMAKE_SIZE         ${TOOLCHAIN}-size)

set(MCU_FLAGS
    -mcpu=cortex-m7
    -mthumb
    -mfpu=fpv5-d16
    -mfloat-abi=hard
)
string(JOIN " " MCU_FLAGS_STR ${MCU_FLAGS})

set(CMAKE_C_FLAGS_INIT          "${MCU_FLAGS_STR}")
set(CMAKE_ASM_FLAGS_INIT        "${MCU_FLAGS_STR}")
set(CMAKE_CXX_FLAGS_INIT        "${MCU_FLAGS_STR}")

# nosys ТОЛЬКО здесь — чтобы try_compile линковался
set(CMAKE_EXE_LINKER_FLAGS_INIT "${MCU_FLAGS_STR} --specs=nosys.specs")