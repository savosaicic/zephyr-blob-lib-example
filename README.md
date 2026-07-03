# Zephyr blob lib example

Sample library shipped as a precompiled binary blob and linked into a
Zephyr application.

Target: nRF9151 (ARM Cortex-M33).

## Layout

| Path                         | What it is                            |
|------------------------------|---------------------------------------|
| `include/`                   | Library headers (ships with the blob) |
| `src/binblob.c`              | Library sources                       |
| `CMakeLists.txt`             | Standalone CMake static library       |
| `cmake/arm-cortex-m33.cmake` | Cross-compile toolchain file          |
| `zephyr-consumer/`           | Example app linking the blob          |

## 1. Build the blob

```sh
export CROSS_COMPILE=/path/to/arm-zephyr-eabi-
cmake -S . -B build/arm -DCMAKE_TOOLCHAIN_FILE=cmake/arm-cortex-m33.cmake
cmake --build build/arm
cmake --install build/arm --prefix dist
```

Produces `dist/lib/libbinblob.a` and `dist/include/binblob.h`.

## 2. Link into a Zephyr app

```sh
# Zephyr sdk / toolchain must be installed
cd zephyr-consumer
west build -b nrf9151dk/nrf9151 . -- -DBINBLOB_DIR=$(realpath ../dist)
west flash
```

## Float ABI

The blob is hard-float, so the app must be hard-float too: `CONFIG_FPU=y`
plus `CONFIG_FP_HARDABI=y` (nRF9151 default)
