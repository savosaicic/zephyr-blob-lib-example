# Example Zephyr application that links the prebuilt
# binblob static archive.
#
# Build from this directory, e.g. for the nRF9151 DK:
#   west build -b nrf9151dk/nrf9151 .

cmake_minimum_required(VERSION 3.20.0)

find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(binblob_consumer LANGUAGES C)

# Location of the prebuilt blob
set(BINBLOB_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../dist"
	CACHE PATH "Directory containing the prebuilt binblob (lib/ + include/)")

# Wrap the precompiled archive as an IMPORTED library and link it
add_library(binblob STATIC IMPORTED GLOBAL)
set_target_properties(binblob PROPERTIES
	IMPORTED_LOCATION             "${BINBLOB_DIR}/lib/libbinblob.a"
	INTERFACE_INCLUDE_DIRECTORIES "${BINBLOB_DIR}/include")

target_sources(app PRIVATE src/main.c)
target_link_libraries(app PRIVATE binblob)
