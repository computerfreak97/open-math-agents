# Restrictions on varying completely split cubic fibers

A cubic with coefficients in ℚ can be translated to remove its quadratic term. After dividing by the leading coefficient write its fibers as X³−PX−q. The normalized position of the inflection value relative to the requested arithmetic step matters when trying to generate many coefficient templates at once.

Fix rational 0<d<e. There are **no** nonzero D∈ℚ(t) and P∈ℚ(t) for which the three fibers with q=D t, D(t+d), D(t+e) all have square discriminants over ℚ(t). In particular they cannot all split. Consequently any rational family of such completely split cubics with moving inflection ratio has a map to that ratio of degree at least two. Fixed numerical ratios remain admissible, including the [cubic three-row construction](README.md).

This degree bound is sharp for square discriminants. An explicit family below attains degree two. For that particular family only finitely many rational parameters can make even its first cubic split. There is also a separate obstruction at fixed coefficients: **four equally spaced completely split cubic fibers cannot include the value at the inflection point**. This differs from the centered four-fiber exclusion in desk notes #232960 and #330192, whose four positions straddle the inflection at half a step. None of these restrictions excludes a general four-fiber cubic at fixed coefficients. [Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396)

## The elliptic surface over the inflection-ratio line

The discriminant is 4P³−27q². Divide its three hypothetical squares by 9D² and call their square roots v₀,v₁,v₂. Then

    v₁²=v₀²−3d(2t+d),     v₂²=v₀²−3e(2t+e).

Writing a=3d(2t+d), b=3e(2t+e), we obtain the affine point X=v₀², Y=v₀v₁v₂ on E given by Y²=X(X−a)(X−b). Its geometric singular fibers are I₂ at the three distinct simple zeros of a,b,b−a and I₀* at infinity. At a finite collision the discriminant has order two and the cubic has a node. At infinity write s=1/t and use X′=s²X, Y′=s³Y. The three roots are now 0, 3ds(2+ds), 3es(2+es). Their distinct first-order coefficients are 0,6d,6e, giving I₀* by Tate's algorithm. The displayed Weierstrass model has fundamental line bundle of degree one on the projective t-line and is minimal at each place. Its relatively minimal surface is rational, with geometric Picard number ten. Shioda–Tate gives geometric rank 10−2−3−4=1. [Shioda, *Some remarks on elliptic curves over function fields*](https://smf.emath.fr/system/files/filepdf/AST_1992__209__99_0.pdf)

The non-torsion direction is explicit. Over ℚ(√−3) take

    X=−3t²,       Y=3√−3 · t(t+d)(t+e).

At infinity its image is the smooth affine point (−3,3√−3) on the cuspidal reduction Y′²=X′³. The smooth part is the additive group in characteristic zero, and this point is different from the identity. Therefore the section has infinite order. Conjugation negates it, so conjugation is multiplication by −1 on the geometric rank-one group tensored with ℚ. The rational rank is zero. At the I₀* place the formal group and the smooth identity component have no nonzero torsion in characteristic zero. Hence geometric torsion injects into its four-element component group. The three visible nonzero 2-torsion points already exhaust it. Thus E(ℚ(t)) consists exactly of these points and the identity.

The x-coordinates 0,a,b give no triple of rational squares as above. At X=0 the differences include a nonsquare nonconstant linear polynomial. At X=a or b the x-coordinate itself is a nonsquare nonconstant linear polynomial. This proves the assertion, including the possibility that a discriminant vanishes identically. A degree-one change of t generates the same rational function field.

