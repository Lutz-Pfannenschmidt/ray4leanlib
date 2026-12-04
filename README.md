# ray4leanlib

Lean 4 bindings for [raylib](https://www.raylib.com/) 6.2, with runnable examples
and screenshots from a real Wayland desktop.

[![Lean 4.36](https://img.shields.io/badge/Lean-4.36.0-6f4a9e)](https://lean-lang.org/)
[![raylib 6.2](https://img.shields.io/badge/raylib-6.2-e85d3a)](https://www.raylib.com/)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

> [!IMPORTANT]
> **AI-generated code.** Bindings, shim, examples, tests, scripts, and docs were
> produced by an AI agent. Built and exercised on the host below, but not audited.
> Review before production use.

![screenshot overview](docs/screenshots/overview.png)

Tested on CachyOS/niri 26.04 with Lean 4.36.0, raylib 6.2, SDL2 2.32.74.

## Quick start

```bash
git clone https://github.com/Lutz-Pfannenschmidt/ray4leanlib.git
cd ray4leanlib
./scripts/bootstrap.sh
just build
just test
just run basicWindow
```

Linux x86_64. Host packages: `clang`, `make`, `pkg-config`, SDL2, Mesa, `just`
(`sudo pacman -S --needed base-devel clang pkg-config sdl2 mesa just`).

## Examples

```bash
just run basicWindow
```

![basic window](docs/screenshots/basic-window.png)

```bash
just run inputDemo
```

![input demo](docs/screenshots/input-demo.png)

```bash
just run textureDemo
```

![texture demo](docs/screenshots/texture-demo.png)

```bash
just run threeD
```

![3D demo](docs/screenshots/three-d.png)

```bash
just run audioDemo
```

![audio demo](docs/screenshots/audio-demo.png)

`just screenshots` recaptures every example window.

## API

| Module | Covered |
| --- | --- |
| `Raylib.Core` | window, frame, timing, screenshots, monitors |
| `Raylib.Input` | keyboard, mouse, wheel, cursor |
| `Raylib.Shapes` | 2D shapes and collisions |
| `Raylib.Text` | text, FPS, measurement |
| `Raylib.Textures` | images, textures, render textures |
| `Raylib.Models` | 2D/3D cameras and 3D primitives |
| `Raylib.Audio` | device, generated waves, sounds, music |
| `Raylib.Math` | scalar and vector helpers |

Full list: [docs/API.md](docs/API.md).

```lean
import Raylib
open Raylib

def main : IO Unit := do
  initWindow 960 540 "hello raylib"
  try
    while !(← windowShouldClose) do
      beginDrawing
      clearBackground (Color.rgb 14 17 26)
      drawCircleV { x := 480, y := 250 } 90 (Color.rgb 255 184 76)
      drawText "hello from Lean" 84 84 32 Color.rayWhite
      endDrawing
  finally
    closeWindow
```

## Notes

* Focused binding, not all 619 raylib symbols.
* Resources require explicit `unload...` calls.
* Use `just build` or `./scripts/build.sh`; bare `lake build` only builds the library.
* Linux x86_64 only.

## License

MIT. raylib is zlib-licensed.
