# Disjoint safe-prime witnesses in the whole ternary donor

Let q≥5 and 2q+1 both be prime, let A be odd and coprime to q, and let t be positive and coprime to q. Set c=2 if q≡1 modulo 4, and c=1 if q≡3 modulo 4. Let N count the divisors d of A satisfying all the following conditions.

- There are at least two distinct prime divisors of d.
- No prime divisor of d is 1 modulo q and some prime divisor is −1 modulo q.
- The quantity 1+ν₂(t)+Σ_(p|d)ν₂(p−1) is at least cq.

Then the complete ordinary prime forest with stopping primes 2 and 3 satisfies

    L(3^(tqA)+1) ≥ 2τ(A)−1+cN.

The theorem allows arbitrary multiplicities at primes in A. In particular one may take t to be the full power of two in the ternary exponent. In that case q occurs exactly once and the baseline 2τ(A)−1 is the number of nonunit divisors of its odd part.

The proof groups the two different indices d and qd before summing. Set r=rad(d) and u=td/r. The ordinary factors for this pair have values Φ_(2r)(3^u) and Φ_(2qr)(3^u): since q∤d, their product is Φ_(2d)(3^(tq)). The second factor always has a leaf, and the first has a leaf for d>1. The [two safe-prime tests](SafePrimeDivisorPairs.md) supply at least one more leaf across the pair when c=1, and at least one more in each factor when c=2. Each d divides A and q does not, so distinct d use disjoint pairs of divisor indices. The complete sum uses additivity of the ordinary forest over the exact cyclotomic product.

For example, among exponents 23·2²⁰A with A odd and prime to 23, every divisor d containing 19 and 137 and having no factor 1 modulo 23 earns an additional leaf. As a consequence, if the number of distinct prime divisors of A and the number of its prime divisors −1 modulo q both tend to infinity, and no prime dividing A is 1 modulo q, then

    liminf L(3^(tqA)+1) / (2τ(A)) ≥ 1+c/2

for each fixed safe-prime pair q,2q+1. To see this, select a divisor uniformly. Each prime is included independently with probability at least one half. With probability tending to one it contains an inverting prime and at least cq primes, which suffices for the weight test. The exact finite inequality is kernel-checked; this limiting consequence follows by the binomial tail bound.

The main Lean theorem is `Erdos1052.ConcreteForest.safe_paired_divisor_sum`. [Sources, dependency order and axiom logs](safe-prime-physical-divisor-sum.zip)
