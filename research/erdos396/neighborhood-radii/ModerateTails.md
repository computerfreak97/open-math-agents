# Relative joint tails and larger simultaneous prime cutoffs

Use the same integer polynomial F, modulus A, interval H, L=log X and η>0 as in the [simultaneous neighborhood theorem](Simultaneous.md). Its Poisson law and marked law in fact hold whenever **Y→∞ and log Y=L^o(1)**, meaning that log Y≤L^ε eventually for every ε>0. This includes every fixed power of log X and even Y=exp(exp(√log log X)). The critical logarithmic correction, the constant 1/(4√π), and the two zero/one sides are unchanged. This extends the earlier theorem from Y=L^o(1).

There is a quantitative finite-order consequence farther out. With η≥1/100, all joint factorial moments through order ten have their critical Poisson limits for **Y=exp((log X)^(1/100000))**. In particular the two Bonferroni bounds at v=0 still differ by less than 8.6·10^(−16). The a<3/4 and a>3/4 zero/one conclusions hold for that cutoff too. The ten moments alone leave the full limit at this fixed positive exponent open.

The additional input is a relative estimate for simultaneous moderate deviations at any fixed k moving prime bases. This avoids summing an absolute rectangle error over exp(k log Y) prime tuples. The proof uses an exponential change of measure on the continuous block martingale in the [quantitative finite-dimensional proof](Simultaneous.md).

## Transferring rare rectangles to continuous parameters

Write ℓ=log Y, assume ℓ=L^o(1), and let p₁,…,p_k be arbitrary distinct primes ≤Y. Use the same normalized centered high cuts as in Simultaneous.md, with signs reversed for a lower-tail event if needed. Every variance normalization is ≫√(L/(1+ℓ)). The threshold for failure is nonnegative for sufficiently large T and has absolute value O(1+ℓ); all constants may depend on the fixed parameters and k. No lower bound on an individual prime is required. The argument also works when ℓ≤L^(1/100000) with the explicit restrictions at the end.

The characteristic function of the discrete high-cut vector still differs from its continuous-t counterpart by O_k(exp(−c L^(1/12))) for ||ξ||∞≤L^(1/100). In the [moment proof](Simultaneous.md) nothing requires p≤L beyond the normalization, number of levels, and size of the bottom prime power. There are ≤C_k L levels, all normalizations exceed an absolute constant and h_p log p=γL+O(√L(1+ℓ)+ℓ). The uniform one-base moments remain sub-Gaussian: each full word has O(L/log p) levels with exactly that order of variance normalization, and its discrepancy times the n-th power of its norm stays exponentially small. Thus the same even n≤L^(1/12), Fejér cutoff exp(L^(1/5)), and characteristic-function comparison apply.

Smooth both vectors with independent Gaussian noise of standard deviation L^(−1/400) in every coordinate. Fourier inversion through ||ξ||∞≤L^(1/100) gives uniform density difference O_k(exp(−L^(1/100))) for large T: the characteristic difference inside the cube is exponentially small, and the two Gaussian Fourier tails outside are O_k(exp(−c L^(3/200))). The unsmoothed vectors have support in [−C_k L,C_k L]^k. Integrate over twice that cube, paying a negligible Gaussian tail. With probability 1−O_k(exp(−cL^(1/400))) the noise magnitude in every coordinate is at most L^(−1/800). Consequently each discrete rectangle is sandwiched by the corresponding continuous rectangles expanded or contracted by 2L^(−1/800), with absolute exceptional probability O_k(exp(−L^(1/500))). This speed, much stronger than polynomial in L, is needed for small marginal probabilities.

## Rare-event control of the block replacements

Work in the linearized continuous image interval and condition first on one cell of mesh comparable to L^(−2). The original continuous-t density there is positive with uniform upper and lower bounds and bounded derivative. Replacing it by its cell average costs a **relative** factor 1+O(L^(−2)). Thus it suffices to prove the same relative estimate uniformly for every such cell.

