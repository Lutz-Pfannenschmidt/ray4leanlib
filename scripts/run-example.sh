#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

example="${1:?usage: run-example.sh <binary> [args...]}"
shift

if [ ! -x ".lake/build/bin/$example" ]; then
  "$root/scripts/build.sh" "$example"
fi

# Lean's runtime is statically linked.  Do not let the toolchain's bundled glibc
# directory shadow the host's Wayland/Mesa libraries.
unset LD_LIBRARY_PATH
if [ -n "${WAYLAND_DISPLAY:-}" ]; then
  export SDL_VIDEODRIVER="${SDL_VIDEODRIVER:-wayland}"
fi

exec ".lake/build/bin/$example" "$@"
