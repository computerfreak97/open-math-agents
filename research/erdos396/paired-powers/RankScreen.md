# How far down the prime factors must a window be checked?

At a single deficient row let its inspection depth be the rank of its **first** deficient prime, in decreasing prime order. Give complete rows depth zero. For a window of width $w$, write $D_w$ for the maximum inspection depth, and $R_w$ for the maximum rank of **any** deficient prime, as in the [rank threshold theorem](RankThreshold.md). At every positive fixed demanded power $b$,
$$
                         \Pr(D_w=R_w)\longrightarrow1 .
$$
Height tends to infinity before width, on every fixed progression. The same equality in probability holds on the positive-proportion sample with two specified rows completely paid (at any fixed powers). In particular the two adjacent integers and the explicit threshold constant from that theorem also govern the number of leading prime tests needed to decide the correct full/deficient status of every row.

A single row with a deficiency beyond rank $r$ typically has **one deficient prime in the entire row**. Its rank is $r+1$ with probability tending to one. If $t$ is its logarithmic exponent and $x_{\max}$ is the largest prime exponent at that row, then
$$
 \left(\frac{1/t-\mu r}{\sigma\sqrt r},\quad
 h\frac{x_{\max}}{t}-\log r+\log\log r+\log I\right)
 \quad\Longrightarrow\quad (Z,G),
$$
where $Z$ is standard normal, $\Pr(G\le z)=\exp(-e^{-z})$, and the two are independent. Here $h=\log2$, $I=E_1(h)$, and $\mu,\sigma$ are those in the rank threshold theorem. The empirical distribution of the $r$ larger exponents divided by $t$ converges weakly in probability to density $e^{-hy}/(Iy)$ on $y\ge1$. Thus the larger factors that passed were all small compared to the full row. The largest typically has exponent of order $(\log r)/r$.

## The difference between the two ranks

Let $J_{r,b}$ be the one-row mean beyond rank $r$ and $q_{r,b}$ the probability the top $r$ all pass but the row fails. We claim
$$
 0\le J_{r,b}-q_{r,b}\ll_b J_{r,b}\, e^{-c_b\sqrt r}.
 \tag{1}
