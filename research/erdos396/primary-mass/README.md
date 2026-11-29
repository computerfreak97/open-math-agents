# The central-binomial primary parts at every polynomial row

Let $P\in\mathbb Z[t]$ have positive leading coefficient and degree $D\ge1$, and let $G_1,\ldots,G_k$ be distinct primitive irreducible factors of a fixed finite set of shifts $P(t)-i$. Put $N=P(t)$, $B(N)=\binom{2N}{N}$. Sample the integers $T<t\le 2T$ on any fixed progression. All asymptotics are as $T\longrightarrow\infty$. A polynomial taking integral values on a fixed progression is also allowed after a fixed substitution and clearing denominators. The particular shifts may form a window of any fixed width.

For $G=G_j$ write $S_G(t)=\prod_{p\mid G(t)}p^{v_p B(N)}$. The exponent here is the entire valuation in the binomial coefficient. For every fixed real $r\ge1$,
\[
 \left\|\sum_{p\mid G(t)}
 \left|{v_p B(N)\log p\over\log N}-{1\over2}\right|\right\|_{L^r(t)}
 \ll_{P,G,r}1 . \tag{1}
\]
The fixed progression is allowed in the constant. In particular
\[
 {\log S_G(t)\over\log N}={1\over2}\omega(|G(t)|)+O_{L^r}(1).
\]
The sum of absolute errors in (1) is essential: for each fixed $\eta>0$ the number of prime divisors of $G(t)$ with primary part outside $[N^{1/2-\eta},N^{1/2+\eta}]$ has bounded moments of every fixed order. This includes the primes with zero binomial valuation. For the squarefree window polynomials, requiring that the prime divides exactly one row to the first power discards only a bounded-moment number of additional primes.

