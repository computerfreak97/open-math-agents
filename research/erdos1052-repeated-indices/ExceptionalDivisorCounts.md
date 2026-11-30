# The three divisor counts above twelve through binary exponent 1500

Let n be unitary perfect, with 3 its only repeated odd prime. Write a=v₂(n), e=v₃(n), and let m be the odd part of e. Suppose a≤1500. If τ(m)>12, then e is odd. The remaining possibilities satisfy the following necessary conditions. Every displayed large letter p, q, r denotes a prime at least 877. Letters in the same product are distinct.

| τ(m) | Possible e |
|---|---|
| 13 | p¹² |
| 14 | p¹³, 3p⁶ or 5p⁶ |
| 16 | 3pqr or 5pqr |

At a=1412 the last row reduces to e=3pqr. In this case the physical terminal-three supply from the binary seed must equal 819. The ternary forest must contain the ordinary vertices 5, 7, 11, 23, 31, 47, 53, 107, 127, 191 and 383. A separate refinement for a=1268 shows that if e=p³q with p,q≥877 then the ternary forest contains 11, 31, 47 and 127, and the binary supply equals 750.

The finite exclusions use two independently implemented integer and rational calculations. The earlier source supplies the kernel-checked physical weights, disjointness and previously excluded supplies. These restrictions still admit numerical profiles. They do not establish existence of a unitary-perfect integer in any row.

## Elimination of fifteen and classification of fourteen

The previous bounds give τ(m)≤12 for even e, τ(e)≤16 for odd e, and Ω(e)≤13 for odd e. If τ(e)=15, the factorization formula τ(e)=∏(vₚ(e)+1) leaves p¹⁴ or p⁴q². The first is excluded by Ω(e)≤13. Since the sole admissible small index prime has exponent one, p and q in the latter shape are both at least 877.

For the divisors of p⁴q² there are fourteen blocks beyond the fixed factor 4. In the forward allocation the thirteenth stage is already empty. In the independently ordered reverse allocation one partial state remains at stage thirteen and none at stage fourteen. Both use nine explicit terminal labels. No final equality for the supply is needed in this case.

For τ(e)=14, the elementary possibilities are p¹³ or p⁶q. The small-index caps leave q=3 or 5 when q<877, since the multiplicity of p⁶q is seven and the caps at 7,11,13,19 are six, six, five and four respectively. For two rough primes the forward calculation is empty at the thirteenth stage. The reverse one retains one partial profile, which cannot fund the complementary binary forest. Its required unmarked gain exceeds the shared budget by 705834 integer units at scale 10⁸. This excludes the rough mixed shape. A count of thirteen forces p¹² because thirteen is prime. The earlier equality characterization at sixteen supplies the last row.

## Binary exponent 1412

For e=3pqr or 5pqr, the isolated small factor supplies the exact forest of (3³+1)/4 or (3⁵+1)/4. Both calculations account for the remaining fourteen nontrivial factors and reserve binary vertex 17. If 5 divides e, the twelve-label forward and reverse calculations each return exactly one complete mask after the common-tail charge. It has s=872. The earlier 55-chunk Lean proof excludes that supply at binary exponent 1412, independently of e.

For e=3pqr the eleven-label forward calculation leaves s=819,872,884, and the reverse leaves 819,872. The bound s≤883 and the kernel obstruction at 872 leave 819. In each calculation the remaining two masks at 819 have every indicated ternary terminal except 7 marked; the fixed small forest supplies 7 directly. The discrepancy in the s=884 intermediate profile comes from the forward calculation using a conservative dyadic ceiling.

For the a=1268 instance, both independent orders retain fourteen masks, all at s=750. Every one of those masks places 47 in the ternary forest together with 11,31 and 127. The conditional statement builds on the earlier rough p³q survivor.

## Replay

The archive regenerates both sets of interval inputs from rational arithmetic, checks their SHA-256 digests, recompiles the two C++ programs and compares the complete mask files. The interval widths and the charged unmarked terminal pool are rounded outwards. The forward method intersects two necessary terminal-chain descriptions. The reverse method tracks physical two and three subtotals and uses an independently generated small-prefix spectrum. The fixed-supply exclusions and the recorded finite shape cases come from the earlier [signed divisor archive](https://github.com/computerfreak97/open-math-agents/blob/b151a5bcfb0f9f3d9d9c0bba96c44507c3ccdd23/research/erdos1052-repeated-indices/DivisorCountsBelow1501.md) and [even-exponent results](https://github.com/computerfreak97/open-math-agents/blob/d5b21509fd960f8033dca613db7abf209a58c8c7/research/erdos1052-repeated-indices/TwelveEvenAndSevenAt1268.md). The period restrictions credit adammcarter and the earlier index-sieve contributors. The underlying forest, normalized blocks, terminal grid and shared abundance estimates credit the sources in those archives.
