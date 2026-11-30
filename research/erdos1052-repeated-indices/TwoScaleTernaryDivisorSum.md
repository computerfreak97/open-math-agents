# A second family in the unrestricted ternary divisor sum

For any positive exponent e, let A be its odd part. The complete ordinary prime forest of 3^e+1 has at least τ(A)−1 leaves plus the number of divisors d of A satisfying both conditions below.

- Every prime divisor of d differs from 1 modulo 3.
- Either 9 does not divide d and d has at least nine distinct prime factors, or 9 divides d, 27 does not divide d, and d has at least eight distinct prime factors.

The second alternative adds a disjoint family to the [previous divisor sum](UnrestrictedTernaryDivisorSum.md). The Lean theorem allows e=tA for any positive t coprime to three and arbitrary odd A. Its leaf count uses all ordinary prime factors with multiplicity and follows every successor, stopping at 2 and 3.

For the new family, set r=rad(d) and U=3^(td/r). Absorption gives Φ_(2d)(3^t)=Φ_(2r)(U). Exactly three divides the exponent of U. Its residue modulo 19 belongs to {7,8,11,12}. Adding a prime 2 modulo 3 to the radical acts by inversion on this set. After the first two such primes the value of the cyclotomic polynomial is U². Each later inversion leaves this formula valid. If 3 belongs to the radical, adjoin it last. The prior polynomial evaluates to one at U³=±1, giving U⁴ for the new value. Thus the integer Y=Φ_(2r)(U) is 7 or 11 modulo 19.

The coefficient and parity lemmas in the archive give 512|(Y−1), 3|(Y−1), and Y>14000. At the first residue 19 divides Y−1+2⁵, and at the second it divides Y−1+2⁸. The corresponding halving position cannot be prime on a single path. This contributes a second physical leaf. Additivity over all divisors gives the stated result.

The final Lean theorem is `Erdos1052.ConcreteForest.cubic_divisor_sum_larger`. The archive includes the complete divisor product and expansion proof, the order-19 cyclotomic recurrence for arbitrary finite support, the rule for absorbing repeated index primes and the standard-axiom logs. [Replay archive](two-scale-ternary-divisor-sum.zip)
