# A signed Erdős–Rankin cover for the five trace rows

Let c be a width-w witness, and choose any five adjacent positions j−2,…,j+2 in the enlarged window. Write L=log₂ N=log log N. There is an unbounded subsequence of the [seed trace orbit](README.md) on which the entire five-row demand is paid through a constant times

    (log N) · L · (log L)(log₃ L)/(log₂ L)².

Every primary part anywhere on those five positions is ≤N^ε, for any prescribed fixed ε>0, with constants depending on ε and the original data. All positions in the enlarged window pay through exp(c₁(log L)(log₃ L)/(log₂ L)) with some c₁>0. Every fixed seed valuation remains exact and every original carry survives. The low-prime demands can again be paid with any prescribed fixed multiplicity. This population uses prime indices. The [separate rough-index population](../period-sieve/Resultants.md) has the stronger whole-window range. Middle prime divisors above the displayed five-position cutoff remain an obstruction to full propagation.

The covering argument below is the classical small-prime and middle-prime part of Erdős–Rankin with symmetric signed k and nonzero classes. The prime index must stay in a reduced residue class. The negative initial trace index retains the same endpoint as the positive one. [Maynard, Section 2, including the smooth and prime-cofactor estimates](https://arxiv.org/pdf/1408.5110) · [Dolcruz’s seven-row trace identity and order argument](https://github.com/Dolcruz/open-math-agents/blob/4859f362401e6c650e97eff0817bd435236dbc1c/research/erdos396/power-families/Erdos396FibonacciWindow.md)

## Covering the two signs

Let x grow. Choose a sufficiently large absolute D and a sufficiently small c₂>0 and put

    log y = (log x)(log₃ x)/(D log₂ x),
    H = floor(c₂ x log y / log₂ x).

We construct a reduced residue class for an index ℓ modulo an integer of logarithm O(x). Every prime ℓ in that class exceeds 2x and all kℓ−1 with 1≤|k|≤H are composite in absolute value. This treats kℓ+1 by replacing k with −k.

First require ℓ≡−1 at every prime ≤y and ℓ≡1 at every prime in (y,x/2]. For surviving signed k, n=k−1 has no prime divisor in (y,x/2] and n+2=k+1 has no prime divisor ≤y. The special integers n=0 or n+2=0 are already covered for large x, and k=0 is outside the target. If |n|≤H+1 is not y-smooth it must equal mP with a prime P>x/2 and 1≤m≤2(H+1)/x. This follows directly because the latter upper bound on m is smaller than y for large x.

The y-smooth integers in the target range number o(x/log x). For completeness let u=log(H+1)/log y and σ=1−(log u)/log y. Rankin’s inequality bounds their count by (H+1)^σ ∏_{p≤y}(1−p^(−σ))⁻¹. The logarithm of the product is O(log log y+u), by Chebyshev and partial summation. In the corresponding integral split ∫exp(δt)dt/t at 1/δ, where δ=1−σ. The contribution above the split is at most ∫₁^{log u}exp(v)dv. Prime powers of order at least two contribute O(1) for σ>3/4. Since u log u=(D+o(1))log₂ x, sufficiently large D makes the bound O(H/(log x)^4).

For the remaining n=±mP apply the ordinary upper-bound sieve to P≤U=(H+1)/m, requiring P prime and ±mP+2 free of primes ≤y. This gives

    O( (m/φ(m)) U / ((log x)(log y)) )

uniformly for the relevant m, since U≥x/2. To see the local product, sift the primality of P through U^δ for a small absolute δ>0, and the other form through y. There are at most two excluded residues at each prime, with two distinct residues at p≤y not dividing 2m. The dimension-two upper sieve gives a bounded multiple of U times this local product, uniformly also when the second condition ends at y. One can take its level U^(1/2) and δ sufficiently small, with the ordinary O(2^ω(d)) interval error per squarefree modulus d. Mertens bounds the product by O((m/φ(m))/((log U)(log y))). Primes P covered by this small sieve are below x/2 and do not enter. [Upper sieve estimates for two linear forms, Maynard, Section 2](https://arxiv.org/pdf/1408.5110)

Summing over m uses ∑_{m≤B}1/φ(m)≪log(2B)≪log₂ x. Both signs together therefore leave O(c₂ x/log x)+o(x/log x) uncovered integers. Choose c₂ small enough that this is less than half the available primes r∈(x/2,x]. Assign a distinct such r not dividing k to each remaining signed k and impose ℓ≡k⁻¹ mod r. At most two primes in this range can divide a fixed target for large x, so this assignment works greedily. Finally impose ℓ≡−1 modulo one prime r₀∈(2x,4x). A positive prime ℓ in this class exceeds 2x, since the first positive representative r₀−1 is even. Each divisor supplied to |kℓ−1| is at most x, hence proper. The logarithm of the modulus used so far is O(x) by Chebyshev.

## Incorporating the original witness

Follow the five-trace construction through the choice of fixed Q and normalized initial endpoint N_Q. At the index multiplier −1 the trace satisfies N_{−Q}=N_Q exactly, and its local derivative has the opposite nonzero sign. Take the initial period for the finite-prime seed conditions and multiply it by lcm(1,…,floor(y)). This forces every q≤y/2 outside the fixed set to retain its starting endpoint mod q, since the unit order divides q±1. The local digit bijection based at −1 supplies a combined progression ℓ=−1+Av, with v in a unit-compatible class modulo fixed prime powers; the moduli of those bounded extra digits have their prime divisors in A. At every prime ≤y this gives the same class −1 as the small-prime cover. The logarithm of this enlarged small-prime modulus is O(y). For large x all its prime factors are ≤y. The remaining requirements use disjoint primes, so CRT gives a unit class of logarithmic modulus O(x).

Linnik’s theorem produces a prime ℓ in the class with log ℓ=O(x), and ℓ>2x ensures that these indices are unbounded. Every fresh prime of the five-row product divides one of the two Lucas terms U_{2Qℓ} or U_{3Qℓ}, and its rank is divisible by ℓ. Its residue is therefore ±1 modulo ℓ. The signed cover shows every such prime exceeds Hℓ−1. Since log N≍ℓ and L=log ℓ+O(1), substituting x≳L in H yields the displayed cutoff and substituting in y/2 gives the whole-window cutoff. Primary parts are bounded by the same cyclotomic estimate as in the five-trace proof. [Xylouris, least prime in a progression](https://arxiv.org/abs/0906.2749)

Run `python3 check_signed_cover.py` with PARI/GP available. For x=43 and H=20, PARI proves primality of ℓ=32318331412948468889 and direct remainders verify a proper divisor for all forty signed products. At x=50000 and y=17 the computed cover reaches H=64000 using 2361 individually assigned residue classes. The resulting 71,609-bit CRT class and the proper-divisor congruences were checked for every one of the 128,000 signed targets.
