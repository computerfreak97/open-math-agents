# The critical window for any prime cutoff tending to infinity

Fix a positive width w and power b. Write γ=1/(2b+1), B(n)=binom(2n,n), W(n)=n(n−1)…(n−w+1). A radius R passes at p when v_p(B(u))≥b v_p(W(u)) for **every** integer |u−m|≤R. Take m=F(t) for a fixed positive-leading integer polynomial of degree d≥1, with t in an arbitrary interval of length H in [T,2T] on any prescribed residue mod A. Write X=T^d. In this note assume

    A≤T^ε,    log(T/H)=o(√log T),

where ε>0 is sufficiently small depending on d,b. The conclusions are uniform for any such sequences of intervals and classes. In particular they apply to ordinary integers, full dyadic parameter intervals, polylogarithmically shortened intervals, and the growing source classes of the [five-row construction](../growing-five/README.md) on these intervals.

* At R=X^γ exp(−M√log X) for **any fixed real M**, the proportion passing every prime p≤Y(X) tends to zero for **every** Y(X)→∞. Thus even a fixed number of standard deviations below the one-base threshold does not retain a positive proportion as more bases are required.
* If M(X)→+∞, there exists a cutoff Y(X)→∞ sufficiently slowly that the passing proportion at R=X^γ exp(−M(X)√log X) tends to one. For prescribed M this is a diagonal existence statement, with no quantitative growth claimed for Y.
* At any fixed pair of distinct primes p,q there is an exact two-base transition. Put r_p=log_p X and take the p-radius p^⌊γr_p+s_p√r_p⌋, and analogously at q. The limiting simultaneous passing probability is the product over the two primes ℓ of

    Φ(−(b+1/2)s_ℓ / (σ_ℓ√(1−γ))),

  where σ₂²=1/4 and σ_ℓ²=(ℓ+1)/(4(ℓ−1)) for odd ℓ. At the common critical radius X^γ this pair probability is 1/4.

The [finite-set proof](ManyBases.md) extends the product formula to any fixed number of bases by a separate continuous martingale comparison.

