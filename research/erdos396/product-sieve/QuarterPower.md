# A quarter-power cutoff on the same rough product sample

On the 128-factor sample in [the original construction](README.md), more than 13% in the lower limit pass all 19 rows at every prime p≤N^(1/4). More than 3% pass them through N^(253/1000). In each case the new bottom pays in full, all old primes and carries are retained, the enlarged window has bounded Ω, and the number of distinct centers to height Y is ≫Y/(log Y)^146. Above the quarter power there are at most three remaining prime factors with multiplicity in each old-position row. Thus the quarter-power result leaves at most 54 moving prime demands. No downward 19-term witness follows from these estimates.

Use the notation H=X^128 and N=AZ+18 from the preceding proof. Its sieve setup, selected-row estimate, small-prime tail and distinct-center count apply without change. Repeated moving prime powers through the new cutoff still have negligible relative frequency: count by Z and sum O(H/p²+1) per root for p up to a fixed multiple of H^0.253. We improve the count of misses at simple primes in the 18 unselected rows.

## All high positions on two products

Fix one sieve residue vector, and combine its coordinates into two blocks U and V of 64 factors each. They are in intervals of lengths O(√H), and the two multiplicity weights are separately bounded by H^o(1), uniformly in the sieve congruences. At a triggered prime p one has AUV≡j−18 mod p for the nonselected offset j. There are p−1 possible unit residue pairs (u,v) mod p. Fix one and write U=u+pr, V=v+ps. The two new index intervals have lengths at most L≪√H/p; they may be included in intervals of a common length comparable to √H/p using zero weights.

For a fixed Fourier mode on the fractions N/p²,…,N/pᴶ suppose that J≥3 is the highest nonzero position. If the integer mode at J is nonzero then, for all sufficiently large p, its cross term in r,s has denominator exactly q=p^(J−2). Its numerator is a unit because A and the last mode coefficient are units. The other terms in r,s are constant or linear and can be absorbed into the two separate weights. Thus writing e(x)=exp(2πix), the relevant estimate is the elementary bound

    |∑ᵣ ∑ₛ aᵣ bₛ e(c r s/q)| / L²
        ≪ H^o(1) (1/q+2/L+q/L²)^(1/2),    gcd(c,q)=1.

