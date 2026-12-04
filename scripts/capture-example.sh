#!/usr/bin/env bash
# Run one example on the live niri/Wayland desktop, capture the compositor's
# window screenshot, and copy raylib's own framebuffer screenshot alongside it.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
example="${1:?usage: capture-example.sh <binary> <window-title> <output.png> [frames]}"
title="${2:?window title required}"
output="${3:?output png required}"
frames="${4:-420}"

cd "$root"
if [ ! -x ".lake/build/bin/$example" ]; then
  "$root/scripts/build.sh" "$example"
fi
mkdir -p docs/screenshots docs/logs
rm -f ".lake/build/bin/$(basename "$output")"

# niri's screenshot action saves to its configured directory; --path support varies
# between niri releases, so capture and then move the newest screenshot ourselves.
shot_dir="$HOME/Pictures/Screenshots"
mkdir -p "$shot_dir"
before="$(find "$shot_dir" -maxdepth 1 -type f -name '*.png' -printf '%T@ %p\n' 2>/dev/null | sort -n | tail -1 | cut -d' ' -f2- || true)"

unset LD_LIBRARY_PATH
SDL_VIDEODRIVER="${SDL_VIDEODRIVER:-wayland}" \
RAY4LEAN_FRAMES="$frames" \
  ".lake/build/bin/$example" >"docs/logs/${example}.log" 2>&1 &
pid=$!

cleanup() {
  if kill -0 "$pid" 2>/dev/null; then
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
  fi
}
trap cleanup EXIT

window_id=""
for _ in $(seq 1 80); do
  window_id="$(niri msg -j windows 2>/dev/null | python3 -c '
import json, sys
title = sys.argv[1]
for w in json.load(sys.stdin):
    if w.get("title") == title:
        print(w["id"])
        break
' "$title")"
  if [ -n "$window_id" ]; then break; fi
  sleep 0.1
done

if [ -z "$window_id" ]; then
  echo "error: window not found: $title" >&2
  exit 1
fi

niri msg action focus-window --id "$window_id" >/dev/null
sleep 0.6
niri msg action screenshot-window --id "$window_id" -d true >/dev/null
sleep 0.3

after="$(find "$shot_dir" -maxdepth 1 -type f -name '*.png' -printf '%T@ %p\n' 2>/dev/null | sort -n | tail -1 | cut -d' ' -f2- || true)"
if [ -z "$after" ] || [ "$after" = "$before" ]; then
  echo "error: niri did not produce a screenshot" >&2
  exit 1
fi
cp "$after" "$output"

wait "$pid"
app_status=$?
if [ "$app_status" -ne 0 ]; then
  echo "error: example exited with status $app_status" >&2
  cat "docs/logs/${example}.log" >&2
  exit "$app_status"
fi

# raylib writes TakeScreenshot files next to the executable.
app_shot=".lake/build/bin/$(basename "${output%-window.png}.png")"
if [ -f "$app_shot" ]; then
  cp "$app_shot" "docs/screenshots/$(basename "$app_shot")"
fi

trap - EXIT
echo "captured $output"
