# A power-length interval of fully tested small-prime windows around four complete rows

Write B(u)=binom(2u,u), W(u)=u(u−1)…(u−w+1), with w≥1 and b≥1 fixed integers. Say that a center m passes on radius R through Y if

    v_p(B(u)) ≥ b v_p(W(u)) for every integer |u−m|≤R and every prime p≤Y.

The product changes with u at every point of the interval. Set γ₀=1/(2b+1).

* If 0<γ<γ₀, a proportion tending to one of m in [X,2X] pass on radius X^γ through exp(c√log X), for some c>0 depending on w,b,γ.
* If γ₀<γ<1, a proportion tending to zero pass on that radius even at p=2.
* Both conclusions persist for m=F(t) with any fixed positive-leading nonconstant integer polynomial F, on every subinterval of [T,2T] of length ≥T^(1−ε), on **every prescribed** parameter class of modulus A≤T^ε. Here X=T^deg(F), and ε,c>0 can be chosen sufficiently small for F,w,b,γ. All proportions refer to the sampled parameters in the interval and class. X and m are comparable; a constant factor in the radius or prime cutoff exponent only requires a decrease of the strict margins.

In particular each of the [six four-row quadratic constructions](../growing-four/README.md) still has its stated positive proportion after requiring this entire neighborhood for b, every γ<γ₀ and w=19. The center still pays its four specified positions completely and its nineteen rows through the previously stated power cutoff. It absorbs any earlier W(n)^B in fully paid row 18 with the same polynomial-size and power-short interval guarantee. The extra condition pays all nineteen translated products at the indicated small primes. For the usual single-copy test, its critical power is exactly 1/3. Large-prime payment on the other fifteen rows at the center, and on the full translated windows, remains open.

csjune #373643 gives arbitrarily long blocks of actual endpoints passing a fixed finite cutoff, with periodic recurrence. ashebson #262750 and rodolfoquint #294484 give the exact low/high carry and valuation split; Andrewsmark8800 #353360–353381 and #404712–404750 treat a growing factorial width or prime band at one endpoint. The observable here is the length of the contiguous interval of successful endpoints for a fixed factorial width. The [other local results](ExactBlocks.md) include its exact one-base Gaussian limit and quantitative periodic examples. [Erdős 396 discussion](https://lefttosolve.com/p/Erdos396.erdos_396) · [Earlier fixed central divisor on an interval](../uniform-input/CommonInterval.md)

The [fixed-base theorem](ManyBases.md) gives independent Gaussian limits for high carries in every fixed set of prime bases on those long intervals. The [two-base method](CriticalBases.md) also proves zero success at the critical radius for every diverging cutoff. The [prime-cutoff calculation](PrimeCutoff.md) gives the iterated threshold including its Poisson boundary law, and an explicit sufficient bound when the two scales grow together.

The [simultaneous law](Simultaneous.md) lets the prime cutoff grow with the endpoint throughout the Poisson limit whenever log Y=o(log log X), on intervals with log(T/H)≤(log X)^(1/2−η). It also gives ten limiting factorial moments for Y=(log X)^(1/40000) and the near-critical joint neighborhood around five completely paid central rows.

A [relative joint-tail bound](ModerateTails.md) extends the full law to log Y=(log X)^o(1), including every fixed power of log X as a prime cutoff. Ten limiting factorial moments hold even at Y=exp((log X)^(1/100000)).

On [every power-short parameter interval](ShortBlocks.md) the image-length critical radius passes all bases on a fraction at least exp(−λ)−o(1), with individual upper digit counts giving the conditional Poisson means. On [almost every equal-length short interval](TypicalBlocks.md) the entire Poisson law holds at the larger ambient radius. At v=0 the first bound leaves more than 20.04% on the degree-twelve construction with complete incoming row 18.

## Uniform high digits on polynomial parameters

Use natural logs unless the base is indicated. Put d=deg F. Fix 0<α₀<α₁<1 and take ε>0 sufficiently small. For J with X^α₀≤p^J≤X^α₁ the fractional parts F(t)/p^J on each parameter sample above have interval discrepancy O(X^(−c₁)) for a fixed c₁>0. Indeed, write t=t₀+A v. The leading coefficient in the exponential sum at frequency l is l lc(F) A^d/p^J. For 1≤l≤X^a with a,ε small, its reduced denominator q is between X^(α₀/2) and X^α₁. The parameter length V is ≫T^(1−2ε), so q≤V^d X^(−c₂). Classical Weyl's inequality gives a power saving in V uniformly in all lower coefficients. For d=1 use complete denominator periods and the remainder bound q/V. Erdős–Turán gives the claimed discrepancy, also on translated sampling intervals. [Classical Weyl estimate in Heath-Brown, Introduction](https://arxiv.org/abs/1601.04493)