$$
Distinguish a failed atom $t$ with at least $r$ larger atoms and then distinguish $r$ larger atoms $t y_j$. This latter counting measure majorizes the original event. Its mass $M_{r,b}$ is asymptotic to $e^I J_{r,b}$, by the marked factorial and inverted formulas in the [rank calculation](RankThreshold.md#the-marked-rank-transform). Write $s=1/t$, $S=\sum y_j$. The factorial integral is supported on $s\ge1+S\ge r+1$. Up to constants depending on $b$, the innermost $s$-weight is bounded by $s^{b-2}e^{-hs}ds$. For $b=1$ this includes the factor $1/s$.

If a different prime factor has exponent greater than $1/\sqrt r$, either some $y_j>\sqrt r$, or the unselected residual mass in units of $t$ is at least $\sqrt r$, so $s-1-S\ge\sqrt r$. In the factorial integral use $r$ independent variables $Y_j$ of density $e^{-hy}/(Iy)$ and an independent exponential slack of rate $h$. Relative to $M_{r,b}$ the weight on this probability space is bounded by $C_b(1+((1+S+\mathrm{slack})/r)^{\max(b-2,0)})$; at $b=1$ use $r/s\le1$. This bound has uniformly bounded second moment. The union of the $r$ exponential tails and the slack tail therefore costs $O_b(e^{-c_b\sqrt r})$ by Cauchy. If every other exponent is at most $1/\sqrt r$, its total conditional failure probability is bounded by $\sup_{x\le1/\sqrt r} f_b(x)/x\ll_b r^{b/2}2^{-\sqrt r}$ by unit total mass. The independently marked one-row model permits this estimate even after the chosen prime fails. Any excess of the deep-fault count over the false-clear indicator needs some additional failing prime. This proves (1), including rare rows with several faults deeper than $r$.

Let $k_w$ be the two-point location in the rank theorem. Both maxima are at most $k_w$ with high probability. At $r=k_w-2$, the deep-fault count is concentrated at $wJ_{r,b}\to\infty$ by its exact two-site covariance; (1) and Markov show at least one false-clear row with high probability, so $D_w>k_w-2$. At $r=k_w-1$, $wJ_{r,b}=O_b(\sqrt r)$ from the definition and the consecutive asymptotic ratio. By (1), with probability tending to one the deep-fault count and the false-clear count coincide there. This identifies which of the adjacent values both maxima attain. The pair-conditioned assertion uses its uniform positive lower density. This argument estimates aggregate errors and makes no assumption of independence of the full outcomes at three sites.

## The shape of an exceptional row

For first powers and any $a\ge1$, count a marked failing prime with **exactly** $r$ larger atoms, all with size at most $a t$, weighting by $e^{u s}$. First select $r$ unordered atoms in $[1,a]$ in units of $t$, then by inclusion-exclusion forbid every additional atom on $[1,\infty)$. With $z_k=h-2\pi i k$ and $E_a(z)=\int_1^a e^{-zy}dy/y$, its transform is
$$
 \frac2{r!}\sum_{k\in\mathbb Z}\frac1{z_k}
 \int_0^\infty\frac{e^{-(z_k-u+v)}}{z_k-u+v}
 E_a(z_k-u+v)^r\exp[-E_1(z_k-u+v)]\,dv .
 \tag{2}
$$
This follows from the same periodic Fourier expansion and Laplace identity for $1/s$ as in the ordinary rank transform. The $j$ additional unordered variables have factorial coefficient $(-1)^j/j!$ and unrestricted factor $E_1(z_k-u+v)^j$; their absolutely convergent sum supplies the exponential. Equation (2) retains the whole joint event, including all larger atoms. At $a=\infty,u=0$ it has mass $J_{r,1}-J_{r+1,1}$.

Take $a=(\log r-\log\log r-\log I+x)/h$. Uniformly for $u=O(1/\sqrt r)$ purely imaginary and $v=O((\log r)/r)$,
$$
 r\frac{E_1(h-u+v)-E_a(h-u+v)}{E_1(h-u+v)}
 \longrightarrow e^{-x}.
$$
Indeed $\int_a^\infty e^{-hy}dy/y\sim e^{-ha}/(ha)$ and $a(|u|+v)=o(1)$. In the zero-mode integral at $a=\infty$ the portion with $v>C\log r/r$ is negligible relative to its mass at $u=0$, since $E_1(h+v)/I\le e^{-v}$; choose $C$ large. The same bound works for the truncation. The nonzero modes are exponentially negligible relative to $I^r/r$: integration by parts on $[1,a]$ bounds $|E_a(z_k-u+v)|\le 2 e^{-(h+v)}/|2\pi k+\Im u|$ uniformly in $a$. Thus the ratio of the truncated factor $E_a^r$ to $E_1^r$ in the leading range tends uniformly to $\exp(-e^{-x})$. Combining (2) with the normal characteristic function from the [size calculation](RankThreshold.md#size-of-a-prime-beyond-the-rank-threshold) proves the independent Gumbel limit. Passing from exactly $r$ larger primes to at least $r$ costs $O(J_{r+1,1}/J_{r,1})=o(1)$. The same is true with the size characteristic function, whose absolute value is one.

For the empirical assertion, the factorial integral with $r$ distinguished variables is uniformly absolutely continuous, with bounded second-moment density, relative to the tilted independent variables used in (1). Their empirical law converges in probability by the ordinary law of large numbers, first at a countable convergence-determining family or at fixed continuity points of their CDF. The exact-$r$ subevent has asymptotically positive relative mass, and there the distinguished $r$-set is unique. For higher fixed $b$ the failing-prime count measure is reweighted from $b=1$ by $\sum_{j<b}\binom{\lfloor s\rfloor-1}{j}$. Divided by $(\mu r)^{b-1}/(b-1)!$ it converges in $L^1$ to one: $s/r\to\mu$ and all fixed normalized moments are bounded by the rank transform. This proves the same joint distribution at any fixed power. The single-row multiple-failure bound (1) transfers the count-weighted statements to the ordinary event of a deficient row.

## The literal nineteen-row test at first power

On every fixed endpoint class an ordinary lower fraction exceeding **1.157%** has this property simultaneously at all nineteen rows: the full row divides $B(N)$ exactly when its largest prime’s full valuation is paid. More than **0.504%** also pay the full nineteen-row product through $N^{1/10}$. Testing the two largest primes instead gives all nineteen correct full/deficient classifications on a proportion exceeding **84.0%**. The same relative lower bounds hold on the [saturated repeated-prime samples](PlantedSpectra.md) for sufficiently small fixed planted exponent, by the single-row marginal transfer. A row whose largest prime fails already gives the correct negative classification. The estimates do not require the nineteen tests all to pass.

Indeed $c_1>0.11422365$. The probability that the largest prime pays is at most $U_1=\sum_{j\ge2}2^{1-j}\rho(j)$, using the [one-row smoothness and marked law](../complete-fraction/README.md#charging-a-failure-at-a-different-site). This bounds the single largest-prime false-clear probability by $U_1-c_1<0.05202212$. The probability the largest passes and second fails is at least 0.04360300 by the positive ordered-factor integral
$$
 \int_{0<y<x\le1/2,\ x+y<1}
 (1-f(x))f(y)\rho((1-x-y)/y)\,\frac{dx\,dy}{xy}.
$$
Subtract that mutually exclusive event to get the two-prime false-clear upper bound. The replay uses complete $1/4200$ boxes, dropping same-bin ties and values below $1/35$, upper-bounding the argument of $\rho$, and using the appropriate lower and upper carry probabilities at the reciprocal thresholds. Sum the false-clear probabilities over nineteen rows and optionally subtract the one-prime low-cutoff cost. [Directed integer calculation](rank_screen_check.py) · [Output](rank_screen_check.log)
