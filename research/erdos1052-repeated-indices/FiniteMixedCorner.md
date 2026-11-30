# The one-leaf corner through ten thousand

For every prime 5≤q≤10000 the complete ordinary factor forest of Φ_(6q)(2) has exactly one leaf if and only if q=5. At q=5 the single path is 331 → 83 → 7. For all other primes in the interval even this corner has at least two leaves. This proves a finite sharpening of the [global two-prime-grid bound](FullMixedGridAndCorner.md). If α≥2, β≥1, q≡1 modulo 3 and q is different from 7 and 13, then throughout this interval

    L(2^(3^α q^β)+1) ≥ 2τ(3^α q^β) − 5.

The general congruence theorem already reduces q>5 to 37 or 73 modulo 108. Among these two classes there are 67 primes through 10000. Each has a proper divisor at depth at most four of its mandatory ordinary path, as listed in the [witness table](finite-mixed-corner-witnesses.json). Each row gives q, depth starting at zero, and the proper divisor. A divisor at the first integer may be composite in principle; the recorded witnesses are prime and their proper divisibility suffices.

The [Lean archive](finite-mixed-corner.zip) checks each finite witness using affine ordinary shifts, each remaining composite index using its own proper divisor, both allowed residue classes, the path at five and the final leaf count. No computation of the primality of a large cyclotomic integer enters the proof. The index cutoff is on q; both rank variables in the displayed inequality are unbounded.
