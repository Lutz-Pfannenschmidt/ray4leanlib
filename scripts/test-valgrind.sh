#!/usr/bin/env bash
# Optional leak/error pass over the headless test binary.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

if ! command -v valgrind >/dev/null 2>&1; then
  echo "skip: valgrind not installed" >&2
  exit 0
fi

"$root/scripts/build.sh" tests
unset LD_LIBRARY_PATH
valgrind --quiet --error-exitcode=1 --leak-check=full .lake/build/bin/tests
