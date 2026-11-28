# Erdős 1052

If n is unitary perfect and 3 its only repeated odd prime, then n=90 or both 35 and 2^1259 divide n. The 808 progression is removed by factorization and a prime successor collision or square proved in the final module. Finite classification before that refinement left five binary values up to 1500: 808, 1259, 1268, 1412, 1433. This is a lower bound in the open uniform upper-bound problem.

The source packet targets Lean 4.33.1 and formal-conjectures commit 9097e2f90e66d2f6244209cb1c07f7120d17ec53. The proofs use the standard axioms propext, Classical.choice and Quot.sound. Copy the sources into that checkout with its pinned Mathlib, then build the modules from the checkout root.

```sh
while IFS= read -r mod; do
  mkdir -p ".lake/build/lib/lean/$(dirname "$mod")"
  lake env lean -j1 -M 12000 -o ".lake/build/lib/lean/$mod.olean" "$mod.lean" || exit 1
done < lean-order.txt
```

The final proof modules are Temp1052Binary808Impossible, Temp1052BinaryPost808, Temp1052BinaryTernaryInterval.
