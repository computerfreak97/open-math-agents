# Classification of complete binary donor paths

Let a be a positive integer. Start with the prime factors greater than three of 2ᵃ+1, counted with multiplicity. At each prime x continue with the prime factors greater than three of x+1. The forest is empty exactly at a=1,3. It is one nonempty path precisely in the following cases.

| a | Entire path |
|---:|:---|
| 2 | 5 |
| 4 | 17 |
| 5 | 11 |
| 7 | 43 → 11 |
| 8 | 257 → 43 → 11 |
| 9 | 19 → 5 |
| 11 | 683 → 19 → 5 |
| 13 | 2731 → 683 → 19 → 5 |

For every a≥14, the first multiple root or fork is detected within **four tests**. The initial root cofactor counts as test one. At odd a≥15, the respective limits are one, two and three tests for a congruent to 3, 5 and 1 modulo 6. In any unitary-perfect solution whose only repeated odd prime is three, an ordinary sibling pair represents distinct primes. The theorem applies with arbitrary contributions from the ternary seed. Both the complete equivalence and the depth bound have standard-axiom Lean proofs in the [source bundle](binary-single-path.zip).

## Arithmetic proof

Write C(a) for 2ᵃ+1 with all factors of three removed. Suppose C(a) is prime.

* For even a, C(a)=2ᵃ+1 and C(a)+1=2(2ᵃ⁻¹+1). All children of the root form exactly the complete donor forest at a−1.
* For odd a≥5 coprime to three, the lifting-the-exponent identity gives v₃(2ᵃ+1)=1. Then 3C(a)=2ᵃ+1 and 3(C(a)+1)=4(2ᵃ⁻²+1). The children form exactly the complete donor forest at a−2.
* For odd a=3m≥15, put x=2ᵐ. The factorization x³+1=(x+1)(x²−x+1) has v₃(x²−x+1)=1. The first factor has 3-part at most 3m by lifting the exponent, whereas 2ᵐ+1>3m for m≥5. The second factor exceeds 3. Both therefore have a nontrivial ordinary part, so C(a) is composite.

Each odd a≥15 reaches the third case in at most two descents, unless an earlier cofactor is already composite. Even a≥16 needs at most one additional descent. Direct arithmetic handles a=14 and gives every small entry in the table. All edges descend strictly, so an initial fork gives at least two terminal leaves. The earlier [two-vertex census](SmallCompleteDonorForests.md) treats a different size parameter.

## A divisor consequence for odd binary exponents

Suppose a is odd and the binary forest occurs in a solution with sole repeated odd prime three. Let L be its number of leaves and let k count the distinct prime divisors of a that are at least 17. Then

    L ≥ τ(a) − 1 − 1_{3|a} + k.

For every divisor d>1 of a, d≠3, the Bang–Zsigmondy theorem supplies a prime of order 2d for base two. It divides 2ᵃ+1 and is greater than three. Distinct orders give different first roots. For each prime p≥17 dividing a, substitute for the single witness of order 2p the entire ordinary forest of 2ᵖ+1. Every ordinary root of that seed has order 2p because p is prime and the only order-two divisor is three. This forest has at least two leaves by the depth theorem. The physical ordinary subtrees are pairwise disjoint since every ordinary prime occurs just once in the unitary balance. Summing gives the inequality. This last application uses the classical primitive-divisor theorem and is a written deduction from the checked depth theorem.
