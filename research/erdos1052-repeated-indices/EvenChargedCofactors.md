# At exponents 1132 and 1172 every charged ternary path leaves at least 28

For e=1132 or 1172, consider any ordinary-prime path from 3ᵉ to q. Let J be the previous three-charge and let 3ʲ divide q+1 with j>0. Then

**J+2j+28≤e.**

The path may belong to any integer forest satisfying the divisor-chain condition. The conclusion needs no unitary-perfect assumption. At any odd multiple of this source exponent, it also applies to a tail whose first ordinary prime divides the smaller seed. Reattach that tail at this prime. The consequent bound in that case uses the smaller exponent on its right. [Integer products, independent coverage and replay](charged-cofactor-27-1132-1172.zip) · [Cofactor reduction and earlier compositeness certificates in Lean](1052-charged-cofactor-window.zip) · [Root reattachment theorem](ChargedRankAndTwelve.md)

Write h=e−J−2j and N=j+h. The standard-axiom cofactor_multiplier_window theorem refines the earlier joint integer test. If pᵉ+1=FC for a known positive divisor F with Fpᴺ≤pᵉ+1, the first ordinary prime r exceeds F. Indeed Mr=pᵉ+1 and M<pᴺ. It follows that F divides M and hence Fu divides the same endpoint integer H=pᴺ+k. Here u is the even multiplier in q+1=upʲ. The same witness satisfies pʰ<uk, k(upʲ−2)<2pᴺ and

J ≤ (N−1)(v₂(H)−v₂(pᵉ+1)−v₂(u)).

For the two even exponents one can take F=82. The complementary C is composite, so a prime divisor of C divides M and H. The finite computation checks the updated stride lcm(82u,2ᵛ), both endpoints of the k interval, and the dyadic lower bound at each scale of k. For u>2048 the entire common tail remains included, using its minimal even dyadic valuation. All smaller excluded multipliers carry explicit divisor or Fermat witnesses. The independent verifier rechecks coverage by projecting the dyadic levels into the recorded progressions. [Earlier 23-unit result and the multiplier grid](EightChargedPrimePaths.md)

| e | Progressions | Positions | Final gcd with C |
| ---: | ---: | ---: | ---: |
| 1132 | 8,354 | 2,664,972,920 | 1 |
| 1172 | 8,235 | 2,431,768,311 | 1 |

The FLINT and NTL programs independently evaluate the products modulo each composite C. Their complete residues agree. The NTL code builds separate monic polynomial product and remainder trees; all divisions in these trees have unit leading coefficient. The large products use external exact arithmetic. The implication from a positive-return path to a common prime in a tested progression is a Lean theorem.
