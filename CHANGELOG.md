# Changelog

## 0.2.0 — 2026-12-04

### Added

- Fonts: `Font` handles, default/loaded fonts, `drawTextEx`, `drawTextPro`,
  `measureTextEx`, font validity checks.
- Meshes/models: generated meshes, `loadModel`, `loadModelFromMesh`, model
  transforms, wireframe drawing, bounding boxes.
- Shaders: load from file/memory, shader mode, uniform setters for float,
  vectors, ints, matrices, and textures.
- Raymath: matrices, quaternions, transforms, projections/reflections, clamps.
- Camera and collision: `updateCamera`, camera matrices, world/screen rays,
  2D camera conversion, boxes, spheres, and ray collisions.
- Gamepad, touch, and gesture input.
- Clipboard, window-position, monitor, icon, random, URL, and application-directory
  helpers.
- Error-safe `load*?` functions and scoped `withImage`/`withTexture`/`withFont`/
  `withModel`/`withShader`/`withSound`/`withMusic` helpers.
- Text, model, shader, and music examples.
- Expanded headless tests, screenshot sanity checks, and window smoke script.

### Changed

- Lake package renamed from `ray4lean` to `ray4leanlib`.
- Resource loaders document explicit unloads; `load*?` variants return `Option`.

## 0.1.0 — 2026-12-04

- Initial Lean 4.36 / raylib 6.2 bindings and five examples.
