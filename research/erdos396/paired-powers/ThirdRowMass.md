# How much of a third powered row can be paid?

Set $D_b(N,i)=\prod p^e$, with the product over the primary factors $p^e\Vert N-i$ satisfying $b e\le v_p(B(N))$, where $B(N)=\binom{2N}{N}$. Thus $D_b$ counts a primary factor only when its whole $b$-fold demand is met. Require two fixed designated rows to pay completely to the power $b$, as in [the two-row theorem](LargePowerDensity.md). All proportions below take the ordinary height limit at fixed $b$ and then let $b\to\infty$. The pair itself has upper and lower proportions $c_b^2(1+O_D(b^{-D}))$ for each fixed $D$, where $c_b$ is Ford–Konyagin's one-row density. Statements conditional on the pair refer equivalently to dyadic upper and lower proportions normalized by this pair mass. Fixed progression and displacement qualifications are those of the two-row theorem; for adjacent designated sites the unmarked spectral input is the original September theorem.

**Positive lower and upper proportions for macroscopic paid divisors.** Choose finitely many distinct exterior rows and real $\alpha_i>0$ with $a=\sum_i\alpha_i<1/16$. For the joint conditions $D_b(N,i)\ge N^{\alpha_i}$ at every chosen row, alongside the two complete rows, both log proportions are
$$
2\log c_b-2a b\log b-2a b\log\log b+O_{\boldsymbol\alpha}(b).
\tag{1}
$$
For instance, for two adjacent complete rows, a prescribed third row has a completely paid divisor of size at least $N^{1/17}$ on an ordinary population of relative order $\exp\{-\tfrac{2}{17}b(\log b+\log\log b)+O(b)\}$ inside the pair. The bound covers the actual prime support, including primes above any of the earlier whole-window cutoffs when relevant to its particular $b$; a completely paid large-power factor must itself have prime exponent $\lesssim1/b$. Formula (1) asks that the product of those paid primary factors attain a positive fraction of the *entire row's logarithm*.

