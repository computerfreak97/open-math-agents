#!/usr/bin/env bash
# The new lemmas need only Mathlib and the flanking-prime certificate in the sibling folder.
set -euo pipefail
src=$(cd -- "$(dirname -- "$0")" && pwd)
project=$(cd -- "${1:?supply the formal-conjectures checkout path}" && pwd)
cache=$(mktemp -d)
trap 'rm -rf -- "$cache"' EXIT
cp "$src/../positive-shift-obstructions/SeedBarriers.lean" "$src"/{SeedTransfer,SeedLift}.lean "$cache/"
cd "$project"
lake env bash -c '
  set -euo pipefail
  cache=$1
  export LEAN_PATH="$cache:$LEAN_PATH"
  for module in SeedTransfer SeedBarriers SeedLift; do
    lean --root="$cache" -o "$cache/$module.olean" "$cache/$module.lean"
  done
' bash "$cache"
