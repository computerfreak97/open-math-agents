# Sharper rank counts by charging digits until the first escape

For the ordinary forest stopped at 2 and 3, the following estimates hold in any interval of K nonnegative ranks.

* For each odd prime p, at most O(K^(63/64)) layers Φ_(2p^(k+1))(2) are single or empty. The constant is absolute. At p=3, at most two ranks work in the entire tower.
* For each odd prime p, at most O_p(K^(19/20)) layers Φ_(2p^(k+1))(3) are single or empty. The constant is absolute for p≡3 mod 4.
* As the odd base exponent m varies in any interval of K consecutive integers, at most O(K^(63/64)) normalized index-three layers (4^m−2^m+1)/3 are single or empty. The only possible m>5 are primes congruent to 1 mod 12.

The starting distributions, finite valuations and rank maps are proved in the [binary](PrimePowerRankDensity.md) and [ternary](TernaryPrimePowerRankDensity.md) arguments. The exact index-three exceptions are in the [new census](BinaryIndexThreeCensus.md). Here the geometric payment law controls the total number of digits read.

## First-escape cost

Take b=3 in the binary-donor payment model and b=2 in the ternary-donor model. At an opportunity the fresh valuation v≥1 has probability (b−1)b^(−v). In each complete set of v modulo 4 some residue class forces a mod-5 hit, at that transition or the next ordinary one. Conditional on the preceding history, if 1<z<b the expected z^v on a failed attempt is therefore at most

    F_b(z)=(b−1)(x+x²+x³)/(1−x⁴),   x=z/b.

The largest surviving sum omits the class 0 mod 4, whose terms have the smallest total weight. Any successful deterministic hit between opportunities can be ignored to upper bound failure. Choose z=58/57 for b=3 or z=28/27 for b=2. In either case F_b(z)<1.

Write T for the sum of the fresh valuations through the first successful attempt, plus the possible next valuation needed to produce its zero residue. In the ternary-donor model there is one opportunity per step. In the binary-donor model no ternary digits are removed during the deterministic wait between successive opportunities, as proved in the earlier argument. The conditional unrestricted moment of one additional valuation is G_b(z)=(b−1)x/(1−x). The expected z^T is bounded by G_b(z)^2 Σ_(j≥0) F_b(z)^j. For example, on the event that the first j attempts fail their weighted mass is at most F_b(z)^j by induction over the history. Reading the successful attempt and one further opportunity costs at most G_b(z)^2 times that mass. The probability of indefinite failure is zero by the original per-attempt escape probability. It follows that the probability of needing more than J payment digits is O(z^(−J)). Success through budget J is identified by input precision J+1. All these statements hold uniformly over the initial mod-5 residue.

For the binary donor, no-payment waiting with a rational binary denominator up to 3^(J+1) uses at most O((J+2)^2 3^J) binary digits altogether. For the ternary donor, at most J opportunities need O(J²) ternary digits. These are the same waiting and size bounds as before. For tower ranks choose J=⌊log_b K⌋−4. Fixing parity, the relevant rank period divides b^(J+1), so whole periods bound the mass in every interval, with an absolute constant overhead. A rank k≥O(log K) has p^k large enough to follow every retained prefix. For the binary donor, the only potentially unbounded distortion of the rank map was removed by the exact 3^14|p+1 obstruction; the remaining distortion is at most 3^13. For the ternary donor the analogous distortion bound is fixed at each p and is uniform for p≡3 mod 4. Now (58/57)^64>3 and (28/27)^20>2, giving the first two displayed estimates. The concrete F inequalities and partial geometric-series majorant were checked in Lean.

## Index three at arbitrary m

For odd m≡2 mod 3 the small exceptions and the finite 1/4 test already handle every sufficiently large m. At m≡0 or 1 mod 3 write Z=(2^(m+1)−1)/3 and Y=(3Z²+1)/4. After fixing m mod 12 the value of Z is a ternary unit and fills its own residue class modulo 3 uniformly. In fact v₃(Z(m)−Z(m′))=v₃(m−m′) for two odd m of the same parity, by the elementary lifting formula for 4. On a fixed unit residue the map Z↦Z² preserves ternary distance because the sum of two such Z is a unit. Thus Y is uniform on its residue class modulo 9. Meanwhile the binary coordinate begins at 1/3, and the ternary residue is 1 modulo 3. The first uncharged step divides by 4 and takes the ternary residue to −1, while the binary rational remains 1/3. The previous payment argument now applies, with at most a fixed ternary input distortion and an initial binary denominator of 3.

Here the precision available is m itself. On an interval of length L whose least m is at least L/2, take J=⌊log₃L−4 log₃(2+log₃L)⌋−C with an absolute C. The binary digit cost O((J+2)^2 3^J) and archimedean size loss are then small enough at every m in that interval. The number of possible single paths is O(L^(1−log₃(58/57)) (log(2L))^C′) for an absolute C′. Since log₃(58/57)>1/64, this is O(L^(63/64)). Any interval starting below half its length can be bounded by a dyadic decomposition of a prefix ending at O(L); the power estimates sum geometrically. This proves the third result without information on the distribution of primes.

The density and first-escape estimates are written proofs. The [Lean archive](binary-three-index-census.zip) includes the exact finite mass inequalities and the census.

The [mixed cyclotomic extension](MixedCyclotomicRankDensity.md) applies the payment estimate to individual Φ_(Nq)(2) for every fixed N≥2 and a varying new prime q.