Keep block length B=L^(1/4) and gap G=L^(1/20). At each base the number m of discarded levels is O(L^(4/5)+L^(1/4)). On a uniform complete top word the selected states at these levels are a stationary Markov chain with transition contractions at most 1/2 between successive selected states, even for irregular gaps. Exposure of one such state changes the conditional mean of their remaining sum, including that state, by at most 1+1/2+⋯=2. Azuma therefore bounds the chance of a normalized centered gap larger than L^(−1/50) by O(exp(−c L^(24/25)/(m log p))). This is O(exp(−L^(1/10))) in all stated ranges. The full-period discrepancy on each coarse cell costs O(exp(−cL^(1/3))). Union over the fixed k bases.

In this continuous step smooth each cut to degree Q=⌈exp(L^(1/50))⌉. Its mean absolute approximation error on a coarse cell is O(log Q/Q+exp(−cL^(1/3))). Summing and applying Markov, the normalized smoothed vector differs by at most L^(−1/50) outside O_k(exp(−L^(1/60))). Its supremum and Fourier mass obey the same bounds 1 and O(log Q) per cut. Matveev's two-frequency separation now has loss

    O(log(2p)log(2q) log(2L) log(2Q)) = O((1+ℓ)² L^(1/50) log L)

in the logarithm. This is o(G) also at ℓ≤L^(1/100000). The mesh replacement error O_k(B Q² exp(−G/2)) is exponentially small as well. The vector of retained centered cuts on the cell can thus be replaced by the sum of block martingale differences Z_i with coordinate error O_k(L^(−1/50)), outside an event of probability O_k(exp(−L^(1/60))). [Steiner, Lemmas 4–5](https://www.irif.fr/~steiner/joint.pdf) · [Matveev](https://www.mathnet.ru/eng/im314)

The variables Z_i have zero conditional means. With respect to the previous cell partition their covariance matrices differ entrywise by O_k(exp(−G/4)) from deterministic positive semidefinite matrices V_i. One may take the Fourier constant-term matrices of the smoothed blocks. They are positive semidefinite since each real linear combination has nonnegative full long-time mean square. The gap estimate for variances, the smoothing error and the within-word geometric covariance give, in operator norm,

    V=Σ_i V_i=I+O_k(L^(−1/6)),   Σ_i tr V_i=O_k(1),
    ||Z_i||≤M=O_k(B√((1+ℓ)/L)),   ||V_i||≤M²+O_k(exp(−G/4)).

In the gap fraction the extra factor log p is ≤ℓ; in the top and bottom changes the numerator is O(D+√L(1+ℓ)+ℓ), with D=2d log(T/H)+L^(1/3). These bounds retain the exponent 1/6 in both stated ranges. There are O(L) blocks.

## Exponential change of measure

Write S=Σ Z_i, let z∈[0,C(1+ℓ)]^k be the proposed upper-tail threshold, and tilt the path step by step with density

    D_* = ∏_i exp(z·Z_i) / E_{i−1} exp(z·Z_i).

It has mean one by successive conditioning. For complex w with ||w||≤C_k(L^(1/100)+1+ℓ), Taylor expansion and the conditional covariance give

    log E_{i−1} exp(w·Z_i)
        = wᵀ V_i w/2
          + O_k((||w||³M+||w||⁴M²) tr V_i
                +(1+||w||)^4 exp(−G/5)).

Here ||w||M=o(1). The conditional cubic remainder is bounded by C||w||³M E_{i−1}||Z_i||²; the squared quadratic term in the logarithm is bounded by C||w||⁴(M²+exp(−G/4))(tr V_i+O_k(exp(−G/4))). Thus upon summation the expansion has deterministic uniform error O_k((||w||³+||w||⁴)(M+M²)+L exp(−G/6)), even though the denominators of D_* depend on the path. In particular

    log D_* = z·S − zᵀVz/2 + o(1)

uniformly over all paths.

Under the tilted law compare the characteristic function of S−Vz with N(0,V). Its i-th conditional characteristic factor is exp(−iξ·V_i z) times the quotient of the original exponential moments at z+iξ and z. The preceding expansion gives exp(−ξᵀV_iξ/2) up to the summable errors displayed there. Telescoping against these deterministic factors costs only their sum since the Gaussian factors have modulus at most one and the preceding random characteristics have modulus one. This proves characteristic error O_k(L^(−1/6)) on ||ξ||∞≤L^(1/100), in both ranges. Conditional exponential factors at z±e_j similarly show E_* exp(±(S−Vz)_j)=O_k(1) by iteration. The tilted marginal tails beyond C_k log L can therefore be made O_k(L^(−2)).

Using Gaussian smoothing as in [Simultaneous.md](Simultaneous.md), take r=min(1/200,1/(100k)). The uniform rectangle error of S−z against standard independent normals under the tilted law is O_k(L^(−c_k)) for any c_k<r/3. Indeed the Fourier estimate yields a density error O_k(L^(rk−1/6)) after smoothing; the logarithmic truncation costs only log powers in the rectangle volume. The total-variation distance of N((V−I)z,V) from N(0,I) is O_k((1+||z||)||V−I||), by integrating the derivative of its Gaussian density along the straight-line mean and covariance interpolation. This too is smaller than the claimed power.

The test function on the tilted vector is

    f_z(y) = exp(−Σ_j z_j y_j) 1[y_j≥0 for every j].

Its expectation can be expressed as an average of upper-bounded rectangles with all lower endpoints zero: for z_j>0 introduce independent exponential cutoffs of rates z_j and require 0≤y_j≤cutoff_j; use cutoff +∞ when z_j=0. The same absolute rectangle error therefore controls this expectation. For independent standard Gaussian coordinates its value is

    ∏_j exp(z_j²/2) Φ̄(z_j) ≍_k ∏_j (1+z_j)^(−1).

The absolute error is a relative o(1) for each fixed k if ℓ=L^o(1). For k≤10, ℓ≤L^(1/100000), the reciprocal product costs at most O_k(L^(k/100000)), and k/100000<1/3000≤r/3. Undoing D_* now gives

    Pr(S_j≥z_j for all j) = (1+o(1)) ∏_j Φ̄(z_j)

uniformly in the indicated z and prime tuples. The factor exp((zᵀVz−||z||²)/2) tends uniformly to one by the covariance estimate. Thresholds shifted by o(1/(1+ℓ)) give the same relative normal tails, by the Gaussian density-to-tail bound. For an O(L^(−c)) threshold shift that crosses zero one may tilt at the coordinatewise positive part, absorbing the shift into the tilted rectangle at the same error. In the neighborhood applications all z_p tend to infinity uniformly for p≤Y.

## Restoring the entire neighborhood

Use the upper and lower [block comparisons](CriticalBases.md) at h=⌊log_p R⌋ with k₀=⌈L^(1/50)/log p⌉+3. The exceptional arcs and incoming-carry corrections have probability O(exp(−cL^(1/50))) per prime by single-modulus discrepancy. The relative correction to the threshold in digit standard deviations is

    O_k((1+D/log p+k₀)√(log p/L)).

For ℓ=L^o(1) this is o(1/(1+ℓ)); the same holds in the explicit range when η≥1/100. The probability exceptions in the continuous and arithmetic sandwiches are smaller than any candidate product, since that product is at least exp(−C_k(1+ℓ)²) and the absolute transfer error is O_k(exp(−L^(1/500))). All other threshold shifts in the proof are o(1/(1+ℓ)). Thus the true prime-failure rectangles have the stated uniform relative product formula at every fixed set of primes. Different fixed radius marks are allowed in the same tuple.

Summing over tuples multiplies their independent moments by 1+o(1); there is no additive error per tuple left to sum. At a=3/4 the [prime-tail integral](PrimeCutoff.md) and the factorial-moment method therefore give the full Poisson and marked limits for ℓ=L^o(1). Categories given by differences of two radius events follow by finite inclusion-exclusion, with bounded total moments at the lowest radius mark. For a<3/4 the mean tends to zero. For a>3/4 the second moment comparison gives variance o(mean²)+O(mean), so the avoidance probability tends to zero. For the fixed positive power of L in ℓ these arguments apply up to total order ten. In particular the central five-row applications in Simultaneous.md hold at every cutoff in the full Poisson range. At the explicit larger cutoff their subtraction uses the same Bonferroni bounds, whose numerical error at v=1 or 3 is smaller than the slack in either central margin.
