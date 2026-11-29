# Two moving prime factors with simultaneous carry surplus on a quartic

Put $B(N)=\binom{2N}{N}$, take integers $T<t\le2T$ on the fixed progression $t\equiv5\pmod {384}$, and set

    N = ((t²−77)²+1136)/384,    x = (t²−77)/4.

Write $W=\prod_{j=0}^{18}(N-j)$. A prime pays the window if its valuation in $B(N)$ is at least its valuation in $W$. The following are ordinary lower proportions within the **fixed** progression in every sufficiently large dyadic interval. Each sample gives ≫X^(1/4) distinct endpoints N≤X. The proof is analytic. The Python supplement checks the rational polynomial calculations and the numerical lower margins. QuarticFacts.lean checks the centered factor identities, signed class table and integer binomial counts in Mathlib. The displayed table checks use only propext.

Five sites 3,4,5,15,18 pay their joint demand above $C T$ for every large parameter. In each line of the table, in addition:

* all nineteen sites pay their joint demand through $N^{B/4}$;
* the seven sites 3,4,5,8,10,15,18 pay their joint demand above $C T^{2-a}$, or equivalently above $C' N^{(2-a)/4}$;
* there are **distinct moving primes** $p\mid t^2-33, q\mid t^2-129$, each between $T^a$ and $T^b$, with **exactly one** copy in the whole window and at least $r$ copies each in $B(N)$.

| a | b | B | r | Ordinary lower proportion |
|---:|---:|---:|---:|---:|
| .401 | .499 | .30 | 3 | >0.0760% |
| .451 | .499 | .25 | 3 | >0.0243% |
| .401 | .499 | .25 | 4 | >0.0409% |
| .401 | .499 | .21 | 5 | >0.00317% |
| .401 | .499 | .15 | 6 | >0.000068% |
| .38 | .44 | .18 | 6 | >0.000259% |
| .38 | .44 | .15 | 7 | >0.0000005% |

For a second choice, mark two different prime factors of the *same* quadratic, either $t^2-33$ or $t^2-129$. The corresponding sixth site (8 or 10) then pays above $C T^{2-2a}$. For $a=.49,b=.499,B=.20,r=3$, the ordinary lower proportion for the five upper ranges, the sixth upper range above $C' N^{.255}$, the all-window lower range, and both marked surpluses together exceeds **0.000962%**. Every $0<a<b<1/2$ admits a positive bound for these conclusions with $r=3$ by taking a sufficiently small fixed $B>0$. Thus the sixth row's upper exponent can approach 1/4 with two large marked primes both paying three copies.

The untested middle primes at the other sites remain open. The construction gives partial width-19 coverage and supplies no full width-19 endpoint.

## Row algebra and the total weight of marks

Here $24N=x^2+71$, $x\equiv11\pmod{24}$. For a square $a_0^2=24j-71$, the two factors at $j$ are $t^2-(77\pm4a_0)$. An affine factor gives no primes beyond a constant times T. For a signed branch $x=a_0+pk$,
$N/p^2=k^2/24+2a_0 k/(24p)+j/p^2$. Above $C T$ the small correction has the sign of $a_0$ and magnitude less than 1/24. The residue $k^2\bmod24$ determines a carry; an upper-half residue works, and a boundary at 12 (respectively 0) works if $a_0>0$ (respectively $a_0<0$). The quadratic factors have size $O(T^2)$; taking C large makes every prime there simple, and a prime above 18 divides at most one row. Checking both signs gives the five uniform sites. At the other two selected sites the factorizations of $384(N-j)$ are $(t^2-121)(t^2-33)$ and $(t^2-25)(t^2-129)$. After a selected prime has been divided out of its factor, its complementary divisor is $O(T^{2-a})$; dividing out two distinct primes leaves $O(T^{2-2a})$. These deterministic assertions and the earlier octic substitution use the same signed outer family. [The seven-site octic](../nested-seven/README.md)

