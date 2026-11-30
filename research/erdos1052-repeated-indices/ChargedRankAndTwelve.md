# Prime factors of the source exponent force a larger path deficit

Let p be an odd prime. On an ordinary-prime path from pᵉ to q, write J for the sum of vₚ(x+1) before the endpoint, choose j>0 with pʲ dividing q+1, and set h=e−J−2j. Write e=g o for an odd divisor o>1. If o has at least k prime factors counted with multiplicity, k≥1, then

**hᵏ > g e^(k−1).**

For example, whenever the odd part of e is composite, h>√e. If e=r⁷ for an odd prime r, the stronger underlying integer inequality gives h≥r⁶+1. This applies throughout the earlier seven-factor residual at binary exponent 1268. For an actual ternary path in a unitary-perfect number whose only repeated odd prime is 3, let R be the multiset of other ternary vertices and s the supply of threes from the binary seed. Then

**(s + Σᵣ∈ᴿ v₃(r+1) − 2)ᵏ ≥ g e^(k−1).**

The proof takes r to be the smallest prime dividing o. Then rᵏ≤o, hence (e/r)ᵏ≥g e^(k−1). Apply the strict odd-index theorem with d=e/r and m=r. The physical version uses the exact multiset complement of the chosen path. [Lean proof and axiom transcripts](1052-charged-exponent-rank-and-root-index.zip). [Strict index bound and multiset partition](ChargedOddIndexAndOffPath.md)

The same packet records the first ordinary prime r of a path. Every later vertex and every previous charge remain valid at any exponent f>0 with r dividing pᶠ+1. Indeed the first edge at f has even cofactor and zero p-charge, and the remaining edges can be reused individually. Thus the strict odd-index inequality applies at f as well as e. In particular the least index at which r divides a shifted power may replace e in the endpoint bound. This is a local assertion about an actual integer path. The exponent of 2 in a unitary-perfect number is unrestricted here.

## The charged ternary classification through twelve

For p=3, **J+2j+13≤e whenever e≥17 or j≥3.** Below that threshold the two independent searches find 29 paths with 26 distinct tuples (e,J,j,q) over 0≤h≤12, where j is the exact endpoint valuation. The same inequality holds for a positive lower bound j, since increasing j only lowers h. The conclusion uses the published 2-adic estimate and the checked finite computations. [Integer search sources, tables and replay](charged-ternary-deficits-through-twelve.zip). [Analytic cutoff and modular lift](TernaryDeficitsThroughTwelve.md). [Previously published charged cases through eight](ChargedTernaryReturnBounds.md)

| h | Additional tuples (e,J,j,q) |
| ---: | --- |
| 9 | (11,0,1,83), (12,1,1,5), (13,0,2,17) |
| 10 | (12,0,1,29), (12,0,1,41) |
| 11 | (13,0,1,5), (13,0,1,617), (14,1,1,5), (14,1,1,11), (15,0,2,17), (16,1,2,17) |
| 12 | (14,0,1,5), (14,0,1,29), (14,0,1,16493) |

The last range contains a charged return on 3¹⁶→21523361→271→17. Here J=1 and j=2. The forward search admitted 512461=31·61·271 in eight tentative paths at h=11. Exact trial division removes them. The reverse search uses a different prime screen and admitted none of those intermediates. All remaining vertex divisibilities, valuations and primalities were independently checked, and a further forward enumeration from each seed e≤16 recovered the same full table.

The forward displacement search uses J≤(j+h)v₂(B), scans all compatible original exponents e, and descends by divisors of the remaining stripped multiplier. The reverse search starts at the endpoint and uniquely recovers each preceding charge from an interval of ratio two. The shared necessary dyadic inequality and two independent previous computations of logarithms modulo 2⁶⁴ force j+h<1000 for h≤12. The older uncharged table classified triples (e,j,q) by e−2j. The 26 tuples in this table retain all earlier path charges.
