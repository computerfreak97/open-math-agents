# All clean roots at proper prime powers through 53,166,625

Let e=p^h≤53,166,625 with p prime and h≥2. An ordinary clean root is a prime r>3 dividing 3^e+1 that reaches a prime z=2^A−1>3 by repeatedly taking the ordinary prime y with x+1=2y. A path can have length zero. The complete list, conditional on GIMPS's published exhaustive verification for A<84,267,107, is as follows.

| Base p | All possible r |
| --- | --- |
| 3 | 7 |
| 5 | 61 |
| Every other prime, including 2 | Empty |

This is an equivalence for arbitrary prime-power indices. It is independent of unitary perfection and the binary exponent. The factors 7 and 61 really occur at every indicated power. The complete theorem is proper_prime_power_clean_iff in Temp1052ProperPowerCleanClassification.lean. All deductions from the stated GIMPS premise have standard-axiom Lean 4.33.1 replays. [Lean archive](1052-all-proper-prime-power-clean-roots.zip) · [GIMPS verification status](https://www.mersenne.org/report_milestones/) · [GIMPS exponent list](https://www.mersenne.org/primes/).

## Primitive layers

At an odd prime base, call r a new root at p^h if it does not divide 3^(p^(h−1))+1. Its order forces p^h to divide r−1. A length-k clean path has r−1=2^(k+1)(2^(A−1)−1), so 2^(A−1)≡1 mod p^h. For every non-Wieferich prime p, lifting 2^(p−1) in the local unit group now forces p^(h−1) to divide A−1. The endpoint bound 2^A≤3^e+2 limits A to the published range.

The verified factorizations of all listed A−1, followed by the elementary bound A≤2e and a modular test, leave (A,p,h)=(4423,67,2) and (9941,71,2) for p≥5. The first forces r=2^4423−1 by the signed-predecessor obstruction and a direct residue excludes it. For the second, 2^9941>3^5041+2. Thus the exclusion of new roots at known A<84,267,107 holds for all non-Wieferich primes p≥5 without any bound on e. The finite exponent range gives p≤7291, and the complete Wieferich check through 7291 leaves 1093 and 3511. Neither prime square divides 2^(A−1)−1 at any listed index. A separate p=3 table reduces to e=9 and 27, both settled by the six-period classification. Powers of two use the earlier even-source lower bound.

## First layers

At 2000<p≤7291, any clean root gives A≤2p and p divides 2^(A−1)−1. We checked a common multiple of all integers from 2001 to 7291, factored its gcd with each admissible 2^(A−1)−1, and checked the remaining predecessor positions. Among prime p only fourteen (A,p) pairs satisfy the two conditions. Each fails the source divisibility test. The earlier six-period classification handles p≤2000. Descent through the primitive layers then gives the full table for h≥2.

The endpoint order and predecessor tests build on PrimitiveTernaryTerminal.md, EvenMersenneIndexFrontier.md and PrimitiveMersenneSourceScreen.md. The raw GIMPS list and coverage limit are external data, while all modular, factorization, source-size and descent checks above are included in the kernel proof.
