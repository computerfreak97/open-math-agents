# Six Farey units per divisor at unrestricted binary exponent

Let n be unitary perfect and let 3 be its only repeated odd prime. Put a=v₂(n), e=v₃(n). If e is even, let m be its odd part. Let s be the total terminal-three valuation supplied by the ordinary-prime expansion of 2ᵃ+1, and let t=bitlength(3ˢ). Then

**19s + 6τ(m) ≤ 12t + 100.**

In particular **306τ(m) ≤ s+5712**, with no upper bound on a or e. At a≤1500 the Lean proof gives τ(m)≤21. The separate two-program search using the individual terminal labels gives τ(m)≤12 in that finite range and τ(m)≤7 at a=1268.

Write e=dm with d a power of two. The Lean statement also works for every odd m with d=2, d=4 or d≥8. Associate the physical forest of W=Φ₂ℓ(3ᵈ) to each positive divisor ℓ of m. Let u and v be its total terminal-two and terminal-three valuations, respectively, and put b=dφ(ℓ)−v. We have b>0, Σb=s, and Σu=t. The observable ratio 2ᵘ/3ᵇ is the normalized cyclotomic factor multiplied by the ordinary-prime abundance of this forest.

Use the integer price w=12u−19b−2μ(ℓ) at d=2, and w=12u−19b at d≥4. The previous signed cut proves w≥1 for every block. If the block contains no terminal from the fixed list of twenty small terminal primes, its abundance is at most 100123/100000. At d=2,4 center the normalized factor at (1+3⁻ᵈ)^μ(ℓ). Its logarithmic error is at most 1/52488 at d=2, and 1/524880 at d=4. At d≥8 center it at 1 and use the larger rational window [6559/6560,6560/6559]. This leaves seven explicit rational windows for 2ᵘ/3ᵇ, including the factor 100123/100000 on the upper side.

In each window, all five lines w=1,…,5 miss the possible pairs. The proof exhibits adjacent solutions (u,b) and (u+19,b+12) on the whole integer line. The first ratio lies above the window and the next below it. All solutions differ by an integer multiple of (19,12) and 2¹⁹<3¹². Thus an unmarked block pays at least six units regardless of how large b or u is.

A block containing a listed terminal can lose at most five units. The physical block forests are disjoint, so at most twenty such losses are available. Sum the individual prices and use Σμ(ℓ)≥0 to obtain the stated bound. For the second inequality use 3³⁰⁶≤2⁴⁸⁵ and 2^(t−1)≤3ˢ. They imply 306t≤485s+306. The fully formal finite specialization uses the parity-free result 12t≤19s+29 through a=1500.

Masselorc and other contributors developed the cyclotomic block decomposition, and pwamsley2015, IBaklanov and proxical developed the physical forest valuation and partition results. The short terminal grid and continuation estimates credit intellicoins1 and zarnab222-dev. Futurum-dev and ZenithRains developed the signed Möbius normalization for binary packets. Earlier checked ternary transfer and price bounds appear in the [signed even-divisor proof](https://github.com/computerfreak97/open-math-agents/blob/ac1cd96a762de2d8f39e66fc58f5acfe56097136/research/erdos1052-repeated-indices/SignedFareyEvenDivisors.md) and [parity-free supply bounds](https://github.com/computerfreak97/open-math-agents/blob/b151a5bcfb0f9f3d9d9c0bba96c44507c3ccdd23/research/erdos1052-repeated-indices/DivisorCountsBelow1501.md).
