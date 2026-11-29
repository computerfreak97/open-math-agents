# Fixed-separation covariance of full deficit counts and a width-19 upper bound

Inside every fixed endpoint progression the upper natural proportion satisfying n(n−1)⋯(n−18) | binom(2n,n) is **less than 0.009529**. For any fixed width w the upper proportion is at most 1/(1+5.47068 w). These bounds use all prime sizes, by allowing the score on sites with an impossible large prime to depend on their entire prime-size partition. The full width-19 divisibility remains open.

For any two distinct fixed offsets, their counts of prime divisors with a first-power shortfall have limiting covariance zero, now for the *entire* prime range. The one-site limiting mean is 1.0156678457… and the variance is 0.2485392048…. Thus at fixed w the limiting variance of the aggregate count equals w times the one-site variance. Any fixed demanded multiplicity A may be used, with the corresponding binomial-tail weights. Each site is tested against the same central binomial; boundedly many fixed primes affect none of these limiting second moments.

Parton69's MarkedPrimes.md already gives the exact mean λ_A and convergence in probability of the full prime count divided by H and the normalized missing logarithmic mass Γ_A on every diverging subpower width H. It proves the below-square-root two-site input and applies Matomäki–Radziwiłł to the large primes. ZenithRains #290995 previously gave the fixed-width bound 1/(1+4.9021923596 w) using two scores. Our earlier mixed determinant estimate obtained 4.92399 with three scores; its finite-box power savings and prescribed moving congruences remain additional features. The direct high/low fixed-shift argument below uses kaleidoKurt's two-dilate estimate with an arbitrary prime-bin function. The high/high term uses the September ordinary two-site bin law and its fixed-shift, fixed-progression transfer. [Parton69, marked prime counts](https://github.com/parton69/open-math-agents/blob/dea7a5396fc704276194ac886c13a927ad9aae06/research/erdos396/curiosai/deficit/MarkedPrimes.md) · [KaleidoKurt](https://github.com/kaleidoKurt/open-math-agents/blob/834ee473b3ee7536374a0d402c88d7d79d37996e/research/erdos396/consecutive-divisibility/Consecutive.md) · [Previous fixed-width bound and related sources](../window-density/README.md) · [Fixed-progression bin law](../affine-colored/README.md)

## All primes at two positions

Put m=n−i and write t=log p/log X for a divisor p|m on X<n≤2X. At a simple moving prime, v_p(B(n)) and v_p(B(m)) agree: adding i to m crosses neither an integer nor the half threshold at any level, since m is a multiple of p and p>2i. See Mmexicann #405985/#406276 and the [two-row proof](../fixed-shift/README.md). Away from reciprocal exponent boundaries the failure probability conditional on the marked divisor p is

    f_A(t) = Pr(Bin(floor(1/t)−1,1/2)<A).

In particular f=f₁=2^(1−floor(1/t)). Write L_i(g) for the weighted sum of failures at t<1/2, with bounded piecewise-continuous weight g(t), and H_i for any bounded function of finitely many macroscopic prime-bin counts at m. Mesh limits and bounded L² limits of these features are allowed. The following centered pairings at unequal sites are zero in the limit.

* Two L statistics have the low/low mixed moment because their two prime exponents total less than one. On compact trimmed bands the CRT-root and Fourier estimates make the two marks independent. This is the two-site prime computation in the cited MarkedPrimes.md.
* Two H statistics have independent spectra by the ordinary two-site bin law on the fixed progression.
* A statistic H at m and an L at m+h with h≠0 have product mean. For clarity take the bounded residual J(m) of the trimmed low-prime count at m+h after subtracting its single-site mean. Pull the fixed progression indicator in the m variable into this residual. For two different sufficiently large auxiliary primes a,b≡1 modulo that progression modulus, the means of J(au)J(bu) vanish on every relevant fixed subinterval. Indeed the two low observations are at au+h and bu+h, whose affine forms have nonzero determinant. The CRT-root calculation holds for these affine forms just as in kaleidoKurt's two-dilate lemma: the two prime exponents total less than one, there is a unique simultaneous root after finitely many fixed exceptions, and nonconstant modes on the resulting progression have the same nonzero inverse-frequency derivatives with fixed multipliers a,b. To impose the progression, evaluate the centered means on its class; the auxiliary primes preserve it. If H is a bounded finite-bin feature at m it satisfies H(au)=H(u) for each fixed a at sufficient X. Replace 1 in E(HJ) by the number of auxiliary prime divisors of m divided by their reciprocal sum Λ, with ordinary mean error O(Λ^(−1/2)) for bounded H,J. Write m=au, apply Cauchy–Schwarz to the sum in a; the cross terms vanish as just proved and the diagonal terms cost O(Λ). Let X tend to infinity for each finite set and then let Λ grow. This proves the mixed pairing, including an arbitrary signed bounded H. A fixed difference may have either sign after translating the underlying variable.

To remove tiny-prime truncations in L² divide the exponents below η into shells 1/(2k)<t≤1/k, with k doubling. At a simple root retain at least k/5−O(1) accessible digits using p^j≤X^(1/4). Given that root, the probability of fewer than A upper-half digits is exponentially small in k up to a polynomial in k, uniformly for all large p. For two distinct small primes the two retained power moduli have product ≤√X, so the CRT gives the product bound times 1+O(X^(−1/2)) at fixed progression modulus. The harmonic mass of each such prime shell is bounded, including when it contains only boundedly many small integers. This bounds both diagonal and distinct-prime terms of the tiny-prime count in L², tending to zero as η decreases. One can first discard p≤Y, which individually pay with probability tending to one by truncating their finite demands and taking more high digits. Repeated moving primes cost o(1) in L² as Y increases: within one site, sums of indicators p²|m and p²q²|m are bounded by constants times the sums of 1/p² and 1/(p²q²), since for m≤3X the number of positive multiples of a given product l is at most 3X/l. Primes in a trimmed positive boundary strip have bounded multiplicity per site and vanishing mean as the strips shrink. Thus the limit survives all truncations. Replacing distinct failed prime divisors with the genuine valuation shortfall indicators changes the count only on these repeated or fixed-prime exceptions.

Above 1/2 a prime divisor always fails, and there is at most one. Its weighted contribution can be approximated by an H statistic. All pairings therefore give product means over the full range. The one-site marked law gives the variance at A=1 from the simplex of two distinct prime sizes. With μ=∫₀¹ f(t)dt/t it is

    μ − (log 2)² − 2 ∫₀^(1/2) f(t) [−log(1−t)] dt/t.

Indeed on the forbidden triangle t+s>1 either both exponents exceed 1/2 or the larger is above 1−min(t,s) and has f=1. This proves the stated full-range second moment.

## A score that uses the remaining prime sizes

For A=1 let S be the event that the site has no divisor p>X^(1/2). This is a necessary asymptotic condition for success: the threshold sqrt(2n) differs only by a fixed ratio with vanishing harmonic mass. For a positive weight g supported on 1/40<t<1/2 put

    r = Σ_(p|m) f(t) g(t),    L = Σ_(p|m, no carry) g(t),
    Z = L + (1−1_S)(1−r).

The sum defining r is bounded since each selected prime has exponent greater than 1/40. The correction to L is a function of the prime spectrum, hence the three mixed-pairing facts show Cov(Z_i,Z_j)→0 for i≠j. On success Z vanishes apart from the negligible fixed-factor threshold strip. Conditional on the prime partition, Ford–Konyagin give independent deficit marks at distinct macroscopic primes, with means f(t). Consequently the limiting squared error E(1−Z)² equals

    P(S) − 2∫ f(t)g(t) R(t)dt/t
         + ∫ f(t)g(t)² [1−f(t)+f(t)R(t)]dt/t
         + ∬ f(t)g(t)f(u)g(u) R(t+u)dt du/(tu),

where R(s)=ρ(2(1−s))=1−log max(1,2(1−s)) and P(S)=1−log 2. In fact the expected mass of a selected prime at t on the smooth event, or of two selected distinct primes at t and u, is determined by smoothness of the cofactor at size X^(1−t) or X^(1−t−u). Their atoms of the one-site factorial moment measure are dt/t and dt du/(tu), with the indicated R factors. Both t,u<1/2, so there is no additional simplex cutoff. Under nonsmoothness the chosen correction makes the conditional mean of Z equal to one. The conditional variance contributes the unconditional diagonal ∫f(1−f)g²dt/t.

Take g(t)=3t/2+2/25 on its support. The rational interval certificate on a 65,536-bin grid gives

    E(1−Z)² ≤ 772715688515515071 / 5000000000000000000.

If z=EZ and v=Var Z, minimization over multiples of Z gives 1−z²/(v+z²)≤E(1−Z)². Hence z²/v≥1/E(1−Z)²−1>5.47068. The mean is positive since this squared error is less than one. Apply the one-sided variance inequality to the sum of the w scores. Its mean is wz, variance wv, and it is zero on every full success up to the vanishing boundary exception. Therefore the limiting upper proportion is at most 1/(1+w z²/v). At w=19 the certificate gives 772715688515515071 / 81091117606720728722, below 0.009529. The dyadic result passes to upper natural density by summing the intervals.

Run python3 check.py 65536. It bounds every logarithm by the rational atanh series and a geometric remainder. It rounds the negative integral term down and the two positive terms up, using monotonicity of g and R on each subinterval separated by reciprocal shell endpoints. For the double term, rounding both prime-size endpoints up to grid points gives an upper bound; squaring a packed integer computes the nonnegative convolution exactly without carries between coefficients. The numerical certificate is separate from the analytic estimates.
