# CMake toolchain file: ARM Cortex-M33, hard-float.
#
# Point CROSS_COMPILE at your toolchain prefix, then configure:
#   export CROSS_COMPILE=/path/to/arm-zephyr-eabi-
#   cmake -S . -B build/arm -DCMAKE_TOOLCHAIN_FILE=cmake/arm-cortex-m33.cmake

set(CMAKE_SYSTEM_NAME      Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(cross_compile "$ENV{CROSS_COMPILE}")
if(NOT cross_compile)
	message(FATAL_ERROR "Set CROSS_COMPILE to the toolchain prefix, "
		"e.g. export CROSS_COMPILE=/path/to/arm-zephyr-eabi-")
endif()

set(CMAKE_C_COMPILER   "${cross_compile}gcc")
set(CMAKE_ASM_COMPILER "${cross_compile}gcc")
set(CMAKE_AR           "${cross_compile}ar")

# mcpu=cortex-m33:   target cpu
# mabi=aapcs:        standard arm calling convention
# mfpu=fpv5-sp-d16:  Cortex-M33 hardware FPU (single-precision)
# mfloat-abi=hard:   float args in FPU regs; must match app's CONFIG_FP_HARDABI
set(cpu_flags "-mcpu=cortex-m33 -mabi=aapcs -mfpu=fpv5-sp-d16 -mfloat-abi=hard")
set(CMAKE_C_FLAGS_INIT   "${cpu_flags}")
set(CMAKE_ASM_FLAGS_INIT "${cpu_flags}")

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)
