# A kernel-checked divisor surplus for every ternary donor exponent

Let e≥1 and let A be its odd part. For d|A, call d eligible here if 9∤d, d has at least nine distinct prime divisors, and no prime divisor of d is 1 modulo 3. The complete ordinary forest with stops 2 and 3 satisfies

    L(3^e+1) ≥ τ(A)−1 + #{d|A : d is eligible}.

Every prime multiplicity and every residue class in A is allowed. The extra leaf is independent for every qualifying d. More generally the theorem uses e=tA for any positive t coprime to 3 and any positive odd A, even if t and A share primes.

The [Lean packet](unrestricted-ternary-divisor-sum.zip) proves the bound from the definition of the actual forest. Its principal theorem is cubic_divisor_sum in Temp1052PhysicalCubicDivisors.lean. It counts the positive nonunit divisors of A, equivalent to τ(A)−1. No analytic input or unproved conjecture is assumed.

## Proof

For each odd d, use Φ_d(X²)=Φ_d(X)Φ_(2d)(X) in the ordinary cyclotomic factorization of X^A−1. Cancelling its nonzero value at X≥2 yields X^A+1=∏_(d|A)Φ_(2d)(X). Let r=rad(d). Repeatedly absorbing a prime already in the index gives Φ_(2d)(X)=Φ_(2r)(X^(d/r)). The source proves this for every multiplicity by induction on the prime factors of the scale d/r.

For all d>1 this factor is bigger than one and coprime to six at X=3^t. Its complete forest therefore has at least one ordinary terminal leaf. For eligible d, its actual scale is t·d/r. This is prime to 3: if 3|d/r, then 3|r as well, contrary to 9∤d. The [physical cubic support theorem](PhysicalCubicSupportSum.md) applies to the squarefree set of index primes and gives the second leaf. Additivity of ordinary leaves across products completes the proof.
