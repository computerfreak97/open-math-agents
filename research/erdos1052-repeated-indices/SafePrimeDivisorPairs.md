# Two prime-order tests for actual ternary factor forests

Let q≥5 and ℓ=2q+1 both be prime. Take t>0 coprime to q. Let M be an odd squarefree product of at least two primes, with q∤M. No prime dividing M is 1 modulo q, and at least one prime b dividing M is −1 modulo q. Write

    H(M,t) = 1 + ν₂(t) + Σ_(p|M)ν₂(p−1).

The ordinary forest stops at 2 and 3 and follows all prime factors with multiplicity. The following two results apply to every q satisfying these conditions.

- If q≡1 modulo 4 and H(M,t)≥2q, then Φ_(2M)(3^t) has at least two ordinary leaves. The adjacent factor Φ_(2qM)(3^t) also has at least two leaves as soon as H(qM,t)≥2q.
- If q≡3 modulo 4 and H(M,t)≥q, at least one of Φ_(2M)(3^t) and Φ_(2qM)(3^t) has at least two ordinary leaves. Each factor already contributes a leaf, so the pair contributes at least three.

For example q=23, M=19·137 and t=2²⁰ give H=25. The index prime 137 is −1 modulo 23. The second assertion gives an additional leaf among the two factors even though M contains a prime 1 modulo 3. The result concerns the full ordinary forests of the indicated integer factors. For q=5 the first assertion needs only H≥10 when a prime 4 modulo 5 is present, complementing the [previous quintic criterion](TernaryQuinticOrderLayers.md).

## The index prime acting by inversion

Put u=3^t modulo ℓ and m=ord(u). The prime q divides m and m divides 2q. Since b is odd and q divides b+1, u^b=u⁻¹. Consequently Φ_(2b)(u)=(1+u⁻¹)/(1+u)=u⁻¹. Each other index prime p coprime to m sends a monomial exponent to its product by p−1 via the cyclotomic quotient f(X^p)/f(X). Thus with C=∏_(p|M, p≠b)(p−1),

    Y = Φ_(2M)(u) = u^(-C).

This identity is proved over arbitrary fields in `inverting_index_value` under the stated inversion and coprimality hypotheses. In the present application q∤C, so Y≠1. Also C is even, so Y^q=1. Since M has at least two index primes, Φ_(2M)(1)=Φ_(2M)(−1)=1. Adjoining q sends Y to its inverse Z because u^q is 1 or −1.

## Two possibilities for the order of two

For q≡1 modulo 4, ℓ≡3 modulo 8. Two is a nonsquare and has order 2q: it has order divisible by q since 2²≠1, and odd order would make it a square. Every nonzero residue is a power 2^i with i<2q. Apply this to 1−Y and, separately, 1−Z.

For q≡3 modulo 4, ℓ≡7 modulo 8. Two is a square different from one and has order q. The relation (1−Z)Y=−(1−Y), together with Y^q=1 and q odd, gives (1−Z)^q=−(1−Y)^q. Both sides are signs, and one of the two differences is a q-th root of unity. Thus for some i<q either 2^i+Y=1 or 2^i+Z=1 in the field. This paired argument does not specify in advance which factor branches.

Finally, for the actual integer factor X, 3 divides X−1 and the [exact dyadic precision](WeightedCyclotomicEndpoints.md) is H. The integer 1+(X−1)/2^i occurs within the forced halving prefix of any single ordinary path. The modular witness makes this integer divisible by ℓ, while the archimedean lower bound X>2^(2^(H−1)) makes it larger than ℓ. This excludes a single path.

The Lean theorems `safe_prime_ternary_fork`, `safe_prime_ternary_fork_with_index` and `safe_prime_paired_forests` check both choices of q and the physical conclusions. The list of q satisfying the safe-prime hypothesis need not be unbounded for these implications. [Complete Lean source and standard-axiom logs](safe-prime-divisor-pairs.zip)
