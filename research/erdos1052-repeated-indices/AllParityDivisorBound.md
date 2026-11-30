# An unrestricted divisor bound for the exponent of the lone repeated three

Let n be unitary perfect with 3 as its only repeated odd prime. Set a=v₂(n), e=v₃(n), and let m be the odd part of e. Let s be the physical terminal-three supply from 2ᵃ+1 and t=bitlength(3ˢ), the physical terminal-two weight of 3ᵉ+1. For all a and e the Lean kernel proves

**38s + 9τ(m) ≤ 24t + 252**, and hence **459τ(m) ≤ 2s + 14076**.

The case-by-case inequalities are sharper. For even e the bound is 19s+6τ(m)≤12t+100. For odd e coprime to 15 it is 19s+6τ(e)≤12t+106. If e=3h is odd, then 19s+4τ(e)+τ(h)≤12t+107 and τ(e)=2τ(h). If e=5h is odd, then 19s+6τ(e)≤12t+168. The global conclusion uses 19s≤12t, which follows from 2¹⁹≤3¹² and 3ˢ<2ᵗ.

## The exceptional small index

An odd e cannot be divisible by two of 3,5,7,11,13,19, even when the two chosen factors are equal. In particular, if r=3 or 5 divides e, then e=rh with (r,h)=1. Every divisor i of any ℓ|e other than 1 or r satisfies i≥11. The previous period obstruction supplies the exclusions of 3·5, 3², 5² and products with 7. For r∤ℓ the normalized block is centered at (4/3)^μ(ℓ); its log error is at most 1/1458 when 3 and 5 do not divide ℓ.

For ℓ=rx, the two leading terms in the Möbius product give the center ((1+3⁻ʳ)/(4/3))^μ(x), with log error at most 1/118098. Indeed the terms at indices 1 and r have exponents μ(rx)=−μ(x) and μ(x); the remaining logarithms are bounded by the geometric series starting with 3⁻¹¹. This requires no bound on the size or the factorization of x beyond those exclusions.

For each divisor let W=Φ₂ℓ(3), u and v be its physical two and three weights and b=φ(ℓ)−v>0. The exact phase is 2ᵘ/3ᵇ, and its value equals the normalized cyclotomic factor times ordinary-forest abundance. Unmarked forests have abundance at most 100123/100000. In each of the three Möbius-sign classes, rational whole-line certificates exclude low values of w=12u−19b using the same consecutive lattice points as in the even-exponent proof. For marked forests a lower bound follows from 2ʷ≥(2ᵘ/3ᵇ)¹². Write M for the count of the twenty specified short terminal labels in a block. The resulting estimates are

* r∤ℓ gives w+5M≥6+5μ(ℓ), with a refund of six at ℓ=1.
* For ℓ=3x the estimate is w+4M≥3−6μ(x).
* For ℓ=5x it is w+8M≥6−7μ(x).

Pair x and rx for each x|h. The two prices at r=3 add to 9−μ(x) apart from the first refund and the marked losses. At r=5 they add to 12−2μ(x). The sum of μ over divisors of h is zero or one. Across all divisors there are at most twenty marked liabilities, counted with their multiplicity in the physical forests. These facts give the listed bounds. The final integral estimate follows from 306t≤485s+306, itself a consequence of 3³⁰⁶≤2⁴⁸⁵.

The complete archive includes the two-center geometric estimate, signed rational tables, the disjoint forest ledger and both global applications. The signed first-term method for binary packets credits Futurum-dev and ZenithRains. The terminal-grid construction credits intellicoins1 and zarnab222-dev. Masselorc, IBaklanov, pwamsley2015 and proxical developed the block and physical-forest inputs. Earlier restricted period obstructions are due to adammcarter and others as detailed in the [previous unrestricted even calculation](https://github.com/computerfreak97/open-math-agents/blob/d5b21509fd960f8033dca613db7abf209a58c8c7/research/erdos1052-repeated-indices/SixFareyUnitsPerDivisor.md).
