#!/usr/bin/env bash
# Install a project-local Lean toolchain and build a static raylib 6.2.
# Nothing is written outside the repository.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

lean_version="4.36.0"
elan_version="4.5.0"
raylib_version="6.2"

mkdir -p .deps

# 1. Local elan + Lean toolchain.
if [ ! -x .elan/bin/elan ]; then
  if [ ! -x .deps/elan/elan-init ]; then
    mkdir -p .deps/elan
    curl -L --fail --retry 3 \
      "https://github.com/leanprover/elan/releases/download/v${elan_version}/elan-x86_64-unknown-linux-gnu.tar.gz" \
      -o .deps/elan/elan.tar.gz
    tar -xzf .deps/elan/elan.tar.gz -C .deps/elan
  fi
  ELAN_HOME="$root/.elan" .deps/elan/elan-init -y --no-modify-path --default-toolchain none
fi

export ELAN_HOME="$root/.elan"
export PATH="$ELAN_HOME/bin:$PATH"

elan default "leanprover/lean4:v${lean_version}"
lean --version

# 2. Static raylib with the SDL2 backend.  SDL2 is already available on the
#    host; the build script uses the system package rather than vendoring SDL.
if [ ! -f ".deps/raylib-${raylib_version}/src/libraylib.a" ]; then
  if [ ! -d ".deps/raylib-${raylib_version}" ]; then
    curl -L --fail --retry 3 \
      "https://github.com/raysan5/raylib/archive/refs/tags/${raylib_version}.tar.gz" \
      -o ".deps/raylib-${raylib_version}.tar.gz"
    tar -xzf ".deps/raylib-${raylib_version}.tar.gz" -C .deps
  fi
  sdl_include="$(pkg-config --variable=includedir sdl2)/SDL2"
  sdl_libdir="$(pkg-config --variable=libdir sdl2)"
  make -C ".deps/raylib-${raylib_version}/src" -j"$(nproc)" \
    PLATFORM=PLATFORM_DESKTOP_SDL \
    RAYLIB_LIBTYPE=STATIC \
    SDL_INCLUDE_PATH="$sdl_include" \
    SDL_LIBRARY_PATH="$sdl_libdir" \
    SDL_LIBRARIES="-lSDL2" \
    USE_WAYLAND_DISPLAY=TRUE
fi

echo
echo "bootstrap complete"
echo "  Lean:   $(lean --version)"
echo "  raylib: $(pkg-config --modversion raylib 2>/dev/null || echo '6.2 (local static build)')"
echo
echo "next: ./scripts/build.sh"
