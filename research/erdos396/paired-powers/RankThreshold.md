# How many of each row’s largest prime factors can remain unpaid?

Fix a demanded power $b\ge1$. For a window of $w$ consecutive rows at $N$, rank the distinct prime factors of each row in decreasing order. Let $R_w$ be the greatest rank of a prime failing the row’s $b$-fold demand in $B(N)=\binom{2N}{N}$, taking zero if none fails. We use ordinary dyadic endpoints within any fixed progression. Take height to infinity first for each $w,r$, then send the width and ranks to infinity. The following applies equally to any prescribed list of $w$ distinct fixed offsets in that ordering. Repeated prime powers and the combined demand at shared fixed primes are included through the usual fixed-width negligible exceptions.

Write
$$h=\log 2,\qquad I=\int_1^\infty e^{-hy}\frac{dy}{y}=0.37867104306\ldots,
\qquad \mu=\frac{1}{2hI}=1.90494502725\ldots .$$
The limiting mean number $J_{r,b}$ of failed prime factors at **one** row with rank greater than $r$ satisfies
$$
 J_{r,b}\sim C_b\frac{I^r r^{b-2}}{r!},\qquad
 C_b=\frac{e^{-I}\mu^{b-2}}{h^2(b-1)!}.
 \tag{1}
$$
The single-row probability of any such failure is asymptotic to that mean. For the entire window, the probability that deleting the largest $r$ distinct primes at each row suffices tends to **one** if $wJ_{r,b}\to0$ and **zero** if $wJ_{r,b}\to\infty$. Here deleting a prime means discarding all its requested copies. In particular, letting $k_w$ be the least sufficiently large integer $r$ with $w C_b I^r r^{b-2}/r!\le r^{-1/2}$, the maximum $R_w$ belongs to **two neighboring integers** $\{k_w-1,k_w\}$ with probability tending to one. Its leading size is $\log w/\log\log w$. The real crossing $w C_b I^r r^{b-2}/\Gamma(r+1)=1$ is
$$
 r=\frac{\log w}{W(\log w/(eI))}+b-\frac52+o(1),
$$
where $W$ is the positive Lambert function. This estimates the size of the remaining repair; full propagation requires zero repair.

Ford–Konyagin supply the marked single-site prime process, Shepp–Lloyd the classical exponential-integral analysis of ranked permutation cycles, and the [spectral tag comparison](TaggedVertices.md) supplies the two-site marked moments for the arithmetic window. Ritikx01 #606153/#608242 studied the growing-width small-exponent failure count, and #609384 paid all except the largest prime on each of six positions. Here the observable is the furthest failing **rank**, over the full size spectrum, and the deletion budget varies with width. [Ford–Konyagin](https://ford126.web.illinois.edu/wwwpapers/binomial.pdf) · [Shepp–Lloyd](https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/Ordered-cycle-lengths-in-a-random-permutation.pdf) · [Ritikx01](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396&since=609383)

## The marked rank transform

Put $t=\log_N p$ and $s=1/t$. The limiting probability of a first-power fault at a simple prime of exponent $t$ is $2^{1-\lfloor s\rfloor}$. Given that prime, let $K$ count the larger prime factors at the same site. First weight its failure by $\binom K r$ and write $M_r$ for the expected sum of these weights. Distinguish the $r$ larger factors by writing their exponents as $t y_j$, $y_j\ge1$. The prime-factor factorial measure is the product of the harmonic measures inside its unit simplex. Hence
$$
 M_r=\frac{1}{r!}\int_{y_j\ge1}\prod_j\frac{dy_j}{y_j}
 \int_{1+\sum_j y_j}^\infty 2^{1-\lfloor s\rfloor}\frac{ds}{s}.
 \tag{2}
$$
Define $E_1(z)=\int_1^\infty e^{-zy}\,dy/y$ for $\Re z>0$ and $z_k=h-2\pi i k$. The exact series for $r\ge1$ is
$$
 M_r=\frac2{(r+1)!}\sum_{k\in\mathbb Z}\frac{E_1(z_k)^{r+1}}{z_k}.
 \tag{3}