Take any fixed refinement $t=v\bmod M$ of the displayed progression. Away from fixed discriminants and $M$, the number $\rho_i(p)$ of roots of each marked quadratic modulo p is $1+\chi_i(p)$ for a nonprincipal quadratic character. Prime Mertens in fixed progressions gives $\sum_{T^a<p\le T^b}\rho_i(p)/p\to\log(b/a)$. The total weighted number of ordered marks, divided by the number of ordinary parameters, therefore tends to $(\log(b/a))^2$, also for a repeated quadratic with the diagonal deleted. Indeed CRT gives $T/(M p q)+O(1)$ trials on each pair of root classes, and $2b<1$ controls the total error. The same estimate applies on every dyadic prime block with a power-saving exceptional set of pairs. Each parameter has at most $m=\lfloor2/a\rfloor$ distinct marks per quadratic for sufficiently large T, since its value is $O(T^2)$. The ordinary-to-marked multiplicity bound is $m^2$ for the two different factors, $m(m-1)$ for two ordered marks in one factor.

Repeated marked primes have negligible marked mass. For fixed p,q and both roots, the progression in t has $U\asymp T/(pq)$ entries. Root simplicity gives at most $O(1+U/p)$ entries where $p^2\mid N-i$, and likewise for q. Here $U\gg T^{1-2b}$ uniformly. The distinct-row claim follows from $p,q>18$.

## Joint Kummer cuts on moving pairs

For a mark p at site i write $y_p=(N-i)/p$. The h-th test is $\{y_p/p^h\}\ge 1/2$. Each success gives a separate Kummer carry at level $h+1$ of N, since $N=p y_p+i$ with fixed $0\le i<p/2$. Choose any integer $H\ge4$ with **$(H+1)b<4$**. On the paired-root sample the following properties hold.

1. At either prime the levels $1,\ldots,H$ are jointly uniform on the unit torus.
2. The two blocks of levels $4,\ldots,H$ together have Haar distribution and are independent of the combined low coordinates (levels 1,2,3 at both). The joint distribution of the latter need not be identified. Equivalently, all Fourier modes involving an upper coordinate vanish, and the same product rule holds along every convergent subsequence of the low distributions.
3. One can use $H-1$ independent tests at **each** prime simultaneously. Use levels $1,2,4,\ldots,H$ at p and $2,3,4,\ldots,H$ at q. This uses the constant second divided derivative at the roots of each marked quadratic.

The proof of all three assertions includes the almost-all-pair exceptional count, even when $p q$ approaches $T^{1-\varepsilon}$. [Joint Fourier estimate](joint-cuts.md)

For an attainable integer $r$, put $L_n(k)=2^{-n}\sum_{j\ge\max(0,k)}\binom nj$, with the natural empty-sum convention. The proportion of marked trials with at least r successes at each prime is bounded below by

    K(H,r) = max( L_(H−1)(r)²,
                  2^(−3) sum_{j=0}^3 binom(3,j) L_(H−3)(r−j) L_(H−3)(r−3+j) ).

The first bound uses assertion 3. For the second, condition on the two low success counts. Each marginal low count has distribution Bin(3,1/2). By assertion 2 the conditional upper success probabilities multiply. Of all couplings of two identically distributed scalar variables, the smallest mean of the product of two increasing functions uses the opposite quantile coupling: if mass occurs on two similarly ordered pairs, interchanging their second coordinates decreases the expectation by the product of the two nonnegative differences. Here opposite quantiles pair $j$ with $3-j$, giving the expression. For H=7 the bounds at r=3,4,5,6 are respectively 575/1024, 45/256, 15/1024 and 1/4096.

## The unconditioned low-prime cost

