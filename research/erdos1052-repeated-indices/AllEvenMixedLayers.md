# Two leaves in every mixed binary cyclotomic layer of even scale at least four

Use ordinary factor forests with stopping primes 2 and 3. Write L for the number of terminal ordinary vertices, counting multiplicity. Let M be an odd squarefree integer with at least two prime factors. If t is even and t≥4, then L(Φ_(2M)(2^t))≥2. At t=2 the same holds unless M has a positive even number of prime factors, all 2 modulo 3.

Write a=2^v A with A odd and v≥1, and let s be the number of distinct prime divisors of A congruent to 2 modulo 3. Summing over the divisor indices gives the following finite bounds for every A, without any perfectness hypothesis.

* If 16|a, then L(2^a+1)≥2τ(A).
* If v=2 or 3, then L(2^a+1)≥2τ(A)−1.
* If v=1, then L(2^a+1)≥2τ(A)−E(s)−1_(3|A), where E(0)=1 and E(s)=2^(s−1) for s≥1.

The polynomial-to-residue arguments and divisor sum below are written. The [Lean archive](all-even-mixed-layers.zip) supplies the new modulus-thirteen evaluation pair and the three new physical prefix obstructions, together with the earlier polynomial, aligned-prefix and single-path results.

## A mixed layer

Set f=Φ_(2M), U=2^t, Y=f(U). The even-scale theorem for [odd support of size at least three](DoubleDivisorAsymptotic.md) has a full Mathlib proof. Thus suppose k=ω(M) is positive and even. The plus Möbius formula gives Y=1+Uz with z≡1 modulo U². The root product gives Y>(U−1)^φ(M); in particular z>225 when U≥4 since φ(M)≥8. The endpoint identities f(1)=f(−1)=1 give Y≡1 modulo 3 and 5 and hence 15|z. At 1 the derivative is φ(M)/2 by reciprocity. Taylor expansion gives Y≡1 modulo 9 whenever 3|t or 3|φ(M), since U−1 is divisible by 9 in the first case and divisible by 3 at every even t. At t≥4 the existing aligned prefix applies to 45|z and z≡1 modulo 32. For t=2 with 3|φ(M), the [two previously checked shallow rows](UnconditionalDivisorSurplus.md) apply.

Every remaining index prime except possibly 3 is 2 modulo 3, and 3∤t. The unit u=U modulo 7 has order three. Starting with X+1 if 3∤M and Φ₆(X) if 3|M, each further prime exchanges u and u⁻¹. The cyclotomic identity f_(mp)(X)=f_m(X^p)/f_m(X) replaces the pair (v,w) by (w/v,v/w). The starting values are nonzero on both units. After the first exchange, the pair is (u⁻¹,u) if 3∤M and (u,u⁻¹) if 3|M. Further exchanges fix the pair. In particular Y is 2 or 4 modulo 7.

If Y≡4 modulo 7 and t≥4, the first two shifts divide only by two and reach (Y+3)/4, a proper multiple of seven. This is the previously checked seven_complement. If t=2 and 3|M, then u=4 and Y≡4 forces z≡6 modulo 7. Under the single-path assumption the first division reaches 2z+1. Its shift has ordinary part (z+1)/2 because z≡1 modulo 4 and 3|z. This is a proper multiple of seven. The archive checks this calculation as shallow_with_three_seven.

Suppose Y≡2 modulo 7 and 3|M. Here u=2, so t≥4 and z≡4 modulo 7. The initial t−1 dyadic shifts reach 2z+1, and the next ordinary part is x=(z+1)/2. Since z≡1 modulo 32, the odd part w=(z+3)/4 of x+1 is 1 modulo 8. Also 7|w. A single ordinary child would require w=7·3^j, which is 7 or 5 modulo 8. The lemma odd_seven_after_jump checks this including arbitrary j.

It remains to consider Y≡2 modulo 7 and 3∤M. Then u=4, t≡2 modulo 3. For even t≥4 this means t≥8, and t≡2 or 8 modulo 12. Modulo thirteen, U is therefore 4 or 9, of order six or three. Every index prime is 5 modulo 6, acting by inversion on U and U⁻¹. Starting with X+1, after two prime adjunctions the evaluation pair at U,U⁻¹ is (3,9) in both cases. This pair is then fixed; denominators throughout are nonzero. The lemma inverted_at_thirteen proves the finite starting calculations and the arbitrary subsequent iteration. Thus Y≡3 modulo 13. Since 2^7≡−2 modulo 13, the intermediate value 1+2^(t−7)z is a proper multiple of thirteen. All seven intervening shifts must strip just one factor of two, because 3|z and t−7≥1. This is seven_places_below.

## Counting the divisor factors

For each d|A, d>1, let M=rad(d) and t=2^v d/M. The factor Φ_(2d)(2^(2^v)) equals Φ_(2M)(2^t). If M is prime, the [exact even-scale quotient theorem](BinaryTwoLeafForests.md) gives two leaves unless t=2 and M=3. For the remaining mixed M use the theorem above. At v=1 the mixed surplus can fail only when d=M is the product of a nonempty even subset of the s primes 2 modulo 3. For s≥1 there are 2^(s−1)−1 such subsets. For s=0 there are none. The index d=1 corresponds to the full seed 2^(2^v)+1. Its [complete path census](BinarySinglePath.md) gives one ordinary leaf at v=1,2,3 and at least two at v≥4. Every individual factor has at least one ordinary leaf since it exceeds 1 and is coprime to six. Adding the individual leaf counts gives the displayed bounds, even when two algebraic factors share an ordinary prime.