Steiner’s two-base polynomial digit theorem is the source of the independence between bases. The proof below explains its use for dependent Kummer cuts *within* a word, truncated high digits, and polynomial classes whose stride grows as a small power of the input scale. The one-base transition and variance, and the change from digit supply to a whole interval of factorial demands, are developed in the [one-base proof](ExactBlocks.md). [Steiner, Proposition 4 and Lemmas 4–5](https://www.irif.fr/~steiner/joint.pdf)

## A two-base moment comparison

Fix p,q, a moment order k and any target error power M>0. The following comparison is uniform for every tuple of at most k level indices j. Use the half-interval indicator 1[{F(t)/ℓ^j}≥1/2] for each level in base ℓ=p or q, counting repetitions if needed. Let L=log T, take a fixed 0<η<1/2, and omit the top strip of natural log length

    D_T=2d log(T/H)+L^η.

Consider levels with log(ℓ^j) between (γ/2)log X and log X−D_T. Their joint products have an expectation differing by O_{k,M,p,q,F}(L^(−M)) from the model of **two independent uniform integer words**, one in each base, each sufficiently long to include all the indicated indices. Within each word take its actual half-interval indicators. This retains all correlations of neighboring carry levels in a single base. Centered products satisfy the same comparison by expansion.

Here are details of the Fourier transfer. Approximate each indicator of a half interval above and below by trigonometric polynomials of degree L^C, for large fixed C, with integral gap O(L^(−C)) and coefficient mass O(log L). Equivalently use a bounded convolution approximant and its nonnegative interval error majorant. The one-level sample error is O(L^(−M')) for any fixed M' by the same exponential-sum estimate below, as is the grid error in the reference word since ℓ^j is a positive power of T. Each product may thus be treated with error O_k(L^(−M)) by taking C,M' sufficiently large. This approximation requires no growing number of base-p digits in Steiner's theorem.

For each Fourier monomial the phase is α F(t), with α a sum of at most k rationals h_i/ℓ_i^j_i, |h_i|≤L^C. Write α=α_p+α_q. Each summand in that two-part expression is o(1) and has prime-power denominator, hence α=0 exactly when both parts vanish. These are exactly the surviving Fourier terms for the two independent reference words. For every other term one has, uniformly,

    X^(−1) exp(D_T−o(L^η)) ≤ |α| ≪ L^C X^(−γ/2).

The lower bound is the coefficient estimate in Steiner's proof of Proposition 4. For clarity, first within each base merge equal moduli, removing base-prime factors from the numerator by lowering the level, and delete zero terms. The fixed number of merges displaces levels by O(log L) and leaves numerators of polynomial-logarithmic size. Every nonempty contiguous group then has nonzero numerator on its largest denominator because the final numerator is a unit in that base. With at most k−1 gaps between successive indices inside the two lists, group the lowest levels in each base in Steiner's missing-gap argument. In detail, for k≥2 and h=η/(2k), some gap-size interval (L^(a h),L^((a+1)h)] with 1≤a≤k contains none of the inter-index gaps, since there are at most k−1 of them. Take the initial cluster in each base up to its first larger gap. Its numerator on its largest denominator has logarithm O_k(L^(a h)+log L). A nonzero sum of the two cluster rationals is at least their larger reciprocal denominator times exp(−O((L^(a h)+log L)log L)), by Steiner’s two-base corollary of Baker’s logarithmic-form bound. It cannot vanish when both nonempty because the prime-power denominators are coprime, the cluster values are o(1), and each is nonzero. The omitted tails in each base cost at most its reciprocal denominator times exp(−c L^((a+1)h)), absorbing the polylogarithmic factors. If there is only one initial cluster in total the same estimate follows from its integer numerator. Since a h≤η/2, these losses are exp(−o(L^η)); the largest denominator originally used is at most X exp(−D_T). A single frequency or one remaining term satisfies the estimate directly.

On t=t₀+A v the leading coefficient is lc(F)A^d α. Its absolute value is smaller than every fixed negative power of log T for ε<γ/4. The sample length V is comparable to H/A and

    V^d |lc(F)A^d α| ≫ (H/T)^d exp(D_T−o(L^η)),

which exceeds every fixed power of log T. Sign reversal handles negative coefficients. Steiner's Lemma 5 (the Hua–Vinogradov polynomial exponential-sum estimate) now gives O((log T)^(−M')) for each nonzero mean for any fixed M'; translating v does not affect its leading coefficient. For d=1 the geometric-sum bound gives the same conclusion directly. The estimate tolerates the product Fourier coefficient mass. This proves the comparison with constants uniform in the growing progression. In particular its proof uses only **two** prime bases.

## The joint Gaussian for high-word carries

At each fixed ℓ choose the integer h_ℓ in the theorem. Sum the high-word cut indicators over h_ℓ<j≤log_ℓ X. There are at most O(D_T+1)=o(√log T) omitted high levels in the preceding comparison, including the bounded difference between the true number of levels for m~cX and log_ℓ X. Terms omitted here have absolute value at most one. For every fixed mixed moment, on the retained levels there are O_k((log T)^k) tuples to compare. The arbitrary error power above makes the normalized moments agree with the independent-word model.

The independent model has its Gaussian limit with the stated variance by the binary binomial law or the odd two-state carry chain of the [one-base proof](ExactBlocks.md). Its normalized moments converge as well: its two-eigenvalue moment generating function is analytic in a fixed neighborhood of zero and gives the Gaussian limit locally uniformly after centering and normalization. Starting an upper word with an incoming carry can alter only its initial run of median digits, whose length has a geometric tail; equivalently the finite Markov chain may start in either state with the same limit. Restoring the o(√log T) upper strip does not change convergence in distribution. The multivariate moment argument therefore gives independent Gaussian limits for the two normalized high carry counts on the polynomial parameter sample.

To pass to the actual radius, for each ℓ put h=h_ℓ and q₀=⌊m/ℓ^h⌋. The lower multiple u=ℓ^h q₀ within this radius needs at least bh carries but has supply C(q₀)=v_ℓ(B(q₀)). The global high carry count just estimated differs from C(q₀) by at most v_ℓ(2q₀+1) by the low/high identity. At ℓ=2 the difference is zero. For odd ℓ the probability that this correction exceeds k₀=⌈3log_ℓ log T⌉ tends to zero: it requires q₀ to lie in one class mod ℓ^k₀, a single interval of relative length ℓ^(−k₀) for m modulo ℓ^(h+k₀), to which the one-frequency discrepancy estimate applies.

Except on o(1) of centers, all rows at all u in the radius lie strictly inside a single block between adjacent multiples of ℓ^(h+k₀) (exclude two end intervals of relative size O(ℓ^(−k₀))). Then all demands are at most b(h+k₀+v_ℓ((w−1)!)) and all supplies are at least C(⌊m/ℓ^(h+k₀)⌋). The latter shares the same normal approximation: dropping k₀ low cuts and correcting the incoming carry incurs O(log log T) except on o(1), by the identical residue argument at h+k₀. Hence the passing event at each of the two primes is bounded above and below by the corresponding Gaussian threshold up to shifts o(1) in standard-deviation units. The limiting distributions have continuous densities. This proves the product formula for the two radii, including after fixed multiplicative changes to either radius.

## The increasing-cutoff consequence

At the common radius R=X^γ exp(−M√log X), the p-th standardized parameter is s_p=−M/√log p, up to a vanishing rounding error. As fixed primes p are chosen larger and larger, their individual limiting failure probabilities tend to 1/2. Choose any r distinct sufficiently large fixed primes so these limits all exceed 1/4. By the two-prime formula their failure indicators have asymptotically zero pairwise covariances. Their sum has asymptotic mean at least r/4 and variance at most r/4+o(1) for this fixed list. Chebyshev bounds the probability of zero failures by at most 4/r in the limit. Every cutoff tending to infinity eventually includes the list. Let r increase to obtain the first conclusion. This also gives limit zero after restricting to any population of uniformly positive lower parameter proportion, including the five-complete centers at the specified heights.

Conversely for any fixed finite list of bases and M(X)→∞, the individual Gaussian tails away from every fixed negative s imply joint success tending to one by the finite union bound. A diagonal choice of expanding finite lists and success thresholds produces some diverging Y(X) with the same conclusion. Uniformity over source classes allows the diagonal cutoff to be chosen common to those classes for any fixed admissible lower bound on H and bound on A. The result concerns contiguous intervals whose actual width-w products change with the endpoint.
