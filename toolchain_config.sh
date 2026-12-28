#!/bin/bash

# Toolchain Configuration File
# This file contains shared configuration for all toolchain processing scripts

# Base module name for SiFive Freedom Tools
BASE_MODULE="sifive/freedom-tools/toolsuite"

# Supported toolchain versions
TOOLCHAIN_VERSIONS=(
  "3.1.5"
  "4.0.5"
  "4.0.6"
  "4.1.0"
  "4.2.5"
  "4.2.6"
  "5.0.2"
  "5.0.3"
  "5.0.4"
)

# Default compiler names
DEFAULT_GCC_TRIPLE="riscv64-unknown-elf-gcc"
DEFAULT_CLANG_TRIPLE="riscv64-unknown-elf-clang"

# Function to check if a version is valid
is_valid_version() {
    local version="$1"
    for v in "${TOOLCHAIN_VERSIONS[@]}"; do
        if [ "$v" == "$version" ]; then
            return 0
        fi
    done
    return 1
}

# Function to list all available versions
list_versions() {
    echo "Available toolchain versions:"
    for v in "${TOOLCHAIN_VERSIONS[@]}"; do
        echo "  $v"
    done
}
