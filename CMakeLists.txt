# Building this project produces a relocatable static archive (libbinblob.a)
# plus its interface header. That archive can then be linked into a Zephyr app.
#
# Cross-compilation settings for the target CPU come from the toolchain file
# (see cmake/arm-cortex-m33.cmake), so this CMakeLists.txt can be built for
# any target
#
# Build the Cortex-M33 blob:
#   cmake -S . -B build/arm \
#         -DCMAKE_TOOLCHAIN_FILE=cmake/arm-cortex-m33.cmake
#   cmake --build build/arm
#   cmake --install build/arm --prefix dist     # -> dist/lib + dist/include

cmake_minimum_required(VERSION 3.20)

project(binblob
	LANGUAGES C
	VERSION 1.0.0
  DESCRIPTION "Sample library shippable as a Zephyr binary blob")

add_library(binblob STATIC src/binblob.c)

target_include_directories(binblob PUBLIC
	$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
	$<INSTALL_INTERFACE:include>)

# Freestanding + section-per-symbol so the consumer's linker can garbage
# collect (-Wl,--gc-sections is already the default in Zephyr builds).
target_compile_options(binblob PRIVATE
	-ffreestanding
	-ffunction-sections
	-fdata-sections
	-Os
	-g
	-Wall
	-Wextra)

# Install / package the blob
include(GNUInstallDirs)
install(TARGETS binblob ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR})
install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/include/ DESTINATION include)
