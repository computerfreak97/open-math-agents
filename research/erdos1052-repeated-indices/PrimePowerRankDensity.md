# Almost all binary prime-power layers branch

For each prime p≥5 let Bₖ=(2^(p^(k+1))+1)/(2^(p^k)+1). Its ordinary forest factors the integer, omits factors 2 and 3, and continues from each prime q>3 by factoring q+1. There is an **absolute** C such that every interval of K consecutive nonnegative ranks k has at most C K^(199/200) single-path forests. For p≡1 mod 3 the exact answer is already known. Only k=0 and p=7 or 13 can give a single path. The argument below concerns p≡2 mod 3. It also works for a fixed odd composite index p≥5 in this residue class.

Consequently the complete ordinary forest of 2^(p^c)+1 has at least 2c−O(c^(199/200)) leaves, uniformly in p≥5. The factor at each rank is odd and prime to 3 because Bₖ≡p mod 3. It exceeds one. Its complete forest therefore has at least one leaf, and it has at least two whenever the single-path test fails. Multiply the c successive factors and use additivity of leaf count, including multiplicities. For odd a divisible by p^c the entire binary seed inherits the same lower bound. The [prior Lean packet](MixedRankAndPrimeDivisorLeaves.md) proves the leaf-count bridge and simultaneous addition over different prime divisors. The density estimate is a written proof.

## A deterministic test with two local coordinates

If an ordinary integer x>5 lies on a single path, it is prime. Its next ordinary integer is obtained by dividing x+1 by the exact powers of 2 and 3 in x+1. If any resulting integer exceeds 5 and is divisible by 5, the initial forest branches. The congruence calculations below model just this necessary condition, even when an earlier integer is already composite.

Put m=p^k. Initially Bₖ≡1 mod 2^m. Replace this binary coordinate by the exact rational number A/D=1 for the first part of the trajectory. Independently choose a ternary coordinate z uniformly in 2+3ℤ₃, and fix any residue r modulo 5. Each step computes u=v₂(A/D+1) and b=v₃(z+1), then replaces all three coordinates by (coordinate+1)/(2^u 3^b). The mod-5 denominator is always invertible. The isolated point z=−1 and all finite preimages may be discarded, since each has measure zero.

Call a step with z≡−1 mod 3 a payment. The first step is a payment. At all later times the binary rational has the reduced form A/3^h with A odd, 0<A<3^h and h the sum of previous payments b. At a payment the first denominator is introduced or enlarged by 3^b. Once h>0 the numerator of A+3^h is prime to 3. Its positivity and the bound A/3^h<1 persist at a zero-payment step as well.

**Another payment comes in finite time.** If z≡1 mod 3, then b=0. An even u makes the new ternary residue equal to −1. For D=3^h, the successive odd numerators at zero-payment steps are obtained by taking (A+D)/2^u. Fill in the removed divisions by 2. This gives the permutation of the reduced residues modulo D which takes each integer in [1,D) to its half if even, or to (A+D)/2 if odd. It is multiplication by the inverse of 2 and reaches every reduced residue. Indeed 2 has order 2·3^(h−1) modulo D, since v₃(4^j−1)=1+v₃(j). The latter follows by cubing 1+3^l w with 3∤w and expanding, and by raising to an exponent prime to 3. At an odd numerator with even v₂(A+D) a payment follows. Such a numerator is 1 for odd h, 7 for h=2, and 11 for even h≥4. Thus at most D+2 ordinary steps are needed from one payment to the next, and each u≤1+log₂D in that interval.

**A payment exposes a factor 5 with uniform positive probability.** Conditional on the digits read so far, the current z at a payment is uniform on −1+3ℤ₃. The exact b≥1 has probabilities 2/3^b. Conditional on b, the next z is uniform on the ternary units. Reading its residue and taking subsequent zero-payment steps preserves the uniform law on the resulting residue classes because these steps have unit denominators at 3. The next payment exists by the preceding paragraph. In particular the successive b have this same conditional law at every past history.

If r=−1, its next value is already zero. Otherwise the nonzero residue (r+1)/2^u can be taken to −1 by dividing by 3^b with b in one of the four residue classes modulo 4. The least probability of one class under the payment law is Σ_{j≥1}2/3^(4j)=1/40. At that step or the immediately following one, a residue becomes zero. The probability that none of the first N payments triggers this event is at most (39/40)^N, for every initial residue r.

## Finite precision and the rank count

Continue the local process even after a hit in order to bound the precision. Let S be the sum of b at the first N+1 payments. Since the conditional expectation of (3/2)^b is 2, the probability of S>4(N+1) is at most (32/81)^(N+1). Put H=4(N+1), D₀=3^H, J=H+1, and U=(N+2)(D₀+3)(2+2H). On trajectories with S≤H, the total number of binary digits needed through these payments is at most U, including a guard digit. This follows from the preceding waiting-time bound and u≤1+log₂D₀. The ternary calculation reads at most J digits because every nonzero payment uses b digits and needs one guard digit. The good event is detected by finite prefixes modulo 3^J. If the ternary budget runs out, that cylinder can be counted as bad. The bad mass in the initial ternary residue class is at most

    (39/40)^N + (32/81)^(N+1).

