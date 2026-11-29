# The exact third carry on the exceptional quadratic

On the K₀=28 progression let t≡59 (mod 18816), x=(t²−1157)/28 and m=(x²+71)/24, so x≡11 (mod 24). Let p≥11 be a prime dividing x−1 and suppose p⁴>2m. Put q=(x−1)/p. Then

    v_p(B(m)) = 1[ q² mod (24p) ≥ 12p ],     v_p(m−3)=1.

In particular every such p>(2m)^(1/3) is a genuine obstruction at row 3. If m<p³≤2m it pays automatically. In the remaining range down to (2m)^(1/4) the displayed single-square test is exact.

Thus on the [positive proportions with five complete rows](Sixth.md), any prime left in the six-row repair is determined by this modular square. A sixth complete row requires the smoothness of the exceptional quadratic above the cube-root cutoff. The result is compatible with the earlier two-digit criterion at n<p² in aryamthecodebreaker's note 491467. Here a third digit may contribute. [Erdős 396 child board](https://lefttosolve.com/p/Erdos396.erdos_396.R2.H2.R1.H2)

Indeed, q²≡4 (mod 24) because p is a unit there with p²≡1 and x−1≡10. The identity

    24m = p²q² + e,       e=2pq+72,

has 0<e<8p². To verify the upper bound, x²+71=24m<12p⁴ implies 2x<7p², and p≥11. The residue of 24m modulo 24p² is then 4p²+e<12p². The first cut vanishes since m≡3 (mod p). At the third cut, r=q² mod 24p is congruent to 4 mod 24 and 12p≡12 (mod 24). Thus whenever r<12p there is a gap of at least 8 to the half boundary. The upper end of the full interval is also at distance at least 8 from r. Adding e/p² cannot change the comparison to 12p. No level above three can carry. Finally if p²|x−1 then (x−1)/p²≡10 mod 24, whereas 0<(x−1)/p²<√12. Since p∤x+1, this proves the row valuation.

There is a special two-prime consequence at the lower end. If two distinct p≤l with p,l≥11 divide x−1 and p⁴>2m, then x−1=2pl. Indeed x/(pl)<√12; its positive cofactor is even, hence two. Then pl≡5 mod12 so p,l have opposite signs modulo 6. Writing d=l−p, the two third-cut comparisons simplify to

    p pays iff d² mod (6p) < 3p,       l pays iff d² mod (6l) < 3l.

For example both pay whenever d²<3p. To see the equivalence use q=2l at p and q=2p at l. In both expansions of the squares, p+2d≡l−2d≡3 mod6. Thus l²≡3p+d² (mod 6p) and p²≡3l+d² (mod 6l). The comparison to the upper half gives the stated, reversed cut for the gap.

[ThirdDigit.lean](ThirdDigit.lean) checks the exact Kummer valuation, the two cut identities and the Taylor error bound against Mathlib. [check_third.py](check_third.py) compares the formulas independently by Legendre's factorial-valuation sum.

## Explicit exponents on the growing source class

The [normalized transition estimate](../growing-seven/Transition.md) permits explicit lower cutoff powers in the exceptional branch uniformly for every input. The pre-transition margin for all nineteen through m^(29/200) and the six selected rows through C T is greater than 0.016321. On G₊=t²−1185 alone the strip C T<p≤T^(1+γ) costs at most 2γ/κ up to arbitrary prescribed error whenever κ+3(1+γ)/4<1.

The upper terminal cost p>T^(2−a), 0<a<1/2, is at most 2log(1/(1−a)) up to arbitrarily small error, uniformly in the source class. To apply the [growing-cofactor argument](../growing-seven/Cofactors.md) here there are no signed tests and the box majorant is one. All old primes in the progression are coprime to G₊, apart from a fixed bounded content: at 2 and 3 this follows from t≡59 mod 18816, at 7 the fixed progression has v₇(G₊)=1, and at 5 the old local parameter root t=25 gives v₅(G₊)=v₅(625−1185)=1. Every other old prime belongs to row 18 and cannot also divide row 3. On a compact complementary band with u=log h/log T, integrate 2 du/(1−u) as in that proof. Truncate u=0 first, where the elementary smooth-divisor bound costs O(a₀); then send a₀ down. The prime near p≈T² has cofactor too small to require any local carry approximation.

Choose κ=49/200. With γ=1/2000 and a=1/250 the remaining uniform margin is greater than 0.0042. With γ=1/1000 and a=1/500 it is greater than 0.00415. Thus on more than **0.41%** in every sufficiently long power-short input class all nineteen rows pay through m^.145, five rows pay completely, and the entire sixth repair is either one or a single prime in

    (m^.25012, m^.49901)    or, on the second population,
    (m^.25024, m^.49951).

The modular square criterion above determines whether any prime in that interval actually obstructs the row. The upper and lower exponent trims absorb the fixed constants relating m and T⁴.
