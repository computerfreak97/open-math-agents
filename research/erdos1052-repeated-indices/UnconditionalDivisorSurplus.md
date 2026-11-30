# An unconditional surplus over one leaf per divisor

Write A for the odd part of the binary exponent a. In the ordinary forest of 2^a+1, with stopping primes 2 and 3, the following bounds need no assumption on the residue classes of the primes of A.

* If a is even, L(2^a+1)≥⌊3τ(A)/2⌋−2 for every A.
* If a=A is odd and squarefree with r=ω(A)≥290, then L(2^A+1)≥(1+1/1024)τ(A)−r−2.
* For arbitrary odd A, as τ(A) tends to infinity the lower limit of L(2^A+1)/τ(A) is at least 1+1/1536. The earlier [bounded-ω result](DoubleDivisorAsymptotic.md) gives 2 when ω(A) stays bounded.

These are written counting and transfer arguments. The [Lean archive](unconditional-divisor-surplus.zip) includes the complete even-scale odd-support theorem, the older exact even-scale pure-axis theorem, the new finite affine progressions, the reciprocal quadratic-difference identities and the finite binomial inequalities used below.

## Even binary exponents

Write a=2^v A with v≥1. Factor the seed by its divisor indices d|A. Every individual factor has at least one ordinary prime, since its full index 2^(v+1)d is divisible by four and admits a primitive divisor. At d>1 set M=rad(d), t=2^v d/M, U=2^t, and Y=Φ_(2M)(U).

Whenever ω(M)=1, Y=(U^p+1)/(U+1). Our older [classification of all even-scale quotient paths](BinaryTwoLeafForests.md) gives two leaves unless t=2 and p=3. Whenever ω(M) is odd and at least three the [even-scale theorem](DoubleDivisorAsymptotic.md) gives two leaves unconditionally.

Now suppose ω(M) is positive and even. Then Y=1+Uz with z≡1 modulo U². If a prime in M is 1 modulo 3, or if 3|t, Taylor expansion at 1 gives Y≡1 modulo 9. Also U≡±1 modulo 5 and Φ_(2M)(±1)=1. At t≥4 the aligned dyadic obstruction applies. At t=2, if an index prime is 1 modulo 3, Y≡1 modulo 9 and modulo 5. Modulo 1024 it is either 5 or 709. Indeed the only possibly visible small index prime is 3: without 3 the initial factor is 1+4; with 3 it is the reciprocal of Φ₆(4)=13. The two progressions modulo 46080 have remainders 29701 and 3781. Starting above twice the modulus, each reaches a proper multiple of 5 in four ordinary shifts. In this t=2 mixed case with a prime 1 mod3 the least possible totient is φ(42)=12, and 3^12>2·46080.

Let B be the largest divisor of A all of whose prime divisors are 2 modulo 3. For the remaining even-support failures no prime 1 modulo 3 occurs, and 3∤t. If 3|A, every divisor of B permits at most one extra choice involving 3: its exponent is either zero or one (a higher exponent makes 3|t), and the even support parity determines which. This gives at most τ(B)≤τ(A)/2 possibly failing mixed factors.

If 3∤A, the remaining d divide B. Modulo 7, when t≡1 modulo 3, U=2 and each prime of M acts by inversion on the order-three arguments. As in the [modulo-seven quotient proof](EvenSupportDivisorLayers.md), Y=U⁻¹=4. In this case even t≥4; the first two dyadic shifts reach a proper multiple of 7. Failures therefore require t≡2 modulo 3. Since the support of d is even, this requires v+Ω(d) odd. Among the divisors of B there are at most ⌈τ(B)/2⌉ of either multiplicity parity: the difference of the counts is the product of the alternating sums for the individual prime powers, either zero or one. This bounds the possible mixed failures by ⌈τ(A)/2⌉. Charging one more missing leaf for d=1 and one for the exceptional pure-axis case proves the first bound.

## All selected primes are 2 modulo 3

Let M be a squarefree product of an odd number k≥3 of such primes. If φ(M)≡1 modulo 27, then Φ_(2M)(2) has at least two ordinary leaves. The four inputs to this deduction are:

