#!/usr/bin/env python3
"""Check that the checked-in screenshots exist and have the expected dimensions."""
import pathlib
import struct
import sys

expected = {
    "basic-window.png": (960, 540),
    "basic-window-window.png": (960, 540),
    "input-demo.png": (820, 520),
    "input-demo-window.png": (820, 520),
    "texture-demo.png": (960, 600),
    "texture-demo-window.png": (960, 600),
    "text-demo.png": (960, 560),
    "text-demo-window.png": (960, 560),
    "model-demo.png": (1000, 640),
    "model-demo-window.png": (1000, 640),
    "shader-demo.png": (960, 600),
    "shader-demo-window.png": (960, 600),
    "music-demo.png": (900, 520),
    "music-demo-window.png": (900, 520),
    "three-d.png": (1000, 640),
    "three-d-window.png": (1000, 640),
    "audio-demo.png": (860, 500),
    "audio-demo-window.png": (860, 500),
    "generated-checker.png": (256, 256),
    "overview.png": (1320, 900),
}

root = pathlib.Path(__file__).resolve().parent.parent
failed = False
for name, want in expected.items():
    path = root / "docs" / "screenshots" / name
    if not path.is_file():
        print(f"missing {path}", file=sys.stderr)
        failed = True
        continue
    data = path.read_bytes()
    if len(data) < 24 or data[:8] != b"\x89PNG\r\n\x1a\n":
        print(f"not a PNG: {path}", file=sys.stderr)
        failed = True
        continue
    width, height = struct.unpack(">II", data[16:24])
    if (width, height) != want:
        print(f"{name}: expected {want}, got {(width, height)}", file=sys.stderr)
        failed = True
    else:
        print(f"ok {name} {width}x{height}")

sys.exit(1 if failed else 0)
