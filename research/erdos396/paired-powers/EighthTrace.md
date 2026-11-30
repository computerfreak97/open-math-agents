# Sixteen marked-prime factors and payment of seventh powers

Choose any two positions in the nineteen-term window and prescribe any fixed positive powers at both. On a positive lower ordinary proportion of **every fixed endpoint progression**, both complete powers divide jointly into the central binomial coefficient. At the same endpoints every prime through n^(1/16) pays the seventh power of the entire descending product. The analogous result at n^(1/20) pays ninth powers. Both positions still allow any fixed finite set of integer dilations.

The simultaneous lower bounds below use the same power at the two full positions and across the nineteen low-prime tests. The endpoint population is counted within the chosen progression.

| Power | Smoothness index U at the two positions | Lower relative proportion at n^(1/16) |
|---:|---:|---:|
| 1 | 16 | >1.22 × 10⁻⁴² |
| 2 | 16 | >1.21 × 10⁻⁴² |
| 3 | 16 | >1.14 × 10⁻⁴² |
| 4 | 16 | >8.43 × 10⁻⁴³ |
| 5 | 17 | >4.78 × 10⁻⁴⁷ |
| 6 | 21 | >1.18 × 10⁻⁶² |
| 7 | 32 | >8.50 × 10⁻¹¹¹ |

## Changing the block length

In the [two-position argument](README.md), take T=floor(B^0.31), P₀=B¹⁰⁰⁰ and regularity tolerance at most 0.0001. It can be decreased further to meet the original conditions for a fixed entropy grid. The arithmetic input and the two-split bounds use polynomial size in B, T<P₀, log(T)/B→0 and the same compact log ranges. Their local estimates are uniform for polynomial moduli and for ηT≤|j|≤T. The two numerical uses of the block-length exponent in the amplification and row moments require the following inequalities, with h₀=(1−log 2)/2 and hτ=h₀+τ log 2.

    2hτ < 0.31,          1−5h₀+0.04−0.31 < 0.

The first gives o(T) for the coefficient bound in the diagonal of the squared amplifier. The second absorbs the large-addition term in the integrated row-square estimate. The additional arithmetic inequalities 1−5hτ>0.229 and 1−6hτ>0.078 also hold. All other estimates use the original sieve, the original density of the scale-and-ratio region, and the original smaller exponent gaps. In particular the conditional and integrated row-square estimates still bound the mean of the squared incident candidate weight. The individual candidate bound before the digit factors is B^(−1+6hτ+o(1)), hence at most B^(−0.078) for all sufficiently large B. The arithmetic, amplification, graph and row-moment inputs here are from OpenAI’s September preprint. [Arithmetic weights, equation (8)](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/arithmetic.tex) · [Diagonal estimate](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/amplification.tex) · [Graph weight bound](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/graph.tex) · [Large-addition and row-square estimates](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/moments.tex)

Remove vertices of incident weight above D=B^0.0001. The lost normalized absolute weight is O(D⁻¹) by the bounded second moment. Use the eighth trace of the resulting Hermitian matrix. A closed eight-edge walk has sixteen copies of the centered statistic. On a compact collection of marks with total exponent σ<1/16 the root-and-digit formula applies to all these copies since 16σ<1. A candidate visited once has vanishing expectation by the root separation and the coprime-dilation argument, also on a repeated prime across the two sides at the anchored position. A surviving walk has at most four different candidates. Its successive new edges cost at most D and every repeat costs at most B^(−0.078). The O(T) choices of the first vertex give

    limsup E tr(A⁸) ≪ B^[0.31+4(0.0001−0.078)] = B^(−0.0016).

The expected operator norm therefore tends to zero. The same proof gives the total exponent budget 1/16 in the [marked-prime extensions](PrescribedMarks.md). All earlier arguments that insert an additional mark on top of the outer cutoff still require their combined strict inequality. A single coordinate may attain the closed cutoff by trimming its ordinary harmonic boundary strip before taking the final limit. Other requirements in the growing-power and fixed-dilation arguments are unchanged.

## Ordinary proportions

Write f_b(r)=2^(1−r) Σ_{k=0}^{b−1} binom(r−1,k). At the seventeen other sites the relative cost for power b is at most seventeen times Σ_{r≥16} f_b(r) log(1+1/r). For b=7 the product is below 0.986. Each smooth anchored row can pay any prescribed fixed power once U is sufficiently large, by the previous supremum bound. This proves qualitative positivity for the two independent prescribed powers, charging at least the seventh power at the smooth rows as well.

For the displayed constants the expected absolute loss at one U-smooth row is bounded more accurately by Campbell's identity for its prime spectrum,

    L_b(U) = ∫₀^(1/U) f_b(floor(1/t)) ρ(U(1−t)) dt/t.

Removing the selected size-t atom leaves the normalized cofactor spectrum at smoothness index U(1−t). Thus the total lower bound is ρ(U)² times the seventeen-row survival margin, minus 2ρ(U)L_b(U). To certify it, the checker encloses ρ on a rational mesh using its integral recurrence; on each reciprocal shell use its larger value at the left mesh endpoint for U(1−1/r). For r≥140, f_b(r+1)/f_b(r)≤r/[2(r−b+1)]<3/5 and log(1+1/r)≤1/r. This bounds the entire tail by a geometric series. The finite constants and trace exponent inequalities are checked by `python3 eighth.py`. The carry decorrelation and analytic asymptotics remain paper arguments.

The [complementary divisor splits](ComplementarySplits.md) subsequently raise the total exponent for marked primes to $1/4$, extend the relative large-deviation law to that total fraction and give first-power payment throughout the nineteen-row window up to $N^{1/4}$ alongside two complete prescribed powers.
