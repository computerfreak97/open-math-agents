# A growing prime cutoff at the one-third radius

For ordinary $X<m\le2X$ and any fixed width $w$, set $Y=X^{1/3}\exp(-g\sqrt{\log X})$. As in [the radius theorem](BinaryRadius.md), ask for $\nu_p W_w(m+t)\le\nu_p B(m+t)$ at every integer $|t|\le Y$. Write $C_*=3\sqrt3/2$.

1. If $g=g(X)\to\infty$ and $g=o(\sqrt{\log X})$, the requirements at all $p\le\exp(cg)$ hold on density tending to one for every fixed $0<c<C_*$. The all-cutoff failure at every bounded $g$ was proved in the radius theorem. Thus a diverging gap in units of $\sqrt{\log X}$ is precisely when some diverging prime cutoff can have density-one success, in this range of radii.
2. In the iterated limit (height first at fixed $g$, then $g\to\infty$), the transition prime cutoff has logarithm $C_*g+\tfrac34\log g+O(1)$. At cutoff $\exp(C_*g+\frac34\log g+t)$ with $t$ fixed, the expected number of failing primes tends to $\lambda=e^{2t}/(4\sqrt\pi C_*^{3/2})$ and its variance tends to $\lambda$. Hence the limiting failure probability, in liminf/limsup form if necessary, is between $\lambda/(1+\lambda)$ and $\min(1,\lambda)$. Letting $t\to-\infty$ gives density-one success, and $t\to+\infty$ gives density-zero success. Pairwise limiting independence suffices; no full Poisson law is asserted.

## Uniform lower side

Use $L=\log_p X$, $h=g\sqrt{\log X}/\log p$, $e=\lceil\log_p Y\rceil=L/3-h+O(1)$ and $Q=\lfloor m/p^e\rfloor$. Uniformly over the indicated primes, $h\to\infty$ and $h/L\to0$. The quotient by $p^e$ of any $m+t-i$ differs from $Q$ by at most $w+2$. All these boundedly many quotients have valuation at most $\eta h$ except with probability $O_w(p^{-\eta h}+p^e/X)$ for each prime; the latter errors sum to $o(1)$, for fixed $\eta>0$. As before the full window at every translate has demand at most $e+\eta h+O_w(1)$. It suffices that $\nu_p B(Q+v)$ reach this bound for every $|v|\le w+2$, since lower digits cannot reduce the upper carry supply. Each shifted quotient is uniform on an interval of length $\asymp X/p^e$ up to variation $O(p^e/X)$. Take the first $s=\lfloor L-e-\eta h\rfloor-2$ digits of this quotient, giving total-variation error $O(p^{-\eta h})$. These errors summed over the primes are still $o(1)$, because $p^{\eta h}=\exp(\eta g\sqrt{\log X})$.

For $s$ independent digits let $S_s$ count the carries. For $|t|$ sufficiently small,

$$ \mathbf E e^{t(S_s-s/2)}\ll \exp\{s(\sigma_p^2t^2/2+O(t^4))\} $$

with absolute constants uniform in $p$. The centered two-state transition matrix has trace $(1+\beta)\cosh(t/2)$ and determinant $\beta$, where $\beta=1/p$ for odd $p$ and $0$ for 2. More precisely these are for the transition matrix times the diagonal weights $\exp(\pm t/2)$. Its two eigenvalues are separated uniformly for $|t|$ small and $0\le\beta\le1/3$. The logarithm of the larger one has the indicated expansion with $\sigma_p^2=(1+\beta)/(4(1-\beta))$. The initial state zero only changes the uniform multiplicative bound. Chernoff's inequality with negative $t$ of magnitude $(s/2-e-\eta h-O_w(1))/(s\sigma_p^2)=O(h/L)$ gives

$$ \Pr(S_s<e+\eta h+O_w(1))\ll \exp\left[-\left(\frac{27}{16\sigma_p^2}-O(\eta)-o(1)\right)\frac{g^2}{\log p}\right]. $$

Indeed $s/2-e-\eta h\ge(3/2-O(\eta))h$ and $s=(2/3+o(1))L$. For bounded $p$ this tends to zero. For all sufficiently large $p$ the leading coefficient approaches $27/4=C_*^2$. Given $c<C_*$ choose $\eta$ and the lower bound on $p$ so the resulting coefficient exceeds $c^2$. Summing at most $e^{cg}$ terms, each exponentially smaller than $e^{-cg}$, proves the first assertion.

## Iterated transition

At fixed $g$ and each fixed prime, the [single-base limit](BinaryRadius.md) gives failure probability $\Phi(-A_p g/\sqrt{\log p})$ with $A_p=3\sqrt{3/2}/(2\sigma_p)$, and each distinct pair has limiting covariance zero. Put $A=3\sqrt{3/2}=\sqrt2 C_*$. For $s=C_*g+\frac34\log g+t$ the sum of these probabilities over $p\le e^s$ is asymptotic to

$$ \frac{e^{s-C_*^2g^2/s}}{2 A g\sqrt{2\pi s}}. $$

Here is the estimation. Bounded primes contribute $o(1)$. Choose a sufficiently large fixed lower prime cutoff so that $A_p^2/2>0.9C_*^2$ beyond it; the range $\log p\le s/2$ is then negligible even using its total number $e^{s/2}$. For the top half $A_p=A(1+O(e^{-s/2}))$, so the uniform Gaussian tail is $\sqrt{\log p}\exp(-C_*^2g^2/\log p)/(A g\sqrt{2\pi})$ times $1+o(1)$. Partial summation with the prime number theorem replaces its sum by the corresponding integral $\int_{s/2}^s \exp(l-C_*^2g^2/l)dl/\sqrt l$ times $1/(A g\sqrt{2\pi})$. For instance first restrict $l$ to $[s-M,s]$ at fixed $M$; there the prime number theorem on fixed-multiplicative-ratio intervals yields the integral by upper/lower sums. The other unit-width intervals contribute $O(e^{-cM})$ times the top scale by the ordinary prime-counting upper bound and monotonic exponent derivative. Then send $M\to\infty$. The derivative at $s$ tends to 2, giving the factor $1/2$. Expanding $s-C_*^2g^2/s=\tfrac32\log g+2t+o(1)$ proves the claimed mean. Since the maximum individual failure probability tends to zero and all pairs have independent height limits, the limiting variance has the same asymptotic. The second moment inequality and the union bound give the two probability bounds. [Steiner's pairwise digital theorem](https://www.irif.fr/~steiner/joint.pdf)
