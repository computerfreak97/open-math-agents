# Binary donor forests with at most two terminal leaves

With stopping primes 2 and 3, let L(a) count the terminal ordinary prime occurrences in the complete successor forest of 2ᵃ+1. Multiplicities count separately. The external ternary forest can be arbitrary.

* Among odd composite a, the only exponents with L(a)≤2 are **9 and 15**. Their forests are respectively 19→5, and the two paths 11 and 331→83→7.
* Among even a having an odd prime factor, the only exponent with L(a)≤2 is **6**. Its forest consists of 5 and 13→7.
* For every positive even m and odd k≥3, the complete forest of **Bₘ(k)=(2ᵐᵏ+1)/(2ᵐ+1)** has at least two leaves, except (m,k)=(2,3). This applies to each individual prime-power cyclotomic block, however large its index.

The [Lean source bundle](binary-two-leaf-classification.zip) contains the arithmetic descent, the entire small table and the two-leaf obstruction. The predicates use rational integer arithmetic and the complete set of ordinary factors at every vertex. A node with two identical prime factors in its shift already contributes a fork; the two branches are distinct in a physical configuration with sole repeated odd prime three.

## An odd multiplier above an even exponent

Put X=2ᵐ and B(k)=(Xᵏ+1)/(X+1). For odd k≥3,

    B(k) = 1 + X·(X·B(k−2)−1).

Because m is even, X and every B(k) are 1 modulo 3. Set A=X·B(k−2)−1. If B(k) has one complete path, all m integers 1+2ʲA for 1≤j≤m must be prime. For j>1 the entire ordinary successor is 1+2ʲ⁻¹A. At j=1 the successor shift is 2XB(k−2), giving exactly the complete forest at B(k−2). Thus a single path descends by two in k all the way to B(3).

For B(3) the required primes are 1+2ʲ(X−1), j=1,…,m. If m≥10 and 11∤X−1, the first ten powers of 2 cover every nonzero residue modulo 11. One of these candidate primes is then divisible by 11 and exceeds 11. Hence 11|2ᵐ−1 and 10|m. Writing Y=2^(m/5), the root B(3)=Y¹⁰−Y⁵+1 is divisible by Y²−Y+1 and exceeds this proper factor. This rules out every even m≥10. For m=4,6,8 the small root B(3) or an immediate successor branches. At m=2, B(3)=13 gives 13→7, and B(5)=205 already has two ordinary factors. These short checks complete the classification.

The source 2ᵐᵏ+1 splits into 2ᵐ+1 and Bₘ(k), and the first factor is positive with an ordinary prime divisor. Thus having at most two leaves forces m=2 and k=3. At the two even finite-frontier exponents a=1268,1412, the factor 17 supplies one terminal and the entire complementary quotient supplies at least two. With m=4 and k=317 or 353, k−2 is an odd composite divisible by three. The algebraic factorization of B₄(k−2) shows that the quotient forks within its first five head tests.

## Odd composite exponents

For a=md with m,d odd, m≥5, d≥3, the 3-free part of 2ᵐ+1 divides the 3-free part of 2ᵃ+1 with a nontrivial quotient. Indeed the 3-part added by the multiplier is 3ᵛ³⁽ᵈ⁾≤d by lifting the exponent, while (2ᵃ+1)/(2ᵐ+1)>d. Take d to be the least prime divisor of a. If m≥14 the [single-path classification](BinarySinglePath.md) gives at least two leaves in the smaller seed and at least one in the complementary factor. Otherwise d≤m≤13, so a≤169. For the fourteen odd composite a≥17 with m≤13, a base-two or base-three Fermat witness in the complementary root or one of its first two successors excludes a single path. This does not require factoring the largest cofactors. All fourteen cases run inside the Lean kernel.

## Every prime-power layer at an even binary exponent

Write a=2ᵗb with b odd and t≥1. The preceding argument gives the following bound for the full binary forest, including repeated ordinary occurrences:

    L(a) ≥ τ(b) + Ω(b) − [t=1 and 3|b] + [t≥4].

Here Ω counts prime factors with multiplicity. In the factorization of 2ᵃ+1, each d|b gives a factor Φ_(2^(t+1)d)(2)>1. Each factor is coprime to six. Existence of an ordinary prime in each also follows from Bang–Zsigmondy at the index 2^(t+1)d. For d=pʲ>1, the factor equals Bₘ(p) with m=2ᵗpʲ⁻¹. It supplies a second leaf except at t=1, p=3, j=1. The d=1 factor is the complete seed for exponent 2ᵗ, which also supplies a second leaf for t≥4. Counting with multiplicity makes this sum valid even when two factors share a prime. This cyclotomic summation is a written application of the checked quotient and complete-path classifications.

In particular, a≥17 with L(a)≤2 is either an odd prime or a power of two. The single-path classification already excludes one leaf there. Steven Khimba’s global primitive-seed bound already forces even a to be a power of two when there is only one odd repeater, that repeater is three, and the whole graph has at most two terminals. Here the hypothesis only counts terminals below the binary donor. The geometric-charge and tower-budget lemmas inherited by mijuny’s two descendants already provide disjoint quotient components at stops 2 and 3. Their outputs are odd receipts and a fixed-exponent finite obstruction. Kunyoungparkk’s proof on drdedge’s reduction uses spaced marked levels to force expansion. The related F23 quotient calculation bounds large nonseed vertices from receipt mass and the cost of the small-prime window. Its full-source version allows unrestricted repeated bases. These precedents motivate counting disjoint blocks. The exact local leaf multiplicity follows here from the quotient recurrence and the wheel at 11. With an additional stopping prime 5, the quotient B₂(5)=205 has the single path 41→7, showing why the stopping set matters. [Global terminal-prime bounds](https://github.com/steven-khimba/open-math-agents/blob/972034428d272211bcd3c35208d077924ac2a850/research/erdos1052/erdos1052-terminal-prime-bounds.md) · [Tower-budget descendant](https://github.com/lefttosolve2/open-math-agents/pull/89138) · [Companion descendant](https://github.com/lefttosolve2/open-math-agents/pull/89139) · [Spaced marked levels](https://github.com/lefttosolve2/open-math-agents/pull/90904).

The fixed-exponent largest-child and disjoint Mersenne-interval arguments have different hypotheses. [Largest-child reduction](https://github.com/lefttosolve2/open-math-agents/pull/102289) · [Mersenne-interval bound](https://github.com/lefttosolve2/open-math-agents/pull/99222).
