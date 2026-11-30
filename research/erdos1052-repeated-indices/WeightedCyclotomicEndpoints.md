# Exact dyadic depth of every mixed ternary cyclotomic factor

For odd squarefree M with at least two prime factors and every positive integer t, let Y=Φ_(2M)(3^t). Then

    ν₂(Y−1) = 1 + ν₂(t) + Σ_(p|M) ν₂(p−1).

The earlier [Bernoulli–Jordan argument](ExactCyclotomicJordanValuation.md) supplies an analytic proof. The complete proof here works with integral polynomials and is checked by Lean. It also proves a coefficientwise divisibility statement and an integral Taylor formula valid at every integer argument.

Set W=Σ_(p|M)ν₂(p−1) and D=∏_(p|M)(p−1). Then Φ_(2M)(1+2X)−1 is coefficientwise divisible by 2^W. For either sign v=±1 and every integer z, there exists an integer k with

    Φ_(2M)(v+2z) = 1 + vDz + 2^W z²k.

Consequently, whenever x≠v and x≡v mod 4,

    ν₂(Φ_(2M)(x)−1) = W+ν₂(x−v)−1.

Indeed z=(x−v)/2 is even and D/2^W is odd. The odd part of the linear term survives after the common power of two is removed. For x=3^t take v=−1 at odd t and v=1 at even t. Then ν₂(3^t−v)=ν₂(t)+2. The theorem `exact_ternary_precision` produces the actual odd cofactor for every M and t.

## Coefficients of the transformed polynomial

Write U=1+2X. If 2^h divides p−1, then U^p=1+2(X+2^h K) for an integral polynomial K. To see this, repeated squaring gives U^(2^h)≡1 modulo 2^(h+1); raising to (p−1)/2^h and multiplying by U preserves the congruence.

For a singleton M=p, use Φ_(2p)(U)(U+1)=U^p+1. Subtract U+1 and cancel the factor 2. The polynomial (Φ_(2p)(U)−1)(X+1) is divisible by 2^h. Since X+1 is primitive, the product-content formula gives the same divisibility for Φ_(2p)(U)−1.

Now let f(X)=Φ_(2M)(X), let p be another odd index prime and write f(U)=1+2^R A(X). The identity f(X^p)=g(X)f(X) defines the next cyclotomic polynomial g. The difference A(X+2^hK)−A(X) is divisible by 2^h. Thus 2^(R+h) divides (g(U)−1)f(U). Since f(U) is one modulo two, it is coprime to every power of two in the polynomial ring. This proves the full additive weight.

For the Taylor step, both endpoint values are one and 2v f′(v)=D. Differentiating the cyclotomic quotient proves the endpoint slope inductively; at a singleton the second derivative of (X+1)Φ_(2p)(X)=X^p+1 gives the initial slope at −1. Apply the integral second-order Taylor formula to A at zero or −1. This gives the displayed remainder with coefficient 2^W and the exact scalar order.

[Lean sources, dependency ordering and axiom logs](weighted-cyclotomic-endpoints.zip)
