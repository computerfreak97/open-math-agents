# Simultaneously maximal binomial valuations at moving polynomial factors

Let N=P(t) have degree D≥1 and positive leading coefficient, on a fixed progression of integers T<t≤2T where N is integral. The modulus and the polynomial are fixed. Let G₁,…,G_k be distinct nonconstant irreducible factors of squarefree shifts P−i for fixed nonnegative integers i. Clear fixed denominators. Choose a marked prime p_j dividing G_j(t) with T^a<p_j≤T^b (0<a<b, kb<1). Give each labelled tuple weight one when counting it at an ordinary parameter value. Its total average is asymptotic to μ^k, μ=log(b/a), by CRT and prime-ideal Mertens. All marks are distinct, apart from excluded fixed resultant primes. A bounded-moment exceptional set of repeated primes is unnecessary here: the elementary sum over p of O(1/p²+1/T) shows that parameters with any such repeated mark have density o(1). Each parameter admits at most ∏ floor(deg(G_j)/a) tuples for large T.

For an integer H≥D with (H+1)b<D, **all k(H−D+1) upper cuts**, the fractional parts of N/p_j^(h+1) for D≤h≤H, approach independent uniform torus coordinates under normalized marked sampling. They are also asymptotically independent of the entire vector of lower cuts 1≤h<D, regardless of the latter's joint distribution. The result includes arbitrary fixed, distinct polynomial factors with nonrational roots. The product of the selected primes stays below the parameter range as required by kb<1.

Here are two consequences.

* For every η>0, a positive ordinary proportion of parameters has, in EVERY one of the prescribed factors, a distinct growing prime p with p^v≥N^(1−η), v=v_p(binomial(2N,N)). These primes can simultaneously attain the maximum number of carries allowed by the size of N **and** the condition p divides N−i: every cut above the units fires, up through the highest possible power. The ordinary proportion persists on each fixed subprogression; the constants can depend on the polynomial, marks and η.
* On the [seven-row sextic](../cubic-six/README.md), a positive proportion of parameters pays the seven above N^(11/36+ε), and each of its six marked primes gives **at least 32 copies**. Their six primary parts each exceed N^(8/9−ε) for all sufficiently large parameters, after choosing the prime band close enough to exponent 1/6. All nineteen rows also pay through a fixed positive power depending on ε. Fixing the original seed refinement preserves 47 of the 88 prime profiles and pays twice the new demand at every original prime.

The first assertion concerns one moving prime per factor. The rest of each factor can contain unpaid primes. On any fixed Balog–Wooley polynomial where all row factors have degree ≤δD, the same population inherits that common smoothness bound; after marking each maximal-degree factor the remaining primes in those factors are at most a constant times T^(δD−a). The width-19 divisibility and arbitrary-width propagation questions remain open.

For the sextic one may take a=4/25, b=41/250. In all three rows below the seven sites pay above C N^(23/75). The fractions include payment at ALL nineteen sites below the stated lower cutoff.

| Copies at each of the six marks | All 19 below | Lower ordinary fraction |
|---:|---:|---:|
| 17 | N^(3/200) | 6.9 × 10^−19 |
| 20 | N^(1/75) | 6.4 × 10^−22 |
| 32 | N^(1/240) | 1.29 × 10^−71 |

## Prior results and scope

Ford and Konyagin analyzed the joint large-prime digit coordinates for factors of an ordinary integer in their work on powers dividing central binomials. Our desk notes 220226 and 228708 used averages of marked rational Fourier coefficients for the ordinary case and quadratic triangular branches, obtaining mixed deficit moments inside the product budget. The earlier quartic calculation proves the two-prime Laurent estimate and conditional independence from lower coordinates; Andrewsmark8800's note 363896 proves upper monomial cuts at a single prime in a polynomial root progression. The argument here treats an arbitrary number of labelled polynomial factors, any degree, and the entire allowed upper degree range. The sextic arithmetic and the three-wise lower estimate below specialize this result. [Ford and Konyagin](https://arxiv.org/abs/1909.03903) · [Notes on Erdős 396](https://lefttosolve.com/p/Erdos396.erdos_396) · [Earlier quartic Fourier argument](../marked-quartic/joint-cuts.md)

