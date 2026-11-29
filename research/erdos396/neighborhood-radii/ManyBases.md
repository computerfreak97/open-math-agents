# Simultaneous high carries in any fixed finite set of prime bases

Let F be a fixed positive-leading integral polynomial of degree d≥1. Sample t uniformly from one class modulo A in [U,U+H]⊂[T,2T]. Put X=T^d, L=log X. Suppose A≤T^ε for some fixed ε<γ/4 and log(T/H)=o(√L). Fix a finite set P of primes, fixed w,b≥1, γ=1/(2b+1), and real numbers s_p. For each p put r_p=log_p X and h_p=⌊γr_p+s_p√r_p⌋. The probability that every one of the radii p^h_p passes its own prime tends to

    ∏_{p∈P} Φ(−(b+1/2)s_p/(σ_p√(1−γ))).

Here passing requires v_p(binomial(2u,u))≥b v_p(u(u−1)…(u−w+1)) at every integer |u−F(t)|≤p^h_p. The variances are σ₂²=1/4 and σ_p²=(p+1)/(4(p−1)) for odd p. At the common critical radius X^γ this gives exactly 2^(−|P|). Fixed multiplicative changes to any radius give the same limit. All limits are uniform over the indicated sequences of intervals, moduli and classes.

The proof has two transfers. First compare every discrete moment to the corresponding continuous moment, even if a sum of several reciprocal prime powers is exceptionally close to zero. On the continuous interval, a martingale decomposition requires separation of only *two* frequencies at a time. We use Steiner's two-frequency corollary of Baker and his Hua–Vinogradov estimate for polynomial sums. The use of separated blocks and dyadic conditional expectations follows the method for lacunary sums. The result here concerns weak Gaussian limits for upper carry counts and the resulting radii. [Steiner, Lemmas 4–5](https://www.irif.fr/~steiner/joint.pdf), [Aistleitner–Berkes, Probability and metric discrepancy theory](https://www.finanz.math.tugraz.at/~aistleitner/Publications/Aistleitner_Berkes_Prag_einges_V.pdf)

## Discrete to continuous moments

Write g(x)=1[{x}≥1/2]−1/2. Retain levels h_p<j≤(L−D)/log p with D=2d log(T/H)+L^(1/3). This discards o(√L) levels at each top. Every retained modulus p^j is between X^(γ/2) and X exp(−D) for all sufficiently large T.

For every fixed k,M, and every k-tuple of retained levels with bases in P, the empirical average of the product of their g(F(t)/p^j) differs by O(L^(−M)) from its continuous average for uniform real t on the same interval. To see this, use a bounded Fejér convolution of degree Q=L^C separately at each cut. Against a uniform real phase, its absolute error is O(log Q/Q) by the first absolute moment of the Fejér kernel. Against any distribution of interval discrepancy Δ the error is O(log Q/Q+Δ): the total variation of the absolute error is bounded by the sum of those of g and its positive convolution. One-level discrepancy is O(L^(−M')) for arbitrary fixed M' on both samples. Indeed, for a frequency 1≤a≤L^E its continuous integral is O((T/H)p^j/(a X))=O(exp(−D)T/H) by monotone first derivative. On the integer progression apply Steiner's Lemma 5 to leading coefficient lc(F)A^d a/p^j and length V≍H/A. Its absolute value is at most L^E X^(−γ/2+ε) and its product with V^d is ≫exp(D)(H/T)^d. The geometric-sum bound works for d=1. Erdős–Turán yields the asserted discrepancy, taking E large. All these bounds are uniform in the tuple.

The product's Fourier phase is αF(t), where α is a signed sum of at most k fractions with |numerator|≤Q and denominator a retained modulus. In particular |α|≪kQ X^(−γ/2). If |α|X≤T^(1/4), elementary comparison of the sum with the Riemann integral gives an error

    O(A/H + A |α|X/T) = O(T^(−c)).

This uses the derivative bound |F'|≪X/T, handles every near-cancellation and includes the exactly zero phases. If |α|X>T^(1/4), the continuous average is O(T/(H|α|X)) and tends to zero as a negative power of T. On the progression the leading coefficient β=lc(F)A^d α has |β|≤L^(−E') for arbitrarily large fixed E', while V^d |β|≫T^(1/4)(H/T)^d. Apply Lemma 5 at any fixed logarithmic saving, or the geometric sum in degree one. The Fourier coefficient mass is O_k((log Q)^k), so these estimates survive summation. Taking C,M',E large proves the product comparison. There are O_k(L^k) possible tuples, hence every fixed normalized joint moment agrees up to o(1) with the continuous model.

## The continuous multibase central limit

Write m₀=F(U), W=F(U+H)−F(U)≍XH/T, x=(F(t)−m₀)/W. First take x uniform on [0,1]. The frequency at (p,j) is λ=W/p^j and the phase is m₀/p^j. Every log λ lies between L^(1/3)−O(1) and O(L). Fix real weights c_p and consider the sum of c_p g over the retained levels, with normalization √L.

Partition the log-frequency interval into blocks of length B=L^(1/3) separated by gaps of length G=(log L)^4. Partial first and last blocks may be included or discarded. At most O(LG/B+B)=o(L) terms lie in discarded intervals, since within each fixed base the log spacing is log p. The discarded centered sum divided by √L tends to zero in L². Indeed, for one base on a continuous full period modulo its largest retained p^j, the half indicators in increasing j form a stationary Markov chain. The smallest fractional part is uniform and the subsequent overlying digits are independent and uniform. Its variance is 1/4 and the correlation at separation k is p^(−k) for odd p, zero for p=2 and k>0. On a continuous interval of length W the total variation error for that residue is O(p^j/W)=O(exp(−L^(1/3))). Thus the variance of a sum over any m selected levels of one base is O(m)+O(L² exp(−L^(1/3))). The triangle inequality across the fixed number of bases suffices.

Replace the cuts by centered Fejér convolutions f of degree Q=L^6 in this continuous step. Since the Fourier coefficients of g are O(1/(1+|h|)), the full-period L² error is O(Q^(−1/2)); on the working interval it is O(Q^(−1/2)+exp(−cL^(1/3))) uniformly in each cut. The normalized sum of all such errors is o(1). The trigonometric polynomial has zero constant term, sup norm ≤1 and Fourier coefficient mass O(log Q).

Let S_i be the smoothed weighted sum in the i-th nonempty block in order of increasing frequencies. It has O(B) terms. Write λ_i for its largest frequency. Take the dyadic partition F_i into cells with length between exp(−G/2)/(2λ_i) and exp(−G/2)/λ_i, and F₀ trivial. The partitions refine successively. The derivative bound on f implies

    ||S_i − E(S_i | F_i)||∞ ≪ B Q² exp(−G/2).

The smallest frequency of a new block is at least exp(G) times the largest in its predecessor. Integrating each nonconstant Fourier term on the previous cells therefore gives ||E(S_i|F_{i−1})||∞≪B log Q exp(−G/2). For the first block we may use its absolute lower bound exp(L^(1/3)−O(1)). Thus the differences Z_i=E(S_i|F_i)−E(S_i|F_{i−1}) form a martingale difference array and approximate S_i uniformly, with error O(L^(−M)) for every fixed M.

The same averaging applies to S_i² after subtracting its zero-frequency constant q_i. Two harmonics from a single base give a nonzero frequency of size at least the smaller of their two λ's unless they cancel. For distinct p,q the frequency W(h/p^j+h'/q^k) cannot vanish for nonzero |h|,|h'|≤Q, since p^j,q^k>Q are coprime. By Steiner's Lemma 4 its absolute size is at least the smaller λ times exp(−C_{p,q}(log L)^2); the bound uses j,k=O(L) and |h|,|h'|≤L^6. The conventional logarithms in the bound can all be replaced by log(2+|·|). There are finitely many base pairs. Every such nonzero frequency completes at least exp(G/3) oscillations per previous cell. Since the Fourier mass in S_i² is O(B²(log Q)^2),

    E(Z_i² | F_{i−1}) = q_i + O(L^(−M))

