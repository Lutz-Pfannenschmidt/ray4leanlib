#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

"$root/scripts/capture-example.sh" basicWindow "ray4lean · basic window" docs/screenshots/basic-window-window.png 300
"$root/scripts/capture-example.sh" inputDemo "ray4lean · input" docs/screenshots/input-demo-window.png 300
"$root/scripts/capture-example.sh" textureDemo "ray4lean · textures" docs/screenshots/texture-demo-window.png 300
"$root/scripts/capture-example.sh" textDemo "ray4lean · fonts & text" docs/screenshots/text-demo-window.png 300
"$root/scripts/capture-example.sh" modelDemo "ray4lean · models" docs/screenshots/model-demo-window.png 300
"$root/scripts/capture-example.sh" shaderDemo "ray4lean · shader" docs/screenshots/shader-demo-window.png 300
"$root/scripts/capture-example.sh" musicDemo "ray4lean · music" docs/screenshots/music-demo-window.png 300
"$root/scripts/capture-example.sh" threeD "ray4lean · 3D" docs/screenshots/three-d-window.png 300
"$root/scripts/capture-example.sh" audioDemo "ray4lean · audio" docs/screenshots/audio-demo-window.png 300

cp .lake/build/bin/basic-window.png docs/screenshots/basic-window.png
cp .lake/build/bin/input-demo.png docs/screenshots/input-demo.png
cp .lake/build/bin/texture-demo.png docs/screenshots/texture-demo.png
cp .lake/build/bin/text-demo.png docs/screenshots/text-demo.png
cp .lake/build/bin/model-demo.png docs/screenshots/model-demo.png
cp .lake/build/bin/shader-demo.png docs/screenshots/shader-demo.png
cp .lake/build/bin/music-demo.png docs/screenshots/music-demo.png
cp .lake/build/bin/three-d.png docs/screenshots/three-d.png
cp .lake/build/bin/audio-demo.png docs/screenshots/audio-demo.png
cp generated-checker.png docs/screenshots/generated-checker.png

if command -v magick >/dev/null 2>&1; then
  magick montage docs/screenshots/basic-window.png docs/screenshots/input-demo.png \
    docs/screenshots/texture-demo.png docs/screenshots/text-demo.png \
    docs/screenshots/model-demo.png docs/screenshots/shader-demo.png \
    docs/screenshots/music-demo.png docs/screenshots/three-d.png \
    docs/screenshots/audio-demo.png -tile 3x3 -geometry 420x280+10+10 \
    -background '#0e1118' -fill '#e6edf3' -pointsize 16 -label '%f' \
    docs/screenshots/overview.png
fi
