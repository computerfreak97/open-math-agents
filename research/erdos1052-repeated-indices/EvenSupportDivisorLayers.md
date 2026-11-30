# An extra terminal leaf for every nonsquarefree divisor index with positive even prime count

Let M be squarefree and odd with a positive even number k of prime factors. For every odd t≥3 the individual integer Y=Φ_(2M)(2^t) contributes at least two terminal leaves in the complete ordinary factor forest with stoppers 2 and 3. The assertion allows arbitrary overlap between the primes in M and the divisors of t.

There is also a squarefree-index case at t=1. It suffices that 3∤M, 5∤M and at least one prime in M is 1 modulo 3. These results are written proofs. The [companion Lean source](even-support-divisors.zip) checks the two new elementary escapes and the repeated modulo-seven transformation. Its imported sources check the two previously established dyadic prefixes. The unrestricted cyclotomic-polynomial and divisor-sum steps below are written.

## Digits at 2, 3 and 5

Write U=2^t, S=2M and f(X)=Φ_S(X). The Möbius formula for the plus factor reads

    f(X) = ∏_(d|M) (1+X^d)^μ(M/d).

Since μ(M)=1, all factors except d=1 are 1 modulo X³. Thus Y=1+Uz with z≡1 modulo U². If t≥5 this includes z≡1 modulo 128; for t=3 it gives z≡1 modulo 32. In the squarefree case at t=1 no d with 1<d<7 occurs, so z≡1 modulo 64.

The inequality z>225 holds for U≥8 since f(U)>(U−1)^φ(S) by its complex-root product, and φ(S)≥8. For U=2 in the stated squarefree case, φ(S)≥60. Using the ordinary Möbius formula, f(2)/2^φ(S) ≥∏_(d≥1)(1−2^(−d))>1/4. For the last inequality take d=1 separately, then use ∏_(d≥2)(1−2^(−d))>1−Σ_(d≥2)2^(−d)=1/2.

Since M has at least two prime factors, f(−1)=Φ_M(1)=1. Reciprocity gives f′(−1)=−φ(S)/2. Because U+1 is divisible by 3, Taylor expansion gives

    Y ≡ 1 − [φ(S)/2](U+1)   modulo 9.

In particular Y≡1 modulo 3. Modulo 5, U has order four. For any prime p|M, f(U)=Φ_(S/p)(U^p)/Φ_(S/p)(U). The denominator is nonzero modulo 5: prime-to-5 indices give roots of their exact order, and removing a factor 5 from a squarefree index only raises the remaining cyclotomic polynomial to the fourth power in characteristic five. The order four cannot be the remaining squarefree index. Since U^p=U or U⁻¹ modulo 5, reciprocity gives Y≡1 or U^(−φ(S/p)), always ±1.

If Y≡−1 modulo 5, then the first ordinary successor has a proper divisor 5. In fact 3∤Y+1, and v₂(Y+1)=1 for t≥3 and equals 2 in the t=1 case. Suppose now Y≡1 modulo 5, hence 5|z. If Y≡1 modulo 9 then 45|z and the [aligned-prefix argument](MixedPrimeGrid.md) rules out a single path, also when t=1. This disposes of t=3, all t with 3|t or 3|φ(S), and the stated t=1 case. If Y≡7 modulo 9, then z≡3 modulo 9, since U≡2 modulo 3. Here t≥5. The signed-prefix argument in Temp1052SecondTernaryPrefix.lean applies to 5|z, z≡3 modulo 9 and z≡1 modulo 128.

## The remaining phase modulo seven

It remains to consider 3∤tφ(S) with Y≡4 modulo 9. Every prime of M other than 3 is 2 modulo 3. The element u=U modulo 7 is 2 or 4 and has order three. Construct f=(X+1) or Φ₆(X)=X²−X+1 according as 3 is absent from or present in M, then adjoin the remaining distinct primes p by f(X) ↦ f(X^p)/f(X). At each stage p takes u to u⁻¹. Neither starting polynomial vanishes on u or u⁻¹: in the second case its value is −2u. Thus the pair of evaluations transforms as

    (v,w) ↦ (w/v,v/w).

After the first prime it becomes (u⁻¹,u) with initial X+1, and (u,u⁻¹) with initial Φ₆. Each pair is fixed by further steps because u³=1. There is always at least one such prime.

If 3∤M then φ(S)≡1 modulo 3. The Taylor phase Y≡4 modulo 9 now requires t≡1 modulo 6, so u=2 and Y=u⁻¹=4 modulo 7. If 3|M then φ(S)≡2 modulo 3. Now Y≡4 modulo 9 requires t≡5 modulo 6, so u=4 and Y=u=4 modulo 7. In both cases Y≡1 modulo 8 and 1 modulo 3. The first two shifts divide only by 2, giving (Y+3)/4. It is a proper multiple of 7, which completes the proof.

## The sum for an arbitrary odd exponent

For odd A>1, let α_i be its positive prime multiplicities and put r=ω(A). The factorization of 2^A+1 has precisely one cyclotomic value Φ_(2d)(2) for each d|A. Every such factor has an ordinary prime by the Bang–Zsigmondy theorem, with the exceptions d=1 and d=3. Both exceptional factors equal 3. Multiplicities count in the physical forest even if a prime occurs in several factors.

For a nonsquarefree divisor d with positive even ω(d), set M=rad(d) and t=d/M≥3. Repeated application of the prime expansion Φ_m(X^p)=Φ_(mp)(X) for p|m gives Φ_(2d)(2)=Φ_(2M)(2^t). This divisor contributes an extra leaf. The number of even-support divisors is [τ(A)+∏_i(1−α_i)]/2, of which 2^(r−1) are squarefree. Hence

    L(2^A+1) ≥ τ(A)−1−1_(3|A) + [τ(A)+∏_i(1−α_i)]/2 − 2^(r−1).

A further disjoint addition counts each squarefree d|A with positive even ω(d), gcd(d,15)=1, and at least one prime divisor 1 modulo 3, by the t=1 case above. For example if A is squarefree, all its r≥1 primes exceed 5 and are 1 modulo 3, the bound is 3·2^(r−1)−2. No search over roots, modulus wheels, or bound on r occurs.