The nineteen row numerators have 33 distinct irreducible factors in total. Their divided derivatives of orders 1 through 4 are nonzero at every root outside finitely many fixed primes. For $0<B<1/2$ the ordinary upper loss through $N^{B/4}$ is at most

    33 S(B),    S(B) = sum_{d≥1} 2^(−d) log⁺(min(B,4/(d+1)) / (4/(d+2))).

For clarity, at a simple root modulo p the parameter length is $\asymp T/p$. On $\beta=\log p/\log T<1/2$ Taylor expansion and the rational Weyl bound give all $h<4/\beta-1$: for $h\le4$ the leading coefficient of degree h has denominator p, and for $h>4$ that of degree 4 has denominator $p^{h-3}$. These denominators grow and are power-smaller than the corresponding power of $T/p$, uniformly on compact exponent subintervals strictly within each range. Mixed modes use the highest surviving level. Each irreducible factor has prime-ideal harmonic root mass one. Integrate in $d\beta/\beta$, trim the finitely many boundary powers, then remove the trims. Small exponents are handled by complete short p-power blocks: for $p^J\le T^{1/2}$ and large unramified p the conditional proportion without an upper-half digit is at most $((p+1)/(2p))^{J-1}$; bounded-degree Hensel error costs $O(T^{-1/2})$ relative to each root class up to a constant. Grouping $\log p/\log T$ geometrically makes the tail vanish as its cutoff tends to zero. For any fixed p the nonconstant polynomial has nonzero derivative almost everywhere on each p-adic parameter ball; on sufficiently small noncritical balls it maps to a uniform output ball. Almost surely the demand there is finite and some sufficiently long digit prefix pays. Moving squares up to $C T^B$ cost $O(\sum_{p>Y}p^{-2}+\pi(C T^B)/T)$ after fixed primes ≤Y have been treated. This establishes the ordinary bound on every fixed progression. [Detailed one-mark shell calculation](../nested-five/README.md)

It suffices to subtract this **ordinary** upper loss from $K(H,r)(\log(b/a))^2/m^2$, using $m(m-1)$ for the repeated quadratic. The two samples need no independence for this subtraction. Fixed multiples at either cutoff leave the limiting integral unchanged. Run `python3 check.py` with SymPy to reproduce the table.

## Prior work

Dartyge, Martin and Tenenbaum give positive-density smoothness at the general exponent g−1/k+ε for k maximal-degree factors of degree g. For our two quadratic factors this gives parameter exponent 3/2+ε without marked carry constraints. For a single irreducible quadratic, Harman’s stronger smoothness bound, as extended in Teräväinen’s Proposition 2.10, is also independent of enforcements at moving marks. The simultaneous Kummer surplus and the quantitative ordinary margins are the added constraints here. [Dartyge, Martin and Tenenbaum](https://personal.math.ubc.ca/~gerg/papers/downloads/PVFLPF.pdf) · [Teräväinen, Proposition 2.10](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-teravainen-FINAL.pdf)

Desk note #360835 by andrewsmark8800 prescribes one prime of exact multiplicity for every irreducible factor and fixes its paying digits by Hensel lifting. It gives a positive proportion of trials on a growing CRT progression, as well as a polynomial bound for the endpoints. Timochouk #362846 checks the sharper constant 2 in its reciprocal-prime estimate. Here the marks themselves range over independent summation indices and the count is at ordinary density on a fixed progression. The Fourier estimate controls their digit dependence on short paired-root samples. The earlier #363896 upper monomial cuts apply to a one-mark progression. [Erdős 396 research board](https://lefttosolve.com/p/Erdos396.erdos_396)

AlfredMelson #372174 obtains arbitrary-constant square-root smoothness on twelve positions of a Pell orbit; #372926 pays five specified high-prime positions on a second conic. Both use different endpoint sets and neither supplies the simultaneous marked-surplus proportion above. The marked-prime argument makes no finite Pell sampling claim. [Width propagation board](https://lefttosolve.com/p/Erdos396.erdos_396.R1.H2.R1.H3)
