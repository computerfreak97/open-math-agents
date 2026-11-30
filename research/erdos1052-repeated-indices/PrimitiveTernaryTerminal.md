# An order condition on primitive ternary roots

Suppose an ordinary prime r divides 3ᵉ+1 and follows halving steps through ordinary primes to z=2ᴬ−1. If an odd positive m divides r−1, then **lcm(2, ordₘ(2)) divides A−1**. Indeed, letting k count the halving steps gives r−1=2^(k+1)(2^(A−1)−1). Also A is an odd prime. [Lean proof of the order condition](1052-ternary-primitive-terminal-index.zip)

Consider e=pʰ for a prime p≥5 and h≥1. Suppose r divides this seed and does not divide 3^(p^(h−1))+1. Then pʰ divides r−1. If the least common multiple of 2 and the multiplicative order of 2 modulo pʰ equals φ(pʰ), **A=φ(pʰ)+1**. This follows by combining the divisibility above with 2ᴬ≤3ᵉ+2 and 3ᵖ≤2^(2(p−1)). If p is 2 modulo 3 and h is even, the required A is a multiple of 3 larger than 3. Consequently every ordinary root from the primitive layer departs from the halving chain in that case, for any size of the binary exponent. [Standard-axiom prime-power and residue proofs](1052-ternary-primitive-terminal-index.zip)

At h=1 the same criterion forces A=p. In particular, primality of 2ᵖ−1 is necessary for a clean root whenever the parity-adjusted order is maximal.
