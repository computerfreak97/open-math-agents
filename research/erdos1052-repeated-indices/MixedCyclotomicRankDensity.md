# Ordinary forks in mixed binary cyclotomic factors

Fix an odd positive integer d. For a prime q outside the divisors of 6d, form the integer Φ_(2dq)(2). Factor it, omit primes 2 and 3, and repeat on the shifts p+1 of each remaining prime p, counting with multiplicity. There exist constants C_d and η_d>0 such that in every interval of K consecutive integers at most C_d K^(1−η_d) primes q produce a forest with fewer than two terminal leaves. When d>1 and 3 divides neither φ(d) nor Φ_d(1), one may take η_d=1/64.

The index 2dq is the individual mixed cyclotomic index. For example, at d equal to one prime, the result tests the quotient remaining after removal of both prime-index cyclotomic factors. Both factors may have many ordinary descendants. The theorem follows from a complement symmetry in the dyadic orbit of the mixed denominator and the earlier [mod-5 payment sieve](RenewalRankBounds.md).

## The initial coordinates

Write f(X)=Φ_(2d)(X), D=f(2), Y=Φ_(2dq)(2). Since q is prime and q∤2d, the cyclotomic factorization of f(X^q) gives Y=f(2^q)/D. The monic polynomial f has constant term 1. The odd integer D divides 2^d+1 and exceeds one. Indeed each complex primitive 2d-th root ζ satisfies |2−ζ|>1. Moreover Y divides (2^(dq)+1)/(2^d+1); both numerator and denominator in this last fraction have ternary valuation 1+v₃(d), since q>3 is odd. Thus Y is an ordinary positive integer prime to 6. As q grows, Y is asymptotic to 2^(q deg f)/D. At the binary place Y agrees with 1/D through q digits.

To count primes q from above we may use auxiliary odd integers m. Modulo 5 the initial residue f(2^m)/D for a genuine prime can be determined by fixing m modulo the order of 2 modulo 5^(v₅(D)+1), then dividing after retaining the requisite digits. At 3 the variable 2^m fills a ternary ball uniformly on each fixed admissible progression. In fact v₃(2^m−2^m′)=1+v₃(m−m′) for any distinct odd m,m′. Refine the progressions by a fixed ternary modulus when necessary so that f(2^m)/D is always a ternary unit on every class retained. This is decided using just 1+v₃(D) digits of f(2^m). Every genuine q under consideration is retained. Rational values at other m serve only as local coordinates.

The pushforward under the nonconstant polynomial f(X)/D of uniform measure on any such ternary ball has a density in L^(1+β) for some β>0. A proof by partition into inverse-function balls and integration of |f′|₃^(−β) is given in the [several-stopper argument](SeveralStoppingPrimesRankDensity.md). Consequently a union of unit cylinders of Haar mass ε has pullback mass O_d(ε^γ) for γ=β/(1+β)>0. At precision J its preimage is periodic in m with period at most C_d 3^J, after the fixed progressions have been included. If 3 divides neither φ(d) nor Φ_d(1), f′(−1) is a ternary unit, because f(−X)=Φ_d(X) and reciprocity gives 2Φ_d′(1)=φ(d)Φ_d(1). For d>1 this also makes D a ternary unit, and the map preserves distances on the relevant ball. In that case take γ=1.

## A payment occurs in every complementary orbit

Start the binary coordinate at the positive rational 1/D, the ternary coordinate at a Haar unit, and fix the initial residue modulo 5. Replace all three coordinates by (x+1)/(2^u 3^b) with u and b the binary and ternary valuations of their respective shifts. At every stage the binary coordinate A/E in reduced form satisfies 0<A<E, A odd and E odd. Its denominator is divisible by D and divides D·3^H, where H is the sum of previous b. Indeed A+E is coprime to E, binary division uses no denominator factor, and only the newly introduced factor 3^b can cancel against the numerator. Since D divides 2^d+1 and cubing a number congruent to −1 triples its ternary divisibility, E divides 2^t+1 with t=d·3^H odd. One elementary way to see this is that (V³+1)/(V+1)=V²−V+1 is divisible by 3 for V≡−1 mod 3. Start with V=2^d and iterate H times.

On a stretch without ternary payments, replace the accelerated divisions by repeated single-bit division. The numerator moves from x to x/2 when even and to (x+E)/2 when odd. The integers at each stage lie in [1,E); modulo E they equal the initial numerator times successive inverse powers of 2. After t stages the numerator becomes E−x. Its parity is the opposite of the initial parity. The cycle of 2t positions therefore has exactly t odd positions, counting repetitions. The positive distances between consecutive odd positions in this cyclic word are precisely the exponents u of the accelerated divisions. These t gaps sum to the even integer 2t. Since t is odd, at least one gap is even.

If the current ternary residue is 1 and b=0, an even u changes that residue to −1. At the next shift b must be positive. Thus an opportunity to read a fresh positive ternary valuation occurs within at most 2t+1 ordinary steps. This holds from the initial rational 1/D as well as after each subsequent payment. The total binary digits spent within one wait are bounded by O_d((H+2)3^H); the modulus of the denominator also bounds each u by 1+log₂(D·3^H).

## Escape and finite intervals

At a payment, conditional on the past, the valuation b=j has probability 2/3^j for j≥1. Its deeper ternary digits are fresh after division. Unless the ordinary residue is already −1 modulo 5, one whole class of b modulo 4 sends it there, since 3 generates the units modulo 5. The next integer is then zero modulo 5. One extra payment, if needed, suffices to compute that transition. The [first-escape moment estimate](RenewalRankBounds.md) with z=58/57 gives Haar mass O(z^(−J)) for failure to find a hit through ternary budget J, via cylinders of precision J+1. The deterministic binary digit budget up to that time is O_d((J+2)^2·3^J). The same bound in binary logarithmic units covers the total product removed at all tested steps.

