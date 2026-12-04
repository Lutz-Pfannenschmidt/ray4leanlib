# Portability

## Tested target

Linux x86_64, Wayland (niri), SDL2 backend, Mesa/OpenGL 3.3. The CI runs
Ubuntu 24.04 with Xvfb and software GL.

## Build wrapper

`scripts/cc.sh` selects the host compiler. On Linux it adds `--sysroot=/` so the
host startup files and glibc are used, while `-L<lean>/lib` keeps Lean’s static
C++ runtime available. On other Unix systems it does not force a sysroot.

## Known limits

- The checked-in `lakefile.lean` link arguments are Linux-oriented (`-lSDL2`,
  `-lGL`, `/usr/lib`).
- Windows and macOS link recipes are not verified.
- raylib itself is built from source by `bootstrap.sh`; a system raylib is not
  detected automatically.
- The window smoke test uses Xvfb in CI and the live Wayland compositor locally.
