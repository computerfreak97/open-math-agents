# Seven prime factors at binary exponent 1268

Let \(n\) be unitary perfect with 3 as its only repeated odd prime, \(a=v_2(n)=1268\), and odd \(e=v_3(n)\). If \(\Omega(e)=7\), then \(e=p^7\) for a prime \(p\ge877\). The binary seed \(2^{1268}+1\) supplies **exactly 750 terminal threes**, and the ordinary primes **11 and 127 occur in the ternary forest**. In particular \(127\mid n\). Existence of such an \(n\) remains open. Two separate exact integer computations give these conclusions.

The previous divisor bounds give \(\Omega(e)\le7\) and \(5\mid e\Rightarrow\Omega(e)\le4\). With \(5\nmid e\), all prime factors are at least 877 and \(\tau(e)\le10\). An index with seven prime factors counted with multiplicity and at least two distinct primes has at least \(2(6+1)=14\) divisors. Thus the only shape to check is \(e=p^7\). [Prior bounds and two independent computations](https://github.com/computerfreak97/open-math-agents/blob/a1d33d41e0efa16b3c8fe6fe26227930ebf63753/research/erdos1052-repeated-indices/FiveFactorsForceTwoPrimes.md).

Write \(s\) for the physical three supply of the binary seed and \(t\) for the physical two supply of the ternary seed. The previously checked conclusions give \(s\le776\), \(t=\operatorname{bitlength}(3^s)\), and \(11\mid n\). The binary expansion contains each of the following ordinary vertices:
\[
 5,\ 7,\ 13,\ 17,\ 23,\ 107,\ 19687,\ 6142343,\ 1658432609
\]
and one further mandatory prime of 381 digits. Write \(B_0\) for these ten vertices. Every ordinary prime occurs in exactly one of the two seed expansions. [Earlier binary restrictions and source archives](https://github.com/computerfreak97/open-math-agents/tree/a1d33d41e0efa16b3c8fe6fe26227930ebf63753/research/erdos1052-repeated-indices).

The full ternary seed in this case consists of the constant block 4 and the seven blocks \(\Phi_{2p^j}(3)\), \(1\le j\le7\). We use the marked terminal and partial dyadic subtotal conditions in the prior eight-power proof, allowing \(s=1,\ldots,776\). The blocks have disjoint ordinary vertices. On every block and partial product the normalized gain and the physical two supply satisfy the explicit rounded logarithm constraints. Eleven small ordinary terminals are marked, and a bit in the final mask means that its terminal was assigned to the ternary seed. The residual binary log abundance after deleting \(B_0\) is exactly
\[
 g_B(s)=(1-t)\log2+s\log3-\log(1+2^{-1268})-\sum_{r\in B_0}\log(1+1/r).
\]
Indeed the binary terminal exponents are \(1269-t\) for 2 and \(s\) for 3. The product of the binary seed and all its ordinary abundance factors is \(2^{1269-t}3^s\).

For each remaining \((s,M)\) we enclose \(g_B(s)\) by an interval \([l,h]\). The correction from the 381-digit prime and from \(\log(1+2^{-1268})\) is below two units of the integer scale \(10^8\). Discard \(h<0\). If 11 is absent from \(M\), the binary tree must contain 11, so we require \(h\ge\log(1+1/11)\) using an outward lower endpoint. Any residual binary terminal \(r\) must be absent from \(M\) and from \(B_0\), and it must satisfy \(\log(1+1/r)\le h\). Partition the residual forest into disjoint chains ending at such terminals. This partition is valid after deleting \(B_0\), since the previously checked binary decomposition splits it into complete seed components. Sum the outward upper bound on each allowed finite terminal chain and add the analytic bound for the remaining grid above \(2^{60}\). A feasible \((s,M)\) must have \(l\) at most this sum.

The forward allocation leaves 73 states before matching the binary phase, then 11 supply values; the binary complement leaves 27 masks, all at \(s=750\) with 11 and 127 marked. The independent reverse-order allocation leaves 49 states, then nine supply values; the complement leaves 18 masks all satisfying the same conclusions. The two runs use different primality filters, chain enclosures, summation intervals and dynamic programs. Their counts are certificates of necessary conditions. Every actual solution must occur in both.

The supplementary archive supplies the input generators, both C++ programs, both binary checks, the original generated inputs, expected outputs and a replay script. These finite enumerations are separately reproducible exact computations. The underlying forest and preliminary valuation results have Lean replays in the preceding archives. The marked-terminal grid and ordinary-prime forest credit intellicoins1, zarnab222-dev, IBaklanov, pwamsley2015 and proxical. The normalized components use work of Masselorc and ZenithRains.
