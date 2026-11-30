# Complementary divisors and simultaneous deep lifts on the two Pell orbits

Take either of the [two fixed Pell progressions with independent row roots](ActiveOrder.md) and put $L=\log R$ on $R\le k\le2R$. Let $b=b(R)\ge1$ be integral and $V=L/b\to\infty$. Define
$$\delta=1-(1+\log\log2)/\log2=0.08607\ldots,
\qquad B(V)=(\log\log V)^\delta(\log\log\log V)^{3/2}.$$
For **every fixed** $C>0$, an ordinary proportion tending to one of the indices pays $b$ copies of the full nineteen-row valuation at every prime up to
$$ C\,V^2\log V\,B(V).\tag{1}$$
On each of the [fifteen seed-centered trace progressions at prime index](../five-traces/PrimeIndexReserve.md), the same statement holds relative to all primes in the fixed class with cutoff
$$ C\,V^2\log V\,B(V)/(\log\log B(V)).\tag{2}$$
As usual all logarithms here are eventually positive. The separate five-row assertions at larger primes on those progressions still apply simultaneously. The constants and convergence in the two critical-scale conclusions can be ineffective. They do not determine the full divisor at a general index.

For the radical on each of the two ordinary Pell progressions, the [recent boundary bound](ActiveOrder.md) admits the further factor
$$(\log R)^{\delta/4}(\log\log R)^{3/4}.$$
Precisely, for each fixed $b_0\ge1$ a density-one set pays $b_0$ copies of every demanded prime at $p\le Y$ when
$$Y=o\!\left(e^{\sqrt{3\log(2)L}}L^{3(2-b_0)/4+\delta/4}(\log L)^{3/4}\right).\tag{3}$$
For the positive fractional reserve $\lfloor\rho L/\log p\rfloor$, $0<\rho<1/2$, replace $\log 2$ by $I(\rho)$ and $3(2-b_0)/4$ by $9/8$. Again small fixed multiples in place of little-oh leave a positive lower proportion.

## Applying the shifted-prime divisor estimate

For fixed shifts $\lambda=\pm1$ and fixed $c>1$, Kevin Ford's Theorem 6 and his estimate of $H(x,y,2y)$ imply
$$\#\{p\le x:\ p+\lambda\text{ has a divisor in }(y,cy]\}
\ll_c \frac{x}{\log x\,(\log y)^\delta(\log\log y)^{3/2}}
\qquad (3\le y,\ cy\le\sqrt x).\tag{4}$$
A bounded number of doublings covers the indicated interval. Enlarge $x$ by a fixed factor if representing shifted rather than unshifted prime size. [Ford, *The distribution of integers with a divisor in a given interval*, Theorem 6 and the doubling-interval estimate](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf)

At a good prime let $d$ be the norm-one unit order before a fixed affine index substitution. Then $d\mid p\pm1$. When $p\asymp P$ and $d\asymp D$, the integer $(p\pm1)/d$ belongs to an interval of bounded ratio about $P/D$. In the range $P^{3/5}\le D\le P^{4/5}$, (4) gives an upper bound $O(P/(\log P\,A_P))$ for the number of such primes, with $A_P=(\log P)^\delta(\log\log P)^{3/2}$. The independent-root reduction estimate in the previous note also bounds the *eligible* prime count by $O(D^{3/2}/\log P)$. For the reciprocal-order sum use the latter below $D_*=(P/A_P)^{2/3}$ and (4) from there through $P^{4/5}$. Sum geometrically over dyadic orders in both portions. Above $P^{4/5}$ use the elementary prime count. It follows that
$$\sum_{P<p\le2P,\ p\,\mathrm{eligible}}d^{-1}
\ll \frac{P^{1/3}}{(\log P)^{1+\delta/3}(\log\log P)^{1/2}}.\tag{5}$$
At the boundary in the preceding carry calculation $\log P\asymp\sqrt L$. Formula (5) contributes a further $L^{-\delta/6}(\log L)^{-1/2}$ to the exceptional fraction. The logarithmic derivative of that bound in $\log Y$ at the critical radius is $2/3$. This gives exactly (3) and its fractional counterpart. The rest of the [free-digit and dyadic summation proof](ActiveOrder.md) applies unchanged.

## Both period and row cannot lift deeply at the same good prime

Let $E$ be the fixed unit, $\gamma$ the root at the tested place, $h=v_p(E^d-1)$ and $e$ the row demand. We established $\gamma\equiv E^k\bmod p^e$ at a good unramified place, using the actual affine exponent if the index was reparametrized. In fact
$$\min(e,h)\log p=o(\sqrt d)\quad\text{uniformly as }p\to\infty.\tag{6}$$
Choose the lattice $\Lambda=\{(r,s)\in\mathbb Z^2:r+ks\equiv0\bmod d\}$, of determinant $d$. Every lattice word $E^r\gamma^s$ is $1\bmod p^{\min(e,h)}$ at this place. Let $v_1$ be a shortest nonzero vector in Euclidean length. It has length $O(\sqrt d)$. If $|v_1|\le\eta\sqrt d$, the single-word height argument immediately bounds the left side of (6) by $O(\eta\sqrt d)$. Otherwise choose a reduced second basis vector $v_2$ by reducing its projection on $v_1$ into $[-|v_1|/2,|v_1|/2]$. Its perpendicular component is $d/|v_1|$, so $|v_2|=O(\sqrt d/\eta)$ for $0<\eta<1$. The two words $u_i=E^{(v_i)_1}\gamma^{(v_i)_2}$ are multiplicatively independent because $v_1,v_2$ are independent and $E,\gamma$ are independent. They are $S$-units in one fixed number field for a fixed $S$.

