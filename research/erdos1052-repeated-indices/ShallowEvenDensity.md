# A thirteen-eighths divisor bound for all even binary exponents

For every sequence of even positive a, with A the odd part and τ(A) tending to infinity, the complete two-stopper ordinary forest satisfies

    liminf L(2^a+1)/τ(A) ≥ 13/8.

When 4 divides a the previous [mixed-layer theorem](AllEvenMixedLayers.md) already gives lower limit two. This note treats the shallow remaining case 2 exactly dividing a. The cyclotomic specialization and subset count are written. The [Lean archive](shallow-even-density.zip) checks the positive-density congruence, simultaneous occurrence of 5 and 17 in a single successor, and the finite binomial lower bound.

## A six-step obstruction

Suppose M has an even number k≥4 of distinct odd prime factors, all 2 modulo 3, and φ(M)≡1 modulo 9. Then Y=Φ_(2M)(4) has at least two ordinary leaves.

First Y≡5 modulo 256 by the plus Möbius product. Every index d>1 in the product is at least five and the exponent of 1+4 is positive. Modulo 5, use 4=−1 and Φ_(2M)(−1)=1. Modulo 17, u=4 has order four. If an index prime is 1 modulo four, adjoin it first to X+1, giving value one at both u and u⁻¹. All further adjunctions fix the pair (1,1). Otherwise every p acts by inversion, the first values are (u⁻¹,u), the second (−1,−1) and the third (1,1). Thus Y≡1 modulo 85.

For its ternary phase set x=−2 modulo 81 and Z=x+x⁻¹−2. Since x≡1 modulo 3, 9|Z and Z²=0. In the normalized plus product divide each 1+4^d by 2^d. Its ratio is −(x^d+x^(−d)) for all odd d. The signs cancel since the sum of Möbius coefficients is zero, and the combined power of two removed is 2^φ(M). The checked reciprocal recurrence gives x^d+x^(−d)=2+d²Z. Product expansion modulo Z² therefore yields

    Y / 2^φ(M) = 1 + (Z/2) ∑_(d|M) μ(M/d)d²
               = 1 + (Z/2) ∏_(p|M)(p²−1) = 1 (mod 81).

The last product is divisible by 9 since all p differ from three. In particular Y≡2^φ(M)≡25 modulo 27: the even φ(M) is 10 modulo 18. Now Y≡390661 modulo 587520. Along a single path, the first five successive divisors stripped from x+1 are 2,4,18,2,2. At the last integer x, both 5 and 17 divide x+1. Removing its powers of 2 and 3 preserves both distinct ordinary primes. This contradiction works at the very first nonnegative representative, without a lower bound on M or a primality test.

## Divisor count

The previous theorem gives a loss from 2τ(A) of at most E(s)+1_(3|A), with s the number of distinct index primes 2 modulo 3 and E(s)=max(1,2^(s−1)). If A contains an index 3 or an index 1 modulo 3, then τ(A)≥2·2^s. If an index has multiplicity ≥2, then τ(A)≥(3/2)·2^s. These cases give asymptotic ratios at least 7/4 and 5/3, respectively.

The remaining A are squarefree, with r=s primes all 2 modulo 3. Each odd-cardinality subset already gives two leaves: singleton subsets use the even-scale pure-axis result, and larger odd subsets use the odd-support theorem. Take a uniform subset and multiply the residues p−1 of its members in the order-three group {1,4,7} modulo 9. The probability that the subset has even size and its product equals 1 is at least 1/8 for r≥29.

If one index gives the identity residue, reserve its bit for parity. Among the remaining bits, when at most one nonidentity occurs the identity product has probability at least 1/2. Otherwise, hold all bits but two nonidentity ones fixed. Their four equiprobable subset products hit every element of the three-element group, irrespective of the fixed translation. Thus the identity has probability at least 1/4 before the final parity choice. If no identity bit exists, some nonidentity value occurs at least 15 times. Reserve 15 copies. For any outside group value and parity the eligible counts k among the copies form one residue class modulo six. In each class the sum of binomial(15,k) is at least 2^15/8, as checked in Lean.

Subtract the empty subset and the at most binomial(r,2) pairs for which the local lemma does not apply. At least τ(A)/8−1−binomial(r,2) additional even-cardinality indices have two leaves. All divisor factors have a baseline ordinary prime. Summing their leaves gives the finite inequality

    L(2^(2A)+1) ≥ (13/8)τ(A) − 1 − binomial(r,2).

This closes the unrestricted asymptotic argument. The present proof uses the scales 2 and 4 and stops at 2 and 3. The binary exponent and its odd part are independent of the exponent of the repeated three in a unitary-perfect application.
