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

Run any example with `just run <name>`.

| Basic window | Input | Textures |
| --- | --- | --- |
| ![basic](docs/screenshots/basic-window.png) | ![input](docs/screenshots/input-demo.png) | ![textures](docs/screenshots/texture-demo.png) |
| **Fonts & text** | **Models** | **Shader** |
| ![text](docs/screenshots/text-demo.png) | ![models](docs/screenshots/model-demo.png) | ![shader](docs/screenshots/shader-demo.png) |
| **Music** | **3D** | **Audio** |
| ![music](docs/screenshots/music-demo.png) | ![3D](docs/screenshots/three-d.png) | ![audio](docs/screenshots/audio-demo.png) |

`just screenshots` recaptures every example window.

## API

| Module | Covered |
| --- | --- |
| `Raylib.Core` | window, timing, monitors, clipboard, random, screenshots |
| `Raylib.Input` | keyboard, mouse, gamepad, touch, gestures, cursor |
| `Raylib.Shapes` | 2D shapes and collisions |
| `Raylib.Text` | default/loaded fonts, text, measurement |
| `Raylib.Textures` | images, textures, render textures |
| `Raylib.Models` | meshes, models, cameras, 3D primitives, bounding boxes |
| `Raylib.Shaders` | shader loading, shader mode, uniform values |
| `Raylib.Audio` | device, generated waves, sounds, music streams |
| `Raylib.Math` | matrices, quaternions, vectors, scalar helpers |

Full list: [docs/API.md](docs/API.md). Coverage and exclusions:
[docs/COVERAGE.md](docs/COVERAGE.md).

```lean
import Raylib
open Raylib

def main : IO Unit := do
  initWindow 960 540 "hello raylib"
  try
    let font ← getFontDefault
    while !(← windowShouldClose) do
      beginDrawing
      clearBackground (Color.rgb 14 17 26)
      drawCircleV { x := 480, y := 250 } 90 (Color.rgb 255 184 76)
      drawTextEx font "hello from Lean" { x := 84, y := 84 } 32 1.0 Color.rayWhite
      endDrawing
  finally
    closeWindow
```

Error-safe resource loading:

```lean
match ← loadImage? "photo.png" with
| none => IO.println "could not load image"
| some image =>
  -- use image
  unloadImage image
```

## Development

```bash
just bootstrap
just build
just test
just window-test      # Xvfb smoke, skips if unavailable
just valgrind         # optional leak/error pass
just screenshot-check
just screenshots
```

## Notes

* Focused binding, not all 619 raylib symbols; see [coverage](docs/COVERAGE.md).
* Resources require explicit `unload...` calls; `with*` helpers are exception-safe.
* Use `just build` or `./scripts/build.sh`; bare `lake build` only builds the library.
* Linux x86_64 tested; see [portability notes](docs/PORTABILITY.md).

## License

MIT. raylib is zlib-licensed. See [third-party notices](THIRD_PARTY_LICENSES.md).
Changes: [CHANGELOG.md](CHANGELOG.md). Contributing: [CONTRIBUTING.md](CONTRIBUTING.md).
