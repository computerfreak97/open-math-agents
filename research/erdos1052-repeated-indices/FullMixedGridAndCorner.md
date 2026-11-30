# The mixed 3,q grid outside one corner

For each prime q≥5, let L denote the terminal-leaf count in the complete ordinary factor forest with stopping primes 2 and 3. For all α≥2 and β≥1,

    L(2^(3^α q^β)+1) ≥ 2αβ + 2α + β − 4.

For every such q congruent to 1 modulo 3 the sharper inequality is

    L(2^(3^α q^β)+1) ≥ 2(α+1)(β+1) − 6 = 2τ(3^α q^β) − 6.

The [Lean archive](full-grid-and-corner.zip) proves both inequalities for every forest expansion satisfying the complete physical recurrence. It also proves that each individual Φ_(2·3^h·q^j)(2) with h,j≥1 except (1,1) has at least two ordinary leaves. A single leaf in the exceptional corner Φ_(6q)(2) forces q=5 or q≡37,73 modulo 108. Equivalently for q>5 it forces q≡1 modulo 4 and exactly two factors of 3 in q−1. The proof permits arbitrary multiplicities at both stopping primes.

## The previously uncovered row

With F(X)=X²−X+1, write t=q^(j−1), U=2^t and Y=F(U^q)/F(U) for j≥2. These are the individual first-row cyclotomic factors by the Mathlib polynomial identity in the archive. As in the [higher-row proof](MixedPrimeGrid.md), Y=1+2^t z with z≡1 modulo 32 and z>225. If q≡1 modulo 6 the ratio is 1 modulo 9, so the preceding two-residue proof applies. If q≡3 modulo 4 then Y≡−1 modulo 5 and the first shift already obstructs a single path.

It remains to consider q≡5 modulo 12. The initial t−1 ordinary shifts all divide by 2 alone. If t≡5 modulo 12, z≡6 modulo 13, and the intermediate value 1+2z has a proper divisor 13. If t≡1 modulo 12, z≡9 modulo 13 and the intermediate 1+2^10 z has a proper divisor 13. In the latter case j−1 is even and positive, hence t≥25. Thus the complete first row beyond its corner always forks.

For the corner itself, the earlier one-path restrictions force q=5 or q≡1 modulo 12. The class 13 modulo 36 has a proper divisor 37 at a forced intermediate step. At 25 modulo 36 a shift is divisible by 19 with odd part 5 modulo 8. It cannot be 19 times any power of 3, ruling out a sole ordinary child there. The class 1 modulo 108 has a proper divisor 7 at a forced intermediate step. The remaining classes are exactly 37 and 73 modulo 108.

## The sum

Write A=3^α q^β. The exact recurrence in the archive gives

    L(2^A+1)+5 ≥ L(2^(q^β)+1) + L(F(2^q)) + 2αβ + 2α.

The first term on the right is at least β and the second at least one. For q≡1 modulo 3 the pure q tower supplies at least 2β leaves, except at q=7 or 13 where its lower bound loses one. In both exceptions the mixed corner supplies at least two leaves since neither q is in the allowed corner residues. This proves the two stated bounds.

For any q≥5 the [pure-tower density argument](MixedCyclotomicRankDensity.md) and its pure prime-power predecessor also give a written uniform estimate 2τ(A)−O((β+1)^(63/64)). The standard-axiom archive proves the explicit inequalities above. Its final module is Temp1052SharpGridSum.lean.
