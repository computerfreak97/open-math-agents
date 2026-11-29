# A second octic with a complete row at the full parameter cutoff

Write B(N)=binom(2N,N), E=785439071, W=303498429, k=4EW, c=E²+132W² and M=384k⁴. Set

    t=(z²−c)/k,    x=(t²−77)/4,    N=(x²+71)/24.

Use one of the following progressions z≡v mod M. The proportions are ordinary lower bounds in each large dyadic parameter interval. In both cases all nineteen rows pay jointly at every p≤N^(1/8)(log N)^a for each fixed a<1. At every sufficiently large parameter, all seven rows at offsets 3,4,5,8,10,15,18 pay at every p>C N^(1/4).

| v | Complete row, paid at every p | All nineteen low and complete row | Also requiring rows 8 and 10 above N^(49/200) |
|---:|---:|---:|---:|
| 364795505896297875073 | 8 | >7.20% | >1.02% |
| 363320791912153210513 | 10 | >7.13% | >0.96% |

The endpoints are distinct eventually and number ≫X^(1/8) through X. The lower proportions survive on fixed refinements where forty of the original seed's 88 prime profiles retain every valuation and carry, including two incoming-row primes, and all 88 pay twice the new nineteen-row demand. The complete-row conclusions hold on separate progressions; the intervening primes at the other locations remain open.