$$
In fact the periodic factor in $2^{1-\lfloor s\rfloor}=e^{-hs}2e^{h\{s\}}$ has Fourier coefficients $2/z_k$. Insert $1/s=\int_0^\infty e^{-v s}dv$ in each mode. After performing the $s$ integral and all $r$ independent $y_j$ integrals, the remaining integrand is $e^{-(z_k+v)}E_1(z_k+v)^r/(z_k+v)$. Integrating its antiderivative $-E_1(z_k+v)^{r+1}/(r+1)$ gives (3). Abel-regularize the bounded periodic factor first and use dominated convergence in (2). In (3) integration by parts in $y$ gives $|E_1(z_k)|\le1/(2\pi|k|)$ for $k\ne0$, so the series converges absolutely and all nonzero modes are exponentially smaller than the zero mode as $r$ increases.

Binomial inversion of $1_{K\ge r}$ gives $J_{r,1}=\sum_{j\ge0}(-1)^j\binom{r+j-1}{j}M_{r+j}$; the factorial decay in (3) ensures absolute convergence. Using the beta integral for $1/[(r+j)(r+j+1)]$ gives
$$
 J_{r,1}=\frac2{(r-1)!}\sum_{k\in\mathbb Z}\frac{E_1(z_k)^{r+1}}{z_k}
 \int_0^1x^{r-1}(1-x)e^{-x E_1(z_k)}\,dx.
 \tag{4}
$$
For the zero mode the integral equals $e^{-I}[1+O(1/r)]/[r(r+1)]$. This proves (1) at $b=1$, with $C_1=0.748189977249\ldots$.

For higher fixed powers replace the fault weight by the generating function $a^{\lfloor s\rfloor-1}$, $a=(1+u)/2$, and sum its coefficients of $u^0,\ldots,u^{b-1}$. This reproduces the appropriate binomial lower tail. Write $H=-\log a$. In (3) and (4) replace $h$ by $H$ and the numerator $2$ by $e^H(e^H-1)$. All formulas hold analytically on a fixed small disk about $u=0$. The gap between the zero mode $E_1(H)$ and the other modes persists uniformly there by continuity and uniform integration by parts. After factoring out $e^H(e^H-1)e^{-E_1(H)}E_1(H)^{r+1}/[H(r+1)!]$, the remaining analytic factor is $1+O(1/r)$ uniformly, by the beta integral. Its fixed-order derivatives have the same error by Cauchy’s estimate on a smaller disk. Since $[d\log E_1(H)/du]_{u=0}=\mu$, the highest requested coefficient is asymptotic to the first-power expression times $(r\mu)^{b-1}/(b-1)!$. The lower coefficients have smaller polynomial order. This proves (1).

## The entire window

At a single site every rank beyond $r$ has $t\le1/(r+1)$. Conditional on the prime-size partition, the fault indicators at distinct ordinary moving primes are independent in the one-site law. Their total conditional mean on these ranks is at most $\sup_{t\le1/(r+1)}f_b(t)/t=O_b(r^b2^{-r})$, since the partition has total mass one and $f_b(t)$ is the appropriate binomial lower tail. The second factorial moment is therefore at most $O_b(r^b2^{-r})J_{r,b}$. Bonferroni and the variance identity show that the per-site nonzero probability and variance are both $J_{r,b}(1+o(1))$.

