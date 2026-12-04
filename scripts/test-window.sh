#!/usr/bin/env bash
# Headless window smoke test. Uses Xvfb when available; skips otherwise.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

if ! command -v xvfb-run >/dev/null 2>&1; then
  echo "skip: xvfb-run not installed" >&2
  exit 0
fi

"$root/scripts/build.sh" basicWindow
RAY4LEAN_FRAMES=20 RAY4LEAN_SCREENSHOT=0 \
  xvfb-run -a "$root/scripts/run-example.sh" basicWindow