AmfixXx's note 382174 uses Heath-Brown's derivative estimate for two harmonics on a single quadratic cofactor. It exhibits possible cancellation and short progressions when pairing different factors and their sieve divisors. Here the variables are the actual marked primes, and their explicit product is <T. The result uses no equidistribution on sieve progressions longer than T. Andrewsmark8800's note 360835 and Timochouk's 362846 instead select particular primes by CRT with prescribed valuation and a polynomial endpoint bound. The present population has ordinary parameter density and averages over the moving primes. The growing-width statements 382079/382250 concern the log greatest common divisor at window lengths comparable to or above the square root of an ordinary endpoint. [Notes 360835, 362846 and 382174](https://lefttosolve.com/p/Erdos396.erdos_396) · [Heath-Brown, Theorem 1](https://arxiv.org/abs/1601.04493)

## Joint upper modes

Enlarge the fixed modulus A to clear all denominators, decomposing the original progression into finitely many fixed classes if necessary. On a CRT tuple put t=t₀+A Q n, Q=∏p_i, and write U≈T/Q for the n-interval length, suppressing fixed factors. Work in dyadic boxes p_i≈R_i, so U≈T/∏R_i≫T^(1−kb). For fixed Fourier frequencies n_ih, assume a nonzero upper frequency. Modulo one the n-polynomial has coefficient of degree D

    α = c Σ_i (Q/p_i)^D Σ_{s≥1} n_{i,D+s−1} p_i^(−s),

where c is the fixed leading coefficient of P times A^D. Lower frequencies have integral degree-D coefficients. The location of t₀ and the chosen root classes do not appear in α. At an active i let e_i be the smallest s with nonzero frequency and set

    W_i = (∏_{j≠i} R_j)^D R_i^(−e_i).

Choose a pivot i with W_i maximal. In its variable y=p_i the coefficient is A₁ y^D + C Σ_s n_{i,D+s−1} y^(−s), where C=c∏_{j≠i}p_j^D. A₁ can depend on the other primes and may vanish. In all cases |A₁|R_i^D≪W_i by maximality, and W_i U^D≈T^D/R_i^(D+e_i)≥T^ξ with ξ=D−(H+1)b>0.

To obtain cancellation on the n-interval it suffices that α have no small-denominator approximant: the exceptional condition is ||mα||≪T^η U^(−D) for some 1≤m≤T^η. Dirichlet approximation and the degree-D Weyl inequality then give a fixed power saving on the other tuples. For degree one use the geometric sum. We bound the exceptional *integer* y in its block, before imposing primality or its root conditions.

If W_i>T^δ for a small fixed δ>0, differentiate to a fixed order l>D, l≥3. The positive power disappears identically. The leading negative power dominates the derivatives of the others, and their sum has absolute l-th derivative comparable to W_i/R_i^l. Choose l large so that the latter is power-small uniformly. For Fourier multiples m and frequencies n both ≤T^κ, the l-th derivative estimate gives a power saving in the normalized y-sum, provided κ is sufficiently small. In Heath-Brown's bound both the derivative scale nm W_i/R_i^l and its inverse after dividing by R_i^l save fixed powers, as does 1/R_i. Erdős–Turán gives power-saving discrepancy of mα uniformly for m≤T^κ. Take η smaller than the discrepancy saving and κ. After summing m, the exceptional fraction of the block is power-small.

If W_i≤T^δ, rescale y=R_i z, 1≤z≤2, and divide α by W_i. It is a bounded multiple of z^D plus a nonzero multiple of z^(−e_i) with coefficient bounded away from zero, up to O(1/R_i) in every fixed derivative. The determinant of the first two derivatives of those two monomials is D e_i(D+e_i) z^(D−e_i−3), bounded away from zero. At each point at least one of the first two derivatives is bounded away from zero, even at cancellation of function values. The interval splits into a bounded number of pieces with the corresponding derivative bound and sign, by bounded degree of the Laurent polynomials. A sublevel interval of length w in the normalized range thus covers a bounded number of intervals of total length O(√w) for small w. This follows on a second-derivative piece by removing where the first derivative is smaller than √w, then using the mean value theorem. With E=T^η U^(−D), the number of exceptional integers y for one m is at most

    O((1+m W_i)(1+R_i sqrt(E/(m W_i)))).

Since W_i U^D≫T^ξ, W_i≤T^δ and R_i≫T^a, this is power-small relative to R_i even after summing m≤T^η, first taking δ small compared with a,ξ,1−kb and then η smaller still.

The power saving survives the bounded number of root choices, the polylogarithmically many dyadic boxes, and summation of the other prime variables with reciprocal weights. Weyl's criterion gives zero for every mode involving an upper coordinate. Along every subsequence where the lower marginal converges, the full joint limit is the product of that lower distribution and Haar measure on the upper torus. This proves the claim even when the distribution of the complete lower vector is unknown.

## Saturation for general simple factors

Choose H large with kD²/(H+1)<1. Pick a,b inside (D/(H+2),D/(H+1)), arbitrarily near its right endpoint, with a<b. The condition kDb<1 makes Q^D smaller than T by a fixed power. Fixing the simple root mod p, Hensel lifting maps its p^(D−1) lifts modulo p^D bijectively onto the lifts of the corresponding row value modulo p^D. CRT and the long parameter interval give joint uniform lower digits at all primes. More explicitly the total probability discrepancy over all upper residues is O(Q^D/T) conditional on the root tuple; the rectangular lower-cut counts under independent uniform p-adic digits tend to their Haar values by base-p digit expansion. Combining with the upper theorem, all kH cuts can simultaneously fire with limiting marked probability 2^(−kH). The simple valuations and the bounded tuple multiplicity return a positive ordinary parameter proportion.

For these primes p^(H+1)≪N and p^(H+2)≫N, with strict power gaps. Their units cut fails because N≡i mod p and i is fixed. Thus exactly H carries occur, the maximum permitted here. Taking H large and a close enough to D/(H+1) yields aH>D(1−η), as asserted. Each fixed finite window additionally pays all primes ≤T^ε' on this population after ε'>0 is chosen sufficiently small: its ordinary low-prime failure mass tends to zero with ε'. This last deduction uses only the standard fixed-polynomial tail estimate. [Uniform fixed-factor carry estimates](../primary-mass/README.md)

## The sextic lower marginals

There are six marks in quadratics, each with nonzero divided derivatives L_h modulo its quadratic for h=1,…,5. Take 0<a<b<1/6 so close that 3b<(1−6b)+3a. Any three marks' lower five coordinates are jointly uniform in the normalized marked measure. Indeed for a nonzero Fourier vector supported on any such three let h≤5 be the highest index and let I be the set of indices with a nonzero frequency at that index. Put m=|I|≤3 and P_I=∏_{i∈I}p_i. Fix these primes and their roots. The leading coefficient is an integer-unit multiple, modulo P_I, of V^h/P_I with V=∏_{j∉I}p_j. Its numerator multiplier is fixed and coprime to P_I: reduction at p_i leaves only the i-term, nonzero by the derivative test. Every integer V has bounded ordered multiplicity. The number of unit roots of X^h=v mod P_I is at most h^m by CRT. The companion-product count of the sextic thus saves a fixed power whenever mb<h(1−6b)+(6−m)a. The displayed condition suffices for every m≤3 and h≥1.

At a single mark the chance of at most one carry among the five lower levels tends to p₀=6/32. Trilinear Bonferroni bounds the probability that all six marks have at least two by

    1−6p₀+15p₀²−20p₀³=277/1024.

Each coordinate has a continuous limiting marginal, so all lower boxes used here are continuity sets along any weakly convergent subsequence. Independently of this event, the 30 upper cuts at each mark with h=6,…,35 are jointly uniform because 36b<6. Requiring at least r among those 30 at each mark contributes the factor (2^(−30) Σ_{i≥r}binom(30,i))^6. In particular r=30 gives 32 simultaneous copies. Taking a,b sufficiently near 1/6 with 3(b−a)<1−6b gives the asymptotic endpoint exponents in the second consequence above.

For a=4/25,b=41/250, multiply the preceding factor by (277/1024)(log(41/40)/12)^6. The positive-density sextic proof handles the complementary high primes and the original seed CRT. To subtract the nineteen-row low tail for β=log p/log T ≤B<1/2 use all floor(6/β)−1 uniform cuts at each of the 33 factors. Its loss is at most

    132∫₀ᴮ exp(−6 log(2)/β) dβ/β ≤ 132 B exp(−6 log(2)/B)/(6 log 2).

This includes repeated primes after the usual o(1) and fixed-prime limits. The table uses (r,B)=(15,9/100),(18,2/25),(30,1/40). The general analytic theorems here are paper proofs. Run python3 check.py for the numerical bounds and compile Bounds.lean for the finite combinatorial identities.
