# A kernel proof of the high-support ternary donor bound

Let S be any finite set of distinct odd primes with p=3 or p≡2 modulo 3 for every p in S. Let t be any positive integer coprime to 3. For every ordinary factor forest with stopping primes 2 and 3, the following statements now have complete standard-axiom Lean proofs.

* When |S|≥9, the individual factor Φ_(2∏S)(3^t) has at least two terminal ordinary leaves.
* Writing r=|S|, the complete donor 3^(t∏S)+1 has at least (2^r−1)+Σ_(k=9)^r binomial(r,k) terminal ordinary leaves. The Lean statement counts nonempty subsets and subsets of size at least nine directly.
* For any finite S of distinct odd primes, without a congruence restriction, the integer polynomial Φ_(2∏S)(1+2X)−1 is coefficientwise divisible by 2^r. If r≥2 its value at every integer X is divisible by 2^(r+1).

The [Lean archive](physical-cubic-support-sum.zip) includes the actual cyclotomic evaluation, all size inequalities, the forest transfer and exact multiplication over independent index subsets. It derives the required binary precision directly from an integer polynomial. The proof of this particular cubic family uses no analytic valuation formula or external arithmetic oracle.

## Proof details

At an odd argument 1+2X, adjoining a new odd prime p changes the argument to (1+2X)^p=1+2(X+2K(X)). If the current polynomial is 1+2^r A(X), then A(X+2K)−A(X) is divisible by two coefficientwise. The quotient identity for the next cyclotomic polynomial gives the next binary digit. The first prime is handled separately using the value one at the endpoint. At an actual integer X, every odd square equals one modulo eight. Consequently the final prime adjunction has X+4K instead of X+2K, giving the additional digit after cancellation of the odd previous cyclotomic value.

Modulo thirteen, U=3^t equals 3 or 9, both of order three. Every index prime 2 modulo 3 acts by inversion on this pair. Starting with X+1, all nonempty products of such primes give U² at U. If the index 3 occurs, adjoin it last: evaluating the previous polynomial at U³=1 gives one, so the result is U. Thus the final value Y is always 3 or 9 modulo thirteen. It is 1 modulo 3 and modulo 1024. At the seventh or ninth forced halving the integer 1+(Y−1)/2^i is a proper multiple of thirteen. The strict size bound comes from the complex-root lower bound in Mathlib. A single path would require this integer to be one or a prime.

For the donor sum, the product of Φ_(2∏B)(X) over all B⊆S equals X^(∏S)+1. Induction separates the two choices for the newest prime. Ordinary leaf count is additive over this product, even if prime factors coincide. Each nonempty subset contributes at least one leaf since its cyclotomic value exceeds one and is coprime to six. The checked nine-index theorem adds the second leaf on every subset of size at least nine. This gives the displayed finite bound for all r.
