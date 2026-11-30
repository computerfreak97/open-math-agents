# The weighted divisor bound for every ternary exponent

Let e be positive, A its odd part and t=e/A. For every divisor d of A put

    w(d) = ν₂(t) + Σ_(p|d)ν₂(p−1).

The complete ordinary forest of 3^e+1 has at least τ(A)−1 leaves plus one more for every d meeting all three conditions.

- At least three distinct primes divide d.
- Every prime dividing d differs from 1 modulo 3.
- Either 9∤d and w(d)≥9, or 9|d, 27∤d and w(d)≥8.

In particular the previous thresholds of nine and eight distinct primes can both drop to three if a few prime factors contribute enough dyadic weight. This gain can come from the supplied exponent or from the primes themselves. For example take d=5·17·257. None of its factors is 1 modulo 3, and their respective weights are 2, 4 and 8. This d earns a second leaf at every positive scale t coprime to three. It did not meet the earlier support-size test.

More generally the formal theorem allows e=tA with every odd A and any positive t coprime to three. At divisor d, absorption replaces t by t·d/rad(d), with an odd multiplier. The [exact weighted endpoint theorem](WeightedCyclotomicEndpoints.md) gives the physical halving depth w(d)+1. The donor exceeds 2^(2^w(d)) by the cyclotomic size bound, since tφ(rad(d))≥2^w(d). The [order-13 and order-19 argument](TwoScaleTernaryDivisorSum.md) now applies at that depth. The global product adds the extra leaf for every successful divisor independently.

The Lean theorem `Erdos1052.ConcreteForest.weighted_cubic_divisor_sum` checks the full inequality for the actual forest. [Sources and standard-axiom replay logs](weighted-ternary-divisor-sum.zip)
