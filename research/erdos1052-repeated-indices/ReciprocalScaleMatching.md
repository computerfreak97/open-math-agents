# A reciprocal-scale fork without an inverting index prime

Suppose q≡1 modulo 4 and both q and ℓ=2q+1 are prime. Let M be any odd squarefree product of at least two primes, none 1 modulo q. The prime q itself is allowed in M. Let t>0, q∤t, and let k be positive with k≡−1 modulo 2q. If

    1 + ν₂(t) + Σ_(p|M)ν₂(p−1) ≥ 2q,

then at least one of Φ_(2M)(3^t) and Φ_(2M)(3^(tk)) has at least two ordinary leaves. The index need not have a prime equal to −1 modulo q. The multiplier k need not be prime.

Write u=3^t in the field of ℓ elements. Then q divides its multiplicative order and u^k=u⁻¹. Put f=Φ_(2M) and D=φ(2M). Classical cyclotomic reciprocity gives f(u⁻¹)u^D=f(u). Since q does not divide D, u^D≠1, and the two evaluations cannot both equal one. The number two is primitive modulo ℓ. Consequently one of the two integer factors has a proper divisor ℓ at a forced halving position before depth 2q. Both factors have enough dyadic depth by the [exact component valuation](WeightedCyclotomicEndpoints.md). The proof of reciprocity included here uses the reversed product over the divisors of n; the application to these ordinary forests also uses the physical size estimate and the [safe-prime order criterion](SafePrimeDivisorPairs.md).

## Disjoint divisor pairs

Let A be odd. Choose a finite family S of divisors d>1 such that kd also divides A, no kd belongs to S, and all prime divisors of k already divide d. At each d write M=rad(d) and replace t by t·d/M. Require q∤t·d/M, at least two primes dividing d, no such prime 1 modulo q, and the displayed dyadic threshold at d. The bound is

    L(3^(tA)+1) ≥ τ(A)−1 + |S|.

Indeed d and kd have the same radical. Their absorbed scales differ by k and the local result forces a second leaf on one of the two. Distinct d use disjoint pairs, giving the stated count. Both the local result and the full matching implication are kernel checked.

For an explicit family take q=5, p=7, k=p²=49, t=512 and A=17·7^a. Among d=17·7^h with h≥1, use exponent pairs (1,3), (2,4), (5,7), (6,8), continuing through a. No index prime is 4 modulo 5, so the inverting-index test alone does not apply. The bound adds 2⌊a/4⌋+max(0,(a mod 4)−2) physical leaves to τ(A)−1. More generally any p with p^j≡−1 modulo 2q gives pairs of exponent ranks h and h+j. A run of 2j consecutive ranks produces j disjoint pairs.

The main Lean theorems are `reciprocal_scale_pair`, `reciprocal_divisor_pair` and `reciprocal_matched_divisors`. [Full source, dependencies and axiom logs](reciprocal-scale-matching.zip)
