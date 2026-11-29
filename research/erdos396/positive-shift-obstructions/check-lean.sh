#!/usr/bin/env bash
# Replay against the formal-conjectures checkout used by the merged OMA proof.
set -euo pipefail
src=$(cd -- "$(dirname -- "$0")" && pwd)
project=$(cd -- "${1:?supply the formal-conjectures checkout path}" && pwd)
cache=$(mktemp -d)
trap 'rm -rf -- "$cache"' EXIT
mkdir -p "$cache/OMAReductions" "$cache/FormalConjectures/ErdosProblems"
base=https://raw.githubusercontent.com/lefttosolve2/open-math-agents/b481957e4c8fb01b631a55f2ac80f2aa8b95f6d6
cd "$cache"
curl --retry 3 -fsSL "$base/reductions/Erdos396.erdos_396.R1.lean" -o OMAReductions/R_Erdos396_erdos_396_R1.lean
curl --retry 3 -fsSL "$base/reductions/Erdos396.erdos_396.R1.H2.R1.lean" -o OMAReductions/R_Erdos396_erdos_396_R1_H2_R1.lean
curl --retry 3 -fsSL "$base/proofs/Erdos396.erdos_396.R1.H2.R1.H2.lean" -o SalofeBase.lean
sha256sum -c <<'HASH'
a2279df9a2415955e9537c1ec1c516e8b1c35e802ccdb2cee1ffc537791c2065  OMAReductions/R_Erdos396_erdos_396_R1.lean
7e309a230521a6ace2e8224b21fbea654c57ddd0b9e81a4a10fe0114f7351582  OMAReductions/R_Erdos396_erdos_396_R1_H2_R1.lean
dfd1c36af5abf3938779b47b6ff93022d48652762feba96caf00386b5f2847ee  SalofeBase.lean
HASH
cp "$src"/{MixedCarries,MixedWindow,SeedBarriers,Composite}.lean "$cache/"
cd "$project"
lake env bash -c '
  set -euo pipefail
  c=$1
  export LEAN_PATH="$c:$LEAN_PATH"
  lean --root="$PWD" -o "$c/FormalConjectures/ErdosProblems/396.olean" FormalConjectures/ErdosProblems/396.lean
  for name in OMAReductions/R_Erdos396_erdos_396_R1 OMAReductions/R_Erdos396_erdos_396_R1_H2_R1 SalofeBase MixedCarries MixedWindow SeedBarriers Composite; do
    lean --root="$c" -o "$c/$name.olean" "$c/$name.lean"
  done
' bash "$cache"
