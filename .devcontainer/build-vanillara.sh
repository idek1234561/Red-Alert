#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
engine_dir="$repo_root/VanillaRA-Engine"
build_dir="${VANILLARA_BUILD_DIR:-$engine_dir/build-codespace}"
sdl2_root="${SDL2_ROOT_DIR:-/opt/SDL2-2.30.5/x86_64-w64-mingw32}"
export CMAKE_FIND_ROOT_PATH="$sdl2_root"

if [[ ! -f "$sdl2_root/lib/libSDL2.dll.a" || ! -f "$sdl2_root/bin/SDL2.dll" ]]; then
    printf 'SDL2 MinGW development files not found at %s\n' "$sdl2_root" >&2
    exit 1
fi

cmake -S "$engine_dir" -B "$build_dir" -G "Unix Makefiles" \
    -DCMAKE_TOOLCHAIN_FILE="$engine_dir/cmake/x86_64-mingw-w64-toolchain.cmake" \
    -DSDL2_ROOT_DIR="$sdl2_root" \
    -DBUILD_VANILLARA=ON \
    -DBUILD_VANILLATD=OFF \
    -DBUILD_REMASTERRA=OFF \
    -DBUILD_REMASTERTD=OFF \
    -DSDL2=ON \
    -DOPENAL=OFF \
    -DDSOUND=OFF \
    -DDDRAW=OFF

cmake --build "$build_dir" --target VanillaRA --parallel "${CMAKE_BUILD_PARALLEL_LEVEL:-2}"
cp "$sdl2_root/bin/SDL2.dll" "$build_dir/SDL2.dll"
printf 'VanillaRA executable and SDL2.dll are in %s\n' "$build_dir"