On an interval of length L starting above L/2, take J equal to the integer part of log₃L−4 log₃(2+log₃L)−C_d. For bounded L enlarge the final constant. The binary uncertainty at the actual starting integer and its total archimedean size then suffice through the tested prefix. Every forced multiple of 5 exceeds 5, since every current integer is at least the initial Y divided by the product removed. Thus a modular hit certifies a composite on any candidate single path. The period of all retained input cylinders is at most L, and any interval of length L samples them with at most twice their periodic density. Hölder gives the final count O_d(L z^(−γJ)), a power saving. For γ=1 one has log₃(58/57)>1/64, which absorbs the logarithmic factors and gives the stated explicit exponent. Intervals meeting the start of the positive integers are covered by a dyadic decomposition of a prefix, whose power bounds sum geometrically.

## Simultaneous leaf gain

For fixed odd A, apply the theorem for every divisor d of A, taking the union of these finitely many exceptional sets. At all other new primes q∤6A,

    L(2^(Aq)+1) ≥ L(2^A+1) + 2τ(A),

where L is the ordinary terminal-leaf count with multiplicity. Indeed the quotient is the product of the distinct cyclotomic-index factors Φ_(2dq)(2), for d|A; their integer values need not be coprime for leaf counts to add with multiplicity. The count of exceptional q in any interval of K integers is O_A(K^(1−η_A)). Iterating and using the prime number theorem to choose each new prime gives squarefree exponents with arbitrarily many prime factors for which every individual nontrivial divisor-index factor has at least two leaves. At an exponent with t chosen prime factors the resulting leaf count is at least 2(2^t−1). This construction imposes no unitary-perfect realizability condition on those exponents.

The mixed-index density and its application are written proofs. The finite parity-count and cyclic-gap implications have separate standard-axiom Lean checks.

## Every fixed cyclotomic index

More generally, **every fixed N≥2 has this power saving for Φ_(Nq)(2)** as q runs over primes outside 6N. The constants may depend on N. With f(X)=Φ_N(X) and D=f(2), the identity Y=f(2^q)/D, the initial binary precision and the ternary pushforward work without change. D is odd and exceeds one by the primitive-root product used above. The factor Y divides (2^(Nq)−1)/(2^N−1), which is prime to 3. For even N this follows by lifting at 3; for odd N the numerator 2^(Nq)−1 is prime to 3. For N>2, the reciprocity identity at −1 gives 2f′(−1)=−φ(N)f(−1). Thus 3∤φ(N)f(−1) suffices for η_N=1/64.

Here is the additional orbit argument. At N=2 or 6 the denominator is 3 and the complementary-orbit proof applies. At N≥3 outside 6, choose a primitive prime divisor ℓ of 2^N−1 by Bang's theorem. It has order N, hence ℓ>3 and vℓ(D)=vℓ(2^N−1)>0, since ℓ divides none of the preceding cyclotomic factors. Record the initial residue of Y also modulo ℓ using the period of 2 modulo ℓ^(1+vℓ(D)). This adds only a fixed modulus to the progression. [Primitive prime divisors and the n-th cyclotomic polynomial](https://doi.org/10.1017/S1446788715000269).

During any zero-payment wait, let H be the sum of all previous ternary payments and let the reduced binary rational be A/E. Again D|E|D·3^H. Take T=2N·3^H. Since D|2^N−1 and 3^H|2^T−1, one has E|2^T−1; indeed D·3^H divides 2^T−1, by ternary lifting at 2^(2N) and the existing valuation of D. Also vℓ(2^T−1)=vℓ(2^N−1), by lifting at ℓ>3. The T unaccelerated bit divisions return the numerator A to its starting value, and hence end at a genuine odd position. The affine map on the actual integer along that cycle has the form

    x ↦ (x+C)/2^T,    C=A(2^T−1)/E.

This follows either by composing each step or by substituting the fixed rational A/E. Since A and E are coprime, C is a unit modulo ℓ. Modulo ℓ this cycle is translation by C, so at most ℓ cycles bring the actual residue to zero. Either a ternary payment interrupts the wait or this produces a proper ordinary factor. Thus every wait finishes in O_N(3^H) bit operations. The combined first-escape argument still succeeds with the same Haar bound and archimedean guard: count a deterministic hit at ℓ as an immediate success and retain the usual mod-5 escape at any payment. This completes the extension to general N.

For every positive integer A, including even A, let Aₒ be its odd part. For all but O_A(K^(1−η_A)) primes q in any interval of K integers,

    L(2^(Aq)+1) ≥ L(2^A+1)+2τ(Aₒ).

The indices added are Nq for N|2A and N∤A. There are τ(Aₒ) such N and all are at least 2. The analogous lower bound for 2^(Aq)−1 is L(2^A−1)+2τ(A)−1, because the d=1 factor 2^q−1 contributes at least one ordinary leaf at q>3. These leaf inequalities count multiplicities and allow all positive A. They use only stopping primes 2 and 3.

The [Lean packet](mixed-cycle-escape.zip) checks the unaccelerated rational period, synchronized integer translation, escape under nonzero translation, and parity implications. The [independent integer verifier](verify_mixed_cyclotomic_cycles.py) replays the cycles for bounded sample denominators.
