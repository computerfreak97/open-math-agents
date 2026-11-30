# A square-root increase in the supply outside each ternary path

Suppose n is unitary perfect and 3 is its only repeated odd prime. Write e=v₃(n)=dm where d>0 and m is odd and at least three. Take any listed ordinary path from 3ᵉ to a prime q>3. Let s be the total threes provided by the binary seed, let R be the multiset of ternary vertices outside that actual path, and write b=s+Σᵣ∈ᴿ v₃(r+1)−d. Then

**d < b² and 82d ≤ b(65b+39).**

The inequalities also cover v₃(q+1)=0. In the case e=r⁷ the first gives s+Σᵣ∈ᴿ v₃(r+1)≥r⁶+r³+1. For a proper odd multiple of 877 the second gives b≥33, so at s=23 every chosen path leaves at least 887 threes on other ternary vertices. [Standard-axiom Lean source and check transcripts](1052-charged-finite-and-off-path.zip) · [Strict odd-index predecessor](ChargedOddIndexAndOffPath.md)

More generally let p be any odd prime, J the previous charge along an ordinary path from pᵉ, and pʲ a positive return at its endpoint. Write b=e−J−j−d. For positive integers A,B with pᴬ≤2ᴮ, the Lean theorem proves 2Ad≤b(Bb+A−2). The ternary constants use 3⁴¹≤2⁶⁵. Taking larger values A with B the least integer satisfying this comparison also gives the real inequality 2d≤b(b log₂ p+1) by a limit. This last real-valued corollary follows from the integer theorem.

To see where the square comes from, let r be the first ordinary prime and M the factor with Mr=pᵉ+1. The earlier strict odd-index theorem gives b>j. If J<d, direct use of e≥3d yields d<2b, which suffices. Otherwise pᵈ+1 divides M. Write M=(pᵈ+1)z and let V be the product of the stripped coefficients on the steps after r. Then zr≡1 modulo pᵈ and zV<pᵇ. At a step x+1=c pᵃ y, the integer c is at least two. If the prefix has paid I units already, only v=min(a,d−I) can use the remaining initial precision. The recurrence keeps an exact positive remainder t≤zV on the preceding prefix, and pᵛ divides t+zV. Thus pᵛ≤zVc.

With ℓ further denominator doublings reserved, pᵛ2ˡ<pᵇ and hence Bv+Aℓ<Bb. These per-step bounds decrease along the path measured backward. Their exact telescoping gives

2AB min(J,d) ≤ (Bb−Aℓ)(Bb−Aℓ+A−2)

when 2ˡzV<pᵇ. Setting ℓ=0 and canceling B proves the claimed local bound. The ternary forest identity s+Σᵣ∈ᴿ v₃(r+1)=e−J−v₃(q+1) transfers it to the physical complement. The tree identities used here build on IBaklanov, pwamsley2015 and Masselorc. Desk #292202 supplies the earlier affine path identity.
