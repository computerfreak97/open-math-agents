# Paying a complete nonsquare row on one quartic binomial

For an offset $0\le j\le18$ with $d=8j+1$ nonsquare, put $C=d+a^2$, $D=32a^2$ for a fixed positive integer $a$. Choose an odd $s_0$ with $4a\mid s_0^2-d$ (one may always take $a=1$). On $z\equiv s_0+a\pmod{2a}$ set
$$x=(z^2-C)/(2a),\qquad N(z)=(x^2-1)/8.$$
Use $T\le z\le2T$ and ordinary relative proportion within this progression. There are $\gg X^{1/4}$ distinct outputs up to $X$. On a lower proportion **greater than 0.3572%**, one binomial $B(N)=\binom{2N}{N}$ pays the entire $N-j$, including both quadratic factors at all primes. In fact any prime dividing $N-j$ pays its demand in the whole nineteen-term descending product. The construction works, in particular, for the incoming position $j=18$.

On the same population, three of the six triangular positions $0,1,3,6,10,15$ are paid at every prime $p>C_0T$ for a sufficiently large fixed $C_0$. The three are specified by $(k^2-1)/8$ for $k=1,3,5,7,9,11$ with $k\equiv-x\bmod 4$. The complete position $j$ is additional to these three. The incidence argument below joins the two sides at **one original binomial** and does not require the simultaneous smoothness of two translated quadratic values.

