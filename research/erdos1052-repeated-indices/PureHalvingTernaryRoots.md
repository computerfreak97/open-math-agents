# Complete halving components of the ternary seed

Let n be unitary perfect with 3 its sole repeated odd prime, a=v₂(n) and e=v₃(n). Consider an ordinary prime r dividing 3ᵉ+1 whose entire descendant component has the following shape. Each intermediate prime x satisfies x+1=2y for the next ordinary prime y, and the last ordinary prime z satisfies z+1=2ᴬ. A chain with no intermediate primes is allowed.

**At a=1268, such a root exists exactly when e is odd and 5 divides e. Its only possible value is 61, and its component is 61→31 with 31+1=32.** This holds for every ternary exponent. In particular the prime seventh-power family e=p⁷, p≥877, has a departure from this shape at every individual ordinary root. At e=5p³, p≥877, the complete halving component from 61 is compulsory and unique. [Complete Lean sources and replay order](1052-pure-halving-forest.zip) · [Earlier seven-factor restriction](SevenFactorsAt1268.md).

For every a≤2047, any such root forces e to be odd and divisible by 3 or 5. When 3 does not divide e, the following list is both necessary and sufficient. The condition in each row includes oddness of e.

| Root r | Component | Additional condition |
| ---: | --- | --- |
| 61 | 61→31, then 31+1=2⁵ | 5 divides e |
| 8191 | 8191+1=2¹³ | 455 divides e |
| 2305843009213693951 | r+1=2⁶¹ | 128102389400760775 divides e |

The physical sum of terminal twos is a+1, so A≤a+1. The same unconditioned necessary and sufficient list therefore applies directly to paths with A≤2048, without any assumption on the ambient binary exponent, once 3∤e. The earlier checked binary-1268 prime-index floor excludes 3 and 7 as divisors of odd e there, removing the last two rows. Its 5 row really occurs as a component whenever its divisibility condition is met in a candidate n. These implications leave the existence of such an n open.

Starting at z=2ᴬ−1, the kth possible predecessor is 2ᵏ(z−1)+1. Every earlier position must be prime. The possible ordinary terminal exponents through 2048 are 3,5,7,13,17,19,31,61,89,107,127,521,607,1279. The kernel certificate checks explicit proper factors at 292 of the 294 rejected prime exponents and a Fermat failure at the other two. The composite obstruction at the next predecessor leaves 18 possible root positions. Two independent integer replays use Fermat failures throughout and Lucas–Lehmer respectively. The classical endpoint list can also be found at GIMPS. The numerical witness data use Richard Brent’s Cunningham tables and FactorDB, and each retained factor is checked directly in Lean. [Independent checks](pure-halving-two-checks.zip) · [GIMPS list](https://www.mersenne.org/primes/) · [Brent’s factor tables](https://maths-people.anu.edu.au/~brent/factors.html) · [FactorDB](https://factordb.com/).

For a candidate r write r−1=2ᵘ3ᵛ5ʷT with T coprime to 30, and let E be the odd part of r−1. The finite residue tables give 3^(2E)=1 and (−3)^T≠1 modulo r. The first equality excludes even e by raising 3ᵉ=−1 to the odd power E. At odd e the multiplicative order of −3 divides both e and r−1, giving 3∣e or 5∣e. Testing only the three-part separately leaves the three roots above. Their signed orders are exactly 5,455 and 128102389400760775.

The affine parametrization of unary chains was recorded in desk #292202. Denyven’s #327379 treated the source restriction on 7 mod 8 vertices and bounded the length of consecutive ordinary halving steps above a binary terminal. Those results underpin the comparison with the larger unrestricted graph. The complete bounded root classification and the signed-order table use the endpoint and residue checks above. [Project board](https://lefttosolve.com/p/Erdos1052.erdos_1052).