When m≥U+2H+5 the actual Bₖ, starting congruent to 1 modulo 2^m, follows the same valuations and the same mod-5 trajectory until a hit. Each division consumes exactly u binary digits and b ternary digits. Since Bₖ≥2^m, every integer along the tested prefix is larger than 5 after division by the combined factor ≤2^U 3^H. Thus a modular hit really is a proper factor.

For each parity k=r+2t, let X=2^(p^k) and f(X)=X^(p−1)−X^(p−2)+⋯−X+1, so Bₖ=f(X). On two distinct parameters t,t′ the elementary prime-three lifting formula gives

    v₃(X(t)−X(t′))=1+v₃(p²−1)+v₃(t−t′).

All values X are −1 mod 3 and f′(−1)=−p(p−1)/2 is a 3-adic unit. Factoring f(X)−f(Y) shows that f preserves the displayed valuation exactly. Set s=v₃(p+1)=v₃(p²−1). On each parity the map t↦Bₖ therefore fills a residue ball of precision 1+s uniformly. At every finer finite level this follows directly by injection between two sets of the same cardinality. The ball lies inside 2+3ℤ₃, so a set of bad cylinders has mass at most 3^s times its normalized mass there. The initial mod-5 value is fixed on each parity because p^k mod 4 is fixed. At precision J the preimage is periodic in t with period dividing 3^J.

For now suppose s≤13. For large K take N=⌊(log₃K)/4⌋−3, so 2·3^J≤K. In an interval of K consecutive ranks the count of each periodic set is at most twice its periodic density times K. Omit the at most 20(N+1) small ranks k with k<20(N+1). At every other rank 5^k≥U+2H+5 by the displayed formulas. This gives an absolute upper bound O(log K + K·3^13 (39/40)^N) for the single-path count. Since 3·39^50<40^50 this is O(K^(199/200)). The constant can absorb bounded K.

## The remaining high ternary valuations

If 3^14|p+1, all k≥1 branch. Here m≡(−1)^k mod 3^14, and m is odd, so X agrees modulo 3^14 with 2 at even k and 1/2 at odd k. Moreover

    Bₖ−1/X = (X^(p+1)−1)/(X(X+1)),

whose ternary valuation is exactly v₃(p+1) by the same lifting formula. Thus the ternary starting coordinate can be taken as the rational z=1/2 at even k or z=2 at odd k. Since m≥p≥3^14−1, there is ample binary precision and size. For p≡1 mod 4, Bₖ≡1 mod 5 at both parities. For p≡3 mod 4, Bₖ≡3 mod 5 at even k and 2 mod 5 at odd k. Starting the binary rational at 1, divide each successor by the two recorded exact prime powers. The four cases have these total requirements through the first zero mod 5.

| Initial z | Initial residue mod 5 | Steps | Total binary valuation | Total ternary valuation |
| --- | --- | ---: | ---: | ---: |
| 1/2 | 1 | 4 | 6 | 2 |
| 1/2 | 3 | 2 | 3 | 1 |
| 2 | 1 | 3 | 4 | 4 |
| 2 | 2 | 13 | 22 | 13 |

The explicit finite calculations use at most 23 binary digits and 14 ternary digits. At k=0 the previously checked complete binary single-path classification covers these large odd indices. The special high-valuation argument makes the constant in the rank count independent of p.

The [integer and rational verifier](verify_prime_power_rank_density.py) replays the four traces and arithmetic inequalities independently. The separate [Lean source for the immediate p=5 congruences](prime-rank-thinness.zip) proves branching at each positive k≡0 or 5 mod 6 and the shared-recipient bound for arbitrary odd p. The probability and rank-transfer proofs above are written mathematics. Earlier global terminal bounds appear in [Steven Khimba's primitive-seed argument](https://github.com/steven-khimba/open-math-agents/blob/972034428d272211bcd3c35208d077924ac2a850/research/erdos1052/erdos1052-terminal-prime-bounds.md). The modular escape strategy is related to [Ford's prime-chain sieve](https://arxiv.org/abs/1212.3498) and the [previous fixed-stopper result](FixedStoppingSets.md). Here the sampled variable is the layer rank in one fixed cyclotomic tower, and the prime-power modulus used to advance from one ternary payment to the next is determined by the current binary rational.

The [full Lean donor join](high-rank-donor-forks.zip) proves branching at every positive k under 3^14|p+1 for the binary donor, or 512|p+1 for the ternary donor. It includes the rank powers, modular transfers, affine escape classes and final no-single-path statements. The corresponding density estimates remain written. The [several-stopping-primes extension](SeveralStoppingPrimesRankDensity.md) treats odd donors and arbitrary fixed finite sets of stopping primes.

The [renewal estimate](RenewalRankBounds.md) sharpens the exponent by charging the digits read through the first forced factor.
