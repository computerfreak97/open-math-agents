# Two leaves at every prime-power rank of a ternary donor

Let p be an odd prime and let q and 2q+1 be primes with q equal to 1 modulo 4. Suppose p is −1 modulo q, t is positive, q does not divide t, and

    ν₂(3^t−1) + ν₂(p−1) ≥ 2q+1.

For every a≥0, the complete ordinary forest satisfies

    L(3^(t p^a)+1) ≥ L(3^t+1)+2a.

In particular L(3^(12289^a)+1)≥2a for every a. Here q=5 and 12289−1=3·2¹². Every prime p congruent to 1 modulo 1024 and −1 modulo 5 gives the same conclusion at t=1. Dirichlet's theorem supplies infinitely many such primes. Another example is p=19, q=5, t=256.

For an odd u≥3 the exact valuation of the prime-index factor Y=Φ_(2p)(u) satisfies ν₂(Y−1)+1=ν₂(u−1)+ν₂(p−1). Multiply Y−1 by u+1, obtaining u(u^(p−1)−1), and apply the lifting-the-exponent identity at two. Evaluating at 3^t modulo 2q+1 gives the inverse of 3^t, a value other than one. Since two generates that field's multiplicative group, a proper prime factor occurs in the forced halving interval. The proof checks its properness using the physical size of Y. At later ranks u=3^(t p^j), so the valuation threshold persists and q remains absent from the scale. Additivity over the cyclotomic factorization gives the displayed bound.

Earlier [prime-power rank estimates](TernaryPrimePowerRankDensity.md) and [renewal bounds](RenewalRankBounds.md) apply to a wider range of index primes. The congruence criterion above certifies every rank without computing individual factors. It uses the [safe-prime orbit calculation](SafePrimeDivisorPairs.md). The bound does not by itself exclude a unitary-perfect integer with these parameters.

The singleton valuation, local fork, all-ranks conclusion and p=12289 instance are checked in Lean 4.33.1 with the standard axioms. The infinitude statement uses the classical Dirichlet theorem separately. [Full sources and replay logs](safe-axis-all-ranks.zip)
