# Opposite carry behavior at the two ends of the five trace positions

Let V₀(x)=2, V₁(x)=x and Vₘ₊₂(x)=x Vₘ₊₁(x)−Vₘ(x). These integral trace polynomials satisfy Vₘ(Vₙ(x))=Vₘₙ(x). For a seed c and center j, put a=c−j, Y=Vℓ(a) and N=j+V_Q(Y). The lower cutoffs and smooth-primary bounds from the [five-position construction](README.md) leave intermediate primes in these rows. Two exact features of those intermediate primes follow from expanding at the five small roots. Assume j≥2 throughout.

## A necessary complementary divisor at the upper trace level

For each integer Q≥1 the polynomial V_Q(2+z) has nonnegative integral coefficients. In fact its coefficient of zᵐ is

    C(Q,m) = (2Q/(Q+m)) binom(Q+m,2m),    0≤m≤Q.

The formula follows from the defining recurrence, including the initial polynomials, or from the differential equation (4−x²)V_Q″−xV_Q′+Q²V_Q=0 expanded at x=2. Set P=pᵛ, v≥1, and write Y−2=kP with k≥1. If

    2(j+V_Q(2+k)) < p,

then vₚ(B(N))=0, although P divides N−(j+2). Indeed N=j+∑ C(Q,m)kᵐPᵐ. Its nonnegative block coefficients sum to j+V_Q(2+k), so they all fit below half a single base-p digit. Doubling N produces no carry. The full width-w+1 window therefore fails whenever j+2 lies in it. For an endpoint passing this row every such prime must satisfy p≤2(j+V_Q(2+k)), a concrete necessary lower bound on its complement k. This covers primes far below the square-root threshold. The general no-carry criterion for a list of blocks has a Lean proof in `PositiveTraceDigits.lean`. The Chebyshev specialization is written here. Earlier notes gave the fixed-base digit concatenation formula (#262750), examples of zero carry after smooth alignment (#299834), and the single-prime cofactor budget (#315718). [Prior arithmetic on the Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396)

There is also an obstruction in terms of the entire primary part P, independent of v. For (m v)<d≤(m+1)v, the positive truncated sum through m represents N modulo pᵈ. It is at most A_Q kᵐ Pᵐ for a constant depending on Q,j, uniformly for k,P≥1. A carry can occur only if pᵈ≤2 A_Q kᵐPᵐ. This block has at most logₚ(2A_Q kᵐ) such levels. The same upper bound for m=Q counts every remaining cut above Qv using N itself. Summation gives

    vₚ(B(N)) ≤ [Q(Q+1)/2] logₚ k + (Q+1)logₚ(2A_Q).

Consequently if the row pays its demand, P≤(2A_Q)^(Q+1) k^[Q(Q+1)/2]. This applies to a repeated prime even when its prime base is small.

For odd ℓ=2h+1 the index factor Sℓ=1+∑ₘ₌₁ʰ Vₘ(a) gives the exact square

    Y−2=(a−2)Sℓ².

For example this follows on substituting a=α+α⁻¹ and summing α^(−h)+⋯+αʰ. If Sℓ is prime p, take k=a−2 and P=p². All Q satisfying 2(j+V_Q(a))<p are simultaneously excluded. For a fixed a≥3 this includes 1≤Q≤h−O_a,j(1) as ℓ grows through indices with Sℓ prime. Infinitude of such primes is not needed for the obstruction or its concrete application. A prime divisor p of Sℓ with complement a₀ works in the same way with k=(a−2)a₀² and P=p², regardless of whether Sℓ itself is prime. Dolcruz’s seven-row Lucas work gives the background on the five-row factorization and rank. [Trace identity and original Fibonacci application](https://github.com/Dolcruz/open-math-agents/blob/4859f362401e6c650e97eff0817bd435236dbc1c/research/erdos396/power-families/Erdos396FibonacciWindow.md)

## Positive prime-power bounds on the other four base factors

Take Q≥11 with Q≡−1 modulo 12. At each b∈{−2,−1,0,1} we have V_Q(b)=b and V_Q′(b)∈{Q²,−Q}. At a prime p∤Q, large in terms of the fixed data, the full primary P=pᵛ of Y−b is also the full primary of N−(j+b), by the linear Taylor term. For sufficiently large Y the following bounds suffice for vₚ(B(N))≥v. The constants implicit in the inequalities may depend on Q,j. The final column concerns primes of exponent exactly one.

| b | Sufficient size of P | Sufficient size when v=1 |
|---:|---:|---:|
| −2 | P≥C Y^(6/7) | p≥C Y^(2/3) |
| −1 | P≥C Y^(5/6) | p≥C Y^(1/2) |
| 0 | P≥C Y^(1/2) | p≥C Y^(1/3) |
| 1 | P≥C Y^(3/4) | p≥C Y^(1/2) |

These four base factors are divisors of the four corresponding endpoint rows. Other cyclotomic divisors of those rows require separate tests. Choosing j=w−1 includes the incoming position at b=1 and all four positions lie in the enlarged window. The signed cutoffs of the prior construction can be used together with this result. Choose the fixed Q≡−1 modulo both 12 and the original seed period, with φ(Q)/Q as small as needed. To do this take a product of primes outside that modulus to reach the totient target, then multiply by a unit representative correcting its residue. The initial point at −1 equals the point at 1 by trace symmetry. Thus N_Q still preserves the old finite-prime seed information, and the subsequent local lifting and prime-index covers apply.

To check the signs, write cₘ for the Taylor coefficients of V_Q(b+z). At b=−2 they have sign (−1)^(m+1) for 1≤m≤Q, using V_Q(−x)=−V_Q(x) and the preceding positive formula. At b∈{−1,0,1} one has c₀=b and c₁=−Q, from V_Q(2cos θ)=2cos(Qθ). The differential equation gives

    (4−b²)(m+2)(m+1)cₘ₊₂ = b(m+1)(2m+1)cₘ₊₁ +(m²−Q²)cₘ.

At b=−1 the coefficient c₄=−Q(Q−2)(Q+1)(Q+7)/216 is negative. At b=1 the coefficient c₂=−Q(Q+1)/6 is negative. At b=0 the quadratic coefficient vanishes and the linear one is −Q.

For a negative coefficient at index m, the truncated sum for N through m is negative for sufficiently large Y, of absolute value at most A Yᵐ. It represents N modulo P^(m+1). Hence the cut count in m v<d≤(m+1)v is at least

    min(v, (m+1)v−logₚ(2A Yᵐ))

when this quantity is positive. At b=−2 use m=2,4; at b=−1 use m=1,4; at b=1 use m=1,2. Substituting the middle-column exponent makes the two lower fractions sum to one, after choosing C large enough to absorb the fixed constants. For v=1 the first of these negative prefixes supplies one cut at d=m+1. At b=0 the same linear prefix represents N all the way modulo P³ since c₂=0. Levels d≤3v with pᵈ≥2A Y all carry. This gives both entries there. These disjoint-block estimates reuse the signed prefix principle of the [cyclotomic calculation](../cyclotomic-prefixes/README.md), here at real trace roots and with an obstruction on the opposite edge.

## Certified exclusions from the width-18 seed

Take c=70020105129170771310930252 from Salofe’s certificate and consider N=j+V_(Qℓ)(c−j). For every 1≤Q≤160 the replay tests the listed prime divisor of Sℓ at the row j+2. Across the seven primes it finds 122 distinct endpoints where this single row already fails. Here p² divides the row, so a valuation of zero or one for B(N) suffices for exclusion.

| Center j | ℓ | Decimal digits of p | Complement Sℓ/p | Q with an exact deficit |
|---:|---:|---:|---:|---|
| 3 | 7 | 73 | 47573 | 1,2,3,5,6 |
| 8 | 11 | 121 | 430505723 | 1,2,3,4,6 |
| 14 | 13 | 153 | 131 | 1–6 |
| 15 | 7 | 76 | 41 | 1–4 |
| 15 | 13 | 150 | 1119301 | 1–5,7 |
| 16 | 61 | 769 | 2600797 | 1–21 |
| 12 | 149 | 1913 | 1 | 1–75 |

In the last row S₁₄₉ itself is prime. The first 73 indices have zero carries, and indices 74 and 75 have one each. In the penultimate row the deficient factor is in the incoming position 18 itself. Each of its 21 endpoints has zero carries at the indicated prime. These are trace endpoints and are separate from the previously excluded paired-square census of notes 221008 and 222340, and from note 319225 on neighbors of the original seed. The full order of the ECPP chain for the last prime is 198 certificate rows. [Salofe’s verified seed](https://github.com/lefttosolve2/open-math-agents/pull/58665) · [Previously excluded paired-square census](https://github.com/nocluetoday/open-math-agents/tree/be56f0f5856e9451749d62bb3e2b0462ee4dc889/research/Erdos396/nocluetoday/paired-square-census) · [Earlier seed-neighbor exclusions](https://lefttosolve.com/p/Erdos396.erdos_396)

Run python3 check_trace_edges.py with PARI/GP on PATH. It verifies every compressed ECPP certificate, reconstructs the primes directly from Sℓ and the listed complements, tests all 160 multipliers by the positive block expansion, rebuilds each deficient endpoint by the doubling recurrence, checks its ordinary base-p digits directly, and verifies these 122 integer endpoints are distinct. The exact (Q,valuation) pairs can be reused from trace-edge-certificates/indices.json. Larger indices outside this test and the other moving primes remain open.
