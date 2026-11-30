# Every complete binary or ternary forest with at most two ordinary vertices

Stop at the primes 2 and 3. The children of a donor or ordinary vertex are all ordinary prime factors, counted with multiplicity, of its shift plus one. For the whole ternary and binary source forests, respectively, the number of ordinary vertices first takes the following values.

| Number | Exponents e for the donor 3^e | Exponents a for the donor 2^a |
|---:|---|---|
|0|1|1, 3|
|1|2, 3|2, 4, 5|
|2|4, 5|7, 9|

The two-vertex paths are 41→7 and 61→31 at ternary e=4,5, and 43→11 and 19→5 at binary a=7,9. Neither donor can produce exactly two isolated ordinary roots. For the ternary donor, even two odd **composite** integers p,q>3 with both p+1 and q+1 supported in {2,3} cannot make up the entire odd part of 3^e+1. There are no assumptions on an exterior forest or on a unitary perfect number.

## Reduction to published unit equations

Denote the donor by R^n and write C for the {2,3}-part of R^n+1. It is a power of two when R=3 and a power of three when R=2, allowing C=1. Use the primitive nondegenerate unit-equation tables of Bajpai and Bennett: for three, four, and five signed {2,3}-units, the maximum possible absolute integer term after division by the gcd is respectively 9, 729 and 531441=3^12. Multiplying all signs by −1 and sorting gives their normalization; in a nondegenerate sum with more than two terms, equal and opposite maximal terms are impossible. Their four-term list credits Tijdeman, Wang, Skinner, Brenner and Foster. [Bajpai–Bennett, Propositions 5.1–5.2 and Theorem 8](https://arxiv.org/abs/2308.05162).

An empty forest gives C=R^n+1. A single terminal p with T=p+1 gives CT=R^n+C+1. A chain of two ordinary vertices with internal multiplier M and terminal shift T gives CMT=R^n+CM+C+1. These have three, four and five terms respectively. They each have one term on the left and only positive terms on the right. Therefore no proper subsum vanishes. The term 1 makes the tuples primitive. In particular R^n≤3^12 for these three forest shapes.

For two isolated roots p=X−1 and q=Y−1 the equation is

    CXY +(C−1) = CX + CY + R^n.

When R=3 we have C=2 for even e and 4 for odd e. Thus C−1 equals 1 or 3. For e>1, C−1 is smaller than every term on the right: X,Y≥6 and 3^e≥9. No proper subsum can then vanish. Indeed the small positive term cannot balance a nonempty subset of the negatives, and a proper block containing both positive terms leaves only negatives. The gcd divides C−1≤3, hence e≤13 by Theorem 8. At e=1 the odd part is 1. The finite Lean calculation finds no such pair even when primality is dropped.

For R=2 and a even, C=1 and every ordinary prime p dividing 2^a+1 is 1 modulo 4 because −1 is a square modulo p. A smooth p+1 must then be 2·3^j with j≥1, so p≡2 modulo 3. The product of two such primes is 1 modulo 3 whereas 2^a+1≡2 modulo 3. For odd a divisible by 9, the odd multiplier a/9 forces 19 to divide 2^a+1 since 2^9+1=27·19. The ordinary prime 19 has nonsmooth shift 20. In the remaining odd case v₃(2^a+1)=1+v₃(a) is 1 or 2. Thus C=3 or 9, and C−1 is the smooth unit 2 or 8. For a≥5 it is smaller than the right terms. The same nondegenerate five-unit bound gives 2^a≤8·3^12<2^23. Smaller a are included in the finite check.

The standard-axiom Lean replay computes all ternary exponents through 13 and binary exponents through 22, directly factoring three generations of each forest. Three generations suffice: any deeper vertex already has three ordinary ancestors or lies in generation three after two others. The separate no_two_isolated_below_fourteen theorem also tests every possible smaller divisor for each ternary e≤13. [Finite forest counts and composite-factor exclusion, Lean sources and axiom reports](1052-two-node-forest-classification.zip).

The four-term portion also gives a short literature proof for an arbitrary pure halving run above a smooth terminal of the whole ternary source: its signed identity is 2^{v+k+A}3^j +(2^v−1)=3^e+2^{v+k+1}, where v=v₂(3^e+1). For e>1 the smaller positive term cannot balance a negative one. The common gcd divides 3, giving e≤7, followed by an exact check. The one- and two-exception results address longer signed sums in general. [Complete one-exception paths](SingleExceptionalTernaryPath.md), [complete two-exception paths](TwoExceptionalTernaryEdges.md).
