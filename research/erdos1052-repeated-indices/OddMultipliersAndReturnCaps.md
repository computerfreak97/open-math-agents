# Odd multipliers of the source exponent restrict every return

Let p be an odd prime. Start with pᵉ, choose an odd prime dividing its shift by one, then repeat from that prime. If an ordinary descendant q satisfies pʲ dividing q+1 and e=dm with d>0 and odd m≥3, the Lean kernel proves

**2j+d ≤ e.**

This holds for every descendant, with arbitrary branching, other repeated primes and exterior components. Thus if 3 divides e, every return has j≤e/3. In the remaining odd seven-factor case at binary exponent 1268, the two earlier integer enumerations force e=r⁷, r a prime at least 877, and s=750. Consequently each individual ternary return satisfies 2v₃(q+1)≤r⁷−r⁶. [Complete Lean source and axiom logs](1052-odd-multiplier-return-caps.zip). [Source of the finite seven-factor premise](SevenFactorsAt1268.md)

## Two divisibility tests for the first cofactor

Put h=e−2j. The half-return theorem gives h≥0. A nonzero return gives an integer H=p^(h+j)+k, 0<k<2pʰ, divisible by the complete first cofactor M=(pᵉ+1)/r, where r is the first prime on the path. This is *initial_cofactor_shift*. Each step multiplies the running path coefficient by its multiplier, so the first one divides the final coefficient C and H=uC. The prefix identity pᵉ+L=Cx and its slack occur in npnelson's desk note #292202 and in the F23ForestTwoPaths.Down.affine proof. The endpoint shift and the following simultaneous divisor test use that earlier identity. [Affine states and logarithmic application](NearHalfReturnSmoothness.md). [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052)

Write pᵉ+1=AB, where A=pᵈ+1. The prime r divides A or B. In the first case B divides M, and in the second A divides M, including when A and B have a common factor. If h<d, then h+j=(e+h)/2≤(m−1)d−1. Thus H<2p^(h+j)≤(2/3)p^((m−1)d), whereas B≥(3/4)p^((m−1)d). This rules out B dividing H. Put v=(m−1)/2 and w=(d+h)/2. Then h<w<d and p^(h+j)≡(−1)ᵛpʷ modulo A. Since 0<k<pʷ and pʷ+k<A, neither sign makes H divisible by A. This proves the bound without a factorization of the source.

## Odd ternary exponents

If p=3 and e=2j+1 with j=v₃(q+1)>0, there is no such ordinary descendant. For P=3ʲ and q+1=uP, the previous ledger gives u even, 3 not dividing u and u≤6. Its offset k is odd, 3<uk and k(uP−2)<6P. Only (u,k)=(2,3) and (4,1) fit. In the first case C=3(P+1)/2 is divisible by three and C−L=3. Some even multiplier is then at least six, increasing the initial margin one by at least four. In the second case the integral state starts and ends at one, with M A_next=A_prev+3. From one the only choices are M=2 leading to two, or M=4 leading back to one. The state two has no further even multiplier and cannot be the endpoint. Thus C is a power of four and 3^(j+1)+1=4C is a power of two. This would force j+1=1. The complete unbounded exclusion is *no_one_below*. It concerns individual descendants of all odd e. N0t-Matt's #615955 instead classifies the complete unitary-perfect configurations at exact e=2,3,4 by integer search. [Kernel proof](1052-odd-multiplier-return-caps.zip)

## Eight finite exponents

For each row below let j=v₃(q+1) at any ordinary descendant of 3ᵉ. The table follows from two independently implemented exact modular products joined to the kernel theorem about the first cofactor.

| e | 877 | 953 | 983 | 1063 | 1097 | 1132 | 1153 | 1172 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Maximum possible j | 430 | 468 | 483 | 523 | 540 | 558 | 568 | 578 |

Write 3ᵉ+1=FC, with F=4 for odd e and F=82 at the two even exponents. Each C is known composite by the earlier kernel certificates. For every first prime child r, its cofactor contains a prime divisor of C. Indeed if r divides F, the whole C divides the cofactor. If r divides C, the factor C/r is still greater than one and divides the cofactor. This holds also at r=41 and when the two factors overlap. Therefore some prime of C divides 3^(h+j)+k. Here k is odd, since the endpoint multiplier u is even and 3^(h+j) is odd. For each h≤15 with the parity of e, the first computation multiplies all 3^(h+j)+k with odd 1≤k<2·3ʰ modulo C, obtaining gcd one. The second checks the product of k²+3ʰ. A common prime divisor of C and the linear term must divide this quadratic because 3^(2h+2j)≡−3ʰ modulo C. All 128 gcds across 64 rows are one. The archives contain full modular residues and a replay script. These long products are external exact arithmetic. The earlier all-root Williams computation, which made every prime factor of C exceed 200 million under sole-three balance, gave the weaker conditional floors h≥9 and h≥12. [Finite computations](eight-exponent-return-intervals.zip)

## Number of returning ordinary primes

At s≤750 and e≥877⁷, let L be the number of ordinary leaves of the ternary tree and H the number of ordinary vertices with v₃(q+1)>0. Contract each zero-return vertex and attach its descendants to its parent. This preserves every uncollected monomial degree, since the children also admit a choice of degree zero. The positive tree has H vertices and at most L leaves. Applying the earlier chain count to this tree gives e≤t(b+1)^(K−R)(b+2)^R whenever L≤K and H≤Kb+R, 0≤R≤K, t=bitlength(3ˢ). The following lower bounds for H are kernel checked.

| At most L leaves | 9 | 10 | 11 | 12 | 16 | 20 | 32 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| At least H returning vertices | 789 | 556 | 421 | 335 | 184 | 131 | 83 |

The published nine-leaf lower bound still holds. Thus exactly nine leaves would require at least 789 distinct ordinary vertices whose shifts return a factor of three. [Earlier signed-tree estimates](TransferTreesAndValuationLevels.md). [Lean tradeoffs](1052-odd-multiplier-return-caps.zip)
