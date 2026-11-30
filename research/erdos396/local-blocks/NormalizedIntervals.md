# Every subinterval and its binomial coefficient

Use the same typical block [n−Y,n], modulus, physical interval, and fixed maximal power A as in the [block repair theorem](README.md). There is **no size restriction** on S in the following version. For every subset of the block, every center t, and every 1≤aₘ≤A simultaneously,

    R(lcm_{m∈S} m^aₘ, t) = ∏_{m∈S} R(m^(aₘ−1_{m>t}), m).

Indeed at p≤2Y the LCM requires at most the largest single powered row valuation and every center supplies it. At p>2Y only one row is divisible by p. Small primes occur in none of the individual repairs, and their remaining prime supports are disjoint.

In particular for **every** a≤b and t in the block, and 1≤j≤A,

    R(binom(b,a)^j,t)
      = ∏_{a<m≤b, m≤t} R(m^j,m) · ∏_{a<m≤b, m>t} R(m^(j−1),m).

The empty products equal one. For j=1 and t=b the repair of the descending binomial is the product of the intrinsic repairs at **all** b−a consecutive sites, even when b−a is as large as Y. At t≤a the forward coefficient pays in full. For mixed centers the result determines exactly which side contributes. To verify the small primes use Pomerance's inequality vₚ(binom(b,a))≤max_{a<m≤b}vₚ(m), with the empty case separate. In Legendre's formula each p^k yields zero or one. A contribution of one requires a multiple of p^k in (a,b], giving the bound. At p>2Y the denominator (b−a)! is a unit and the same single-row comparison applies. Pomerance's 2026 Theorem 2 and final remark already give the forward one-center unweighted divisibility and the constant sqrt(log 2). [Pomerance, Lemmas 4–5 and Theorem 2](https://math.colgate.edu/~integers/aa47/aa47.pdf) · [Parton69, signed local identity](https://github.com/parton69/open-math-agents/tree/4d6f7dd65a8059345a54bd744f55372da287e028/research/erdos396/curiosai/dilated)

## The logarithm and the prime count across all centers

There is also a normalized law on larger blocks. Take ordinary dyadic n, Y→∞ and Y=X^(β+o(1)) with a fixed 0≤β<1. Write u₋ for the length of (a,b]∩(−∞,t] divided by Y and u₊ for the length of (a,b]∩(t,∞) divided by Y. Write C(x) for a binomial random variable with floor(1/x)−1 trials of probability 1/2, and put

    Gⱼ(β) = ∫_β^1 E[(j−C(x))₊] dx,
    Lⱼ(β) = ∫_β^1 Pr(C(x)<j) dx/x.

In probability as X grows, **uniformly over every triple a,b,t in the block** with a≤b, the following two errors tend to zero, using ω for the number of distinct prime factors:

    log R(binom(b,a)^j,t) / (Y log X) − Gⱼ(β)u₋ − Gⱼ₋₁(β)u₊,
    ω(R(binom(b,a)^j,t))/Y − Lⱼ(β)u₋ − Lⱼ₋₁(β)u₊.

Thus, for example, at first power the forward portion has coefficient zero. For β=0 the backward coefficients are 2(1−log 2) for log size and 1.01566784… for the count. The constants and concentration for a subpower descending **unnormalized product at its own endpoint** were proved by parton69. The simultaneous three-parameter law uses those estimates, their marked medium-prime calculation and the signed transfer; it also keeps the moving lower endpoint β when the diameter has fixed positive exponent. [Parton69, MarkedPrimes](https://github.com/parton69/open-math-agents/blob/dea7a5396fc704276194ac886c13a927ad9aae06/research/erdos396/curiosai/deficit/MarkedPrimes.md)

Here are the details. At p≤2Y each binomial coefficient has valuation at most logₚ(3X); all these primes together cost Oⱼ(π(2Y)log X) for log size or O(π(2Y)) in distinct count. These bounds are negligible after normalization, deterministically. At p>2Y use the signed identity for the unique divisible row. Each statistic becomes an increment of cumulative sums of intrinsic losses restricted to p>2Y, with multiplicity j before t and j−1 after t.

It suffices to check each cumulative sum at a fixed finite mesh of block fractions. Between adjacent mesh points use monotonicity and then refine; the limiting cumulative functions are linear and continuous. A fixed positive mesh segment has length h comparable to Y. When β=0 apply the cited full product law to the h-term product at its own right endpoint, translated by the mesh shift. Removing p≤2Y changes its distinct count by at most π(2Y) and its log loss by Oⱼ(Y log(2Y)+π(2Y)log X). For the latter, count multiples of each p^k in the interval by h/p^k+1 and sum their log weights. Both errors are negligible. This yields the two announced slopes.

For 0<β<1 fix a constant ε>0 and trim the exponents β, 1/2, 1 and the finitely many reciprocal digit boundaries by ε. There are no macroscopic repeated prime powers on a positive proportion of individual rows; their average error vanishes by the ordinary single-row square estimate. All random shifts stay in a fixed multiple of the dyad. On the band β<x<1/2, parton69's two-mark CRT and Fourier calculation has the same mean and joint mean, uniformly even for these shifted positions. In detail, after trimming one has p,q>2Y, so the same prime cannot divide two different rows. Distinct roots have a single CRT class and the two exponents still sum to less than one. The progression increment in each geometric sum depends on the two primes and Fourier frequencies alone; the two row shifts affect only the starting phase. Thus the off-diagonal mean is the product of the one-prime integrals, and the variance of the averaged marked counts tends to zero. For the same row the diagonal contribution is O(1/h), since it has at most O_β(1) primes in the bands. The log observable uses the same marks multiplied by x. This is exactly the parton69 calculation restricted to primes above the block diameter; taking fixed positive β introduces no new phase estimate.

For x>max(β,1/2) a prime dividing a row is a simple giant, and its intrinsic deficit is j. The indicator for a giant above X^s, s>1/2, is the complement of the bounded multiplicative X^s-smooth indicator. Matomäki–Radziwiłł in intervals of length h implies the usual ordinary prime-harmonic density there in probability; differences and a finite mesh give the weighted log observable too. Boundary strips have expected contribution Oⱼ,β(ε) per row by ordinary one-site prime harmonic counts, so Markov followed by ε→0 restores them. This proves the laws without any joint distribution assumption on three macroscopic factors. [Matomäki–Radziwiłł](https://arxiv.org/abs/1501.04585) · [Original fixed-shift medium-prime proof](https://github.com/parton69/open-math-agents/blob/dea7a5396fc704276194ac886c13a927ad9aae06/research/erdos396/curiosai/deficit/MarkedPrimes.md)

For the logarithmic law there is a deterministic strengthening when β≥1/2 and Y≫sqrt(X)/log X. All primes at most max(2Y,sqrt(6X)) contribute Oⱼ((Y+sqrt(X))log X/log(Y+sqrt(X)))=o(Y log X) to any interval binomial. Above this bound every prime is simple on the block, has no carry at its own row, and occurs on at most one row. For a fixed mesh segment (a,b] its total log mass above the bound is consequently log binom(b,a)+o(Y log X), uniformly. Stirling gives (1−β)(b−a)log X+o(Y log X) on every positive-length mesh segment. Monotonicity gives the uniform all-triples conclusion for **every** n. This endpoint calculation gives Gⱼ(β)=j(1−β); the number of distinct primes requires separate information.
