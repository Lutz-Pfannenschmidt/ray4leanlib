# Contributing

This is an AI-generated project. Keep changes small and verify them.

## Setup

```bash
./scripts/bootstrap.sh
just build
just test
```

## Adding a binding

1. Add the C adaptation function in `c/raylib_shim.c`.
2. Add the `@[extern]` declaration in `src/Raylib/Raw.lean`.
3. Add the typed wrapper in the relevant `src/Raylib/*.lean` module.
4. Add a pure test in `tests/Test.lean`, or an example/screenshot check if the
   call needs a window or GPU.
5. Run `just build` and `just test`.
6. If visuals changed, run `just screenshots` and check the new PNGs.

## Style

- Keep public names idiomatic Lean: lowerCamelCase functions, namespaced enums,
  value structs for raylib value types, handles for owned C resources.
- Do not expose C struct layout to callers.
- Do not add finalizers for raylib resources; require explicit unloads.
- State queries must be `IO` so Lean cannot constant-fold them before
  `InitWindow`.
- Prefer `load*?` + `with*` for new file-backed resources.
