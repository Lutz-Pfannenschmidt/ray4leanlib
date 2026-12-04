#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

if [ ! -x .elan/bin/lake ]; then
  "$root/scripts/bootstrap.sh"
fi

export ELAN_HOME="$root/.elan"
export PATH="$ELAN_HOME/bin:$PATH"
export LEAN_CC="$root/scripts/cc.sh"

if [ "$#" -eq 0 ]; then
  set -- basicWindow inputDemo textureDemo textDemo modelDemo shaderDemo musicDemo threeD audioDemo
fi

exec lake build "$@"
