#!/usr/bin/env bash
# Lean links executables with its bundled C++ runtime.  On a rolling distro the
# system SDL2/Mesa libraries may require a newer glibc than Lean's bundled one, so
# use the host compiler with the host startup files and add Lean's static C++
# runtime directory to the library search path.
set -euo pipefail

lean_prefix="$(lean --print-prefix)"
cc_bin="${CC:-clang}"
if ! command -v "$cc_bin" >/dev/null 2>&1; then
  cc_bin=cc
fi
case "$(uname -s)" in
  Linux)
    exec "$cc_bin" --sysroot=/ -L"$lean_prefix/lib" "$@"
    ;;
  *)
    exec "$cc_bin" -L"$lean_prefix/lib" "$@"
    ;;
esac
