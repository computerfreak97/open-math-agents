# Branching in the prime-power layers of the ternary donor

Fix an odd prime p, including p=3. Write m=p^k and Cₖ=(3^(mp)+1)/(3^m+1). All but O_p(K^(49/50)) ranks in each interval of K consecutive nonnegative k have a fork in the complete ordinary forest of Cₖ, stopped at 2 and 3. For p≡3 mod 4 the constant is absolute. For p≡−1 mod 512 every k≥1 has a fork. The result counts branching somewhere in the complete layer. It supplies no fixed bound on how many starting vertices one must inspect to see the fork in all the density-one cases.

In particular the ordinary forest of 3^(p^c)+1 has at least 2c−O_p(c^(49/50)) leaves. Each factor Cₖ exceeds one, is odd, and is 1 mod 3. The prefix product of the c factors, times 4, is the seed. For odd e divisible by p^c the same lower bound holds for the forest of 3^e+1. These bounds concern leaves with multiplicity before imposing the unitary-perfect balance.

## A fair binary input

Start the ternary coordinate at the rational number y=1 because Cₖ≡1 mod 3^m. Let z be Haar-uniform on the odd 2-adic integers and let r be any fixed residue modulo 5. At each ordinary step replace each coordinate by (coordinate+1)/(2^u3^b), with u=v₂(z+1) and b=v₃(y+1). The exceptional 2-adic input which equals −1 at one of finitely many stages has measure zero. Conditional on the earlier history, u≥1 has probabilities 2^(−u). After reading that valuation, the next z is again uniform on the odd integers because the factor 3^b is a unit. The value b is determined by the previous trajectory.

When r+1 is nonzero modulo 5, one of the four possible classes of u mod 4 takes the next r to −1, because 2 generates the nonzero residues. Its probability is at least Σ_{j≥1} 2^(−4j)=1/15. If r=−1 the next state is already zero. Thus with probability at least 1−(14/15)^N a zero residue occurs by step N+1.

The reduced denominator of y is always a power of 2 at most 2^S, where S is the binary valuation spent so far. The numerator is positive, coprime to 3, and at most the denominator. Indeed adding one and removing the exact ternary power takes the ternary valuation back to zero, and division by at least two preserves y≤1. Consequently b≤S+1 at the next step. Through N+1 steps the probability that S>4(N+1) is at most (81/128)^(N+1), by the conditional expectation E[(4/3)^u]=2. The test therefore fails with probability at most

    (14/15)^N + (81/128)^(N+1).

The successful test needs J=4(N+1)+1 binary digits. It uses at most V=(N+1)(4(N+1)+1) ternary valuation, plus a guard digit. If m≥3V+J+8 the actual integer Cₖ follows the test until the hit and every tested integer exceeds 5. This follows from Cₖ≥3^m and the bound 2^J3^V on the amount removed. A proper factor 5 rules out a single path.

## Distribution of ranks

Let s=v₂(p−1), t=v₂(p+1). On either parity k=r+2h, the exact 2-adic distance between X=3^(p^k) at h and h′ has valuation 2+s+t+v₂(h−h′). This follows twice from the elementary even-exponent formula v₂(v^d−1)=v₂(v−1)+v₂(v+1)+v₂(d)−1 for odd v. It follows by repeated difference of squares, since v^(2i)+1 is 2 mod 8 for even exponents of v.

Put Y=−X, so Y≡1 mod 4. The polynomial f(Y)=1+Y+⋯+Y^(p−1) gives Cₖ. At Y=1+y, its coefficient of y^i is binomial(p,i+1). Its difference quotient at two arguments congruent to 1 mod 4 has 2-valuation exactly s−1. The linear coefficient is p(p−1)/2. For i≥2, use i(i+1) binomial(p,i+1)=p(p−1) binomial(p−2,i−1). The i-th term of the difference quotient gains at least 2(i−1) from y and the other argument, and v₂(i(i+1))≤2(i−1). Thus every nonlinear term is divisible by 2^s.

The ternary layer values on a rank parity fill a binary residue ball of precision 1+2s+t uniformly. As in the [binary-donor proof](PrimePowerRankDensity.md), the scaled isometry implies exact bijections at every finer finite level. The relative mass of a bad set inside this ball is at most 2^(2s+t) times its mass among the odd integers. The initial mod-5 residue is constant on each parity. The test of precision J has period dividing 2^J in h.

Take N=⌊(log₂K)/4⌋−3 for large K. O(log K) omitted small k suffice to ensure m≥3V+J+8; the remaining ranks are counted by whole periods and at most one incomplete period. The exceptional count is O(log K+K·2^(2s+t) (14/15)^N). The finite inequality 2^4·14^50<15^50 gives the claimed 49/50 exponent.

## Large v₂(p+1)

For t≥9 there is a finite certificate independent of k≥1. Since X≡3 mod 4,

    v₂(Cₖ−1/X) = v₂((X^(p+1)−1)/(X(X+1))) = t.

At even k, X agrees with 3 modulo 512. At odd k it agrees with 1/3. Thus Cₖ modulo 512 agrees with the rational 1/3 at even k or 3 at odd k. The corresponding initial mod-5 residues are 2 and 3 because p≡3 mod 4. Keep the ternary coordinate at y=1. The two rational trajectories give these finite traces through the first zero residue.

| Starting binary rational | Starting residue mod 5 | Steps | Total binary valuation | Total ternary valuation |
| --- | ---: | ---: | ---: | ---: |
| 1/3 | 2 | 3 | 5 | 3 |
| 3 | 3 | 5 | 8 | 2 |

Since m≥p≥511, size and precision suffice. The remaining p≡3 mod 4 satisfy s=1 and t≤8, giving the uniform constant for this congruence class. At p≡1 mod 4 the distortion factor in the general argument depends on s. The [Lean congruence packet](six-prime-rank-escape-classes.zip) checks the two ternary and four binary affine implications with standard axioms. Its hypotheses are the stated moduli and sufficient initial size. The [four binary traces and two ternary traces](verify_prime_power_rank_density.py) are finite rational calculations. This density argument and its rank application are written proofs.

The separate index-23 calculation in the F23 collaboration concerns a binary donor: its factors are Φ_(2·3^(j+1))(2^(2^23)). It gives a high proportion of two-root or early-fork layers with a fixed extra repeated prime and a bound of five inspected positions. The theorem here has stopping set {2,3}, covers arbitrary fixed p, and permits the inspection depth to depend on the desired exceptional density. The common method uses disjoint cyclotomic blocks and modular tests. Earlier general block and forest credits are in [the companion source](MixedRankAndPrimeDivisorLeaves.md).

The [full Lean donor join](high-rank-donor-forks.zip) proves branching at every positive k under 3^14|p+1 for the binary donor, or 512|p+1 for the ternary donor. It includes the rank powers, modular transfers, affine escape classes and final no-single-path statements. The corresponding density estimates remain written. The [several-stopping-primes extension](SeveralStoppingPrimesRankDensity.md) treats odd donors and arbitrary fixed finite sets of stopping primes.

The [renewal estimate](RenewalRankBounds.md) sharpens the exponent by charging the digits read through the first forced factor.
