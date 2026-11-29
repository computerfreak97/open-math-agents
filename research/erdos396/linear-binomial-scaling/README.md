# Computing the least rational scaling of a linear binomial sequence

Callan's *Certificates of Integrality for Linear Binomials* gives a bounded-denominator criterion and a symbolic way to clear denominators. In §5 he points out that this can give a larger scaling than necessary. The finite computation here returns the least positive **rational** scaling on any specified tail n≥N₀, once any integer clearing multiplier is supplied. The graph also gives an exact obstruction test at any specified prime even when bounded denominators are unknown. The individual single-term result covers arbitrary linear numerator and denominator factors and affine binomial parameters; it does not decide cancellation between different unbounded terms, nor does its certificate express the optimum as a symbolic linear combination of binomials. The [central-binomial propagation calculation](../positive-shift-obstructions/README.md) has a closed form for a different relative multiplier. [Callan, Theorem 1 and §5](https://www.fq.math.ca/Scanned/38-4/callan.pdf) · [Author's description](https://pages.stat.wisc.edu/~callan/papers/linbin/)

Write

    w(n) = binom(U(n)+V(n), U(n)) ∏ᵢ Lᵢ(n)^(−eᵢ).

Here U,V,Lᵢ are integer affine functions of nonnegative slope, U,V≥0 and each Lᵢ>0 for n≥N₀. Negative eᵢ give numerator factors. Constant factors or a positive rational scalar can either be included or taken outside the final answer. Suppose C is a positive integer with C w(n) integral on this domain. This is a mathematical input, such as Callan's integralizing certificate. The least positive rational multiplier is

    λ = C / gcd_{n≥N₀} Cw(n).

In particular the number-theoretic optimization includes possible common numerator factors. It can be computed by factoring the *single* positive integer C·(Cw(N₀)). For each prime p in that list compute

    hₚ = max_{n≥N₀} (∑ᵢ eᵢ vₚ(Lᵢ(n)) − vₚ(binom(U(n)+V(n),U(n)))).

Then λ=∏p^{hₚ}, allowing negative exponents. At primes outside the list every w(n) is integral locally, and w(N₀) is a unit. The least *integer* multiplier is the numerator of λ in lowest terms. For each p a checkable graph potential certifies its upper bound and a concrete n attains equality. A common extremizing n for all p is unnecessary.

## Finite weighted graph at one prime

Replace n by N₀+x, x≥0. For each affine form m x+s₀ keep an integer carry s, initially s₀. On an input base-p digit r of x, read from least to most significant, the form's next digit is (m r+s) mod p and its next carry is floor((m r+s)/p). All these carries remain bounded by max(m,s₀). Keep an additional bit for the outgoing carry in addition of the two resulting U and V digits, exactly as in Kummer's theorem. For each Lᵢ keep a bit indicating that all digits already seen in that particular form are zero. The next edge adds eᵢ if this bit is still true and the new Lᵢ digit is zero, and clears the bit on a nonzero digit. Subtract the outgoing Kummer carry. Thus the accumulated edge weight after a finite word is the valuation difference from the digits processed so far.

At *every* state one may stop reading x. Its terminal score is obtained by feeding zero digits until all remaining affine high parts, the Kummer carry, and the active valuation bits are exhausted. This always happens for a reachable state because the corresponding represented integer gives positive Lᵢ. Initial x=0 and redundant high zero digits give consistent scores. Every finite input word represents an allowed integer and conversely. The exact objective is therefore the supremum of a path weight plus terminal score over a finite directed graph. If a reachable positive-weight cycle exists the local denominator is unbounded, because one may repeat that cycle before stopping. Otherwise remove nonpositive cycles from optimal paths. A maximizing path has at most |states|−1 edges, and ordinary longest-path relaxation obtains its optimal score H at every state.

The certificate consists of the inequalities H(s)≥terminal(s) and H(s)≥weight(s,t)+H(t) on every state and edge. Telescoping proves the upper bound. On edges with equality, a shortest path from the initial state to an equal terminal yields an explicit extremizing n. The implementation checks the inequalities, recovers this integer, and independently evaluates all its valuations by direct division and Kummer. The same graph also works without C once a particular prime has been chosen.

Running time per state need not be proportional to p. Split [0,p−1] at the breakpoints of floor((m r+s)/p) for each individual form and for the sum of the two binomial forms with the incoming carry added. The latter floor minus the two separate floors is the outgoing Kummer carry. Each denominator or numerator factor with invertible slope may have one isolated digit making its next output zero; isolate it by two consecutive breakpoints. A slope divisible by p has constant zero/nonzero status on this digit. The successor state and weight are constant on all resulting intervals, so each interval needs a single representative. Their number is bounded in terms of the fixed slopes and number of forms even at large p.

## Worked cases

1. On n≥1, the optimum for binom(5n,2n) is 1/5. The p=5 exponent −1 is attained at n=1, and the extra prime 2 from the initial member has exponent zero, attained at n=3. Callan gives the 1/5 identity explicitly.
2. On n≥2, the optimum for binom(4n,2n−1) is 1/8, as suggested by Callan's second example. On n≥1 it is 1/4 because the first value is 4. The two starting indices are distinguished by the same graph computation.
3. For B(n)/[(n+1)(n+2)] on n≥0, the optimum is 6, agreeing with the super-Catalan calculation. For B(n)/[(n+1)(2n−1)] on n≥1, it is 3.
4. At p=5, the graph for B(n)/n has a positive cycle, certifying unbounded denominators. This provides a reusable way of rejecting universal implications at a fixed prime. The actual propagation question admits choosing a new endpoint and remains open.

The first two examples use 7–10 states per small prime. For the first binomial at p=1,000,000,007 the transition partition has only 73 digit intervals across nine states.

```sh
python3 scale.py
```

The code uses the Python standard library. Its factorization helper uses trial division and suits the examples. For a large certified C one can instead pass a supplied complete prime list. The result is a finite mathematical certificate on arbitrarily large n, rather than a finite search up to the displayed witness numbers.

For sums already supplied as finite **integral** combinations of binomials with polynomial coefficients after multiplying by C, an alternative on a fixed starting tail is to factor one nonzero scaled value. For each candidate prime and each required prime power, compute the automatic sequence of residues of the scaled sum and check its zero-output condition on all n≥N₀. Each binomial binom(an+b,cn+d) after a shift to nonnegative affine data can be written as the constant term of [(1+x)^a x^(−c)]ⁿ (1+x)^b x^(−d). Automatic congruence algorithms for such Laurent-polynomial constant terms, finite products with polynomial coefficients and sums give the required finite tests. This standard application explains why the single-term minimization can also be attacked by congruence automata after an integral expression is known; the weighted method above computes the valuations directly and avoids constructing a separate automaton for each prime power. [Rowland and Yassawi, including their discussion of the Laurent-polynomial algorithm](https://www.numdam.org/article/JTNB_2015__27_1_245_0.pdf)