uniformly for every fixed M. This is the step that uses only a two-term separation theorem.

The zero-frequency constant has no mixed-base terms. For each base it is the full-period second moment of the corresponding smoothed sum. On replacing f by g the error is O(B² Q^(−1/2)). Each base contributes a contiguous segment of r levels, possibly empty. The chain covariance gives variance σ_p²r+O_p(1), including the bounded two ends. The phases m₀/p^j do not change a full-period moment. Consequently q_i=O(B) and

    Σ_i q_i/L → Σ_{p∈P} c_p² σ_p² (1−γ)/log p.

Since ||Z_i||∞=O(B)=o(√L), the martingale central limit theorem now gives the corresponding centered Gaussian after division by √L. Equivalently, expand the conditional characteristic function to second order. The sum of the expected absolute third-order remainders is O((B/√L)Σ_i E Z_i²/L)=o(1); the second moments have the deterministic approximations above, giving the limiting Gaussian characteristic function by telescoping. Cramér–Wold proves the independent Gaussian vector.

Uniform real t pushes forward to a density W/(H F'(t)) on x. This density and its Lipschitz constant are bounded uniformly, since F'≍X/T and F''≪X/T². On each cell of any fixed coarse dyadic partition the preceding proof is unchanged: use that partition for F₀ and restrict to its cell; the first-block frequency still diverges, and one-base residue discrepancy changes by a fixed factor only. Approximation of the density by coarse step functions transfers the same weak limit.

Finally the normalized high sums in this continuous image have bounded absolute moments of every fixed order. For one base use its single complete top word and the exponentially small discrepancy term, multiplied by at most O_k(L^k). The two-state chain has Gaussian-scale tails by its bounded-difference exposure martingale: changing the next state changes the conditional mean of the entire future by at most Σ_{j≥0}p^(−j)≤2. The binary chain has independent digits. The uniformly bounded image density and Hölder's inequality therefore give uniform integrability of all mixed moments. They converge to the Gaussian moments. By the discrete-to-continuous comparison, the discrete normalized vector has those same limiting moments, which determine its distribution.

The upper/lower comparisons with actual radius failure use a level shift O_p(log L), with exceptional probability o(1), as proved for each single prime in [the two-base computation](CriticalBases.md). Apply them to the finite set P together. Each marginal Gaussian has a continuous distribution, so the resulting rectangle probabilities give the formula at the start. The dependence of the constants on fixed P allows the iterated prime-cutoff law in [PrimeCutoff.md](PrimeCutoff.md).
