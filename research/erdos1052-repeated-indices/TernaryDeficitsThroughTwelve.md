# Every ternary return of three or more copies has deficit at least thirteen

Start from 3ᵉ and repeatedly follow an odd prime dividing the present integer plus one. For any descendant q≥3 and positive j with 3ʲ dividing q+1, **2j+13≤e whenever e≥17 or j≥3**. No bound on the number or size of the intermediate primes is imposed. This also applies to the reachable ordinary components of a unitary perfect number.

The earlier proof for deficits zero, one and two is fully kernel checked. The extension through twelve uses the standard-axiom integer theorem *dyadic_depth_budget*, a published 2-adic logarithm estimate and two independently implemented integer searches. All necessary numerical decisions and the final witnesses can be reproduced from the archive. [Kernel theorem and analytic reference](TernaryReturnDeficitsAndDyadicDepth.md). [Python sources, complete tables and replay](ternary-deficits-through-twelve.zip)

## Complete table

Here h=e−2j. Each row gives e, j and the full set of possible q. An exponent j below the full 3-adic valuation still qualifies.

| h | e and j | q |
| ---: | --- | --- |
| 0 | e=2, j=1 | 5 |
| 1 | | none |
| 2 | e=4, j=1 | 41 |
| 3 | | none |
| 4 | e=6, j=1 | 5 |
| 4 | e=8, j=2 | 17 |
| 5 | e=7, j=1 | 23, 137 |
| 6 | e=8, j=1 | 17 |
| 6 | e=10, j=2 | 197 |
| 7 | e=9, j=1 | 5 |
| 7 | e=11, j=2 | 17 |
| 8 | e=10, j=1 | 5, 11, 197, 1181 |
| 9 | e=11, j=1 | 17, 83 |
| 9 | e=13, j=2 | 17 |
| 10 | e=12, j=1 | 5, 29, 41 |
| 11 | e=13, j=1 | 5, 17, 617 |
| 11 | e=15, j=2 | 17 |
| 12 | e=14, j=1 | 5, 11, 29, 16493 |
| 12 | e=16, j=2 | 17 |

## Reducing the unbounded exponent to a finite calculation

Set N=j+h, Q=3ʰ and H=3ᴺ+k. The exact integer bound gives an odd k with 0<k<2Q and H≤2k²(Q+1)^v₂(H). For 0<h≤j it also gives k≤Q. In the range h≤12, log(2Q) and log(Q+1) are both below 14. The previous application of Chim, with natural logarithms, yields

N ≤ 30 + 39200000 max(800,log(N+1)).

It follows that N<10¹². Indeed x/max(800,log(x+1)) increases for x>0, and at 10¹² the right side of the displayed inequality is less than 10¹². The same comparison with x−30 in the numerator handles the additive constant. This is the only use of a non-elementary external theorem. [Chim, Theorem 2.1](https://doi.org/10.1016/j.jnt.2024.07.012)

If N≥1000, the integer inequality 3¹⁰⁰⁰>2(2·3¹²)²(3¹²+1)⁶³ forces v₂(H)≥64. Here j≥h, so k≤3¹², including k=1 at h=0. Therefore 3ᴺ≡−k modulo 2⁶⁴. The order of 3 at this modulus is exactly 2⁶², as certified by squaring at the full period and half-period. Only 1 and 3 modulo eight are possible power residues. For each allowed odd k, the first program lifts the exponent modulo successively higher powers of two. The second normalizes to a power of 9 and multiplies out the inverse square corresponding to each set bit. Both verify the final power directly. Every one of the 132860 eligible residues at k≤3¹² has its least nonnegative exponent outside [1000,10¹²]. Thus all cases have N<1000. The counts and 64-bit residue digest are in the replay logs.

## Searching the remaining ordinary paths

For fixed N,h the integer depth inequality supplies a lower bound v on v₂(H). Only k≡−3ᴺ modulo 2ᵛ need be tested. Reapply the inequality at its exact valuation. At h=3 this leaves eighteen values of e, at most 49. At h=12 it leaves no e above 530. The two exact searches cover every surviving k, including the less restrictive bound k<2Q when j<h.

Start with x=3ᵉ, C=1, L=0, A=k² and G=H. A real path has G=H/C at each prefix. For an edge x+1=M y, its even M divides G, x+1 and A+Q. The next A is (A+Q)/M and the next G is G/M. Every state of a completed path is odd because the final A=uk−Q is odd and preceding states satisfy A_prev=M A_next−Q. A descendant matching the endpoint has G=(x+1)/3ʲ. All vertices before it are at least 2·3ʲ−1 by monotonicity. The first program enumerates even divisors of the gcd of all three inputs and tests the complete state at the endpoint. The second enumerates divisors of gcd(G,x+1) and checks G·3ʲ=x+1. It carries no state A and uses different compositeness witnesses. Composite candidates cannot cause an actual prime path to be missed.

The two methods return the same triples after checking each surviving path's divisibilities and primalities by exhaustive trial division. One intermediate candidate in the second search, 512461=31·61·271, passes its two Fermat tests and is discarded by the final exact check. The archived JSON contains complete prime paths and both raw outputs. For example the h=4, e=6 witness is 3⁶→73→37→19→5. The classifications concern individual descendants. They place no global bound on the number of different returns in a complete unitary-perfect configuration.