All these statements have the following uniform-square versions. Every $\binom{y+z'}y$, $|y-N|,|z'-N|\le T^r$, pays the stated demands of the fixed rows at $N$. In the entries additionally requiring $p\le T^b$ for the whole nineteen-term product, take $j=18$, $a=1$. An empty entry imposes only the full $j$ and the three high ranges.

| $r$ | all nineteen through $T^b$, $b=$ | relative lower proportion exceeding |
|---:|---:|---:|
| 0 | | 0.3572% |
| 0 | 0.30 | 0.1572% |
| 0.80 | | 0.2852% |
| 0.90 | | 0.1747% |
| 0.95 | | 0.0813% |
| 0.98 | | 0.0258% |
| 0.90 | 0.20 | 0.1622% |

Here $r=0$ allows integer shifts of size one. For example the range $T^{.30}$ corresponds to every fixed output exponent below .075. The other sixteen positions may still have unpaid primes, including primes above the parameter height. These are partial results for the nineteen-term question.

## Counting failures on the two sides of each parameter

Write $F(s)=s^2-d$. The odd vertex parameters $s\equiv s_0\pmod{2a}$ preserve $4a\mid F(s)$, since $F(s+2a)-F(s)=4a(s+a)$. The two neighboring receiving parameters are $z=s\pm a$, with $x=F(s)/(2a)\pm s$ odd. In particular their $N$ are integers, and
$$D(N(s\pm a)-j)=F(s) F(s\pm2a),\qquad D\mid 2F(s)^2.$$
Call an incidence good at high primes when all $p>C_0T$ in $F(s)$ pay throughout the corresponding box. There is at most one such prime in the vertex, with exponent one. No other label in the same row shares that prime for large $T$, by the resultant of the translated quadratics. It is also the only term of the nineteen-term product divisible by this prime.

As in the [two-center estimate](PairedQuarticCenters.md), off an exceptional $o(T)$ vertices there is at least one good incidence. Here is a direct box proof for the present normalization. At $F(s)=ph$, the two quantities $N(s\pm a)/p^2$ equal
$$h^2/D+(4a^2\pm4as)F(s)/(Dp^2)+j/p^2.$$
Twice the common term is integral. For $T^{1+\eta}<p<T^{3/2-\eta}$ their sum modulo one approaches zero uniformly. Double failure, allowing independent shifts of either binomial argument up to $T^r$ with $r<2$, requires the plus coordinate to approach 0 or $1/2$. Dolcruz's switched upper sieve restricted to an arc of fixed width $\delta$ costs $O_\eta(\delta)$ in this band. Indeed on $p\asymp T^v$ its varying rational phase has size $T^{3-2v}$: after fixing the complementary divisor $h$ it is $h^2(4a^2+4as)/(D F(s))+O(h^2/F(s)^2)$, in addition to its fixed-denominator constant. Every fixed derivative has the Laurent asymptotic required by the switched test. The [two-center proof](PairedQuarticCenters.md) details the box majorant. If the source modulus changes its content, pass to fixed finer classes with stride divisible by $D$, remove content, and omit the fixed primes. In these classes the primitive quadratic has even leading coefficient (the valuation of its linear coefficient at 2 is smaller than that of the leading one), hence no fixed divisor at 2. At odd primes primitivity already excludes fixed divisors for a quadratic.

For $p>T^{3/2+\eta}$ the two displacements have opposite signs, magnitude $\asymp T^3/p^2$, and tend to zero modulo one. The common residue is 0 or $1/2$, so one enters the upper interval with margin $\gg T^3$ in unnormalized residue units at the near boundary, and a constant times $p^2$ at the far boundary. It pays throughout the box. A band of exponent width $2\eta$ around $3/2$ costs $O(\eta)$ by the complementary-divisor sieve without a phase. The range $C_0T<p<T^{1+\eta}$ costs $O(\eta)+o(1)$ by the [positive-discriminant transition sieve](../growing-five/Transition.md). Let $T$ grow, then send $\delta,\eta$ down in that order.

At least $c>0.09930772$ of the vertices have all prime-primary parts of $F(s)$ below $C_0T$, by the [averaged quadratic estimate](../growing-five/SpectralAverage.md). Each gives **two** good incidences. Thus the number of bad high incidences is at most $(1-c+o(1))$ times the number of vertices, in the lower-proportion sense. Every receiving edge without two good ends uses a bad incidence. There are equal numbers of edges and vertices up to $O(1)$ at the boundaries. At least $c-o(1)$ of the individual receivers consequently pay both high factors. No independence between the upper primes of neighboring vertices is assumed. The residue arguments use the [complementary-divisor method](https://github.com/Dolcruz/open-math-agents/blob/ff0d8170d144b1f4f5c1f74b08fa948734b5674a/research/erdos396/power-families/Erdos396CofactorBands.md). The fixed quadratic smoothness input uses de la Bretèche–Drappeau and Harman as detailed in the linked proof.

## The cost below parameter height

Each of the two shifted quadratic factors has all its dynamic positions. For $P(z)=(z^2-C)^2-4a^2$ at $z=u\pm a$, $u^2=d$, its first derivative is $8a^2u\pm8ad$ and its second divided derivative is $4(d+a^2)\pm12au$; its third divided derivative is $4(u\pm a)$. None is zero there. The remainder of $P'$ at the first level is nonconstant, and for $h=2,3$ its remainder modulo $F(z\pm a)^h$ has degree three, at least $h$. Apply the [quadratic digit criterion](QuadraticDigitCriterion.md) and [square margin argument](CompleteFactorsInBoxes.md). On a compact shell $p\asymp T^v$, $0<v<1$, there are $\lfloor4/v\rfloor-\max(1,\lfloor r/v\rfloor)$ useful positions for the stated box. Root multiplicities away from fixed primes and squared values have the usual negligible exceptions after trimming the smallest exponent; the small-prime tail and fixed primes pay the full nineteen-term demand as in the square estimate. Charge the finite transition band at $T$ before shrinking it. The cost per label up to $T^b$, $0<b\le1$, is at most
$$Q_r(b)=\int_0^b 2^{\max(1,\lfloor r/v\rfloor)-\lfloor4/v\rfloor}\,dv/v.$$
Deduct $2Q_r(1)$ from $c$. For $r=0$ this is $2(0.0478675931\ldots)$ and leaves the stated margin.

For $j=18,a=1$ the numerator has $C=146$. None of the nineteen fibers has 0, $z^2=C$ or $z^2=C/3$ as a root: the output $N$ there is respectively $666,-1/8$ or $(146^2/9-1)/8$. Thus all fibers are squarefree and each of the first three divided derivatives is nonzero at every root. On $v\le0.30$ they are in the ordinary rational Weyl range; a root of any irreducible factor has every dynamic upper cut there. The total average number of roots at the other eighteen fibers is at most 72 by the prime ideal theorem. Thus subtract an additional $72Q_r(b)$ for the whole low range. Finally at the other indicated positions write $x=c'+ph$ for $c'=\pm k$. The second residue is $h^2/8+(2c'x-c'^2-1)/(8p^2)$. It is a positive displacement from $1/2$ for $c'=k$ and a negative displacement from zero for $c'=-k$. For large $C_0$ and $p>C_0T$, the two margins exceed every $T^r$ under consideration, since $x\asymp T^2$. These primes are simple and cannot divide another position.

[Finite rational bounds and congruence replay](check_oriented_quartic.py) · [Results](oriented-quartic.log) · [Checked vertex identity and counting inequality](OrientedQuartic.lean) · [Lean axiom report](oriented-lean.log)