* Its value Y is 4 modulo 7 by the order-three inversion calculation.
* Modulo 2048 the only possible visible index prime is 5. If 5 is absent, Y≡1/3≡683. If 5 is present, Y≡Φ₁₀(2)=11. These follow from the exact plus Möbius product, with every other index prime at least 11.
* Y≡22 modulo 81, by the reciprocal calculation below.
* Those input residues give 187051 or 1003531 modulo 1161216. Starting above twice this modulus, the three ordinary shifts have divisors (4,108,2) or (4,108,4). Their last integer is a proper multiple of 7. At the second representatives the values are respectively 1561 and 1253. The size hypothesis holds since φ(M)≥(5−1)(11−1)(17−1) and Φ_(2M)(2)>2^φ(M)/4.

To prove the third congruence set x=−2 modulo 81, so x≡1 modulo 3. Write Z=x+x⁻¹−2; then 9|Z since Z=(x−1)²/x and Z²=0 modulo 81. For every j≥0 the quadratic identity

    x^j+x^(−j) = 2+j² Z   modulo 81

follows by induction from the usual order-two recurrence. In particular, for an index prime p≠3 the reciprocal normalization g_p(x)=x^(−(p−1)/2)Φ_p(x) has the form p+cZ, with c=Σ_(i=1)^((p−1)/2)i². At x^j its value is p+cj²Z. Adjoining two more distinct primes q,r normalizes Φ_(pqr) to g_p(x^(qr))g_p(x)/(g_p(x^q)g_p(x^r)). The denominator is a unit since p≠3. The numerator minus denominator is pcZ(q²−1)(r²−1), which vanishes modulo 81. All further normalized prime adjunctions divide unit residues equal to one, since the same calculation holds at every odd power of x. Thus Φ_M(x)=x^(φ(M)/2) modulo 81. Since 3∤M and M is odd, Φ_(2M)(2)=Φ_M(−2). The unit −2 has order 27 modulo 81; φ(M)/2 is 14 modulo 27 under the hypothesis. Finally (−2)^14=22 modulo 81.

## Counting squarefree divisors

If a squarefree A has a prime 1 modulo 3, select one such prime and exclude 3 and 5. At least one sixteenth of its divisors have these choices and an even support size: after fixing at most three bits there is at least one independent parity bit. The [squarefree even-support theorem](EvenSupportDivisorLayers.md) gives an extra leaf to every one.

Otherwise exclude the index prime 3, costing at most a factor two. The remaining b≥289 primes are all 2 modulo 3. Their p−1 lie in the multiplicative group G={1 modulo 3} modulo 27, which has order nine. Some common residue u occurs at least 33 times. Let h be its order, hence 1,3 or 9. In any finite group of order N, sums or products of independently selected elements, each chosen with probability 1/2, give every supported atom probability ≥2^(−(N−1)). Each step either expands the support, which can halve its smallest mass, or translates the support to itself, preserving the lower bound. There are at most N−1 strict expansions.

Reserve respectively 1,5,33 copies of u when h=1,3,9. Among the other factors the product lies in the identity coset of G/⟨u⟩ with probability at least 2^(−(9/h−1)). Conditional on those factors, the reserved subset size must meet one class modulo 2h to give joint product 1 and odd selected size. This is possible since h is odd. For h=1 every parity occurs once in two choices. For h=3 every class modulo six occurs among sizes 0,…,5 with probability ≥1/32. For h=9 every class modulo 18 has probability ≥18156204/2^33≥1/512. In all three cases the joint event has probability at least 1/512. Subtract at most r singleton subsets. All the larger odd subsets qualify by the modulo-81 calculation. Counting the initial exclusion of 3 gives the claimed 1/1024. All divisor factors except d=1,3 already have a baseline leaf by the primitive-divisor theorem.

## Allowing multiplicities at odd binary exponents

If two index primes occur at least twice in A, at least one ninth of all divisors have both exponents at least two. Each such mixed divisor has at least two leaves by the [nonsquarefree divisor theorem](DoubleDivisorAsymptotic.md). If just one index prime has exponent at least three and there is another index prime, at least one eighth of all divisors have the first exponent at least three and contain the second. The same theorem applies. A pure prime power is covered by the uniform [tower bound](RenewalRankBounds.md).

The remaining A are squarefree or have exactly one squared prime and all other primes simple. In the latter case two thirds of the divisors are squarefree and are uniform among the subsets of the support. Applying the squarefree excess gives 1/1536 times τ(A), less O(r+1). Along this remaining family with τ(A)→∞, necessarily r→∞ and (r+1)/τ(A)→0. This proves the third claim.
