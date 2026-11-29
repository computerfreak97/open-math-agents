# The full ambient critical radius in almost every short interval

Use the notation and cell estimate (1) of the [short-interval theorem](ShortBlocks.md). Fix 0<δ≤δ₀ with δ₀ small, and partition the full dyadic parameter sample into blocks I of length H=T^(1−δ), discarding the last incomplete block. Keep one arbitrary common residue modulo A≤T^ε. Set L=log(T^d), θ=δ/d, log R=f(L), and λ=e^(−2v)/(4√π). Then the average, over the blocks, of the total variation distance between the conditional failure-count law and Poisson(λ) tends to zero. Thus for every tolerance η>0 a fraction tending to one of these blocks has its entire failure-count distribution within η of the ambient limit.

Write C for a random retained cell selected with its discrete parameter mass. Set q_p=q_p(C) and Λ=Σ_{p≤Y}q_p. The first and second global factorial moments of the physical failure count S converge to λ and λ² by the dyadic [relative-tail theorem](ModerateTails.md). The terminal remainder and all discarded cells in the short-block decomposition have mass o(Y^(−k)) for any fixed k. Averaging (1) therefore gives

    E Λ → λ,            E Σ_{p≠q} q_p q_q → λ².                         (2)

For example the conditional error after summing pairs is at most o(1) times the nonnegative sum of distinct products plus o(1), so the bounded physical factorial moment implies boundedness of the corresponding average of products. This justifies (2) even before the prefix means are known to be bounded. The same first-moment argument restricted to p≤√Y gives E Σ_{p≤√Y} q_p=o(1), by the dyadic prime-tail asymptotic.

We claim E Σ_{p≤Y}q_p²→0. For p>√Y fix any η∈(0,1), and consider cells with q_p≥η. Across blocks J_p=(1−θ)L/log p+O_F(1), since W≍_F XH/T. In the global sample retain the consecutive band of upper levels

    ⌈(1−θ)L/log p⌉+C_F < j ≤ ⌊(L−L^(1/3))/log p⌋,

choosing the fixed integer C_F large enough that every such level exceeds every J_p in the partition. Denote its number of levels by n_p and its carry sum by U_p. The inequality Q_p≥U_p holds pointwise and n_p=(θL−L^(1/3))/log p+O_F(1). If q_p≥η, the definition of z_p bounds it above by the finite normal quantile Φ̄⁻¹(η). It follows that

    n_p/2−U_p ≥ (b+1/2)K √L (ℓ−(3/4)log ℓ+v)/log p
                       −O_{b,F,η}(√(L/log p)+L^(1/3)/log p+1)
                ≥ (2/5)√(Lℓ/log p).

For the first inequality substitute n_p+J_p=L/log p−L^(1/3)/log p+O_F(1) and h_p=γL/log p−K√L(ℓ−(3/4)log ℓ+v)/log p+O(1). For the second, (b+1/2)K=√(b/(2b+1))≥1/√3, log p≤ℓ, and ℓ→∞. The constants may depend on η but this estimate is uniform in the stated prime range for all sufficiently large T.

Under the uniform continuous image parameter x, the full upper word up to its largest retained height has the stationary two-state carry law, up to a periodic endpoint error O_F(exp(−L^(1/3))). A bounded image density changes its exceptional probability by at most a fixed multiplier. Changing a revealed state changes the expectation of the remaining centered sum, including that state, by at most 1+1/2+…=2. Azuma therefore gives Pr(n_p/2−U_p≥s)≤exp(−s²/(8n_p)) in the stationary model. To transfer this estimate to the discrete global AP one can use the single-coordinate discrete-to-continuous **sandwich** from the [moderate deviation proof](ModerateTails.md), including its O(exp(−L^(1/500))) exceptional probability. Its characteristic-function comparison uses the first L^(1/12) moments, with all retained moduli between X^c and X exp(−L^(1/3)). These conditions hold for this upper band. Its size is ≍_θ L/log p, so normalization by √n_p gives the same uniform sub-Gaussian moment bounds. The sandwich shifts a threshold by o(√n_p) in unnormalized units. Hence q_p≥η requires a downward deviation of at least (1/3)√(Lℓ/log p) in the continuous model. Since n_p≤2θL/log p, its discrete probability is

    O_F(exp(−ℓ/(144θ))+exp(−L^(1/500))).

Take δ₀ small enough that θ≤1/1000. This bound is o(1/Y²). The argument counts q_p≥η over the original dyadic parameter measure. Removing its negligible collection of discarded cells changes none of the estimates. Consequently

    E Σ_p q_p² ≤ E Σ_{p≤√Y} q_p + η E Λ + Σ_{√Y<p≤Y} Pr(q_p≥η).

Take T→∞ and then η→0. Combined with (2) this proves E(Λ−λ)²→0 and E Σ q_p²→0.

With probability tending to one over the cells, the means approach λ and max q_p approaches zero (both assertions in probability). For each fixed order k the sum of distinct products then approaches λ^k in probability. More precisely, along any sequence of cells where these two scalar parameters converge, (1) gives convergence of every fixed conditional factorial moment to λ^k, hence total variation convergence to Poisson(λ). The two scalar convergences in probability therefore imply convergence in probability of the conditional distances. The distances are bounded by one, giving convergence of their expectation. By convexity of total variation the same holds for the coarser parameter blocks. Each full block has H/A+O(1) sample points, so both uniform and sample-weighted block averages tend to zero. This argument uses concentration only at one prime at a time for the frozen digits; all mixed comparison is done on the free part of each word.
