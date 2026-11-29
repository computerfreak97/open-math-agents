# Five complete positions with growing input divisibility on quartic families

Fix B≥5. For **every** n>18 and each sufficiently large X≥n^K, there are outputs m in every interval [X,X+X^(1−η)] with the following properties. The constants K,η>0 are independent of the input. Write W(u)=∏_{j=0}^{18}(u−j) and B₀(u)=binom(2u,u). Each indicated set J has ∏_{j∈J}(m−j)|B₀(m), simultaneously with v_p(W(m))≤v_p(B₀(m)) for **all** p≤m^θ.

| Quartic family | Five completely paid positions J | Placement of the source W(n)^B | θ | Lower parameter proportion |
|---|---|---|---:|---:|
| Triangular, K₀=20 | 0,3,6,10,15 | **Every old prime in row 3** | 3/16 | >3.073% |
| Same | same | same | 19/100 | >1.666% |
| Same | same | same | 77/400 | >0.277% |
| Pentagonal, K₀=28 | 4,5,10,15,18 | 7-part in row 10, every other old prime in row 18 | 9/50 | >1.63% |
| Pentagonal, K₀=12 | 4,5,8,15,18 | 2-part in row 13, 3-part in row 5, all others in row 18 | 13/80 | >1.24% |

Placement means exactly B v_p(W(n)) in the indicated row, with a unit cofactor there. The proportions are relative to the explicit source parameter class, in every sufficiently long power-short parameter interval. The five-row results on the original fixed parameter classes were known in this research, including the two [width-19 pentagonal families](../nested-five/README.md). The source absorption, the quantitative transfer to growing strides and short intervals, and the extension of the triangular calculation to width 19 are the changes here. Above the displayed all-row cutoff fourteen target rows can still fail. [Four-row quadratic propagation](../growing-four/README.md) · [Salofe’s width-18 witness](https://github.com/lefttosolve2/open-math-agents/pull/67557)

There are also **consecutive centers** with the same five fully paid integers. On the triangular family all four centers m,m+1,m+2,m+3 have those five integers in their own windows, and all 19 pass through the power 73/400 at **each** of the four centers, on a relative proportion >1.67%. On K₀=28 all five centers m−4,…,m have the analogous joint property through 7/40 on >0.504%. On K₀=12 the corresponding cutoff is 5/32 on >0.705%. At overlapping old primes the product demand is always checked at the particular translated center. The inherited W(n)^B can in addition be required to divide every B₀(m+a) for |a|≤m^γ with any prescribed γ<1, by increasing K and decreasing η while preserving the strict margins. The width-19 products at every nearby integer have the separate small-prime guarantee of the [neighborhood theorem](../neighborhood-radii/README.md) below the critical radius.

On K₀=20 there is moreover a fixed δ>0 and a positive relative proportion retaining the five complete rows, all nineteen through m^(4/25), and the extra row 1 at **all** p≤m^((1+δ)/4). Its two quadratic branches can still have larger unpaid primes. Iterating the triangular result starting at any n embeds the whole previous window power in one completely paid row at each stage, with a uniform polynomial bound for each next input.

On the pentagonal K₀=28 line the [sixth-row refinement](Sixth.md) concentrates the entire six-row deficit in at most one simple prime of t²−1185, with uniform lower and upper size bounds. On the triangular line a [rank-zero four-square obstruction](TriangularLimit.md) caps the stated signed-square prescription at the five sites attained.

The [exact third cut](ThirdDigit.md) determines the entire valuation of the potential sixth-row prime when p⁴>2m. The [source octics](../growing-seven/README.md) include a different population on which the sixth row is always paid above a constant times m^(1/4).

TrevorLoucks's note 505502 gives strict fixed-prime valuation on all-width smooth factorial-aligned windows and a moving small-prime parameter-digit count at a single endpoint. The generic lower-prime estimates here also draw on that work and #383567. Cameron-Lyons #497028 uses Bober–Fretwell–Martin–Wooley Theorem 2.1 for the count of strictly square-root-smooth 18-windows, with the related endpoint-versus-row correction in #495919. These concerns enter when choosing smooth factors; the high-prime signs and the complete five rows need the additional estimates above. [Root board](https://lefttosolve.com/p/Erdos396.erdos_396) · [Bober–Fretwell–Martin–Wooley](https://doi.org/10.1017/S1446788718000320)

On the original K₀=28 family a [balanced-divisor sieve](Balanced.md) bounds all prime-primary parts of t²−1185 by T^(10/11+η) on a positive lower proportion of every growing source class and power-short block. An [explicit six-row estimate](SmoothSix.md) pays all six positions above m^.2475 together with the nineteen lower ranges through m^.11 on >0.397%. Other choices place almost all incoming prime powers in a fully tested affine factor.

## Source progressions

Write t=v+Dz, x=(t²−C)/K₀, m=(x²+h)/M=P(z), D=M K₀². The respective tuples (K₀,C,v,M,h) are (20,221,11,8,−1), (28,1157,59,24,71), (12,229,23,24,71). All three P are integer polynomials in z, with P'(z)=4t(t²−C).

On the triangular family P(0)=3. This exact rational root gives a p-adic zero z* of P(z)−3 for every p. For K₀=28 outside the primes dividing D use t=25, giving x=−19 and m=18. For K₀=12 outside D use t=1, again x=−19 and m=18. In these latter two cases z*=(t−v)/D is p-adically integral.

At the primes dividing D in the two pentagonal families the following exact data give suitable p-adic roots. Here s=v_p(P'(0)); all nonconstant coefficients of (P(z)−P(0))/p^s after its linear one vanish modulo p, and its linear coefficient is a unit. Each target j≡P(0) mod p^s therefore has a root z* with v_p(P'(z*))=s by simple Hensel lifting.

| K₀ | P(0) | (prime, target j, s) |
|---:|---:|---|
| 28 | 290 | (2,18,4), (3,18,0), (7,10,1) |
| 12 | 29 | (2,13,4), (3,5,1) |

For each p|W(n) put E=B v_p(W(n)) and s=v_p(P'(z*)). In the three constructions E>2s: the only triangular derivative primes are 2,5,11 with respective valuations 4,2,1, and the nonexceptional derivative valuations in the pentagonal families are at most two. The width-19 product contains at least sixteen powers of 2. Prescribe z≡z*+p^(E−s) modulo p^(E−s+1). Taylor expansion gives valuation **exactly E** at every point of this class. CRT yields a single z class of stride A≤W(n)^(B+1). On Salofe's enlarged seed, check.py replays all 88 prime valuations after the actual combined CRT. The stride bit lengths at B=5 are 9,717, 9,713 and 9,719 respectively.

## Analytic transfer

The five target rows factor into affine and irreducible quadratic factors in t. On the selected irreducible branches every p>C₀T pays deterministically on T<t≤2T, with fixed C₀. On the pentagonal lines this is the existing signed outer second-cut proof. On the triangular line the five factorizations of D(m−j) are

| j | Factors |
|---:|---|
| 0 | (t²−241)(t²−201) |
| 3 | (t²−321)(t−11)(t+11) |
| 6 | (t−19)(t+19)(t−9)(t+9) |
| 10 | (t²−401)(t²−41) |
| 15 | (t−21)(t+21)(t−1)(t+1) |

For the quadratic factors the pertinent outer roots a of 8j+1 satisfy either a>0, a≡1 mod 4, or a<0, a≡3 mod 4. Here x≡3 mod 4. Write x=a+p k and m/p²=k²/8+ak/(4p)+j/p². The first residue is either 1/2 with a positive correction at a>0, or zero with a negative correction at a<0. For p>C₀T the correction is sufficiently small and every such p is simple, proving the full upper-prime assertion. AmfixXx's #210707/#210714 already gave these identities at 0,3,10. The previously checked signed Kummer classes on the affine roots and the nonrational derivative bound on irreducible factors are used below. [Pentagonal digit and signed-class proof](../nested-five/README.md) · [Project discussion and contributor notes](https://lefttosolve.com/p/Erdos396.erdos_396)

Here is why the same lower proportions apply on a class mod A≤T^ε and every parameter interval of length H≥T^(1−ε) in [T,2T], for sufficiently small ε. Fixed changes between the t- and z-scales are absorbed in strict margins. At p∤A on a root modulo p the sample now has length comparable to H/(A p). Away from all threshold exponents and from the upper transition strip, every strict Weyl inequality in the existing proof survives if ε is sufficiently small. The leading denominator p or p^(l−3) survives because A is invertible modulo p. At a nonconstant Taylor coefficient L_l(T) on an irreducible factor G(T), the resultant for a near-rational obstruction becomes Res(G,s h A^l L_l−a) with the fixed outer stride absorbed in L_l. It is nonzero for every integer pair s>0,a precisely by nonconstancy modulo G. Its size is T^O(1) uniformly, so its number of prime divisors on each compact exponent shell is O(1). The same power-saving exceptional-pair count applies on the marginally shorter conditional interval. The signed class and the fixed prime-ideal Mertens masses still refer to the original fixed factors in t. Conditional on a root, points have weight (1+o(1))/p uniformly for p≤T^(1−δ) once ε<δ/3.

For p∤A, fixed primes use finite p-adic periods and a finite-digit carry argument; p² hits with large p≤T^(1−δ) have total O(Σ_{p>L}p^(−2)+π(T^(1−δ)) A/H), tending to zero as T and then L grow. Tiny exponent shells may use essentially complete periods p^h≤(H/A)^(1/2) on the originating t sample; at a simple root the output has independent higher p-digits by Hensel lifting. The harmonic sum of the resulting O(exp(−c log_p T)) errors tends to zero as the upper exponent tends to zero. The finitely many exceptional fixed primes obey the ordinary local polynomial argument, uniformly outside the stride.

For p|A, the high-digit discrepancy proof in the [neighborhood theorem](../neighborhood-radii/README.md) applies directly to the quartic on the growing progression. A short supply estimate suffices here. Fix a small positive exponent α and a larger compact band of output digit levels. At lower levels a discrepancy estimate at p^J with J≈α log_p T excludes divisibility p^J|P(z)−j at a cost O(p^(−J)+T^(−c)) per row; this bounds the total demand by J+v_p(18!), using the maximal-factor lemma. In the upper band the block-digit concentration estimate supplies ≫log_p T robust carries except on O(exp(−c' log_p T)+T^(−c)). Choose α small enough that this supplies the demand. This proof extends from the subexponential cutoff in the neighborhood theorem to all stride primes p≤T^ε: a fixed base-p digit block of length k multiplies the number of discrepancy cells by at most T^(ε k), absorbed by reducing ε. The lower number of sampled levels grows like log_p T and is at least 1/ε; all rounding and block-size constants fit after reducing ε. Among p|A with u≤log_p T<2u there are at most 2εu, and u≥1/ε up to dyadic factors. Their summed exponential error is arbitrarily small, uniformly. For robust payment of the inherited W(n)^B throughout the stated power neighborhood, take the upper band strictly above m^γ with its fractional parts in [5/8,7/8]. The demand B v_p(W(n))≤19B log_p n is below the resulting carry supply by choosing the input/parameter size exponent large. This also handles the bounded extra translated centers.

It remains to control the primes close to the parameter height. Trivial root counting in the thin class would give an error π(C₀T) A/H, which can grow. The [fixed-discriminant transition estimate](Transition.md) bounds the entire strip T^(1−δ)<p<C₀T at relative cost O(δ)+o(1), uniformly in small-power strides and power-short intervals, for every selected nonsquare quadratic t²−c. The affine version follows from the same note by a complementary divisor and Brun–Titchmarsh. These costs include any repeated primes there. First choose δ and the other trims sufficiently small for the positive margin, then choose ε and the input/height exponent. There are no primes left on the five selected rows. For the extra row 1 the two additional real quadratics t²−281,t²−161 receive the same transition estimate up to T^(1+δ). Since m is asymptotic to a positive constant times t⁴, fixed multiplicative changes of scale are absorbed by the exponent trims. An output interval of length X^(1−η) contains a parameter interval of length comparable to T^(1−4η), so any sufficiently small η works after fixing ε.

## Width-19 and consecutive-center budgets

For the triangular upper loss use the pentagonal quartic table of free cuts. Put S=Σ_{r≥7}2^(−r)log((r+2)/(r+1)), H₀=S+log(8/7)/64+log(7/6)/32. The ten linear roots have sums of still-bad unit fractions 5/2,5/4,3/4 after the first one, two and three signed checks. Each of the five quadratic branches has upper loss Q=S+log(8/7)/64+log(7/6)/32+log(6/5)/8+log(5/4)/4. The combined loss U for all five full rows is at most

    10S+5Q+(5/2)[log(8/7)/32+log(7/6)/16]
       +(5/4)log(9/8)/4+(3/4)[log(16/15)/2+log(5/4)] < .715423.

The remaining width-19 polynomials give two irreducible quadratics and thirteen irreducible quartics. For 2/3≤d≤3/4 each residual quadratic costs at most H₀+log(3d/2)/8 through T^d, and each quartic at most H₀+log(3d/2)/16. These same two bounds extend to d≤4/5, since the corresponding nonrational derivative gives the same per-factor bound above 3/4. At d=77/100 the margin left exceeds .00277. At d=16/25 the extra row 1 through T costs 2Q in total, and the thirteen other quartics cost 13(S+log(8/7)/64+log(28/25)/32), leaving >.0153 before the additional (1+δ) strip.

For the four triangular centers the union of row labels adds just three irreducible quartics at original offsets −1,−2,−3. For the two pentagonal lines the five centers add four quartics at 19,20,21,22. The divided coefficients of orders 1 through 3 are nonconstant modulo each, directly by their degrees and the leading quartic. The fixed-width row-to-binomial transfer for p>2·22 gives the same supply at any of the centers in which a given row occurs: writing the row as p times an integer, adding a nonnegative offset at most 22 leaves its carries unchanged. For an extended row one can therefore count the failure in any tested center in which it occurs, once. Lower primes are covered by their joint window demand at the finitely many centers. [jdehorty’s carry_invariance_supply](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean)

The numerical bounds here are analytic with an exact rational arithmetic replay in check.py. The accompanying Lean equalities check the integral folded constructions and the inverse-coordinate identity used in the transition sieve; the uniform distribution and spectral bounds above are paper arguments.