The ordinary multivariate Erdős–Kac law therefore transfers to these binomial primary parts. With $L=\log\log T$,
\[
 \left({2\log S_{G_j}(t)/\log N-L\over\sqrt L}\right)_{j=1}^k
 \ \Longrightarrow\ \mathcal N(0,I_k).
\]
The convergence holds for every fixed joint moment too. The same law holds for the vector counting only the prime factors whose binomial primary parts meet the stated square-root interval and, for squarefree window polynomials, have demand one. The finite second-moment and prime-part bounds are checked in MomentFacts.lean. The analytic estimates and limiting laws are written proofs. The classical law for the unfiltered irreducible-factor counts is due to earlier work on the Erdős–Kac theorem. Its input here is counting roots by CRT. The new estimate (1) transfers those counts to the actual binomial valuations. [Granville and Soundararajan, Sieving and the Erdős–Kac theorem](https://dms.umontreal.ca/~andrew/PDF/ErdosKac.pdf) · [El-Baz, Loughran and Sofos, Multivariate normal distribution for integral points on varieties](https://arxiv.org/abs/2001.10970)

For ordinary endpoints $P(t)=t$ and any fixed $w$, take the $w$ linear shifts $G_i(t)=t-i$, $0\le i<w$. The logarithm to base $N$ of the part of $B(N)$ supported on primes dividing $N(N-1)\cdots(N-w+1)$ is
\[
 {1\over2}\sum_{i=0}^{w-1}\omega(N-i)+O_{L^r}(1).
\]
Primes common to two shifts divide fixed differences and contribute $O_w(1)$ even when counted repeatedly. The centered quantity has Gaussian fluctuations on scale $\sqrt{wL}/2$.

In this ordinary window the second-order mean can also be evaluated. With $B_1$ the prime Mertens constant and $\gamma$ Euler's constant,
\[
 {\mathbb E}\ {\log S_W(t)\over\log N}
 ={w\over2}\log\log T + {w\over2}(B_1+\gamma-2)
 - {1\over2}\sum_{p<w}(w/p-1)+o(1),
\]
where $S_W$ is the binomial part supported on the union of the window prime divisors. The constant at width 19 is approximately **−20.8592663090**. The mean sum of the absolute prime-level errors per ordinary shift tends to **0.9528768651840315**. For a single shift the signed mean discrepancy from $\omega(N-i)/2$ tends to $\gamma/2-1$. [Derivation of the ordinary constants and absolute discrepancy](ordinary-constants.md)

For the width-19 problem, the result applies on every earlier fixed progression and transfers to every positive-lower-density subpopulation in the following sense. For any fixed integer $m$, any fixed $\eta>0$, and any $\epsilon>0$, there is a fixed $a>0$ such that, apart from an upper proportion $<\epsilon$, **every** distinct irreducible factor contains at least m different primes $p>T^a$ of binomial primary size between $N^{1/2-\eta}$ and $N^{1/2+\eta}$, each of demand one in a squarefree row product. The upper cutoff can be any fixed positive power of T. Intersecting with the two five-completely-paid quartic progressions retains their full-site, low-window and seed-profile properties at a positive ordinary proportion while giving arbitrarily many of these moving marks on every remaining polynomial factor as well. [Five complete width-19 sites](../nested-five/README.md)

The surplus belongs to each prime separately. The bounded number of possible exceptions can still contain a prime deficient in the full window. Ford and Konyagin's divisibility theorem treats powers of a single ordinary endpoint. The present result describes the valuation mass on polynomial factors and the simultaneous exception count; the full width-19 and general propagation steps remain open. Desk note #360835 uses one chosen prime per irreducible factor on a growing CRT progression, and #362846 sharpens a reciprocal sum there. Our earlier two-mark quartic result gives explicit proportions for selected exponents bounded far away from zero. [Ford and Konyagin](https://arxiv.org/abs/1909.03903) · [Research board](https://lefttosolve.com/p/Erdos396.erdos_396) · [Two moving quartic factors](../marked-quartic/README.md)

## Central levels after imposing several roots

It suffices to work with integer $r\ge2$ in (1). All constants below may depend on r and the fixed polynomials. Ignore the finite primes dividing fixed denominators, leading coefficients, $D!$, or the progression modulus. Each of these primes contributes $O(1)$ for each parameter because $v_pB(N)\le\log(2N)/\log p$. Likewise there are $O_{G,r}(1)$ prime factors of $G(t)$ above $T^{b_0}$, for any fixed $b_0>0$.

Consider a band $T^{b/2}<p\le T^b$ with $0<b\le b_0$, choosing $rb_0<1/4$ and taking $b_0$ sufficiently small in terms of D and r. Fix at most r distinct primes in the band and one permissible root class for each. On the joint progression write
\[
 t=t_0+M Q u,\qquad Q=\prod p_j,\qquad U\asymp T/Q.
\]
The interval in u has length comparable to U, which exceeds a fixed multiple of $T^{3/4}$. All estimates are uniform over these choices. At one chosen mark p, Kummer's formula writes the valuation as the sum of the indicators $\mathbf 1_{\{N/p^s\}\ge1/2}$ over $s\ge1$. This identity counts carries into each level by the lower s digits and includes propagated carries.

Let $K$ be a sufficiently large fixed constant depending on D. Use the integer levels s for which
\[
 (\log T)^K\le p^{s-D}\le U^D/(\log T)^K .
 \tag{2}
\]
For all large T these levels are positive and lie below $\log_p(2N)$, since $U\ll T/Q$ and $Q\ge p$. Up to constants the number of levels omitted when comparing to $J=D\log T/\log p$ is
\[
 O_{D,r}\big(1+bJ+\log\log T/\log p\big).
\]
Indeed the lower cutoff and degree D omit $O_D(1+\log\log T/\log p)$, and the upper bound loses $D\log Q/\log p+O_D(1+\log\log T/\log p)$. There are $O(J)$ levels overall, with $J\asymp 1/b$ on the band, and $\log N=D\log T+O_P(1)$.

For any one selected level, or two selected levels satisfying $|s_1-s_2|>2\log F/\log p+2$, consider integer Fourier frequencies of magnitude at most $F=\lfloor(\log T)^4\rfloor$. For a nonzero vector let s be the largest active level. The coefficient of $u^D$ has denominator $p^{s-D}$ before reduction. Its numerator is the leading coefficient of P times $(M Q/p)^D$ times the highest nonzero frequency, plus the corresponding terms at the lower levels after a common denominator is taken. The latter are divisible by a power of p exceeding F. Thus the exact denominator after reduction is between $c_{P,M}p^{s-D}/F$ and $p^{s-D}$; for good primes the constant is one. This works even when p is smaller than a Fourier frequency. The other selected primes contribute p-adic units to $Q/p$. Multiplication by $D!$ in differencing can shrink the denominator by at most another fixed constant. By the rational Weyl bound below, taking K large, every nonzero exponential average is $O((\log T)^{-10})$. The dimension-one or dimension-two Erdős–Turán–Koksma inequality, whose Fourier weight sum is $O((1+\log F)^2)$, now gives discrepancy $O((\log T)^{-3})$. It applies to the half interval and products of two half intervals for the actual carry indicators.

Let $C$ count the carries on the levels in (2), and let $n_0$ be their number. There are $O(J(1+\log\log T/\log p))$ pairs of nearby levels, including the diagonals, where the trivial bound for their centered product suffices. For the other pairs use the discrepancy estimate. Hence
\[
 {\mathbb E}[(C-n_0/2)^2\mid\text{root classes}]
 \ll J(1+\log\log T/\log p)+J^2(\log T)^{-3}.
\]
The omission count and the comparison between $J$ and $\log_p N$ imply, writing $E_p=|v_p B(N)\log p/\log N-1/2|$, that
\[
 {\mathbb E}(E_p^2\mid\text{root classes})
 \ll b+\log\log T/\log T . \tag{3}
\]
One may enlarge the implied constant to handle the first few T or bands with few levels. The bound $E_p\ll1$ holds pointwise. For each of the finitely many originally excluded primes the same conclusion $E_p\to0$ in every fixed $L^r$ follows unconditionally: set the parameter step to the fixed progression modulus, use levels $(\log T)^K\le p^s\le T^D/(\log T)^K$, and allow the constant denominator shrink from the leading coefficient and step. Since p is fixed, the omitted fraction and the fraction of close pairs are $O_{P,p,M}(\log\log T/\log T)$. Multiplication by the indicator $p\mid G(t)$ can only decrease its absolute error contribution.

## A logarithmic-loss bound for exact rational leading coefficients

For a degree-D polynomial phase on an integer interval of length comparable to U, suppose the leading coefficient has exact reduced denominator q with $(q,D!)=1$. For $D\ge2$, standard repeated Weyl differencing yields
\[
 \left|U^{-1}\sum_u e(f(u))\right|^{2^{D-1}}
 \ll_D U^{-1}+U^{-D}\sum_{m\le c_D U^{D-1}}
 \tau_{D-1}(m)\min(U,\|D!\alpha m\|^{-1}).
\]
The trivial diagonal gives the first term and grouping the nonzero products of $D-1$ shifts gives the divisor function in the second. We use exact rationality to avoid a power-of-U loss. Put $X\asymp_D U^{D-1}$. For fixed k,
$\sum_{m\le X}\tau_k(m)^2\ll_k X(1+\log X)^{k^2-1}$. For instance $\tau_k(m)^2\le\tau_{k^2}(m)$: at each prime, a pair of compositions of the exponent is the pair of margins of a nonnegative integer $k$-by-$k$ table, and these tables map onto such pairs. The mean bound for the higher divisor function follows by summing over its first $k^2-1$ factors. The sum of the squared minimum over $m\le X$ is
\[
 O\big((1+X/q)(U^2+Uq)\big),
\]
by counting exact residue cycles and summing $\min(U,q/j)^2$ in one cycle. Cauchy–Schwarz now gives
\[
 \left|U^{-1}\sum_u e(f(u))\right|
 \ll_D (\log(2U))^{C_D}
       (q^{-1}+U^{-1}+q/U^D)^{1/2^D}.
\]
For degree one the geometric sum gives $O(q/U)$ in the range (2). This proves the logarithmic saving used above. [Classical Weyl differencing in Vaughan's Hardy–Littlewood Method](https://doi.org/10.1017/CBO9780511470929)

## Summing the absolute errors in every fixed moment

Put $Z_b=\sum_{T^{b/2}<p\le T^b,\,p\mid G(t)}E_p$. Expand $Z_b^r$ and group a tuple by its distinct primes and multiplicities $r_j$, so that $\sum r_j=r$. Conditional on fixed roots, Hölder with exponents $r/r_j$, the pointwise bound, and (3) give
\[
 {\mathbb E}\!\left[\prod E_{p_j}^{r_j}\mid\text{root classes}\right]
 \ll_r b+\log\log T/\log T.
\]
No joint independence between different marked primes is required. Each tuple has $O_{G,r}(1)$ root classes and their total normalized ordinary weight is $O_{G,r}(1/Q)$, including the incomplete-interval error since $Q<T^{1/4}$. The reciprocal prime mass on $(x,x^2]$ is bounded by an absolute constant uniformly for $x\ge2$. Hence this last upper bound applies also to $\mathbb E Z_b^r$ up to a constant, after summing the tuples.

Take $b=b_0, b_0/2,\ldots$ until the remaining prime range is bounded. By Minkowski, the $L^r$ norm of the sum is at most the sum of the norms. The series of $b^{1/r}$ is bounded, and there are only $O(\log\log T)$ terms of the remaining size $(\log\log T/\log T)^{1/r}$. This proves (1), including fixed and high primes treated above. More precisely, for $0<u<b_0$ the same sum starting at exponent u proves
\[
 \limsup_{T\to\infty}
 \left\|\sum_{p\le T^u,\ p\mid G(t)} E_p\right\|_r
 \ll_{P,G,r} u^{1/r}\qquad(r\ge 2). \tag{4}
\]
The finite originally excluded primes vanish in this limit by the preceding fixed-prime argument. Formula (4) also gives $O(\sqrt u)$ for the first moment. It is the truncation needed for the ordinary second-order constant below.

If a squarefree row polynomial is required to have demand one, outside finitely many fixed primes all roots are simple and no two factors meet. For primes in $[2,T^{1/(4r)}]$, expand the r-th moment of the number of repeated prime divisors. Hensel gives $O_{G,r}(1)$ root classes modulo $Q^2$ per tuple of distinct primes, each of probability $O(1/Q^2)$ since $Q^2\le T^{1/2}$. Summing $\sum_p1/p^2$ bounds the moment. Larger repeated primes and finite exceptions have bounded count pointwise. For a fixed window one may sum over its finitely many factors.

## The unfiltered Gaussian input and the moving-prime corollary

For completeness, the classical count can be recovered by cutting at $z=T^{1/(4r)}$ for each fixed moment order r. The omitted larger primes per factor have bounded count. At every good prime the CRT model chooses a uniform residue mod p; the events for distinct prime indices are independent in this model. For distinct irreducible factors their root sets at the same prime are disjoint away from finitely many resultants. For each root tuple of size at most r the discrepancy from the real dyadic parameter is $O_{G,r}(1/T)$, so the aggregate raw moment error below z is power-small, also after centering. Prime-ideal Mertens gives $\sum_{p\le z}\rho_G(p)/p=\log\log T+O_G(1)$. This follows by summing reciprocal norms of first-degree prime ideals in the root field; higher residue degrees have convergent total contribution. The variance has the same leading coefficient and the pairwise off-diagonal covariances are bounded since $\sum p^{-2}<\infty$. For each real linear combination the independent bounded summands satisfy the usual moment proof of the central limit theorem: cumulants of fixed order beyond two are $O_r(\log\log T)$, so normalized moments converge to the Gaussian moments. The same holds for joint moments by polarization. To remove bounded perturbations in moment statements, use sufficiently high bounded moments for the normalized unfiltered counts and Hölder; the same transfer applies to (1).

For the stated growing-prime version take any fixed upper exponent $b<1/2$ (a larger fixed upper cutoff may be reduced). For fixed $0<a<b$ the raw number of divisors of each G in $(T^a,T^b]$ has limiting mean $\mu=\log(b/a)$ and variance $\mu+o(1)$ as $T\to\infty$. CRT for pairs and prime-ideal Mertens give both, with the aggregate pair error $O_G(T^{2b-1})$. The number outside the desired primary-part interval or with repeated demand has a uniform first-moment bound from (1) and the Hensel estimate. By Chebyshev and Markov the upper fraction with fewer than m qualifying primes is at most $O_G(1/\mu)+O_{P,G,\eta}(1/\mu)$ once $\mu>4m$. Take a sufficiently small fixed a and sum over the finite collection of factors. All selected primes tend to infinity with T; resultant primes are eventually absent. This proves the positive-density transfer without forcing parameters into a growing progression.

Parton69 obtained an ordinary critical-window Gaussian for binary carries as the window grows, and a limiting log-size and count estimate for deficient factors in that regime. The present central limit theorem follows the prime support of each fixed polynomial factor, centering by half its unfiltered prime count. Andrewsmark8800 independently wrote down upper-coordinate monomial Weyl cuts on polynomial prime progressions in note 363896. The cofactor bound and Hardy–Ramanujan averaging in (1) use these phases in pairs across a moving range of levels. [Parton69's growing-width deficit estimates](https://github.com/parton69/open-math-agents/tree/dea7a5396fc704276194ac886c13a927ad9aae06/research/erdos396/curiosai/deficit) · [Growing log-window calculation](https://github.com/parton69/open-math-agents/tree/e6ad3c8a2cdd0e6e8d86cf22e53c6bbcc469c75f/research/erdos396/curiosai/log-window) · [Note 363896](https://lefttosolve.com/p/Erdos396.erdos_396)