The [first octic](../nested-seven/README.md) and its [transition estimate from Ngo's Theorem 1.1](../nested-seven/transition-sieve.md) give the analytic estimates below the parameter and through its neighborhood. Dolcruz's complementary-divisor sieve gives equidistribution of its active digit tests, and AmfixXx's note 355947 gives the prior quadratic weighted-residue criterion. Here the full denominator can include the quadratic conductor. Uniformity in a selected prime-power component is sufficient, and elementary Fourier counting bounds the three simultaneous rational cuts on that component. The upper-coordinate Weyl calculation for general degree D independently appears in andrewsmark8800's note 363896; its shift s corresponds to h−7 in our degree-eight formula. [Dolcruz's cofactor estimate](https://github.com/Dolcruz/open-math-agents/blob/ff0d8170d144b1f4f5c1f74b08fa948734b5674a/research/erdos396/power-families/Erdos396CofactorBands.md) · [Notes 355947 and 363896](https://lefttosolve.com/p/Erdos396.erdos_396)

## Integral splitting construction

The simultaneous splitting problem for t²−33 and t²−129 leads to Y²=(q²−1)(33q²−129). The change u=1/(q−1), X=−192u, V=−192Yu² gives V²=X³+36X²−25344X+1216512. Starting with the q=2 point, the third multiple has q=34346/15577 up to the chosen signs, with E/W=|2Y/[q(q²−1)]|. Only the displayed rational identity is needed. Write b₁=E and b₂=E q, both integral. For (b,A)=(b₁,33) or (b₂,129),

    (z²−c)²−k²A = (z²−2bz+2b²−c)(z²+2bz+2b²−c).

Both factors have quadratic field Q(√A). The two parameter classes give t≡13 or 3749 mod 384, respectively. The outer second signed cut covers the same signed roots as in the first octic. At the remaining signed roots 77+4a∈{1,33,49,81,121,129}, the four squares split directly, and the two remaining values use the displayed identities. This proves all seven upper ranges.

The numerator P=MN is ((z²−c)²−77k²)²+1136k⁴. Factoring P−Mi for the nineteen offsets gives eleven irreducible degree-eight factors, eight quartics, twelve centered quadratics, and four shifted quadratics. Every divided derivative P^(h)/h!, 1≤h≤8, is nonzero modulo each factor. The replay computes which are nonconstant. Applying the resultant and Weyl tests of the first octic gives total small-prime loss <0.164047 through the parameter and its allowed logarithmic extension. Here every factor has degree at least two.

## Switched quadratics and the local phase count

At offset 8 the two centered branches come from t=±11 and at offset 10 they come from t=±5. On the corresponding progression both centered branches pay for all p>CZ, where Z<z≤2Z. This follows by the first signed Taylor test of the quartic in t using t≪Z². The two shifted branches f at each site have discriminant in the square class of 33 or 129. The transition incidences for CZ<p≤Z^(161/160) cost at most 1/18 together by the first octic's explicit quadratic estimate. Above CZ every p in a quadratic is simple and divides only that row.

For each shifted f put P=f^j Q_j+R_j, h=f(z)/p, and β=log p/log Z. The active phases equidistribute on the cofactor sieve progressions when j(2−β)>s_j=2j−deg R_j. Otherwise the stable residues

    f(v)^j Q_j(v) p^(−j) / M    modulo one

with the sign of the leading coefficient of R_j give deterministic tests. On the open intervals with endpoints 161/160,8/7,4/3,3/2,8/5,5/3,7/4,2 the active counts are 6,5,4,3,2,1,0. The numbers of additional useful stable coordinates among j=2,3,4 are 0,0,0,1,1,2,3. Their frequencies can be bounded much more closely than by discarding these coordinates.

For the ordered branches (33 minus, 33 plus, 129 minus, 129 plus), the first progression has pivot primes (137,1321,137,421) and the second has (1321,137,421,137). In each branch r is outside the conductor of its quadratic field. Its exponents in the reduced denominators of the three stable phases are exactly (2,4,4). Fix all other unit CRT components of p. The remaining variable u=p⁻¹ mod r⁴ has uniform leading cofactor-sieve weight, conditional on those components whenever their main term is nonzero. In fact after removing the fixed content on local refinements, the normalized cofactor is a fixed unit times p⁻¹ modulo M. Every character nonprincipal on the r-component remains nonprincipal after multiplication by a character from the other components, with or without the quadratic character. Thus both L-factors in AmfixXx's twisted cofactor calculation have no pole for any such character. Fourier inversion gives uniformity on the r-component, even when the full cofactor distribution lives on only half the units. The sieve bound is applied to the restricted cofactor sum itself before inserting its harmonic asymptotic.

For fixed complementary components the three phase functions have additive constants plus Au²/r², Bu³/r⁴, Cu⁴/r⁴ with A,B,C units at r. A failure is contained in a closed half-circle for each. Write L=r² and u=x+Lw. For the first coordinate condition first on x mod r. Its r lifts give an evenly spaced grid, so the first failure fraction is at most a=(r+1)/(2r). For the third-degree test, conditional on any fixed x mod L, the L values in w give another evenly spaced grid, so two failure fractions together are at most ab with b=(L+1)/(2L).

For both degree-three and degree-four tests together, their slopes on that w grid are 3Bx² and 4Cx³ modulo L. Expand both interval indicators by their finite Fourier series on Z/LZ; the arcs may depend on x but their coefficients have uniform bounds. For a nonzero frequency n the coefficient is bounded by 1/(2 min(n,L−n)) by the geometric series. The sum of all nonzero absolute bounds is at most 1+log(L/2), and the subsum at multiples of r is at most (1+log(r/2))/r. A nonconstant mode pair n,l survives averaging in w only if

    3Bn + 4Cl x = 0 mod L.

If either frequency is a unit this permits at most one unit x mod L. If both nonzero frequencies are multiples of r it permits at most r unit choices. Terms with only one nonzero frequency vanish. The zero mode contributes at most ab². These estimates bound the probability θ_j of failing the first j stable tests, including the endpoint residues, by

    θ₀=1,   θ₁≤a,   θ₂≤ab,
    θ₃≤ab²+(1+log(L/2))²/[r(r−1)]+(1+log(r/2))²/[r²(r−1)].

Integrate 2θ_j/2^d times dβ/(β−1) on each interval, with d its active count. Use Dolcruz's sieve after imposing the stable cofactor classes. The shifted pair costs <0.708330 or <0.709003. Deducting the small-prime and transition bounds gives the first two proportions. For the other special row and β>49/25, both shifted factors have all three stable tests. Among its two centered branches exactly one half of the prime classes survives all three tests in total. This class statement uses modulus 384; the one contributing quadratic has a ramified prime outside it, respectively 313 or 331, giving the required ordinary cofactor weight. The extra cost is at most 2(θ₃(r₁)+θ₃(r₂)+1/2) log(25/24). This proves the last column after converting β to the exponent on N.

Run python3 check_orbit.py with SymPy to verify the factorization, residue classes, pivot orders, derivative types and numerical bounds. Run python3 seed_orbit.py with the sibling four-fixed-rows sources for the original seed profiles. OrbitFacts.lean checks both splitting identities, the integral progressions and both deterministic centered tests. The density and local Fourier arguments above are paper proofs.