**Upper bound for three complete rows.** For any three prescribed rows the upper proportion $d_{3,+}(b)$ of their simultaneous full $b$-power payment satisfies
$$
d_{3,+}(b)\ \le\ c_b^2\exp\{-\tfrac18 b\log b-\tfrac18 b\log\log b+O(b)\}
\ =\ c_b^{33/16}\,e^{O(b)}.
\tag{2}
$$
This also bounds the full nineteen-powered-row event. It leaves a gap to the independent model $c_b^3$ for a third row. No joint Dickman law at three sites is used. An upper bound on the unpowered exact window is a separate question. [Ford–Konyagin](https://arxiv.org/abs/1909.03903) · [September two-site spectral input](https://github.com/openai/math/tree/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections) · [Eighth-trace exponent budget](EighthTrace.md)

## Size-biased ordered selections

Work at $N\asymp H$ and put $t=\log_H p$. At each fixed $b$ repeated primary exponents contribute $o(1)$ to the normalized logarithm in ordinary probability as $H\to\infty$. Indeed the mean of $\sum_{p^e\mid N-i,\,e\ge2}\log p$ is $O(1)+o(\log H)$ per row, by summing $\log p/p^e$ and the $O(1)$ endpoint errors for $p^e\ll H$ and $e\ge2$. The latter total is $O(\sqrt H (\log H)^2)$ before division by $H$. The mean normalized logarithm from $p\le H^\epsilon$ is $O(\epsilon)+o_H(1)$; send $\epsilon\downarrow0$ at this fixed $b$. These bounds can remove an arbitrarily small ordinary exceptional set even relative to the very small fixed-$b$ proportions here. At a moving exterior root $p>2\max i$ the first Kummer cut misses, so no prime above exponent $1/(b+1)$ can pay $b$ copies, apart from a reciprocal boundary strip of vanishing mass in the height limit.

For the upper bound pool the paid atoms from all $w$ exterior rows of interest. A moving prime cannot occur at two different rows. If their total mass reaches $a$ then, after the preceding truncation, it is at least $a'=a-1/\log b$ outside a set of vanishing limiting upper proportion as $\epsilon\downarrow0$. For fixed $a<1/16$ stop an ordered selection at the first partial mass reaching $T=a-2/\log b$ (only large $b$ are needed). For a fully paid third row in (2) use instead $a=1$, $a'=1-1/\log b$ and $T=1/16-10/\log b$. Starting with the eligible *paid* atoms, draw distinct atoms with probabilities proportional to their sizes until reaching $T$. On the event being bounded this process must stop. Its ordered path of sizes $t_1,\dots,t_l$ has probability at most
$$\prod_{j=1}^l\frac{t_j}{a'-\sum_{h<j}t_h}.$$
Every denominator is positive; the actual remaining mass is at least that denominator. Summing these upper weights over all ordered paid-atom paths that first cross $T$ therefore majorizes the event indicator. Include all row assignments. The support sum in each path is at most $T+1/(b+1)$, and at fixed $\epsilon$ the length of any path is at most $1+T/\epsilon$.

Multiply this nonnegative majorant by the two complete-row upper envelopes of the [paired proof](LargePowerDensity.md#pointwise-upper-and-lower-tests-at-one-designated-row). For fixed $a<1/16$, take its local $\delta>0$ small enough that the total tagged exponent $T+1/(b+1)+4\delta+O(1/b)<1/16$. The mixed estimate evaluates each ordered path by its harmonic factors $w s_b(t_j)dt_j/t_j$ times the product of the two one-anchor expected upper envelopes. Here
$$s_b(t)=\Pr(\operatorname{Bin}(\lfloor1/t\rfloor-1,1/2)\ge b).$$
Ordered paths may have multiple distinct marks from the same exterior site. Their actual limiting factorial measure is the one used in the paired argument. The denominators and partial-sum stopping regions are approximated by finite exponent grids at each fixed $b,\epsilon$; their boundaries have zero harmonic measure. The bound on total tagged exponent has strict slack before taking the height limit. We may use the entire integral down to zero to upper-bound the resulting finite sums.

For (2) use $\delta_b=1/\log b$ in the two anchor envelopes, rounding the two orders at each anchor to integers as before. Take the anchor cutoff $R_{\rm an}=2b-C\sqrt b\log b$ with fixed $C$ sufficiently large. Here are the estimates justifying these changing choices. When at least $J\sim b/\log b$ large atoms need to pay, their conditional probability is at most $\exp(-c C^2(\log b)^2 J)=o(c_b)$ on choosing $C$ large. The integral of the small-atom failure weights tilted by $R_{\rm an}t\xi(R_{\rm an})$ is $O_C(\sqrt b(\log b)^2)$, by the earlier split of the reciprocal variable at $2b+C'\sqrt{b\log b}$; the lower endpoint has moved down by $C\sqrt b\log b$. For $k\sim b/\log b$ its $k$th power divided by $k!$ is $\exp(-\Omega(b))$. The ratio $\rho(R_{\rm an})/c_b\le\exp(O_C(\sqrt b(\log b)^2))$ is absorbed, and the large-atom success tilt still has integral $o(1)$. Both expected upper envelopes are consequently $c_b(1+o(1))$. Their combined support costs at most $4/\log b+O(1/b)$, leaving space for the stopped selection in (2). No uniformity in $b$ in the arithmetic height estimates is required.

## Exponential tilt at the remaining mass

At a partial sum $s<T$ put $z=a'-s$, so $1/\log b\le z\le a'$ in (1), and $z$ is bounded away from zero in (2). Take $R=2b-A\sqrt{b\log b}$ for the **exterior** cut, with fixed $A$ large. For a fixed constant $C_0$ put
$$\eta(z)=R\big(\log R+\log\log R+\log(z/w)-C_0\big).$$
For $C_0$ sufficiently large, uniformly in the indicated $z$ and large $b$,
$$\int_0^{1/(b+1)} e^{\eta(z)t}\frac{w s_b(t)}{z}\,dt\le\frac12.\tag{3}$$
Below $1/R$ use $s_b\le1$ and $\int_0^{1/R} e^{\eta t}dt\le e^{\eta/R}/\eta$, with $\eta\gg R\log R$. Above $1/R$ the binomial upper tail is $O(b^{-cA^2})$, the exponential is at most $O_{w,a}((b\log b)^2)$, and $1/z\ll\log b$. Taking $A$ large makes this part negligible. This establishes (3).

At each step the factor $t_j$ in its path weight cancels the $1/t_j$ in the harmonic incidence density. Multiply the successive kernels by $e^{\eta(z)t_j}$. Their conditional mass is at most $1/2$ at every nonterminal partial sum. Since $\eta$ increases with $z$, the sum of the exponents on any crossing path is at least $\int_{a'-T}^{a'}\eta(z)dz$: use the decreasing remaining mass and, on the last step, integrate only until the threshold. The lower bound is positive for large $b$. Summing the geometric series over path lengths bounds all paths by a constant times
$$\exp\left(-\int_{a'-T}^{a'}\eta(z)dz\right)
=\exp\{-2T b(\log b+\log\log b)+O_{a,w}(b)\}.$$
Indeed $\int_0^{a'}|\log z|dz=O_a(1)$ and replacing $2b$ by $R$ in the leading term costs $o(b)$. For (1), $T=a-O(1/\log b)$; for (2), $T=1/16-O(1/\log b)$. Combining with the two upper envelopes proves the claimed upper bounds. The variable $z$ in this tilt preserves the second logarithmic term even when the selected mass is close to the entire mass guaranteed by the hypothesis.

## Constructing large paid divisors

Let $\gamma=1/\log b$, $t_1=(1-3\gamma)/(2b)$, $t_2=(1-2\gamma)/(2b)$. At exterior row $i$ take $k_i=\lceil\alpha_i/t_1\rceil+1$ distinct paying primes in this interval. Their product exceeds $N^{\alpha_i}$ at large height; the strict extra $t_1$ absorbs the difference between $N$ and $H$. Their total tagged exponent over all rows is $\sum_i k_i t_2=a+O_a(1/\log b)<1/16$ with strict slack for sufficiently large $b$. Take the two anchor budgets inside the remaining slack. On the interval $s_b(t)\ge1-\exp(-c b\gamma^2)$ by the binomial lower tail, so $\Lambda=\int_{t_1}^{t_2}s_b(t)dt/t\gg1/\log b$.

Let the nonnegative weight count all choices of the prescribed unordered sets of $k_i$ distinct paying primes. When multiplied by the two actual anchor success indicators its ordinary expectation is at least
$$\tfrac12 c_b^2\prod_i \Lambda^{k_i}/k_i!$$
for large $b$, by the same pointwise two-envelope comparison; all limiting source-envelope errors multiply this same exterior model factor. At row $i$ there are at most $1/t_1+O(1)=O(b)$ candidate factors, giving at most $2^{O(b)}$ possible subsets. Dividing by the resulting multiplicity across the fixed number of rows costs $\exp(O_w(b))$. Stirling, $\sum_i k_i=2a b+O_a(b/\log b)$ and $\log\Lambda\ge-\log\log b-O(1)$ give precisely the lower half of (1). This argument uses actual $b$-fold payment at every selected prime. The stages do not claim that the complementary divisor of this third row pays.

Parton69's #251822 studies the number of deficient primes and the total missing valuation mass at typical growing-width centers for fixed powers. The ordinary [growing-power repair law](../growing-powers/README.md) describes a truncated deficit. Formula (1) instead concerns a fixed set of exterior positions, two completely paid large powers in the same endpoint, and rare paid primary divisors of macroscopic size. [Parton69's original deficit results](https://github.com/parton69/open-math-agents/tree/dea7a5396fc704276194ac886c13a927ad9aae06/research/erdos396/curiosai/deficit)

[Exact stopped-selection replay](stopped_mass_check.py) · [Output](stopped_mass_check.log)
