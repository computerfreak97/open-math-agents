# Exact local precision of a normalized cyclotomic value

Let n≥3, let ℓ be a prime and let x be an integer different from 1 with h=νℓ(x−1)≥1. For ℓ=2 require h≥2. Write J₂(n)=n²∏_(p|n)(1−p⁻²). Then

    νℓ(Φ_n(x) − Φ_n(1) x^(φ(n)/2))
       = νℓ(Φ_n(1)) + 2h + νℓ(J₂(n)) − νℓ(24).

The first nonzero digit is the digit of Φ_n(1)J₂(n)(x−1)²/24 at this valuation. This gives the precise local normalization for binary and ternary divisor layers of arbitrary index and prime multiplicity. It refines the [previous modulus-81 calculation](UnconditionalDivisorSurplus.md).

## Proof

Use the ℓ-adic logarithm w=log(x), convergent on the specified ball, with νℓ(w)=h and w/(x−1)≡1 modulo ℓ. Define R_n(X)=Φ_n(X)/(Φ_n(1)X^(φ(n)/2)). In formal power series,

    log R_n(exp w) = Σ_(j≥1) B_(2j) J_(2j)(n) w^(2j)/[(2j)(2j)!].

This is the classical Bernoulli–Jordan expansion in logarithmic coordinates. It follows either by change of coordinates in Herrera-Poyatos and Moree, Theorem 3.3, or directly by applying the Möbius product to log((exp(dw)−1)/(dw))−dw/2 for d|n. The constant factors ∏d^μ give Φ_n(1), the linear terms cancel the normalizing power, and the sum of d^(2j) against μ(n/d) is J_(2j)(n). [Herrera-Poyatos and Moree](https://arxiv.org/html/1805.05207#S3)

The quadratic term is J₂(n)w²/24. The product formula for Jordan totients gives J₂(n)|J_(2j)(n), since p²−1 divides p^(2j)−1 for every p. The von Staudt–Clausen theorem gives νℓ(B_(2j))≥−1. Every later term therefore has strictly greater valuation than the quadratic term once

    1 + νℓ(2j) + νℓ((2j)!) < (2j−2)h + νℓ(24)  for j≥2.

For ℓ odd, νℓ(2j)=νℓ(j)≤j−2, using 3^(j−1)>j. Legendre's bound gives (ℓ−1)νℓ((2j)!)<2j. At ℓ=3 the factorial valuation is at most j−1, and ν₃(24)=1. At ℓ≥5 it is at most floor((2j−1)/4), giving the same strict inequality. For ℓ=2, ν₂(2j)≤j and ν₂((2j)!)≤2j−1; now h≥2 and ν₂(24)=3.

For convergence, the same Legendre bound and νℓ(2j)=O(log j) show that the term valuations tend to infinity. The first term also lies in the convergence and isometry ball for the exponential. For ℓ=3 it has valuation at least one, and for ℓ≥5 at least two. For ℓ=2, J₂(n) is divisible by four for n≥3: an odd prime divisor contributes p²−1 divisible by eight, and powers of two ≥4 contribute at least four. Thus its valuation is at least three. Exponentiating the formal identity is valid on the stated ball. Both exp(S)−1 and its argument S have the same valuation and first digit. Multiplying by Φ_n(1)x^(φ(n)/2) recovers the formula since x≡1 modulo ℓ.

The [Lean arithmetic source](jordan-logarithmic-tail.zip) checks the strict denominator comparison for all j, primes and admissible h. The formal power-series and analytic application above are written. An independent [integer replay](verify-jordan-leading.py) computes Φ_n by exact monic polynomial division, then checks both valuation and first digit at 17,526 combinations spanning all 3≤n≤256, positive and negative x, and ℓ=2,3,5,7,11,13. A separate [Möbius-product replay](jordan-normalized-check.py) checks 5,880 even-index square-argument instances.

## Binary and ternary layers

For a nonempty squarefree odd M, even t and U=2^t, take n=2M, ℓ=3 and x=U. The quantity Φ_n(1) is one and J₂(2M)=3∏_(p|M)(p²−1). Hence

    ν₃(Φ_(2M)(U)−U^(φ(M)/2)) = 2ν₃(U−1)+Σ_(p|M)ν₃(p²−1).

For odd t use x=−2^t and n=M, since Φ_M(−2^t)=Φ_(2M)(2^t). If M has at least two primes this gives the analogous precision 2ν₃(2^t+1)+Σν₃(p²−1)−1, with the normalized signed power (−2^t)^(φ(M)/2).

For a ternary layer let M have at least two distinct odd prime factors, set U=3^t, and let t≥1. If t is even take ℓ=2, n=2M, x=U; if t is odd take n=M, x=−U. Both indices have value one at 1 and φ(M)/2 is even. This gives

    ν₂(Φ_(2M)(U)−U^(φ(M)/2))
      = 2ν₂(3^t−(−1)^t)+Σ_(p|M)ν₂(p²−1)−3.

In particular, writing Y=Φ_(2M)(3^t), its initial binary precision is exactly

    ν₂(Y−1) = 1 + ν₂(t) + Σ_(p|M)ν₂(p−1).

Indeed the right side is ν₂(3^(tφ(M)/2)−1) by lifting the exponent. The previous valuation exceeds it by ν₂(t)+Σν₂(p+1) for both parities. This last identity turns a high-support ternary cyclotomic layer into a forced initial run of ordinary halves and provides explicit small-prime escape criteria.
