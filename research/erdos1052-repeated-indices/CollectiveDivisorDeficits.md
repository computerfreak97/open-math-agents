# A shared abundance bound for the divisors of the exponent of three

Let n be unitary perfect with 3 as the only odd prime whose square divides n. Write a=v₂(n), e=v₃(n), d=2^v₂(e) and m=e/d. For a seed X, factor it into primes and expand each prime p>3 by factoring p+1, stopping at 2 and 3. Let s be the number of terminal threes obtained from the binary seed 2ᵃ+1, counted with multiplicity. The following inequalities hold for arbitrary a and e.

| Coefficient of τ(m) | Upper bound |
|---:|---:|
| 2300 | s+103018 |
| 4500 | s+202521 |
| 5500 | s+247750 |
| 5950 | s+268103 |
| 7293 | s+473795 |

## Physical divisor blocks

For each ℓ dividing m write Wℓ=Φ₂ℓ(3ᵈ). The Wℓ have product 3ᵉ+1. Let uℓ and vℓ be the terminal multiplicities of two and three when expanding Wℓ, and let Aℓ be the product of (p+1)/p over its interior primes, counted with multiplicity. Define bℓ=dφ(ℓ)−vℓ. The existing physical forest balance gives positive bℓ, with Σbℓ=s, and the identity

2^uℓ / 3^bℓ = Aℓ Wℓ / 3^(dφ(ℓ)).

Twenty specified short terminal labels suffice to make the abundance of any unmarked forest at most 100123/100000. Distinct divisor blocks have disjoint ordinary support. Combining any collection of unmarked blocks gives another unmarked forest with the same degree restrictions, so **the product of their abundances is at most 100123/100000**. This controls the total number exceeding each threshold 1+1/D. Indeed, the (k+1)-st power of that threshold exceeds 100123/100000 for the following choices.

| D | k | Minimum price B certified for a favorable block below threshold |
|---:|---:|---:|
| 2000 | 2 | 4600 |
| 5000 | 6 | 9000 |
| 10000 | 12 | 11000 |
| 20000 | 24 | 11900 |

## Favorable divisors and the finite comparison

There exists a family of F divisors with τ(m)≤2F+2. For d=1 take all divisors other than one whose prime factors are at least 877. At least half the divisors are 877-rough since at most one smaller prime can divide e and its exponent must be one. For d=2 choose divisors with μ(ℓ)≥0. For d=4 choose μ(ℓ)≤0. At least (τ(m)−1)/2 divisors have either chosen weak sign since the Möbius sum is zero or one. The scale d=8 forces the impossible ordinary successor 49 through 193 and 97. At d≥16 choose all divisors.

For each favorable divisor the normalized Wℓ lies between c(1−1/E) and c/(1−1/E), with the following centers. The index-one terms in the Möbius product give c=(4/3)^μ(ℓ) for d=1, c=(10/9)^μ(ℓ) for d=2 and c=(82/81)^μ(ℓ) for d=4. The first possible remaining divisor in the Möbius product is respectively at least 11, 5 and 3. The sum of the remaining absolute logarithms is bounded by the corresponding geometric series. The large scale uses the existing two-sided symmetric cyclotomic estimate. The neutral window below contains the neutral windows at all four scales.

| c | E |
|---:|---:|
| 1 | 52488 |
| 10/9 | 52488 |
| 81/82 | 524880 |
| 3/4 or 4/3 | 118098 |

For a block with Aℓ≤1+1/D, multiply the upper endpoint by this threshold and compare dyadic powers against each 3ᵇ, 1≤b<B. All intervals lie strictly between 1/2 and 2. Only the nearest powers immediately below and above 3ᵇ can occur. Computing both using an exact integer recurrence certifies an empty interval at every row. At b=1 the 4/3 window admits u=2, and its favorable block has ℓ>1 and u≥3. Two separate Python programs replay the interval tests.

## Combining the four thresholds

Give each favorable divisor a price cap of 11900. An occurrence of a marked label refunds the entire cap. For an unmarked block the refunds are 4600 if Aℓ>1+1/2000, a further 4400 if Aℓ>1+1/5000, then 2000 if Aℓ>1+1/10000, and 900 if Aℓ>1+1/20000. The remaining price is at most bℓ by the fixed-threshold interval certificates. The four refund totals are at most 9200, 26400, 24000 and 21600, respectively. Therefore 11900F≤s+11900·20+81200. With τ(m)≤2F+2 this gives 5950τ(m)≤s+331100. The variable charge below sharpens this estimate.

## Charging the abundance excess directly

For a favorable block and each pair of positive integers (B,M) in the next table, the Lean kernel verifies

**B ≤ bℓ + M(Aℓ−1).**

If b≥B this follows from Aℓ≥1. Otherwise, the normalized cyclotomic interval shows that a violation would place the physical ratio 2ᵘ/3ᵇ in the closed window from c(1−1/E) to c(1+(B−b)/M)/(1−1/E). This upper endpoint depends on b. The kernel checks the integer cross-products against both neighboring powers throughout 2≤b<B and checks b=1 separately. It checks the neighboring-power criterion at every row as well.

| B | M |
|---:|---:|
| 4600 | 5218400 |
| 9000 | 10993300 |
| 11000 | 13618200 |
| 11900 | 14799500 |
| 14586 | 136170000 |

The product inequality ∏Aℓ≥1+Σ(Aℓ−1) gives Σ(Aℓ−1)≤123/100000 on the unmarked part of the family. Since at most twenty favorable blocks are marked, BF≤s+20B+123M/100000. Combining this with τ(m)≤2F+2 and integrality gives (B/2)τ(m)≤s+21B+⌊123M/100000⌋. These are the five displayed bounds. The strongest coefficients concern large s. The earlier low-exponent classification and fixed-repeater asymptotic estimates remain applicable in their respective ranges.

The physical transfer uses the forest work of Masselorc, IBaklanov, pwamsley2015 and proxical. The marked-terminal tail uses the grid of intellicoins1 and zarnab222-dev. The normalized Möbius method credits Futurum-dev and ZenithRains. Desk #334402 and itsrainingmani’s #339699 also allocate a shared abundance ceiling across factors or incomparable subtrees. The explicit normalization, dyadic comparison and deficit count here are specialized to the odd part of the exponent of the lone repeated three. [Earlier shared abundance calculation](https://github.com/lefttosolve2/open-math-agents/pull/76934)