Apply Cauchy in r, complete the nonnegative square sum to whole periods mod q and use additive character orthogonality. Each residue in the s-interval occurs at most 1+L/q times. These steps give the displayed expression. It saves a power whenever p≥X^a for fixed a>0, p≤H^(1/2−η), and pᴶ≤H^(1−η) for fixed η>0. After summing over the p−1 permitted pairs the per-prime bound is O(H^(1−η')/p). This absorbs the small sieve-level weights, the dyadic prime bands and any fixed finite set of Fourier modes.

Consequently all modes involving a tested position J≥3 are negligible on the root progression, whether or not the test also uses position 2. For a mode using only position 2 a separate estimate is necessary.

## The second position by the square-modulus large sieve

Use Baier and Zhao's large sieve for square moduli. For coefficients of squared norm Z₀ supported on an interval of length L₀, its upper bound is

    (P L₀)^ε [P³ + L₀ + min(√P L₀, P²√L₀)] Z₀

after summation over square moduli q² with q≤P and their primitive additive frequencies. The same upper bound applies to primitive multiplicative characters modulo prime squares: expand a primitive character by its Gauss sum, use multiplicative character orthogonality over all characters modulo that square, and bound the resulting sum by the primitive additive frequencies. The factor φ(p²)/p² is at most 1. [Baier and Zhao's theorem](https://www.sciencedirect.com/science/article/pii/S0022314X07000625) · [Zhao's additive-to-multiplicative deduction](https://www.impan.pl/shop/publication/transaction/download/product/82303)

As in the [balanced character estimate](README.md), take L₀≪√H for the half product. The normalized Fourier coefficient of the root times a fixed second-position phase is ≤1/(p−1). The full contribution of primitive-square characters, relative to H, is therefore

    ≪ H^ε [P²/√H + 1/P + 1/√P].

This saves a power on every trimmed P<H^(1/4). Characters of conductor p satisfy the stronger ordinary large sieve. The principal second-position mode vanishes when the second-position Fourier coefficient is nonzero: on the p lifts of the one root mod p, linear N takes all possible second digits exactly once. The plain root main term is the one computed previously. These statements include the smooth Fourier tests after first choosing their finite modes and then choosing the sieve level small enough.

## Integrating the available carry tests

For t=log p/log H≤1/4 take J=floor(1/t) and use positions 2 through J. Their joint fractional parts are uniform in the root count after averaging over each prime band. Indeed every nonconstant mode is one of the two cases just proved. Trigonometric majorants of the finite product of lower half intervals supply the upper bound 2^(1−J) on the fraction of root incidences lacking all those carries. On t>1/4, up to 253/1000, use only position 3: it is fair there by the first estimate, since 3t<1. The fixed number of narrow boundary intervals can be discarded at small cost using the plain root estimate. On the low end cap J at 24 and use the earlier elementary estimate below X^(1/200).

The integrated loss per old-position row up to the quarter power is at most

    E₄ = ∑_{h≥4} 2^(1−h) log(1+1/h) < 0.047869

before the same small truncation term as in the first proof. At the larger cutoff the additional loss per row is at most (1/2)log(253/250). At the quarter cutoff the rigorous margin including the selected-row, small-tail and truncation costs is above 0.1382, and the margin at 253/1000 is above 0.0308. These permit the asserted fixed-σ conclusions. The earlier 13/40 result #228708 is for ordinary width-18 endpoints and a different measure. The selected entire bottom, 19-row rough sample and seed transfer here remain relevant at both cutoffs.

The numerical replay in this directory includes these two margins. Its calculation uses the odd-power series for log((1+t)/(1−t)) with t=1/(2h+1) for log(1+1/h), and t=3/503 for log(253/250).

## Factorial progressions and ordinary-density comparisons

The exact-seed family N=(c−18)Z+18 has N even, so 19! cannot divide N+1. An alternative family N=19Z+18 with Z≡−1 mod 19! satisfies this factorial condition throughout. One may extend the unit congruence to ensure all fixed-prime valuation surpluses, and retain the original valuations in each row and the old Kummer cuts at every original p>19 by CRT, since 19 is invertible there. The same estimates apply with coefficient 19. Anuragbhatnagar’s #67194 reduces the factorial-compatible problem to individual tests; its existence hypothesis remains. Rodolfoquint #303669 proves the growing full-valuation bound on the canonical scalar linear factorial progression. Umarsxlim #299257/#299825 give a scalar aligned BW construction and unit-fiber lifting; #299834 exhibits zero Kummer supply despite alignment. None of those particular parameter measures is the 128-factor rough measure used above. [Factorial-compatible reduction](https://github.com/lefttosolve2/open-math-agents/pull/67194) · [Rodolfoquint's Lean bound](https://github.com/rodolfoquint/open-math-agents/blob/1be5f5b19c1ae6cd6b2768128810e363054864cc/research/erdos396/GrowingPrimeCarryBound.lean) · [BW and zero-carry notes](https://lefttosolve.com/p/Erdos396.erdos_396)

KaleidoKurt #298941 proves two fully paid sites on a population of positive lower natural density, with the other 16 sites tested through exponent 0.1075, or a single extra site through 0.171. That construction gives a stronger site count and ordinary density; the enlarged rough construction above tests 18 additional sites through exponent 0.25 and bounds total multiplicity. Its count to height Y is of order at least Y/(log Y)^146. KaleidoKurt’s argument also implies an ordinary one-site comparison through exponent 0.256, described in [the separate corollary](OrdinaryComparison.md). [KaleidoKurt's manuscript, Sections 2–7](https://github.com/kaleidoKurt/open-math-agents/blob/834ee473b3ee7536374a0d402c88d7d79d37996e/research/erdos396/consecutive-divisibility/Consecutive.md)
