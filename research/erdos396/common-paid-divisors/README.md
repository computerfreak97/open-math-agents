# Large common binomial divisors on power-length blocks, supported on every row

Fix a width $w$, any weights $\lambda_i\ge0$ summing to one over offsets $0,\ldots,w-1$, and $0\le\alpha<1$. For every sufficiently large $X$ there is $X\le n\le2X$ and pairwise coprime squarefree $H_i\mid n-i$ with the following properties. Every prime in $H=\prod_i H_i$ is $\asymp\log n$ and occurs exactly once in the descending window. Put $a=\max(1/2,\alpha)$. Then
$$
 \omega(H_i)=(a\lambda_i+o(1))\frac{\log n}{\log\log n},
 \qquad
 H^b\mid\binom{2(n+h)}{n+h}\quad\text{for all integers } |h|\le n^\alpha,
$$
where $b=(\tfrac12(1-\alpha)-o(1))\log n/\log\log n$. In particular
$$
 \log H^b\ge\left(\frac{(1-\alpha)\max(1/2,\alpha)}2-o(1)\right)
                \frac{(\log n)^2}{\log\log n}.
$$
The supplied common divisor has superpolynomial size. Its prime support can be apportioned to all $w$ rows in any prescribed proportions. All $o(1)$ lower margins can equivalently be stated with any fixed positive tolerance. At fixed tolerances the supply holds for a $1-o(1)$ fraction of the constructed progression on the dyad. The estimates leave the other prime divisors of the rows open.

