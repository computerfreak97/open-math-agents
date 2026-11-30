# Full least repair after two prescribed rows pay

Let the endpoint be uniform in a fixed progression, conditioned on the two prescribed complete powered rows in the [paired theorem](LargePowerDensity.md). Take ordinary height to infinity first at each fixed power $b$, then let $b$ grow. The conclusions hold for each choice of subsequential height-limit distributions as in the [paid-mass theorem](PaidMassLaw.md). For every other row set $m_i=N-i$, $B=\binom{2N}{N}$ and
$$
 G_i=\gcd(m_i^b,B),\quad M_i=\#\{p\mid m_i:bv_p(m_i)>v_p(B)\},\quad
 L_i=\#\{p\mid m_i:p\le N^{1/b},\;bv_p(m_i)>v_p(B)\}.
$$
Write $D_i$ for the product of the primary factors $p^e\Vert m_i$ whose whole demand $be$ is paid.

The following four quantities converge jointly at each exterior position:
$$
\left(
 \frac{M_i-\log b}{\sqrt{\log b}},\;
 \frac{2\log G_i/\log N-\log b}{\sqrt{\log b}},\;
 L_i,\;
 \frac{2b\log D_i}{\log N}
\right)
\quad\Longrightarrow\quad (Z_i,Z_i,P_i,Y_i).
$$
Here $Z_i$ is standard normal, $P_i$ is Poisson of mean $\log2$, and $Y_i$ has density $e^{-\gamma}\rho$ on the positive real line. All three types and all distinct positions are independent. At each position the first two entries have the *same* normal variable. More precisely $2\log G_i/\log N-M_i=O_{\mathbb P}(1)$, uniformly in the iterated limit. The Poisson limit also locates the remaining small deficiencies: on $x=2b\log p/\log N\le2$ the point measure of the deficient primes converges to the Poisson process with intensity $1_{(1,2)}(x)dx/x$.

For a fixed window with $w$ other positions, put $W=\prod_i(N-i)$ over the whole window and $R=W^b/\gcd(W^b,B)$. Thus $R$ is its actual least integer multiplier making the powered window divide $BR$. Then
$$
 \frac{2(\log R/\log N-wb)+w\log b}{\sqrt{w\log b}}
 \quad\Longrightarrow\quad \mathcal N(0,1).
$$
For the propagation window $w=17$. The normal limit quantifies the residual demand at unrestricted primes, even at endpoints paying the two full designated powers. In the earlier [ordinary-product parameter proof](../ordinary-products/FullRepair.md) an exterior Gaussian held for a different multiplicity-weighted product input. Only first-order equivalents were transferred there to full incoming success. The present arithmetic conditioning is on two complete rows in ordinary integer progressions, a population of order $c_b^2$. Ryouiki’s #432910/#433169 gave a lower bound for the frequency of a large full repair at the first power on a factorial progression. Parton69’s growing-width deficit results concern fixed power. [Ryouiki’s desk notes](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396&since=432909) · [Parton69](https://github.com/parton69/open-math-agents/tree/dea7a5396fc704276194ac886c13a927ad9aae06/research/erdos396/curiosai/deficit) · [Ford–Konyagin](https://arxiv.org/abs/1909.03903)

## Roots and the partial valuations