For d=1,e=2 there is an independent check. Translate X by a to use v₁² as the new coordinate and put u=2t+2. The curve is Y²=X(X+3(u−1))(X−3(u+1)). At u=22 the Gusić–Tadić specialization criterion applies: each relevant nonconstant squarefree divisor uses one or two of u−1,u,u+1 times a signed squarefree divisor of 18. Their specialized values 21,22,23 have the distinct private prime factors 7,11,23, so all required values are nonsquares. The specialization is injective. The specialized curve has Cremona label 127512s2, rank zero and torsion of order four, independently replayed by PARI. [Gusić and Tadić, *Injectivity of the specialization homomorphism of elliptic curves*](https://arxiv.org/abs/1409.7189)

## Quadratic changes with square discriminants

Fix any nonzero c∈ℚ. Set

    K=e(d−e)(c²+3d²)/d²,       u=(z−K/z)/2,
    v₀=u−ce/d,                  v₁=v₀+c,              v₂=(z+K/z)/2,
    t=−(2cv₀+c²+3d²)/(6d),     R=v₀²+3t²,            P=R,   D=2R/3.

Since v₂²=u²+K, direct substitution gives the two square-difference equations. The cubic discriminants for q=D(t+j), j=0,d,e are (3Dvⱼ)², using the three v's in order. The map z↦t has degree two. For d=1,e=2,c=1 this simplifies to u=(z+8/z)/2, t=−u/3, v₀=u−2, v₁=u−1 and v₂=(z−8/z)/2.

Nevertheless this family permits only finitely many rational specializations with a split first cubic. Work over L=ℚ(√−3). If all three roots of X³−PX−Dt belong to L, their two nontrivial cubic Lagrange resolvents are in L. The ratio of their cubes, possibly after inversion, is

    g(z)=(t+v₀/√−3)/(t−v₀/√−3).

It must be a cube in L. This is also obtained by the usual quadratic equation for the cube of a Cardano radical. The zero and pole of g as a function of u are distinct nonreal conjugates: t and v₀ are independent real affine polynomials because c²+3d²>0. Since d<e, K<0 and both branch values of u=(z−K/z)/2 are real. The map g(z) therefore has two simple zeros and two simple poles. The cyclic triple cover w³=g(z) is geometrically connected and has genus two by Riemann–Hurwitz. Faltings' theorem gives finitely many points over L. Away from the finite zero, pole and degenerate specializations, a rational parameter with split first cubic supplies such a point. In particular further rational-function substitutions in this pencil cannot produce a split first fiber. The result applies to each fixed c and leaves other degree-two pencils open. [Faltings, *Endlichkeitssätze für abelsche Varietäten über Zahlkörpern*](https://doi.org/10.1007/BF01388432)

## Four positions including the inflection

If the inflection fiber X³−PX splits, P is a rational square. The P=0 case has at most one real root in each nonzero fiber. Otherwise rescale X to set P=1. Four equally spaced values containing zero include absolute amplitudes q,2q with q≠0; changing the sign preserves splitting. Thus both 4−27q² and 4−108q² must be rational squares, say A² and B². We obtain a point

    X=81q²,       Y=27qAB/2,       Y²=X(X−3)(X−12).

This is Cremona 72a2. Its rank is zero and its torsion is the four rational 2-torsion points, as the PARI replay confirms. The only finite x-coordinates are 0,3,12, and the latter two are not rational squares. Hence q=0, a contradiction.

The symbolic section, differences and two specialized Weierstrass identities are checked in `Interpolation.lean`. Run `gp -q interpolation.gp` to replay both numerical Mordell–Weil checks. The surface rank formula, specialization theorem and genus-two finiteness are the indicated mathematical inputs.

## Rational roots of simultaneous degree at most two

There is a second restriction even when the map to the inflection ratio has degree greater than one. Suppose all nine roots of the three cubics are rational functions of one real parameter over ℚ. After multiplication by a common rational function, suppose all nine are polynomials of degree at most two. Then either the three amplitudes coincide or their inflection ratio is constant. Thus a genuinely moving ratio requires simultaneous primitive root degree at least three.

Let ω be a primitive cube root of unity, and write two roots at each fiber as Aⱼ,Bⱼ; the third is −Aⱼ−Bⱼ. The quantities Zⱼ=Aⱼ−ωBⱼ have the same polynomial norm P=ZⱼZ̄ⱼ. Their amplitudes qⱼ are (Zⱼ³−Z̄ⱼ³)/(3(ω−ω²)). Scaling all roots multiplies each qⱼ by the same cube and preserves the ratio. Their real polynomial relation is e q_d=(e−d)q₀+d q_e, with 0<d<e.

By unique factorization in ℚ(ω)[s], the monic irreducible factors of P fixed by conjugation occur with even multiplicity and give the same real polynomial factor of each Zⱼ. Remove such common factors. Every other conjugate pair A,Ā now appears in Zⱼ as A^k Ā^(m−k), with m fixed and 0≤k≤m. The remaining constant multipliers of all Zⱼ have equal absolute value. The common degree bound allows one pair with m≤2, two pairs each simple, or no pair. Replacing Zⱼ with −Z̄ⱼ preserves qⱼ and interchanges the complementary choices.

With one pair, divide the amplitude relation by Ā^(3m). If f=A/Ā, each amplitude is a combination of f^(3k) and f^(3(m−k)) with conjugate coefficients of equal fixed modulus. Distinct powers of nonconstant f are linearly independent. Group the terms by the unordered pair {k,m−k}. A nonsymmetric group appearing only once cannot cancel. When all three use the same nonsymmetric group, orient them to the same k. Its coefficient in the middle amplitude must be a strict convex combination of the two outer coefficients, all three of equal absolute value. They must coincide, as must their conjugate coefficients. If two use the same nonsymmetric group and one uses the symmetric group, the singleton amplitude vanishes and the other two are proportional by constants. If all use the symmetric group, all amplitudes are constant multiples of a common polynomial. These cases give the assertion. With no conjugate pair the same proportionality holds immediately.

For two simple pairs put f=A/Ā and g=B/B̄. Their complex zero and pole sets are disjoint. The functions 1,f³,g³,f³g³ are linearly independent. Indeed any dependence that factors forces f or g constant. An unfactored dependence gives g³=L(f³) for a Möbius map L. If L permutes zero and infinity, f and g have common zero or pole support. Otherwise the cyclic cover V³=L(U³) has three or six simple branch points, according as one or both preimages under L of zero and infinity belong to ℂ*. Its smooth projective model has genus one or four. A nonconstant map s↦(f(s),g(s)) from the projective line is impossible by Riemann–Hurwitz. This proves independence.

Dividing by Ā³B̄³ now expresses each amplitude on one complementary pair of these four independent monomials. Either one group appears only once, which is impossible, or all three use the same group. In the latter case the same equal-modulus convexity argument makes the three amplitudes coincide. This exhausts the simultaneous root degree bound.

The [real contact argument](RootHeight.md) raises the simultaneous root-degree lower bound to four and gives a multiplicity test for larger degrees.
