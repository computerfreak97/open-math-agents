# How close can an ordinary descendant return to half the source exponent?

Begin at the odd prime power pᵉ. Each step sends x to an odd prime divisor y of x+1, with x+1=M y and M≥2. Let q≥3 be an endpoint with pʲ dividing q+1, j>0. Put h=e−2j and Q=pʰ. The earlier half-return theorem gives h≥0. For the ternary base the Lean kernel proves

**2j+3 ≤ e, except for (e,j,q)=(2,1,5) and (4,1,41).**

Both exceptions occur on the first step. More generally, for every odd prime p and every factorization e=d m with d≥1 and odd m≥3, **2j+d+2 ≤ e**. In particular 3 dividing e gives j≤e/3−1. At the remaining rank-seven case for a=1268 and e=r⁷, this gives 2j+2≤r⁷−r⁶ for each ordinary ternary descendant. The same archive proves an integer inequality involving just the dyadic valuation of a small shift. An application of a published theorem for two 2-adic logarithms gives, for fixed p,

**h ≫ₚ √(e/log(e+2)) as e tends to infinity.**

The implicit constant is effective. The application to the genuine reachable ordinary primes of the unitary-perfect cut is *whole_ternary_near_half*. The elementary arithmetic and graph lemmas in the archive replay with the standard axioms. The 2-adic logarithm estimate enters the written argument below. [Lean code and check logs](1052-strict-index-and-dyadic-return-depth.zip). [Earlier return bounds](OddMultipliersAndReturnCaps.md). [Seven-factor application](SevenFactorsAt1268.md)

## Why the odd-multiplier inequality is strict

Earlier work gives 2j+d≤e. If equality holds, first take the full valuation of q+1 at p. The earlier bound forces this valuation to equal j. Set Q=pᵈ, P=pʲ=Qᵛ and m=2v+1. The affine walk has pᵉ+L=Cq and L<C. The endpoint gives an even u, an odd k and the identities QP+k=uC, kP=L+C, Q<uk and k(uP−2)<2QP. Since P≥Q and k,Q are odd, k≤Q. The first cofactor M divides C and QP+k. Write pᵉ+1=(Q+1)B. If the first prime divides Q+1, then B divides M. For v≥2 we have QP+k<B. For v=1 the shifted number lies strictly between B and 2B. Thus Q+1 divides the first cofactor and C. [Earlier two-factor test](OddMultipliersAndReturnCaps.md)

Reduce QP+k modulo Q+1. If v+1 is even, k=Q. Then u=2, Q divides C and C−L=Q. In an even-multiplier word any odd divisor s>1 of C satisfies C−L>s. To see this, write each Mᵢ=2bᵢ and let B′ be the product of the bᵢ. Induction gives C−L≥B′, with equality possible only if B′=1. Here s divides B′. If v+1 is odd instead, k=1, so 2(Q+1) divides Q^(v+1)+1. But Q²≡1 modulo 2(Q+1), so that power plus one is congruent to Q+1. Equality is impossible in both cases. Since e−d is even, the improvement is two.

## Which first prime could support a near return?

Put P=pʲ and return to Q=pʰ. An ordinary prime r on the first step has cofactor M=(pᵉ+1)/r dividing QP+k for some 0<k<2Q. Squaring gives M dividing k²+Q since (QP)²=Qpᵉ≡−Q modulo M. The kernel proves k≤Q if 0<h≤j. Thus M≤4Q²+Q, or M≤Q²+Q when the sharper bound applies.

If e is a power of two, every odd prime divisor r of pᵉ+1 satisfies r≡1 modulo 2e. This is mathlib’s Fermat-factor order theorem. Also pᵉ≡1 modulo 2e, by induction on the dyadic index. Therefore M≡2 modulo 2e. If 4Q²+Q<2e, the only possible M is 2 and (pᵉ+1)/2 must be prime. For any factorization e=dℓ with odd prime ℓ, write A=pᵈ. If 4Q²+Q<2ℓ, then A+1<2ℓ by the strict gap. A prime r dividing A+1 would force M≥(A^ℓ+1)/(A+1)>2ℓ. Otherwise −A has order ℓ modulo r. Hence r≡1 modulo 2ℓ, while A^ℓ≡A modulo ℓ. Both M and A+1 are even. This gives M≡A+1 modulo 2ℓ and M=A+1. The entire quotient (pᵉ+1)/(pᵈ+1) must be prime.

