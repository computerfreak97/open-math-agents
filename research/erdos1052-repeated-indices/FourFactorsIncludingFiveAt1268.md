# Four prime factors including 5 at binary exponent 1268

Let \(n\) be unitary perfect, with 3 its only repeated odd prime. Suppose \(v_2(n)=1268\), \(e=v_3(n)\) is odd, \(5\mid e\), and \(\Omega(e)=4\). Then
\[
 e=5p^3\quad(p\text{ prime},\ p\ge877),\qquad s\in\{750,762\},
\]
where \(s\) is the terminal-three supply from \(2^{1268}+1\). The ternary forest contains 11, 31 and 61. **If \(s=762\), the binary forest contains 71**, and every other ordinary prime in the residual 371-digit component is at least 1113.

In the separate case \(\Omega(e)=7\), the preceding theorem gave \(e=p^7\), \(s=750\), and 11 and 127 in the ternary forest. Enlarging the forward calculation now independently confirms **31 in that forest** as well. [Seven-factor theorem and prior replay](https://github.com/computerfreak97/open-math-agents/blob/59dc4e3dd89cc631c91b4a53fe76b35292dfdce6/research/erdos1052-repeated-indices/SevenFactorsAt1268.md).

## Divisor shapes and the two supply calculations

The earlier checks give \(v_5(e)=1\), put all other prime factors at least 877, and give \(\tau(e)\le15\) when \(5\mid e\) at this binary exponent. Thus four distinct primes are impossible. The only two shapes are \(5p^2r\) with \(p\ne r\), and \(5p^3\). The factor \(\Phi_{10}(3)=61\) supplies the ordinary vertices 61 and 31 and six dyadic units. Those two vertices are unavailable to every other block in both seed forests. [Earlier shape bounds](https://github.com/computerfreak97/open-math-agents/blob/a1d33d41e0efa16b3c8fe6fe26227930ebf63753/research/erdos1052-repeated-indices/FiveFactorsForceTwoPrimes.md).

Use the same exact dyadic subtotal and marked-terminal logic as in the seven-factor proof. Each selected divisor \(d>1\), except the already expanded divisor 5, contributes the normalized phase
\[
 (u-2\mu(d))\frac{\log2}{\log3}
 +\mu(d)\mathbf1_{5\mid d}\frac{\log(1+3^{-5})}{\log3}.
\]
Its fractional part, times \(\log3\), differs from the physical log abundance by at most \(1/(2\cdot3^{876})\). The total gain of any subset is below \(\log2\), and all individual actual gains are nonnegative. Each block therefore obeys both the outward chain intervals for its assigned terminal mask and the no-carry requirement on every partial product. The second implementation allows uncertain floor tests whenever its interval approaches a boundary.

For \(5p^2r\), the forward calculation has eight states after eight blocks and zero after nine. Reversing the divisor ordering, prime filtering and interval implementation gives four states after eight and zero after nine. There are ten selected blocks in total. Both computations exclude this shape.

For \(5p^3\), intersect the forward chain intervals with all downward-closed ordinary supports through 631. Every small ordinary vertex belongs to a chain ending at one of the marked small terminals. Above the cutoff each such chain can continue only above an exposed root, since each ordinary prime is supplied at most once. Thus the additional interval union bounds the same sum of marked-chain gains as the predecessor enumeration. Their intersection is a necessary condition. For unmarked terminals use the smaller of the two valid global upper bounds. Match all partial gains to the binary phase and bound the complementary binary abundance. The forward method leaves 265 masks at the three supplies 750, 762, 774. The separate implementation leaves 264 masks at exactly those same supplies. Each calculation places 11 in the ternary seed for every surviving mask.

The residual 371-digit factor at \(s=774\) was previously eliminated for all ternary exponents. Its dyadic and ternary budgets are 23 and 763. The original GMP search visited 60,477 ascending ordinary support prefixes; the independently written Python rational search visited 304,591. Both returned zero completions. The original sources, input, exact outputs, and search coverage explanation are included in the accompanying archive. The numerical exclusion of 774 is used here. Its long Lean replay was only partially checked.

For \(s=762\), the two filtered sets each contain 52 masks. Temporarily forbid 71 in the binary forest. The sum of the upper chain bounds for all still eligible binary leaves then falls short of the required binary log gain on every mask. The forward implementation gives a floor of 1,488,464 units for the required gain and a ceiling of 1,414,049 for the largest possible gain, at scale \(10^8\). Hence 71 must occur in the binary residual. Its abundance factor is \(72/71\). After dividing it out, the remaining abundance equals \(2^{42}3^{751}71/(72C)\), where \(C\) is the residual 371-digit factor. Subtracting 1 yields a positive rational less than \(1/1112\). Each remaining ordinary prime \(r\) contributes \(1+1/r\), which proves \(r\ge1113\).

For \(e=p^7\) at \(s=750\), the same support-through-631 intersection leaves 19 forward masks after the binary comparison, all containing 11, 31 and 127. The earlier independent reverse calculation already gave 18, all containing those primes. These programs give necessary conditions for a hypothetical unitary-perfect number. The full small-prime and phase exclusions in this note have exact computational replays.
