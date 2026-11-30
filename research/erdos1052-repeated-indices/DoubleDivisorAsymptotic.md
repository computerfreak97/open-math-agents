# Two leaves per divisor asymptotically for bounded-order odd binary exponents

Let A be an arbitrary odd positive integer, r=ω(A) its number of distinct prime divisors, and α₁,…,αᵣ their positive multiplicities. In the complete ordinary factor forest with stoppers 2 and 3, the following written estimate holds with an absolute implied constant:

    L(2^A+1) ≥ 2τ(A) − O((r+1)2^r + Σ_i (1+α_i)^(63/64)).

Thus for each fixed bound on ω(A), as τ(A) tends to infinity the lower limit of L(2^A+1)/τ(A) is at least 2, uniformly over the prime bases. There is no requirement that their numerical values be fixed. The main new part is a deterministic individual-divisor theorem: whenever d|A, ω(d)≥2, and Ω(d)−ω(d)≥2, the single cyclotomic integer Φ_(2d)(2) has at least two ordinary leaves.

## Descent when the number of index primes is odd

Let M be squarefree and odd with odd ω(M)≥3, put f=Φ_(2M), let U=2^t with t≥1, and write Y=f(U). In the plus Möbius product, the initial factor is now 1/(1+X); the remaining factors are 1 modulo X³. Consequently

    Y=1+Uz=1−U+U²w,   w≡1 mod U.

Both f(1) and f(−1) equal 1. Thus 3|z, since U≡±1 modulo 3, and Y≡1 modulo U+1. All the integers on the following initial prefix are large: φ(2M)≥(3−1)(5−1)(7−1)=48, and for U≥4, Y>(U−1)^φ(2M)>U^4. In particular w+1>2(U+1).

If the physical ordinary forest has one leaf, its initial t−1 terms are forced dyadic shifts from 1+2^t z down to 1+2z, because 3|z. The next shift divides by exactly 2^(t+1), since z+1=Uw with w odd and 3∤w. The sole path must therefore reach w. In addition U+1 divides w+1, since Y=1−U+U²w is 1 modulo U+1.

For every **even** t≥2 this immediately rules out one leaf: w≡1 modulo 4 and 1 modulo 3. Its ordinary successor (w+1)/2 is a proper multiple of U+1. This gives a fork in every such odd-support layer of an even binary exponent.

Suppose t is odd and t≥5. Again w≡1 modulo 4. Write w+1=(U+1)B. The polynomial identity

    U²(w+1) = f(U)−1 + U(U+1)

and the Taylor expansion at −1 show

    B ≡ −(1+φ(2M)/2)   modulo U+1.

Here f(−1)=1 and f′(−1)=−φ(2M)/2 by reciprocity. If M has a prime 1 modulo 3, or if 3|M, then 3∤B. Indeed in the first case φ(2M)≡0 modulo 3; in the second, absent such a prime, it is 2 modulo 3. Further, v₂(B)=1 and B>2. An ordinary prime λ divides U+1 by Bang–Zsigmondy at exponent 2t≥10. Both λ and an ordinary prime factor of B/2 occur, counting multiplicity if they agree. Thus the successor of w is composite after removing 2 and 3.

For the general claimed divisor take M=rad(d), t=d/M. The case of a positive even ω(M) is the [even-support theorem](EvenSupportDivisorLayers.md). In the remaining case t is odd and composite. If M has no 3 and no prime 1 modulo 3, then 3∤t. Any two distinct divisors h>1 of t give distinct ordinary primitive divisors at exponents 2h of 2^(2h)−1, each dividing U+1. There are at least two such divisors even when t is a prime square. This forces two ordinary factors of w+1 in this last case as well. When 3|t, t composite implies t≥9 and the derivative argument already applies. The index identity f(2^t)=Φ_(2d)(2) follows by absorbing each index prime from t into M.

## Summing all layers

The layers with a one-prime support are pure prime towers. Uniformly in each underlying prime, the [pure tower estimate](RenewalRankBounds.md) leaves O((1+α_i)^(63/64)) possible failures among its α_i layers. Among larger supports, all possible failures are squarefree indices or indices obtained by squaring just one of the selected primes. There are at most 2^r + r·2^(r−1) such indices. The physical forest is additive under multiplication, with multiplicities. Charging up to two leaves per exceptional factor proves the estimate, including the d=1,3 stopping factors.

Masselorc and ZenithRains developed the divisor-index packet and signed Möbius approximation; in particular ZenithRains desk #323681 bounds repeated-prime charges of clean binary layers. The present descent proves an ordinary fork via the entire divisor U+1 of w+1 with no condition on the number of charged leaves. The [Lean archive](negative-mixed-layers.zip) proves the entire even-t cyclotomic leaf theorem, including the parity of the first three coefficients for arbitrary prime sets, both endpoint evaluations, quantitative size via the totient, the negative-prefix jump and the final physical forest statement. The asymptotic and the odd-t derivative argument in this note are written proofs.