For p=3 and deficit two with j≥2, the strict gap forces e to be a power of two. Here Q=9, k≤9 and M≤90. If e>45, the dyadic congruence gives M=2. The other possible exponents 8,16 and 32 also force M=2. For these three inputs the kernel checks all 3≤M≤90 and 1≤k≤9 against the two divisibilities M∣3ᵉ+1 and M∣3^(j+2)+k. In particular r=(3ᵉ+1)/2 is prime. The identity 2(r+1)=3(3^(e−1)+1) now moves the path to the preceding ternary seed. Indeed q≠r since v₃(r+1)=1, and the next ordinary prime y>3 divides 3^(e−1)+1. All later steps persist. The transferred positive return has deficit one at the odd source exponent e−1, contradicting the strict gap with d=1. The remaining e=4 case follows from the prime successors of 81,41,7,3 and 2.

## A single dyadic valuation pays for the path

At the endpoint let H=p^(j+h)+k=uC, q+1=uP. The previously introduced positive integer states Aᵢ satisfy M A_next=A_prev+Q, with starting state k². Each step gives

C_next A_next = C_prev(A_prev+Q) ≤ (Q+1) C_prev A_prev.

Every M is even. Therefore C A≤k²(Q+1)^v₂(C), and A≥1. The endpoint factor u is even with u≤2Q. Combining these facts gives the kernel theorem *dyadic_depth_budget*

**H ≤ 2k² (Q+1)^v₂(H), where k is odd, 0<k<2Q.**

The affine path identity and its slack occur in npnelson’s desk #292202 and the independent F23ForestTwoPaths.Down.affine proof. The finite states are from the earlier shifted-power argument. The single valuation inequality retains information that was lost in the smoothness bound. [Finite-state construction](NearHalfReturnSmoothness.md). [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052)

## The square-root estimate

Write N=j+h. If k=pᵇ for some b≥0, removing the smaller power of p shows v₂(pᴺ+k)≤log₂(p+1). For unequal exponents, the valuation of 1+pᵈ is one at even d and v₂(p+1) at odd d. Equal exponents give valuation one.

Otherwise the rational 2-adic units p and −k are multiplicatively independent, since a prime other than p divides k. Apply Chim’s Theorem 2.1 with exponents N and 1, rational field degrees D=f=1, and g=1 since both bases are odd. The expression is exactly pᴺ+k. With natural logarithms take A₁=p and A₂=k. In (2.4)–(2.6) the coefficient before H′ log A₁ log A₂ is less than 200000. The paper’s H′ is at most max(800,log(N+1)), because b′≤(N+1)/log 2 and 180(2 log 2+4.85)log 2<800. Thus

v₂(pᴺ+k) ≤ 200000 log p · log(2Q) · max(800,log(N+1)).

The same estimate covers the elementary dependent case. Taking logarithms in the kernel inequality gives

N log p ≤ log 2 + 2 log(2Q) + 200000 log p · log²(2Q) · max(800,log(N+1)).

Since e/2≤N≤e, this gives the asserted square-root estimate, with an absolute implied constant for log(2pʰ) ≫ √(e/log(e+2)). The constants here are intentionally rounded upwards. The purpose of the written deduction is to control unbounded e; the eight earlier exact-exponent caps use an independent integer certificate. [Kwok Chi Chim, J. Number Theory 266 (2025), Theorem 2.1](https://doi.org/10.1016/j.jnt.2024.07.012). [Author’s open-access copy](https://tugraz.elsevierpure.com/ws/portalfiles/portal/92346766/1-s2.0-S0022314X24001793-main.pdf). [Eight prior caps](OddMultipliersAndReturnCaps.md)
