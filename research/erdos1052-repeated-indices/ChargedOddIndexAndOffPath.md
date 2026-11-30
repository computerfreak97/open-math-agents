# How much of a repeated prime can return on one ordinary path?

Let p be an odd prime and write e=d m, with d positive and m odd and at least three. Start from pᵉ and repeatedly follow an odd prime divisor of the current integer plus one. For an endpoint q and any positive j with pʲ dividing q+1, let J be the sum of vₚ(x+1) over the vertices before q. Then

**J + 2j + d < e.**

This holds for any path length and any choice of ordinary prime at each step. Since e−d is even, the saving beyond J+2j+d is at least two when J is even. The earlier uncharged theorem is the case of ignoring previous valuations. Every assertion below, including strictness for all odd primes and the physical multiset corollary, has a Lean proof using the three standard axioms. [Complete Lean sources and replay transcripts](1052-charged-strict-odd-index.zip). [Earlier uncharged index theorem and provenance](TernaryReturnDeficitsAndDyadicDepth.md). [Earlier charged analytic estimates](ChargedTernaryReturnBounds.md)

For a unitary-perfect n whose only repeated odd prime is 3, take e=v₃(n) and let s count the terminal threes supplied by 2^v₂(n)+1. Given any specified ordinary path from 3ᵉ, remove its ordinary vertices from the ternary forest and call the remaining multiset R. The physical theorem gives

**s + Σᵣ∈ᴿ v₃(r+1) ≥ d+2.**

For example, if e is a proper odd multiple of 877 and s=23, every path leaves at least 856 terminal threes on other ternary vertices. The result uses the actual multiset partition. A truncated path leaves its continuation inside R. This conclusion controls an arbitrary individual path while allowing branching everywhere else. The component identities used here build on IBaklanov's terminal weights and the sole-three normalization of pwamsley2015 and Masselorc. Desk #292202 supplies an earlier affine path identity. The binary-source study F23ForestTwoPaths concerns a path originating from 2ᵃ+1 and its number of impure links.

## The first factor forces the index bound

Set h=e−J−2j, N=j+h, Q=pʰ, P=pʲ. If the first prime is r and its cofactor is M=(pᵉ+1)/r, the stripped affine relation gives an integer k with 0<k<2Q. It gives k≤Q when 0<h≤j. In fact **2M divides H=pᴺ+k**. Every edge has multiplier b·pᵃ with the full a=vₚ(x+1) removed and b even. The first cofactor is coprime to p, so it survives in their stripped product B. The endpoint gives H=uB with u even.

Write A=pᵈ+1 and T=(pᵉ+1)/A. Since r is prime, at least one of A,T divides M. Whenever N+1≤e−d, one has H<T. Indeed k<pᴺ and 2(pᵈ+1)<p·pᵈ. These inequalities give H A<pᵉ+1. Therefore A divides M and 2A divides H.

Every power of p has a representative between 1 and pᵈ modulo 2A. Write N=dv+w with 0≤w<d. Since (pᵈ)²≡1 modulo 2A, the representative is pʷ or A−pʷ, according to the parity of v. If h<d, then k<2pʰ≤pᵈ and N+1≤e−d follows from e≥3d. The representative plus k is strictly between zero and 2A, a contradiction.

## Why equality fails at every odd prime

Suppose h=d and continue to write Q=pᵈ, P=pʲ. The uncharged strict theorem gives J≥2, hence again N+1≤e−d, A=Q+1 divides M and 2A divides H. The same residue calculation requires k>Q, forcing j<d since otherwise k≤Q. Now P<Q<k<2Q. Divisibility of QP+k by A gives k−P=A. The endpoint bound k uP<2(QP+k) forces u=2 and then P²≤Q. Thus 2j≤d and J≥2j.

Write M=A z and let V be the product of the stripped even multipliers after the first step. The endpoint gives 2zV=P+1. Every odd divisor s>1 of B=M V satisfies s<A. In the affine word pᵉ+L=Cq, one has C=pᴶB and pᴶkP=L+C. The strict slack estimate L+pᴶs<C gives kP+s<2B=A(P+1), whence s<A. [Preceding affine and odd-divisor lemmas](1052-strict-index-and-dyadic-return-depth.zip)

- If 8 does not divide P+1, then 4 does not divide V. There is at most one edge after the first prime r. Thus J=0 or J=vₚ(r+1). The first contradicts J≥2j. In the second case p^(j+1) divides r+1. Reducing M r=pᵉ+1 yields p^(j+1) dividing M+1 and then z+1 because j<d. But 2z≤P+1 puts z+1 below p^(j+1). This covers p=3 and also j=2 for every odd p.
- If j≥3, factor Q+1=a b and P+1=c f with a,c even and at most p+1, and b,f odd. Such a factorization always exists. At an even exponent take out two, since an odd square is one modulo four. At an odd exponent take out p+1, whose quotient is odd. Now P+1≥p³+1>(p+1)²≥a c, so f>a. The integer b f divides B=(Q+1)(P+1)/2 and is strictly larger than Q+1. This contradicts the odd-divisor bound.
- The remaining case is j=1, including primes p equal to seven modulo eight. Then zV=(p+1)/2<p. Initially z r≡1 modulo p. At any suffix prefix let Z be z times its stripped multiplier product. While prior charges are zero, maintain Zx≡t modulo p, with 0<t≤Z. For the next edge x+1=b pᵃ y, one has 0<t+Z≤2Z≤Zb≤zV<p. Hence a=0, and (Zb)y≡t+Z with a new representative in [1,Zb]. Induction gives J=0, contradicting J≥2.

## Counting the vertices outside the path

The Lean relation Listed records each successive prime and its exact charge. Removing its list from the concrete ternary forest leaves the discarded branches at earlier steps and all branches after the endpoint. Their union is exactly R. Thus e=s+Σᵣ∈ᴿv₃(r+1)+J+v₃(q+1). If the endpoint has positive charge j, the strict index bound gives J+j+d+2≤e. If its charge is zero, the corresponding bound at the preceding vertex persists. This proves the asserted inequality for all ordinary paths, including a path with no positive charges.
