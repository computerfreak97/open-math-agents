# An ordinary descendant can return half an odd prime exponent only at 9 → 5

Start at an odd prime power pᵉ. At each step choose an odd prime divisor of one plus the current integer. At any descendant q put j = vₚ(q+1). Then

**2j < e, except for p=3, e=2, q=5 and j=1.**

The statement holds for every positive e. It applies to every ordinary descendant in the closed component of an odd repeated prime of a unitary perfect number, with any number of other repeated odd primes and arbitrary exterior branches. The path statement only requires that each step x→y has y prime and x+1=M·y for some M≥2, and that the endpoint q is odd and at least three. It does not require the perfect-number equation. At e=764, 1132 and 1172 the corresponding maximal individual ternary returns are therefore 381, 565 and 585. The path starting at nine attains equality.

The final Lean theorems are *classify_half_return* for the equality case and *whole_cut_strict* for an actual closed component. The numerical congruences and the unbounded Mersenne-square argument both replay in the kernel. [Source, dependencies, replay order and axiom logs](1052-half-return-on-prime-paths.zip)

## The path inequality

At an edge x→y, write x+1=b·pʲ·y, where b·pʲ≥2. At a terminal q let J be the sum of the exponents along the preceding edges. Inductively the path has an identity pᵉ+L=Cq with 0≤L<C and C=Bpᴶ. Initially C=1 and L=0. A step of multiplier M replaces C,L by CM,L+C.

If pʲ divides q+1, put k=min(e,J+j). Then pᵏ divides both pᵉ and C(q+1), hence it divides the positive integer C+L<2C. We also have C(q−1)<pᵉ. Therefore (q−1)pᵏ<2pᵉ. Since q≥3, this gives k<e, and

**(q−1)p^(J+j)<2pᵉ.**

If j>0 then 2pʲ divides q+1, giving pʲ≤q−1 and hence **J+2j≤e**. At j=0 the preceding strict inequality in the exponent suffices. The extraction of a charged path from the actual closed component uses j=vₚ(x+1) at every ordinary transition. The new bounds also allow arbitrary uncharged siblings.

## Equality forces a pure chain

When 2j=e>0 we have J=0. Write P=pʲ. The path inequality and 2P dividing q+1 force q=2P−1. For any affine representation P²+L=Cq with 0≤L<C the unique choice is C=(P+1)/2, L=(P−1)/2. For example, on writing P=2h+1, a value C≤h makes Cq<P², and C≥h+2 makes C(q−1)>P².

The positive margin C−L begins at one and increases by C(M−2) at each step. It ends at one, so every step has M=2. If the path has u steps then C=2ᵘ and P+1=2^(u+1). For odd prime p this forces j=1. An even j gives pʲ+1≡2 modulo four. At odd j the congruence p²≡1 modulo 2(p+1) gives pʲ+1≡p+1 modulo 2(p+1). Any larger power of two divisible by p+1 would be divisible by 2(p+1) as well. Hence e=2 and p=2ʳ−1 with r=u+1. Every intermediate number Nᵢ=1+2ⁱ(p−1) for 1≤i<r is prime.

If r≥11, 2 generates the ten nonzero residues modulo 11. If 11 does not divide p−1, then some Nᵢ with 1≤i≤10 is a multiple of 11 larger than 11. Hence 11 divides p−1 and r≡1 modulo 10. Write r−1=5d, where d≥2. Modulo 2ᵈ+1 one has p−1=2(2^(5d)−1)≡−4. Consequently 2ᵈ+1 divides N_(2d−2), an internal node larger than that divisor. This rules out r≥11. For r≤10, requiring p prime leaves r=2,3,5,7. At r=3,5,7 the first successor (p²+1)/2 equals 25, 481, 8065, respectively. Only r=2 remains.

The affine prefix and slack identity is due to npnelson, desk #292202, and occurs in F23ForestTwoPaths.Down.affine. The existing terminal forests of IBaklanov, pwamsley2015, Masselorc and proxical motivate the closed-component application. The earlier arbitrary-p cut identifies its external valuation through reachability. Related work includes the F23BinaryImpureWord bound on a binary-origin high payer, Denyven's Cunningham-chain restrictions in #327379, the capacity bound in #345280 and npnelson's half-shift count #240619. The complete-number pure-path results #579451, #590788 and #593237 impose restrictions on all exceptions or exterior paths; unrestricted exterior factors are allowed throughout this result. [Earlier closed-cut theorem](OddCutDenominators.md). [Project board](https://lefttosolve.com/p/Erdos1052.erdos_1052)

A separate checked expression theorem in the archive, *lost_subtrees*, strengthens the local truncation bound. At threshold k, stop each branch at its first vertex v with jᵥ≥k. Let H be the sum of all p charges on the stopped subtrees, including their roots, and let Z be the product of the non-target coefficients strictly below their roots. If s is the exterior supply, the tree evaluates to pᵉ, its non-target product is below 2pˢ, and its total charge is e−s, then **p^(k+H)·Z<2pᵉ** for k≤e. This is kernel checked for the recursive expression with those hypotheses. [Physical source of the expression in the sole-3 family](TransferTreesAndValuationLevels.md)
