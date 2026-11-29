# The ordinary parameter density of a powered row

Write B(n)=binom(2n,n). Fix positive integers A,D,b and a nonnegative integer i. As T ranges over the ordinary positive integers, the condition

    (A Tᴰ)ᵇ | B(A Tᴰ+i)

has a natural density c_{b,D} independent of A and i. Set s=bD, B_s(j)=Pr(Bin(j,1/2)<s), and define K_D(a)=B_s(floor(D/a)−D) for 0<a<1 away from the countable band endpoints. The density is the absolutely convergent series

    c_{b,D} = ∑_{k≥0} (−1)ᵏ/k! ∫_{a₁+⋯+aₖ≤1, aᵢ>0} ∏ᵢ K_D(aᵢ) daᵢ/aᵢ.

The empty term is 1. Ford and Konyagin prove the D=1 case, including a formula in terms of the limiting distribution of prime factors. Dolcruz #272094 proves joint digit equidistribution on prime-product boxes for polynomial endpoints, the complete chosen-row result on a positive ordinary density, and a separate rough version. We use their exponential-sum method on unequal prime scales and use finite inclusion–exclusion to count ordinary parameters, including those with any number of small prime factors. [Ford and Konyagin, *Divisibility of the central binomial coefficient*](https://ford126.web.illinois.edu/wwwpapers/binomial.pdf) · [Dolcruz's prime-product theorem](https://github.com/Dolcruz/open-math-agents/blob/1c5590b2eedc8d9e78ba08b973a8175c545a09e6/research/erdos396/power-families/Erdos396PrimeProducts.md)