This is a different regime from the fixed-diameter signed large-prime formula of parton69, the ordinary small-prime reserve and forward binomial divisors of Pomerance, and the subexponential block repair identities. Here there are order $\log n/\log\log n$ prescribed *actual row primes* and each is raised to order $\log n/\log\log n$ at every center in a polynomial neighborhood. The elementary CRT supplies the distinct primes, with classical digit estimates supplying the additional common valuation. [Pomerance, Theorem 2 and final remark](https://math.colgate.edu/~integers/aa47/aa47.pdf) · [Fixed-diameter prior](https://github.com/parton69/open-math-agents/tree/4d6f7dd65a8059345a54bd744f55372da287e028/research/erdos396/curiosai/dilated) · [Shorter-block repair identities](../local-blocks/README.md)

## A low range and a high range of digit positions

Let $0<\rho<1$. Choose $R$ primes in $[C R\log R,2C R\log R]$ for large fixed $C$, allocate $R_i=\lambda_i R+O(1)$ of them to offset $i$, and prescribe $n\equiv i\bmod p$ at each. Write $Q=\prod p$. In the ordinary case one can use the consecutive primes with indices $R+1,\ldots,2R$: they are in a fixed such size range by the prime number theorem (allowing, for instance, the interval $[\frac12R\log R,3R\log R]$). Consecutive products $Q_R,Q_{R+1}$ have logarithms differing by $O(\log R)$, as seen by cancelling the shared primes. Thus on every large dyad one can take $\log Q=(1-\rho)\log X+O(\log\log X)$, choosing the largest $R$ below this target. The parameter count in the progression has size $U\asymp X/Q=X^{\rho+o(1)}$. The excess-valuation probability per assigned prime is $1/p+O(1/U)$; their sum is $o(1)$.

Take an arbitrarily small fixed $\epsilon>0$. For each assigned $p$ select levels $k$ with
$$
 p^k\ge X^{\alpha+\epsilon},\quad
 \log_X(p^k)\in[\epsilon,\rho-\epsilon]\ \cup [1-\rho+\epsilon,1-\epsilon].
$$
Overlapping bands are counted only once. A bounded trigonometric minorant $g$ of the indicator of $(1/2+\epsilon,1-\epsilon)$ can have mean arbitrarily close to $1/2$ as $\epsilon\downarrow0$. For instance approximate a continuous minorant uniformly, and subtract the uniform approximation error. A contribution $g(\{n/p^k\})$ is a lower bound for the carry at the same level for **every** $|h|\le n^\alpha$, once $X$ is large. Indeed the change in the fraction is $O(X^{-\epsilon})$. Values of the minorant outside the interval are nonpositive.

Within either band the sum of the centered minorant over the selected levels satisfies, for every fixed even $m$,
$$
 \frac1{\#\{n\}}\sum_n\left|\sum_k (g(n/p^k)-\int g)\right|^m
   \ll_{g,m,\epsilon} K^{m/2}+K^m X^{-c_\epsilon},
$$
where $K$ is the number of levels in that band and the average is over $n$ in the CRT progression. To check this, expand the even moment and the finite Fourier polynomials. In a tuple where each distinct level repeats, there are $O_m(K^{m/2})$ terms; otherwise a singleton level contributes no constant Fourier mode. Distinct active levels have integer coefficients bounded by $m\deg g<p$. In the low band $n=n_0+Q u$ gives a reduced phase denominator exactly $p^{k_{\max}-1}$ since $p\Vert Q$. The interval contains $U$ consecutive $u$; the normalized geometric sum is $O(p^{k_{\max}-1}/U)=O(X^{-c_\epsilon})$. In the high band write the actual step as the real number
$$\theta=Q\sum_k a_k/p^k.$$
Its magnitude is comparable to $Q/p^{k_{\min}}$ since the nonzero lowest coefficient dominates the other bounded coefficients when $p$ grows. It is less than $1/2$ and $U|\theta|\gg X^\epsilon$. The same geometric sum is $O(1/(U|\theta|))$. This uses the top end of the available output digits even when the progression stride is large. Mixed moments between the two bands are unnecessary: concentration in each suffices.

Trims and small leftover bands may be discarded. Every band of positive fixed logarithmic length has $K\asymp R$ because $p\asymp\log X$. The fourth moment and a union bound over the $R$ prescribed primes show that, outside a relative $o(1)$ exception, each prime supplies at least $(1/2-o_\epsilon(1))$ times its number of retained levels, simultaneously throughout the entire translated block. At $\rho=1/2$ the two bands cover all exponents in $[\alpha,1]$ up to the arbitrarily small trims. If $\alpha>1/2$, set $\rho=1-\alpha$; the high band alone covers that same interval up to trims. Since $R=(1-\rho+o(1))\log X/\log\log X$ and $\log Q=(1-\rho+o(1))\log X$, the theorem follows. A diagonal choice of decreasing tolerances is valid on every sufficiently large dyad.

For comparison, within a fixed $w$ the logarithm of *any* common divisor supported on the row primes has order at most $O_w((\log n)^2/\log\log n)$. Each individual prime contributes at most $\log(2n)$ to its logarithm by the count of possible Kummer levels at the central endpoint, and the number of distinct primes of the product of $w$ rows is $O_w(\log n/\log\log n)$ by the elementary primorial bound. Thus the lower bound has the full order in $n$; no optimal leading constant is asserted.

## Polynomial outputs with the moving-prime cutoff

On the balanced degree-$D$ families in [the prime allocation theorem](../cyclotomic-two-denominators/PaidPrimeBudget.md) write $t=t_R+WQ u$, $U\le u\le2U$, $U=Q^{\rho/(1-\rho)+o(1)}$, and $N\asymp (Q U)^D$. The same logarithmic digit bands in terms of $N$ yield the identical **per-prime** lower supply and a common-divisor log coefficient divided by $D$. At the choices of $\rho$ in the preceding proof this holds together with all $w$ ordinary endpoint demands through $t^\rho(\log t)^{1/3}$ on the positive fraction proved there. It also holds on the rough-residual sample, with that sample's separate cutoff, by using a sufficiently high even moment.

Here is the replacement for the geometric sum at $D\ge2$. The leading coefficient in $u$ is $A(WQ)^D/M$ for fixed $A,W,M$, and at a planted prime its valuation equals $D$. On the low band the reduced degree-$D$ Fourier denominator is $p^{k_{\max}-D}$. It lies between a positive power of $N$ and $U^D/N^{c\epsilon}$. On the high band the absolute value of the real leading coefficient $\beta$ in a nonconstant Fourier combination is comparable to $Q^D/p^{k_{\min}}$. Thus $N^{c\epsilon}/U^D\ll|\beta|\ll N^{-c\epsilon}$. The nearest integer $q$ to $1/|\beta|$ gives a reduced approximant $\mathrm{sgn}(\beta)/q$ within $q^{-2}$ for sufficiently large $q$, with $q\gg N^{c\epsilon}$ and $q\ll U^D/N^{c\epsilon}$. In both cases the usual degree-$D$ Weyl inequality gives a power saving in $U$, uniform in lower coefficients and all the selected levels. The even-moment argument is otherwise unchanged. On the rough population, the earlier lower bound is $\gg U/(\log U)^{wD}$. Taking $m>2(wD+3)$ makes the total failure count $o(U/(\log U)^{wD})$ since $R\asymp\log U/\log\log U$. Exact planted-prime multiplicity is automatic there. For degree one use the previous geometric sums directly. [Classical Weyl inequality and its derivation, Wooley §7](https://www.math.purdue.edu/~twooley/publ/2014icm.pdf)

This argument does not supply the full product of the $w$ rows. It establishes the size of a common divisor supported entirely on selected actual row primes, including high powers simultaneously at all those primes.

The finite replay `check.py` also certifies a 38,857-bit common divisor at a 1,690-bit endpoint throughout a block of radius $2^{563}$. It uses 90 designated row primes to exponent 46. A smaller block includes 13,013 individual prime-center comparisons.
