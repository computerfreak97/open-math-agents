# A sharp cutoff for absorbing every divisor-indexed input window

Let H be any nonempty finite set of distinct integer offsets, b,w≥1 fixed, and X≤n<2X. At n attach all complete input windows at the small **divisors**, including composite divisors, of each row n−h:

    D_y(n) = ∏_{h∈H} ∏_{v | n−h, w≤v≤y} W_w(v)^b,
    W_w(v) = v(v−1)…(v−w+1).

Each divisor is included once per row. Let V(n) be any fixed product of positive powers of integer translates of n, or 1. Define success by gcd(V(n),B(n))·D_y(n) | B(n). This retains every already-paid output divisor drawn from V, including shared primary factors.

With α*=1/(1+log 2), the limiting success probability is 1 at y=exp((log X)^α) for 0<α<α*, and 0 for α>α*. In the transition write L=log log X and

    log log y = α* L + z√L + o(√L).

For every real z the limiting success probability is

    Φ(−(1+log 2)z / ((log 2)√α*))^|H|,

where Φ is the standard normal distribution function. In particular the central limit at exact critical scaling is 2^(−|H|), or 1/524288 for all nineteen distinct rows. The upper side already fails with V=1. The cutoff and transition are unchanged on each fixed arithmetic progression, with probability measured there. All logarithms are natural.

The [prime-input theorem](README.md) pays every prime input through an arbitrary subpower cutoff. Including every composite divisor makes one prime recur in many windows, producing this different cutoff. The Gaussian law itself uses the ordinary Erdős–Kac moment method. [Erdős–Kac](https://combinatorica.hu/~p_erdos/1940-12.pdf) · [Granville–Soundararajan, sieve moments](https://arxiv.org/abs/math/0606039)

## Logarithmic divisor counts

Write T=log X, ℓ=log log y, and ω_h for the number of distinct p≤y dividing n−h. Work first with ℓ/L→α∈(0,1); this includes the entire transition. Uniformly over the fixed rows,

    log τ((n−h)_y) = (log 2)ω_h + O_P(1),

where (n−h)_y is its y-smooth part and τ counts divisors. Indeed the excess over (log 2)ω_h is at most (log 2)Σ_{p≤y}(v_p(n−h)−1)_+, whose mean is bounded using Σ_p Σ_{e≥2}p^(−e)<∞ and O(y log X/X) rounding error. Here O_P(1) denotes a bounded-in-probability quantity.

The vector (ω_h−ℓ)/√ℓ converges to independent standard normal variables. To see this, at every prime p assign the vector of residue hits to H using a single uniform residue modulo p. Take these vectors independently over primes. Each fixed joint moment of the actual counts differs from the model by O_r(y^r(1+ℓ)^r/X) for moments of order r, also after centering. This follows by counting the allowed simultaneous residue class modulo each product of distinct primes, with zero for incompatible requirements at a common prime. In the model each coordinate has mean ℓ+O(1) and variance ℓ+O(1). Distinct coordinates have bounded covariance since they use different residues apart from the finitely many primes dividing their difference. The joint cumulants of every fixed order ≥3 are O_r(ℓ) before normalization, by independence over p and the O_r(1/p) local cumulants. This gives the independent Gaussian moments. For a fixed progression, omit the finitely many primes dividing its modulus at O(1) cost and use the same Chinese remainder count. The elementary probability estimates below also restrict to a fixed progression, since each discarded set has ordinary density zero.

Put M=max_h ((log 2)ω_h+ℓ−L) and b_L=L^(1/3). We show that success agrees with M≤0 outside a set of probability tending to zero. In the transition the joint normal limit gives Pr(|M|≤b_L)→0. Away from it this follows already from the law of large numbers.

## When M≤−b_L

The logarithm of D_y is at most bw(log y)Σ_h τ((n−h)_y), hence is o(T) on this event outside a vanishing exceptional set. We can retain V and pay this additional demand if the primes of D_y have substantial carry supply. For all q≤y simultaneously we also have v_q(V)log q≤T/48 with probability 1−o(1): a violation would require a prime power exceeding X^c in one fixed row for a constant c>0 depending on V, and summing the first such power over q≤y costs O_V(y(X^(−c)+X⁻¹)).

For a fixed w≤v≤y, h∈H and q|W_w(v), condition on v|n−h, of probability ≤2/v. Put e=v_q(v). Above its e fixed bottom digits, floor(n/q^e) is an affine function of the progression parameter with unit slope modulo q, even when q divides v. Thus J=floor(T/(2log q)) digits there are uniform up to total variation O(y/√X). High digits ≥ceil(q/2) force carries irrespective of the lower digits; their independent uniform probabilities are ≥1/3. The binomial bound gives supply ≥T/(12log q) at every such base outside conditional probability O(exp(−cT/log y)+y/√X), with an absolute c>0. Summing over v,h and q|W_w(v) introduces at most O_{H,w}((1+log y)²), using the weight 1/v. The resulting error is o(1) for ℓ/L bounded below 1. At each q|D_y these carries suffice for the sum of the D_y and V demands. At every other prime the retained gcd divides B(n) already.

## When M≥b_L

Let g=L^(1/8) and define z_j by log log z_j=ℓ−jg, j=1,2,3. With probability 1−o(1) the following facts hold for every h:

* Some prime q between z₂ and z₁ divides n−h. The mean count is g+o(1) and the variance is O(g), by two-prime residue counting.
* The loss ω_h−ω_{≤z₃}(n−h) is o_P(b_L), since its mean is 3g+O(1).
* The product of the distinct primes r≤z₃ dividing n−h is ≤exp((log y)/3). Its mean logarithm is ≤log z₃+O(1)=o(log y).

Choose a maximizing h and one of its q. Every product d of a subset of the distinct small r gives a different divisor qd≤y of n−h, because log q≤e^(−g)log y. These inputs eventually exceed w. In each input window W_w(qd) the first term consumes at least one q. Thus the q-demand is at least 2^{ω_{≤z₃}(n−h)}. The total number of base-q digits in n bounds all carries by T/log q+O(1), whose logarithm is ≤L−ℓ+2g+O(1). The logarithm of the demand exceeds this bound when M≥b_L, outside a vanishing exceptional set. This proves failure.

The joint normal limit for M now gives the displayed formula and both off-critical conclusions. Larger cutoffs beyond the subpower range follow by monotonicity. In particular all earlier ordinary lower density results for 19 true output rows retain their bounds when the complete input windows of **every divisor** through exp((log X)^0.59) are appended, with the entire product tested at one binomial coefficient. This does not pay the unchecked unrestricted output rows. [Numerical and exact divisor checks](check_divisors.py)

On [fixed polynomial families](Polynomial.md) the transition reflects all irreducible factors of each row, with explicit thresholds on the three quartics where five output positions already pay.

The deterministic capacity obstruction now has a [Lean proof](DivisorObstruction.lean). If p is prime, 1≤w≤p, pm divides a positive source row and pm≤y, each divisor d of m contributes p at the distinct input pd. Therefore the entire input product is impossible once the number of divisors of m exceeds floor(log_p(2n)). The theorem uses Mathlib's factorization bound for the central binomial coefficient. The distribution estimates above are paper arguments. [Lean axiom report](lean.log)
