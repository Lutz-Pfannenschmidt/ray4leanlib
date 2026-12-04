#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

"$root/scripts/capture-example.sh" basicWindow "ray4lean · basic window" docs/screenshots/basic-window-window.png 300
"$root/scripts/capture-example.sh" inputDemo "ray4lean · input" docs/screenshots/input-demo-window.png 300
"$root/scripts/capture-example.sh" textureDemo "ray4lean · textures" docs/screenshots/texture-demo-window.png 300
"$root/scripts/capture-example.sh" threeD "ray4lean · 3D" docs/screenshots/three-d-window.png 300
"$root/scripts/capture-example.sh" audioDemo "ray4lean · audio" docs/screenshots/audio-demo-window.png 300

cp .lake/build/bin/basic-window.png docs/screenshots/basic-window.png
cp .lake/build/bin/input-demo.png docs/screenshots/input-demo.png
cp .lake/build/bin/texture-demo.png docs/screenshots/texture-demo.png
cp .lake/build/bin/three-d.png docs/screenshots/three-d.png
cp .lake/build/bin/audio-demo.png docs/screenshots/audio-demo.png
cp generated-checker.png docs/screenshots/generated-checker.png