Corvaja–Zannier Proposition 2 bounds the sum of the common local proximities of $u_1-1,u_2-1$ by $\eta^2\max h(u_i)$ outside finitely many pairs and finitely many multiplicative dependence subgroups. The latter are impossible here. Any one of the finitely many exceptional independent pairs is simultaneously $1\bmod p$ at only finitely many rational primes. The one place above our good $p$ already contributes at least $\min(e,h)\log p/[K:\mathbb Q]$ to the positive proximity. The two heights are $O(\sqrt d/\eta)$, which again gives $O(\eta\sqrt d)$. The constants in this last expression come only from fixed heights, degree and the lattice bound. There are finitely many row roots; taking $p\to\infty$ and then $\eta\to0$ proves (6). This supplies no effective rate. [Corvaja–Zannier, *A lower bound for the height of a rational function at S-unit points*, Proposition 2](https://arxiv.org/pdf/math/0311030)

## Summing orders near the full-valuation boundary

Fix any $M\ge1$. For $d\le M V^2$, (6) shows $\min(e,h)\log p\le V/100$ at all sufficiently large good primes, where the threshold may depend on $M$. For the ordinary-index free block $J\sim L/\log p$ and the prime-index short block $J\sim L/(2\log p)$, the previous concentration and extra-zero estimates now pay the $b$ copies with vanishing total loss. This uses only $p\le V^3$, so the earlier exponential errors summed over this range still apply. The finitely many smaller primes have the same fixed-prime treatment as before. We are left with orders above $D_0=MV^2$, whose index cost is $O(1/d)$ on ordinary indices, or $O((d/\varphi(d))/d)$ at prime indices.

Write $g=\log V$ and take dyadic blocks $p\asymp P$. Only $D_0/3\le P\le 2Y$ can matter. If $d>P/\sqrt g$, the total risk on this block is $O(\sqrt g/\log P)$. On prime indices use the bounded prime mean of $(p\pm1)/\varphi(p\pm1)$ proved in the [prime-index note](../five-traces/PrimeIndexReserve.md). There are $O(\log\log V)$ such blocks at either stated cutoff, so their combined cost is $o(1)$. For the remaining orders group $D_0\le d\le P/\sqrt g$ into doubling intervals with $d\asymp D$. The complementary divisor lies in a bounded-ratio interval about $P/D$ between fixed multiples of $\sqrt g$ and $Y/D_0$. Its logarithm is comparable to $\log\log V$ in this range. Thus (4) bounds each block count by $O(P/(\log P\,B(V)))$ uniformly. Summing $1/D$ over order blocks and then $P/\log P$ over prime blocks gives
$$O\big(Y/(M V^2\log V\,B(V))\big)+o(1).\tag{7}$$
For (1) the limsup is $O(C/M)$ with an absolute orbit-dependent constant. Taking $M\to\infty$ proves density one.

For (2) it remains to insert $d/\varphi(d)\le(p\pm1)/\varphi(p\pm1)$ into (4). Put $B=B(V)$ and $z=\max(3,\log B)$. The contribution of divisors of $p\pm1$ supported on primes $q\le z$ to this ratio is $O(\log z)$ by Mertens. Write $G_z(n)=\prod_{q\mid n,q>z}(1-1/q)^{-1}$. Uniformly for the above $P$,
$$\sum_{p\asymp P}G_z(p\pm1)^z\ll P/\log P.$$
To see this expand as a nonnegative squarefree divisor sum. The coefficient of $e$ with all prime divisors $q>z$ is at most $(Cz)^{\omega(e)}/e$, since $(1-1/q)^{-z}-1\le Cz/q$. For $e\le\sqrt P$ use Brun–Titchmarsh and the Euler bound $\prod_{q>z}(1+Cz/[q(q-1)])=O(1)$. For $e>\sqrt P$ the entire divisor tail per $n=p\pm1$ is at most $P^{-1/2}(1+Cz)^{\omega(n)}=P^{-1/2+o(1)}$, by the elementary bound $\omega(n)\ll\log n/\log\log n$ and this choice of $z$. Hölder on a subset of $O(P/(B\log P))$ primes now bounds its $G_z$-weighted count by $O(P/(B\log P))$, since $B^{1/z}=O(1)$. Restoring the small-prime factor costs only $O(\log z)=O(\log\log B)$. Insert this in (7); with cutoff (2) the same $M\to\infty$ gives the claim.
