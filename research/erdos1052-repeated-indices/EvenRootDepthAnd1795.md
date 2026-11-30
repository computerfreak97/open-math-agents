# An odd-exponent census and depth at even exponents

Let n be unitary perfect with 3 its only repeated odd prime. Write a=v₂(n), e=v₃(n), and let U count the terminal threes supplied by the binary seed. Consider an ordinary prime r∣3ᵉ+1 that runs through k halving steps x+1=2y and ends at an ordinary prime z satisfying z+1=2ᴬ.

**If e≤2000 and either a≤2047 or U≤1292, this component occurs exactly when e=1795 and r=61.** In that case the chain is 61→31, with 31+1=32. This uses epowell40’s published 48-count result through 2000. The joined local Lean theorem takes the original 48-count conclusion as its premise for n≠90. It handles n=90 separately. Every odd entry in the list is coprime to 3, and 1795 is the sole odd entry divisible by 5. The total ternary dyadic cost is the binary width of 3ᵁ, at most 2048 when U≤1292. [epowell40’s prerequisite theorem](https://github.com/epowell40/open-math-agents/blob/170cc887b182be9b2ac09d78b74eb86873a58009/research/erdos1052-five-copy-proof/NightDoubleRange.lean) · [Kernel join and all local dependencies](1052-1795-and-unbounded-pure-depth.zip) · [Three-root classification](PureHalvingTernaryRoots.md).

For **any** even e, with no cutoff on a or e, if 2ˢ divides e and s≥1 then

**s < k < A, A≡1 (mod 4), a≥A+s+1.**

The root r is 2ᵏ(z−1)+1. For k=0 the Mersenne prime z is 3 modulo 4, which excludes even e. At k≥1, r≡1 modulo 12, so quadratic reciprocity makes 3 a quadratic residue modulo r. Write z−1=2M with M odd. Then 3^(2ᵏM)=1 modulo r, which contradicts 3ᵉ=−1 if 2ᵏ divides e. At k≥2 a terminal exponent A≡3 modulo 4 would make the second predecessor a proper multiple of 5. The predecessor at k=A equals z². Finally the component spends exactly A+k terminal twos, and the seed has a separate factor 2. The bound k<A was already used by Denyven in desk #327379. [Depth, reciprocity and physical cost proofs](1052-1795-and-unbounded-pure-depth.zip).

If q≤s+3 is an odd prime for which 2 is a primitive root, **q−1 divides A−1**. This uses the second-kind Cunningham-chain theorem of Douglas Stones. His result forces q∣z−1 once q−1 consecutive prime positions are present and q<z. Here z=2ᴬ−1 gives 2^(A−1)=1 modulo q, and the preceding depth bound supplies the necessary positions. The application concerns the dyadic valuation of the source exponent at the other end of the chain. [Douglas S. Stones, *On prime chains*](https://arxiv.org/abs/0908.2166).

For example the local Lean replay proves each row of the following table. If v₂(e)≥s₀ and the component exists, M divides A−1 and a≥M+v₂(e)+2.

| s₀ | M |
| ---: | ---: |
| 16 | 180 |
| 26 | 1260 |
| 50 | 16380 |
| 56 | 475020 |
| 80 | 214234020 |
| 104 | 56772015300 |
| 176 | 1664044143054192900 |

The bounds leave unrestricted unitary-perfect configurations with no such pure halving component. The finite table of primitive-root primes and accumulated least common multiples is in the standard-axiom kernel replay.
