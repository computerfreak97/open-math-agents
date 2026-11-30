# Tight ternary paths from a cube must end at a terminal or feed five

Start at 3³ᵈ with d>0. Follow ordinary prime divisors of successive shifts x+1, ending at q≥3 with 3ʲ dividing q+1 and j>0. Let J be the total earlier 3-adic valuation on this path and let c=2d−J−2j. Then **c≥2**, or equivalently **J+2j≤2d−2**. This is sharp. The path 3⁶→73→37→19→5 has d=2, J=0 and j=1.

- At c=2, any positive earlier charge J forces **q+1=2·3ʲ**. Thus every such path ends with a shift having only 2 and 3 as prime divisors.
- For any c≤J, **q+1=2a·3ʲ with 5a≤3ᶜ+1**. If j≥2 then 5a≤3ᶜ. Every ordinary prime l>3 dividing q+1 satisfies the same bounds with l in place of a.
- At c=3 and J≥3, an ordinary child forces **q+1=10·3ʲ** and that child is **5**. In an actual unitary-perfect number with 3 as the sole repeated odd prime, at most one such nonterminal endpoint occurs in the entire ternary forest. This follows from the unique physical supplier of the simple prime 5. Desk #215559 established the corresponding general unique-source constraint for five. The local cubic calculation identifies which near-boundary endpoints must use that source. [All Lean proofs, imported sources and standard-axiom transcripts](1052-charged-cubic-recipients.zip)

For the larger family e=dm with odd m≥3, put h=e−J−2j. The first possible equality h=d+1 forces **m≥5 and j≥d**. In particular the bound above for cubes improves the earlier general bound in its odd-J case. The other fixed eight exponents in the earlier computation are all coprime to 3. [Previous general odd-index bound](ChargedOddIndexAndOffPath.md) · [Eight separate fixed exponents](EightChargedPrimePaths.md)

## Why the near-boundary endpoint is restricted

Put X=3ᵈ. The cube seed shift factors as (X+1)(X²−X+1). The first ordinary prime r of the path leaves M=(X³+1)/r in the denominator. Write V for the product of the coefficients after that first prime when all earlier factors of 3 and the next prime have been stripped away. Write u=(q+1)/3ʲ. The common endpoint integer satisfies H=3^(j+h)+k=uMV with 0<k<2·3ʰ. When c≤J, b=j+c≤d and c<d. It follows that H<2(X²−X+1). If r divided X+1, the other full factor would divide M and its double would divide H. Thus r lies in the sixth cyclotomic factor, and X+1 divides M. The order of −X modulo r is three, which gives r≡1 modulo 3. The first ordinary prime therefore contributes zero earlier charge.

Write M=(X+1)z. The normalized residue takes the form H=(X+1)(3ᵇ+t), where t is positive and odd, 3ᵇ+t=uzV and ut·3ʲ<2(3ᵇ+t). A positive earlier charge requires at least two steps after r, so 4 divides V and 8 divides 3ᵇ+t. Because powers of three modulo eight are 1 and 3, t≥5. Substitution gives 5(u/2)·3ʲ<3^(j+c)+5. The integer multiplier bounds follow.

If c=1, the same residue bound forces t=1 or 3, contradicting the dyadic condition. If c=2 then J is even. For J>0 and j≥2 the multiplier inequality immediately gives u=2. At j=1 the only possible alternative is u=4, t=5 and zV=8. The truncated precision estimate forces d=3. Here zr=703=19·37, inconsistent with z≤8 and prime r. This disposes of the small exception without primality assumptions on any untested large integer.

## A second logarithm at a short odd index

For any odd prime p and e=dm as above let c=h−d>0 and b=j+c. If b<d, the kernel proof gives an odd integer t>0 with t(pʲ−1)<pᵇ and

**min(J,d) ≤ (b−1)(v₂(pᵇ+t)−1).**

In particular t<2pᶜ. The earlier application of Chim’s 2-adic inequality now applies with b and t in place of the earlier larger exponent and offset. When t is a power of p, the elementary valuation of 1+pᵏ handles the multiplicatively dependent case. This gives the written bound

**d ≤ 200000 b log(p) log(2pᶜ) max(800,log(b+1)).**

If J<d one already has d<2b by e≥3d. If b≥d the claimed bound holds directly. Thus for fixed p and c the excess b in the amount outside the path is at least a constant times d/log(d+2). This final real estimate uses the cited published theorem. The integer residue bound and all the path and physical statements above are kernel checked. [Earlier verification of Chim’s constants](TernaryReturnDeficitsAndDyadicDepth.md) · [Chim, Theorem 2.1](https://doi.org/10.1016/j.jnt.2024.07.012)