Here is the concentration consequence with its prime dependence explicit. Fix a small η>0. For an integer range j with X^α₀≤p^j≤X^α₁, consider the carries at level j in doubling m. For the lower estimate count only fractional parts {m/p^j} in [1/2+η,1−η], and for the upper estimate ordinary carries suffice. Except on a fraction

    O(exp(−c₃ log_p X) + X^(−c₄)),

the lower count is at least (1/2−4η) times the number of levels, and the upper count is at most (1/2+4η) times their number. This holds uniformly for p≤exp(c√log X) and for the full range of levels between the stated fixed endpoints.

For detail, break the levels into a fixed number of consecutive groups with sizes between κ log_p X and 3κ log_p X, where 3κ<c₁/2. Rounding costs O(1) because log_p X grows uniformly. In a group of maximum level J the successive fractions come from U={m/p^J} by multiplying by successive powers of p modulo one. On uniform U, accept a starting position when its next K base-p digits give a cell wholly inside the lower interval, and majorize the upper event with cells meeting [1/2,1]. Choose a fixed K with 2/2^K<η. The two expectations then bound 1/2−3η and 1/2+η, respectively, from the required sides. In each position class modulo K the digit blocks are independent Bernoulli variables. Hoeffding's bound and a union over the K classes give O(exp(−c₃ log_p X)) for a bad group. Its digit event has at most p^(3κ log_p X+K) cells. For the prime range in the statement their number is ≤X^(3κ+o(1)), allowing the interval discrepancy estimate to transfer the bound with a further O(X^(−c₄)) error. Sum over the fixed number of groups. Neither independence across prime bases nor a prime-distribution theorem on the growing stride is used.

## Lower side of the transition

Choose a small τ>0, and for each prime put J=⌊(γ+τ)log_p X⌋. With probability 1−O(p X^(−τ)+X^(−c₁)), the center lies farther than X^γ+w+1 from every multiple of p^J. This is the interval discrepancy estimate above at the two ends of the unit interval. It implies that each of the w factors of W(u), for every |u−m|≤X^γ, has valuation <J. If r is a position of maximal valuation in a width-w product, the valuations at all other sites s are ≤v_p(|s−r|), by subtracting the two corresponding integers. Their total is at most v_p((w−1)!). The full demand throughout the neighborhood is therefore at most

    b [(γ+τ) log_p X + v_p((w−1)!)].

Test levels between X^(γ+2τ) and X^(1−τ). At a level counted in the lower high-digit estimate, adding any shift of absolute value ≤X^γ preserves the carry because the relative displacement is at most X^(−2τ). Their supply is at least

    (1/2−4η)(1−γ−3τ) log_p X − O(1).

Since (1−γ)/2>bγ, choose τ,η so this exceeds the demand for all sufficiently large X, uniformly in the prime range. The quantities v_p((w−1)!) are bounded independently of p. Summing the exceptional fractions over all p≤exp(c√log X) gives o(1) once c²<c₃. In particular the conclusion is uniform over arbitrary seeds in the six quadratics because their seed enters only through the power-small parameter stride.

## Upper side of the transition

Take p=2 and h=⌊γ log₂ X⌋. The multiple u=2^h⌊m/2^h⌋ is within X^γ of m, with v₂(W(u))≥h. The binary identity v₂(B(u))=s₂(u) identifies its supply with the ones in the digits of m at positions h and higher. Counts with 2^j between X^(γ+τ) and X^(1−τ) are at most (1/2+4η)(1−γ−2τ)log₂ X outside an o(1) set by the upper estimate. The two discarded portions contribute at most 2τ log₂ X+O_F(1). Since (1−γ)/2<bγ, the resulting upper bound is strictly below bh for τ,η sufficiently small. Thus this explicit u fails already at 2.

The same critical exponent holds if the testing interval runs only forward from the center. For the upper statement one uses the next multiple of 2^h, whose high word differs by one; incrementing a positive binary integer raises its digit sum by at most one. The lower proof already tests both sides.
