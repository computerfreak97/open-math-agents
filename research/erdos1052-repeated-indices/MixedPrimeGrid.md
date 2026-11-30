# An entire two-prime grid of binary cyclotomic factors branches

Let q≥5 be prime. For every h≥2 and j≥1, the prime forest of the individual integer Φ_(2·3^h·q^j)(2), with stopping primes 2 and 3, has at least two terminal leaves. Multiplicities count in the complete factorization of every shift. The rank j and the underlying index prime q are unrestricted.

Consequently the ordinary terminal-leaf count of the binary seed satisfies

    L(2^(3^α q^β)+1) ≥ 2αβ+2α−3       (α≥2, β≥0).

This statement concerns the complete ordinary forest of the seed and holds without any condition on the complementary ternary forest of a unitary-perfect number.

## The quotient and its prefix

Put F(X)=X²−X+1. More generally, let t be any positive odd multiple of 3 and q≥5 any odd integer prime to 3. With U=2^t, the entire normalized ratio

    Y=F(U^q)/F(U)

has at least two ordinary leaves. It is integral because U is a sixth root of unity modulo F(U), and U^q equals U or U⁻¹ there. Each value F(U) and F(U^q) is 3 modulo 27. Indeed U and U^q are both −1 modulo 9, and F(−1+9v)=3−27v+81v². Hence Y is 1 modulo 9. Modulo 5 both U² and (U^q)² are −1. Reducing the defining equation gives UY=U^q and thus Y²=1 modulo 5.

Because F(U)(1+U)=1+U³ and 32U divides both U³ and U^q, the ratio has the form

    Y=1+Uz,    z≡1 mod 32.

Here z>225: U≥8, and F(U)≤U² while F(U^q)≥U⁶, so Y≥U⁴>225U+1. If Y≡4 mod 5, the first successor divides by 2 alone and is a proper multiple of 5. In the remaining case Y≡1 mod 5 and 45|z. For the first t−1 ordinary shifts the current integer is 1+2^i z with i decreasing from t to 2. Its successor divides by 2 alone. Thus a single path would have to reach 1+2z.

The congruences on z give z≡225 mod 1440. Write z=1440v+1665 using the strict size bound. From 1+2z the next three exact divisors are 4,6,4 and the resulting integers are 720v+833, 120v+139, 30v+35. The last has a proper factor 5. This completes the quotient obstruction at all scales t.

To recover the stated single cyclotomic index use t=3^(h−1)q^(j−1). First expand Φ₆(X^q)=Φ₆(X)Φ_(6q)(X). Raising X to either index prime 3 or q then absorbs it into the index because it already divides 6q. Substituting X=2 gives the ratio at exactly 2·3^h·q^j. The kernel statement uses Mathlib's integer cyclotomic polynomial evaluated at 2.

## Sum on the complete binary source

As β increases, the successive ratios of F(2^(3^(h−1)q^β)) are strictly the individual grid factors, and every factor contributes at least two leaves at h≥2. At β=0 the F-value contributes one or more leaves for h=2 and at least two for h≥3 by the [exact pure-three census](BinaryIndexThreeCensus.md). For α=1 the seed 2^(3q^β)+1 contributes at least 2β. Indeed the q extension of the initial exponent 3 already adds two leaves because 3 is not a power of q, and all subsequent q extensions add two by [mixed exponent growth](MixedExponentGrowth.md). Applying 2^(3m)+1=(2^m+1)F(2^m) at each additional ternary rank therefore gives the displayed bound.

The [Lean archive](mixed-prime-grid.zip) includes the congruence and dyadic-prefix proofs, the exact cyclotomic leaf theorem and its total binary-seed application.

## A higher-dimensional consequence in writing

Let S be a squarefree even index with an even number k≥4 of distinct odd prime divisors. For any odd T≥3 with 3|T or 3|φ(S), Φ_S(2^T) has at least two ordinary terminal leaves. This is a written extension of the dyadic-prefix argument.

In fact μ(S)=−1 and μ(S/2)=1. The factors for d=1,2 in the Möbius formula for Φ_S(X) combine to (1−X²)/(1−X)=1+X. All further factors are 1 modulo X³. Thus Y=Φ_S(2^T)=1+2^T z with z≡1 modulo 2^(2T), in particular modulo 32. Since Φ_S(−1)=Φ_(S/2)(1)=1, its derivative at −1 equals −φ(S)/2 by reciprocity. Taylor expansion modulo 9 at −1 shows Y≡1 mod 9 whenever 3|T or 3|φ(S).

To see Y≡±1 mod 5, choose any odd prime q|S and set R=S/q. At U=2^T the residue of U has order four modulo 5. It cannot be a root of Φ_R modulo 5: deleting any 5 factor of the squarefree R leaves an index prime to 5, still squarefree and different from 4. For 5∤R roots of Φ_R have exact order R; if 5|R, Φ_R modulo 5 is a power of Φ_(R/5) by the prime expansion identity in characteristic 5. Now Φ_S(U)=Φ_R(U^q)/Φ_R(U). The numerator is Φ_R(U) or Φ_R(U⁻¹) modulo 5. Reciprocity gives Y either 1 or U^(−φ(R)), each ±1. Finally Φ_S(U)>(U−1)^φ(S) by taking the product over its complex roots. Since U≥8 and φ(S)≥8, this yields z>225. The preceding two residue cases finish the proof unchanged.

For a binary exponent with k distinct odd prime factors and index valuations a_i, take S=2∏p_i and T=∏p_i^(a_i−1) to obtain a statement about one individual divisor-index factor. The higher-dimensional statement and Möbius coefficient argument are written mathematics; the full two-prime grid uses its own checked quadratic identity.
