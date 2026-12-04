# Design notes

## Why a C shim?

Lean's FFI has a deliberately small set of representations: scalars, strings,
arrays, opaque handles, and `IO` results.  raylib's public API also uses:

* by-value `Vector2`/`Rectangle`/`Color`/`Camera2D`/`Camera3D`/`Texture2D`
  arguments;
* struct-returning functions;
* resource structs (`Image`, `Wave`, `Sound`, `Music`, `RenderTexture`) that own
  memory and must be unloaded explicitly;
* varargs and callbacks (not exposed by this focused binding).

`c/raylib_shim.c` is the single adaptation layer.  It converts a packed
`uint32_t` color into raylib's `Color`, reconstructs by-value structs from scalar
arguments, and returns small structs as fixed-layout `ByteArray`s.  Lean callers
therefore see plain Lean values and `IO` actions, not raw C layout.

## Value structs versus handles

`Vector2`, `Vector3`, `Rectangle`, `Color`, `Camera2D`, `Camera3D`,
`Texture2D`, `BoundingBox`, and `Ray` are Lean structures.  Passing them to the
shim is cheap: their fields are unboxed scalars at the FFI boundary.

`Image`, `RenderTexture`, `Wave`, `Sound`, `Music`, `Font`, `Mesh`, `Model`,
and `Shader` are handles.  The shim allocates a small C struct, returns its
address as a `USize`, and the matching `unload...` function releases both the
raylib resource and the C allocation.  This is explicit because raylib resources
are not generally safe to release from a foreign finalizer thread.

Each file-backed loader also has a `load*?` variant returning `Option`, plus a
scoped `with*` helper that unloads on both success and exception.

## State queries are `IO`

`getScreenWidth`, `getFPS`, `getFrameTime`, `getMousePosition`, and similar
queries are `IO` actions.  This is not ceremony: Lean's compiler may hoist and
memoize closed pure definitions.  A pure `getScreenWidth : Int32` evaluated before
`InitWindow` would be cached as zero.  Keeping these queries in `IO` prevents that
class of bug and matches raylib's mutable global state.

## Build/link environment

Lean's bundled linker uses its own old glibc startup objects.  A rolling host
distro's SDL2/Mesa may require newer glibc symbols.  `scripts/cc.sh` links with
the host compiler and host startup files, and adds Lean's static C++ runtime
directory to the library search path.  `scripts/build.sh` sets `LEAN_CC` to that
wrapper.  This is a build-environment issue, not a binding issue.

`raylib` is built with the SDL2 backend and Wayland support enabled.  The host's
SDL2 is used at runtime; the raylib static archive is built locally by
`bootstrap.sh`.

## Screenshot verification

Every example accepts:

* `RAY4LEAN_FRAMES` — frame count before automatic close (default 300);
* `RAY4LEAN_SCREENSHOT=0` — skip raylib's framebuffer capture.

`scripts/capture-example.sh` starts the example, waits for niri to report the
window by title, focuses it, asks niri for a compositor window screenshot, waits for
the example to exit, and copies raylib's own `TakeScreenshot` output.  Both captures
are kept in `docs/screenshots/`: `*-window.png` is the compositor's view and `.png`
is raylib's framebuffer.

## Adding a function

1. Add the C wrapper to `c/raylib_shim.c`.
2. Declare the `@[extern]` in `src/Raylib/Raw.lean`.
3. Add a typed wrapper in the relevant `src/Raylib/*.lean` module.
4. Add a headless test in `tests/Test.lean` when the function is pure, or an
   example/screenshot check when it needs a window.

Prefer scalar arguments and packed colors over passing Lean structures by value.
If a new struct-returning call is needed, return a `ByteArray` with a fixed layout
and document the field offsets next to the decoder.