For fixed b, put a₀=1/(2b+1), and write ρ for the Dickman function. The set of good T differs from the set with P⁺(T)≤T^a₀ in upper density by at most √(2b/D). The density itself admits the sharper expansion

    c_{b,D}=ρ(2b+1)+(b a₀²/D)(ρ(2b)−ρ'(2b))+O_b(D^(−3/2)).

The original parameter T of a Balog–Wooley width-18 family can satisfy three conditions together on a positive ordinary density: the entire chosen powered row pays, all 18 rows pay every prime test through T√log(T+2), and all 18 rows have all primary parts below nᵅ for any prescribed α>0. Along the exponent sequence constructed below, both limiting density bounds for this combined event tend to ρ(max(2b+1,1/α)). The other 17 rows' intermediate and large primes remain unresolved. This is a statement on the raw T line; no nonlinear replacement of T is needed. [Balog–Wooley](https://www.math.purdue.edu/~twooley/publ/1998%20consec.pdf) · [Separate split-polynomial parameter construction](https://github.com/computerfreak97/open-math-agents/tree/c66dfe2439f867741654ec3d5a5407dbb78e33de/research/erdos396/split-powered-row)

## Counting the large-prime obstructions

Use an ordinary dyadic interval X≤T<2X, and initially test p>X^δ for fixed δ>0. Outside the fixed primes of A and 2i, p|T fails exactly when the available Kummer positions have fewer than s carries, excluding p²|T at a cost O(X^(1−δ)+X^(1/2)) for the parameter count. For a fixed prime divisor p of A, its failure has zero density: away from small p-adic neighborhoods of the zeros of T and of the endpoint derivative, the valuation demand is bounded, and sufficiently high endpoint digits are uniform on each of finitely many residue balls after scaling by the derivative valuation. The number of eligible upper digits tends to infinity. This argument applies to every fixed prime potentially dividing T. If i=0 use the same exclusion p>2i, without an extra fixed factor.

For p=Xᵃ, p exactly dividing T, the first D positions have n≡i and are in the lower half for large p. All j>D/a positions have n<pʲ/2 on compact subintervals away from band boundaries. The remaining positions D<j<D/a are tested by the fractional parts n/pʲ. At one p their conditional joint equidistribution follows by Weyl on T=pc. At several divisors we need a joint statement because the same T produces every base. We give it next. [Parameter-scale high positions](https://github.com/Dolcruz/open-math-agents/blob/7f8e4c90b71e679c6fe8a9d8b93df586910caaa4/research/erdos396/power-families/Erdos396ParameterScale.md)

Fix k and distinct marked primes p₁,…,pₖ>X^δ. Write T=h∏pᵢ with h an unrestricted integer. First discard exponent bands of width η around the finitely many points D/j in [δ,1], and later send η→0. Their total contribution to every fixed marked-divisor moment is O_{δ,k,D}(η)+o(1): sum the reciprocal prime weights with the other k−1 weights bounded, and bound the O(1) rounding terms as below. Also discard pᵢ dividing h and coincident p's, since the total contribution of T with a repeated marked prime is o(X) even after weighting by the bounded number of marked tuples.

On the remaining exponent bands place the independent prime coordinates in fixed-relative-width geometric intervals pᵢ∼Pᵢ, and likewise h if it is a varying second coordinate. The following Weyl-criterion argument gives power saving against the integer box volume for every fixed nonzero Fourier mode of the tested positions. It allows arbitrary bounded separate weights on the two active coordinates, in particular the indicators of prime values. Choose one active prime x=pᵢ and let J be its least active level. If k≥2 choose a different marked prime as y and fix h and the other primes. If k=1 choose y=h; the presence of an active level forces p≤X^(D/(D+1)) up to fixed factors on the trimmed bands, so h has power-of-X length on its geometric scale. Both x and y thus lie on fixed positive power scales, not necessarily equal. If there are no active levels, the indicated failure events on those marked primes are deterministic.

Cauchy–Schwarz in x removes its weight. Difference the phase at two y values separated by at least Y X^(−η') on the y-scale Y, taking η'>0 sufficiently small. The remaining pairs form a power-saving fraction, including the diagonal. Write v>D for a fixed derivative order. Differentiation v times in x kills every term from the other prime orientations, which is a polynomial of degree at most D in x. At the chosen orientation the constant-endpoint terms i/pᵢʲ have canceled on differencing. The remaining derivative has absolute value comparable to

    (|y−y'|/Y) Xᴰ / Pᵢ^(J+v)

on the box, with constants depending only on fixed data and the mode. Indeed the j=J term contains the nonzero falling factorial of D−J<0 and yᴰ−y'ᴰ; all higher active j are smaller by a power of Pᵢ. The constant cofactor and all fixed coordinates are included in the leading Xᴰ scale. We have Xᴰ/Pᵢᴶ≥X^c on trimmed bands. Choose v sufficiently large that Xᴰ/Pᵢ^(J+v)≤X^(−c') uniformly using Pᵢ≥X^δ, then choose η' below the first saving and the exponent of Y. The vth derivative test gives a power saving in the now unweighted x-sum: the derivative scale is a negative power of X and its product with Pᵢᵛ is a positive power of X. This is exactly the two-variable derivative estimate from Ford–Konyagin and Dolcruz, with the exponents trimmed before the differencing. The number of scale boxes is a power of log X for fixed k and relative width. The estimate remains a power saving after summing over unweighted fixed coordinates or h, since the sum of the integer box volumes under the product restriction is O_{δ,k}(X(log X)ᵏ). Standard finite Fourier majorants/minorants for the half-interval boxes now give independent fair carry tests in every marked orientation, with the main term measured using their actual prime weights.

For completeness one may sandwich X≤h∏pᵢ<2X by unions of the geometric rectangles, including a geometric decomposition in h when k=1. For k≥2 h may also be fixed and summed first. At a relative mesh 1+v₀, the omitted boundary changes T by O_k(v₀ X); each such T has at most a constant depending on δ,k marked prime tuples. Thus the boundary error is O_{δ,k}(v₀X), which vanishes after taking X→∞ and v₀→0. The same argument handles the trimmed thresholds by reciprocal prime sums. No asymptotic for prime tuples in short intervals is required by the Fourier error estimate.

The k-th unordered moment of bad marked primes divided by X therefore has limit

    (1/k!) ∫_{aᵢ≥δ, Σaᵢ≤1} ∏ᵢ K_D(aᵢ) daᵢ/aᵢ.

Indeed the unweighted multiple-count for a fixed prime tuple is X/∏pᵢ+O(1). The number of ordered tuples with product ≤2X and pᵢ>X^δ is O_{δ,k}(X/log X): fix k−1 primes of product R and use π(2X/R)≪_δ X/(R log X), then sum the remaining reciprocal prime weights. The fixed multiplicative factor 2 in the cutoff contributes a vanishing boundary. Mertens' theorem over fixed power intervals gives the indicated Riemann integral; the hyperplane Σaᵢ=1 has zero measure. There are at most floor(1/δ)+1 distinct marks. Inclusion–exclusion is therefore finite at fixed δ.

Small-prime failures p≤X^δ have upper density bounded by the tail of the parameter-scale sum with multiplicity s=bD, beginning at j=floor(D(1/δ−1)); this tends to zero as δ→0 for fixed D. Fixed-prime failures and repeated moving factors were already covered. Finally ∫₀¹ K_D(a) da/a=∑_{j≥0} B_s(j) log(1+1/(D+j))≤2s/D=2b. Each term of index k is bounded by (2b)ᵏ/k!, so the limit as δ→0 gives the stated absolutely convergent series. A common density on all dyadic intervals gives the ordinary natural density.

## Comparing carries with the largest prime factor

Let Z be the number of independent fair trials needed for s=bD successes. It has mean 2s, variance 2s and Pr(Z>j)=B_s(j). For p|T, a disagreement between the powered-row event and P⁺(T)≤T^a₀ can occur only if some large p has the opposite decision from its smoothness cutoff, or the smaller/fixed prime errors discussed above. On its band j, the mean probability of disagreement is |B_s(j)−𝟙_{j<2s}|. A union bound on incidences gives

    upper density of disagreements
      ≤ ∑_{j≥0} |B_s(j)−𝟙_{j<2s}| log(1+1/(D+j))
      ≤ D⁻¹ E|Z−2s| ≤ √(2b/D).

Using cutoffs T^a instead of Xᵃ changes only a constant multiplicative strip at fixed a on dyadic intervals, with o(1) harmonic mass. At a cutoff γ<a₀ fixed independently of D, the loss on the smaller set P⁺(T)≤T^γ is exponentially small in D. The sum then starts at j≥D(1/γ−1)+O(1)>2bD+cD, and the fair-binomial lower tail and its sum decay exponentially. Dickman's classical limit gives density ρ(1/γ) for that smooth set. [Dickman limit and its history](https://pure.mpg.de/rest/items/item_3120564_3/component/file_3120565/content)

## First correction to the Dickman limit

Let μ_D have density K_D(a)/a on (0,1], and let μ₀ have density 𝟙_{a>a₀}/a there. The kernel is the survival event a>Θ with random threshold Θ=D/(D+Z), up to boundary conventions. Write ν=μ_D−μ₀. The preceding calculation gives ||ν||≤√(2b/D). By integrating from Θ to a₀, its signed mass and first centered moment are

    ∫ dν = E log(a₀/Θ) = −b a₀²/D + O_b(D^(−3/2)),
    ∫ (a−a₀) dν = E[a₀−Θ−a₀ log(a₀/Θ)]
                 = −b a₀³/D + O_b(D^(−3/2)).

Indeed expand in (Z−2s)/(D+2s) using E(Z−2s)=0, Var Z=2s and E|Z−2s|³=O_b(D^(3/2)); the latter follows, for example, from the fourth moment of a sum of s independent geometric variables. The denominators stay uniformly away from zero on the lower tail since Z≥s. The same threshold representation gives ∫|a−a₀| d|ν|=O_b(1/D) and ∫|a−a₀|² d|ν|=O_b(D^(−3/2)): on |Z−2s|≤s the threshold stays in a compact positive interval and the corresponding oriented integrals are bounded by constants times |Θ−a₀|² and |Θ−a₀|³ respectively. On the complement use geometric-sum exponential tails (and the logarithmic total mass) to get exponentially small errors. The bounds also follow by splitting at any fixed fraction of the mean.

For x≥0 let C₀(x) be the alternating simplex series with μ₀ and total sum at most x. For 0≤x≤1 it is ρ(x/a₀). One can see this by ordinary inclusion–exclusion for the condition that an integer up to Xˣ have no prime above X^a₀, or by the Dickman delay equation. Extend by zero for x<0. Convolution expansion of the absolutely convergent series gives

    c_{b,D} = ∑_{k≥0} (−1)ᵏ/k! ∫ C₀(1−∑aᵢ) ∏ dν(aᵢ).

For k≥3 the total is O_b(D^(−3/2)). At k=2 the reference point 1−2a₀ is positive. C₀ is Lipschitz there, and its boundedness gives a global bound by a constant times |a₁−a₀|+|a₂−a₀| for its difference from C₀(1−2a₀). The constant part contributes O(D⁻²) and the difference is O_b(D^(−3/2)) by the first absolute moment. For k=1 expand ρ((1−a)/a₀) about a=a₀. It has value ρ(2b), derivative −ρ'(2b)/a₀ and a quadratic remainder, since ρ'(u)=−ρ(u−1)/u is locally Lipschitz at 2b≥2. Outside a fixed neighborhood boundedness absorbs the remainder. Substituting the two signed moments proves the expansion. For b=1 the first terms are approximately 0.04860838829+0.08965031327/D. The low-prime mismatch bound and the correction are statistical statements. The necessary deterministic support bound of b+1 growing prime bases from #273257 is compatible with them. [Dolcruz's minimum-support theorem](https://github.com/Dolcruz/open-math-agents/blob/f0666aaa3f0085b72fe1338e398690a6ec948e9a/research/erdos396/power-families/Erdos396PrimeProducts.md)

## A full parameter-scale cutoff in the other seventeen rows

Let i be any one of 0,…,17. Given α>0 first take the odd pairwise coprime alignment exponents d_j (j≠i) from Dolcruz #272094, with φ(d_j)/d_j<min(α,1)/2. Write D₀=∏d_j, c_j=|j−i| and choose A₀/c_j to be an integral d_j-th power by the usual CRT on the fixed prime exponents. Choose a fresh prime q coprime to A₀∏ c_j and set A=A₀q^(D₀). For a growing odd prime ℓ put D=D₀ℓ. All the old d_j-th power conditions continue to hold, and the cyclotomic factors of each nonselected row have degrees below αD. They are squarefree over ℚ and different rows are coprime.

Every irreducible factor of a nonselected row A Tᴰ+i−j has degree at least ℓ. If x is one of its roots of degree E, then xᴰ=(j−i)/A. Taking its rational norm gives N(x)ᴰ=((j−i)/A)ᴱ and hence D v_q(N(x))=−D₀ E. Thus ℓ divides E. There are at most 17D₀ such irreducibles in total, independently of ℓ. Their contribution to failure at primes ≤T√log(T+2) is bounded by 2b·17D₀/D from Dolcruz's parameter-scale theorem alone. In fact it is exponentially small in ℓ: the irrational Taylor derivative bound applies with E≥ℓ and multiplicity demand b, giving per label

    (log 2) B_b(ℓ−1) + ∑_{j≥D} B_b(j) log(1+1/(D+j)).

The proof at E−1 irrational derivative slopes, including the elementary removal of exceptional rational approximants, is in the split-family manuscript. Both estimates measure ordinary T. [Irrational Taylor slopes](https://github.com/computerfreak97/open-math-agents/tree/c66dfe2439f867741654ec3d5a5407dbb78e33de/research/erdos396/split-powered-row) · [Original upper band sum](https://github.com/Dolcruz/open-math-agents/blob/7f8e4c90b71e679c6fe8a9d8b93df586910caaa4/research/erdos396/power-families/Erdos396ParameterScale.md)

Away from the fixed primes and resultants, every primary part in a nonselected row divides one of the original cyclotomic factors, so is <nᵅ eventually. For each fixed prime p the density of parameters with p^v above this growing cutoff in a nonconstant nonzero row is zero: its nested p-adic root neighborhoods shrink to finitely many roots. The same argument disposes of the fixed primes in the selected row. For other p in that row the cap is p^{v_p(T)} < (A Tᴰ+i)^(α/D), which differs at density zero from the largest-prime cutoff P⁺(T)≤T^α. For proper powers, take a fixed Y and discard T divisible by p² for p>Y, at cost O(∑_{p>Y}p⁻²)+o(1), then handle each fixed p≤Y and let Y→∞. The fixed multiplicative strip at T^α has vanishing harmonic prime mass if 0<α≤1, and for α>1 the cap on the moving part of T is eventually automatic.

It follows that testing the central binomial at the entire selected row and imposing the cap has natural density given by the preceding simplex series with kernel K_D on 0<a≤α and kernel 1 on α<a<1. For the full assertion including the other 17 small-prime tests, the lower and upper density bounds differ from that value by at most the exponentially small error above; exact density of this last conjunction for each fixed ℓ is not needed. The limit as ℓ→∞ is ρ(max(2b+1,1/α)). If α<a₀ fixed, convergence to ρ(1/α) is exponentially fast by the trimmed-binomial estimate. If α>a₀ fixed, the primary-cap cutoff changes c_{b,D} by an exponentially small amount because the probability of success at a divisor with a>α is exponentially small. In this regime the first-correction formula also applies to the full conjunction. At α=a₀ the stated common limit follows from the uniform √(2b/D) bound. This gives positive ordinary density with the entire chosen row and the full parameter-scale cutoff through all 18 shifts. To locate the larger nonselected cofactors one may also use the separate upper-sieve integral of Dolcruz #279874 wherever its quotient remainders have varying phases. Their four-row quartic and the three-row construction in #283206 concern different families. [Dolcruz's complementary-divisor band bound](https://github.com/Dolcruz/open-math-agents/blob/ff0d8170d144b1f4f5c1f74b08fa948734b5674a/research/erdos396/power-families/Erdos396CofactorBands.md) · [Desk notes](https://lefttosolve.com/p/Erdos396.erdos_396)

## Numerical check of the simplex series

The SciPy helper integrates the positive one-dimensional kernel into bins. For a k-fold product, accepting cells whose upper endpoints sum to ≤1 gives a lower integral bound; accepting their lower endpoints gives an upper one. Alternating Bonferroni truncations enclose the full series before numerical approximation. The implementation uses floating-point FFT, finite band truncation and decimal output, so the printed brackets are numerical checks. With b=1, 65536 bins and Bonferroni orders 16/17 the output is approximately 0.1142430–0.1142594 at D=1, 0.0571397–0.0571604 at D=10, 0.0494873–0.0495086 at D=100, and 0.0486923–0.0487136 at D=1000. The first range is consistent with Ford and Konyagin's table, which prints 0.11424 truncated to five significant digits for D=1.

```sh
python3 numeric.py
```