Use $N\asymp H$, $t=\log_H p$, and allow the reciprocal boundaries as null sets in the height limit. The [two-anchor comparison](LargePowerDensity.md) evaluates nonnegative distinct-root factorial measures with independent harmonic factors $dt/t$ and marked carry count $J_t\sim\operatorname{Bin}(\lfloor1/t\rfloor-1,1/2)$, when all tested exponents together with the anchor envelopes cost less than $1/16$. The conditional relative error is at most $O(e^{-c b\log b})$ with small fixed local anchor budgets. Compact exponent bands contain only simple moving roots apart from an ordinary exceptional set of density zero. On noncompact bottom intervals the total expected ordinary normalized log of extra primary factors is $o_H(1)$ at fixed $b$, even after dividing by the fixed positive pair density. All fixed primes pay with conditional probability tending to one. The true probability of a remaining failure below $H^\epsilon$ tends to zero as $\epsilon\downarrow0$ at fixed $b$ by the [unconditioned small-prime estimate](../product-sieve/SmoothPoweredDensity.md#the-very-small-exterior-primes), divided by this pair density. This justifies trimming and restoring that lower interval in distribution; the positive model integral gives the corresponding limits of bounded-probability tests. The total normalized log from this interval in a row is $O_b(\epsilon)$ in conditional mean.

For $t<1/b$ the expected scaled gcd log is bounded in the limiting model by $\int_0^{1/b}bt\,dt/t=1$, using the full row demand as an upper bound. The expected number of small failures on compact subintervals has the uniform model upper bound
$$
 \int_0^{1/b}\Pr(J_t<b)\,\frac{dt}{t}
 =\mathbb E\log\frac{T_b+1}{b}
 =\log 2+\frac1{4b}+O(b^{-2}),
$$
where $T_b$ is the number of fair trials to $b$ successes. Indeed the failure weight is $\Pr(t>1/(T_b+1))$ off the reciprocal boundaries. The expansion follows by Taylor at $2b$ since $\mathbb E T_b=2b$, $\operatorname{Var}(T_b)=2b$, the third central moment is $O(b)$, and the fourth is $O(b^2)$. In particular each of these two small-range statistics is bounded in probability after removing the compact cut by the preceding estimates.

Choose a sufficiently small *fixed* $u>0$, for example $1/128$. For $1/b<t<u$ the full demand must fail and the simple-root logarithm recovered at that prime is $tJ_t$ in the marked law. The deterministic integer rounding and binomial variance give
$$\mathbb E|2tJ_t-1|\le \sqrt{t}+2t.$$
Its integral against $dt/t$ is bounded on $(0,u)$. By the nonnegative one-mark comparison the sum of errors is bounded in conditional probability. Beyond $u$ at most $O(1/u)$ primes occur by the size of the row and each contributes at most $\log(2N)/\log N$ to the normalized gcd log, since the number of Kummer carries is at most $\log_p(2N)$. This proves the asserted tight difference over the complete prime range.

## Independent limits and the exact repair

For the Gaussian proof use $u_b=(\log b)^{-1/4}$ instead. Count roots on $1/b<t<u_b$. For each fixed joint factorial degree $k$, their exponent cost is at most $ku_b\to0$. The source comparison gives independent Poisson factorial moments of means $\lambda_b=\log(bu_b)$, up to relative $O(e^{-c b\log b})$. Centering the moments at $\lambda_b$ preserves a vanishing error in every fixed order, since all terms before centering grow only as powers of $\log b$. The omitted upper roots number $O(1/u_b)=o(\sqrt{\log b})$ deterministically; $L_i$ is tight below the bottom cutoff. Also $|\lambda_b-\log b|=o(\sqrt{\log b})$. The central moment method proves the normal limit jointly for the counts; the tight difference proves the same statement for their gcd logarithms.

The marks omitted below $1/b$ can be retained in these moments. On $x=2bt\le2$ the failed subset has intensity $\Pr(U_b<x)dx/x$, $U_b=2b/(T_b+1)$, and the paid subset has intensity $\Pr(U_b\ge x)dx/x$, up to the source errors. A single root cannot belong to both subsets. Factorial lists assigning either kind of mark therefore give the two independent thinnings of a Poisson process in this comparison. Their total costs for a fixed moment order are $O(1/b)$. One may take positive lower truncations first. The omitted scaled paid mass tends to zero in mean as its lower cutoff tends to zero, by the [paid-mass proof](PaidMassLaw.md). The omitted small-failure intensity vanishes at zero uniformly for large $b$, since $\Pr(U_b<x)\le C\exp(-c b/x)$ for $0<x<1/2$ by geometric-sum concentration. The fixed-$b$ small-prime probability bound first allows removal of microscopic exponents in the arithmetic limit. Alternatively, apply the nonnegative factorial upper bounds to the compact bottom strips and pass to the limit there before sending the truncation to zero.

Since $U_b\to1$, the two limiting intensities are $1_{(1,2)}dx/x$ and $1_{(0,1)}dx/x$. The first integrates to $\log2$; the sum of jumps of the second has the Dickman distribution. Comparing centered root-count powers with bounded-degree products of these disjoint marked integrals gives the Gaussian and both independent limiting processes. For precision one can keep both processes on $[\eta,2]$ during the mixed moment argument: fixed joint moment errors before centering are $O_{k,\eta}((1+\log b)^k e^{-c b\log b})$, and on that compact interval Poisson moments determine all finite bin counts. Remove $\eta$ using the preceding first-moment and probability estimates. Factorial measures likewise factor over different offsets.

Finally every prime shared by two positions divides their fixed nonzero difference. At each fixed $b$ the valuations of all row demands at this finite set are tight, while their common binomial supply tends to infinity in ordinary probability. Hence, also conditionally on the pair, all their combined demands pay outside a set of vanishing probability in the height limit. At every other prime there is just one contributing position. Thus the least repair equals the product of the individual exterior repairs outside this vanishing set. Summing their log identities and using $\log(N-i)/\log N\to1$ proves the full-window formula.

[Finite checks of the carry error and threshold intensity](repair_check.py) · [Output](repair_check.log)