For $r\ge3$ the physical counts of rank-greater-than-$r$ faults at two distinct sites have **zero limiting covariance**. In the expansion of their product, the selected factor at each site has exponent at most $1/(r+1)$. The rank restrictions on each factor are bounded functions of that site's unmarked spectrum once its exponent has been fixed. The [two tagged spectral sites](TaggedVertices.md) permit the resulting marked pair because $2(t_1+t_2)<1$. At $r=3$ trim the null upper endpoint first. On compact positive bands the two independent reference spectra and their tagged free digits give exactly $J_{r,b}^2$ in the full limit. For unrestricted bands the unranked tiny-prime count has vanishing $L^2$ tail by the [two-site small-prime estimate](../spectrum-bound/README.md). Fixed shared primes pay the whole combined demand outside vanishing measure for each fixed width. Thus for $Z$ the total remaining count, its limiting mean is $wJ_{r,b}$ and its limiting variance is $wJ_{r,b}(1+o_r(1))$. Only the single-row moment contributes to the error, after taking the height limit at each fixed width.

Markov and Chebyshev now prove the two opposite threshold assertions. If $wJ_{r,b}\to\lambda\in(0,\infty)$ the same argument bounds the limiting zero probability between $\max(0,1-\lambda)$ and $1/(1+\lambda)$ using Cantelli. The ratio of consecutive asymptotics in (1) is $(I/r)(1+o(1))$. Therefore $wJ_{k_w,b}\to0$ and $wJ_{k_w-2,b}\to\infty$, proving the two-integer assertion. Stirling and the derivative $\log(r/I)$ of $r\log(r/(eI))$ give the real crossing above. These conclusions use no three-site spectrum law.

[Lean proofs of the general signed rank inversion, the finite prime-size cap, and the cubic minorant](RankInversion.lean) · [Lean axiom report](rank_inversion_lean.log)

[Finite inversion identities, independent simplex quadrature and numerical series](rank_tail_check.py) · [Replay output](rank_tail_check.log)

The two-point threshold persists after requiring **two prescribed rows to pay completely** to any fixed powers. The [complete pair bound](ComplementarySplits.md) gives a positive lower proportion independent of the fixed gap, by choosing its two smoothness thresholds based only on the powers. The unconditioned exceptional probabilities at $k_w$ and $k_w-2$ tend to zero, hence so do the conditional exceptions. One may also impose the whole-window $b$-power test through any moving exponent $u_w$ with $w\int_0^{u_w}f_b(t)dt/t\to0$, by the ordinary union bound. For example $u_w=(1-\epsilon)\log 2/\log w$ works at each fixed $b$ and $\epsilon>0$.

## Size of a prime beyond the rank threshold

Sample a first-power fault of rank greater than $r$ with its counting measure, normalized by $J_{r,1}$. Then
$$
 \frac{1/t-\mu r}{\sigma\sqrt r}\ \Longrightarrow\ \mathcal N(0,1),\qquad
 \sigma^2=\frac{(h+1)e^{-h}}{h^2 I}-\mu^2 .
$$
The same conclusion holds for every fixed $b$. With probability tending to one on a row having any such fault, the fault is unique and has rank precisely $r+1$.

Indeed multiply the inner integrand in (2) by $e^{u s}$. In (4) replace $E_1(z_k)$ by $E_1(z_k-u)$ everywhere, retaining the Fourier denominator $z_k$. For fixed $b$ do this also with the preceding analytic power generator before extracting the coefficients. On a neighborhood of $u=0$, the normalized moment generating function is $[E_1(h-u)/I]^r$ times an analytic bounded nonvanishing factor with bounded derivatives and relative error $O_b(1/r)$. The derivatives of its leading logarithm are the mean and variance of the density $e^{-hy}/(I y)$ on $y\ge1$, giving the constants displayed above. Substitution of $u=i v/(\sigma\sqrt r)$ proves the normal limit. The one-site second factorial moment estimate controls multiple faults, and $J_{r+1,b}/J_{r,b}\to0$ controls higher ranks. Thus this calculation concerns the actual remaining row primes. In the many-failure regime $wJ_{r,b}\to\infty$, the empirical distribution of the normalized sizes across the window converges in probability to the same normal law. Apply the two-site zero covariance argument separately to the counts satisfying each fixed continuity threshold and to the whole count, then use Chebyshev.
