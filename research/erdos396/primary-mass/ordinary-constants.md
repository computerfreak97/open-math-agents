# Second-order mean on ordinary shifted windows

Fix a nonnegative offset i and sample integers $T<n\le2T$. Put $S_i(n)=\prod_{p\mid n-i}p^{v_p\binom{2n}{n}}$. For $x\in(0,1)$ set $K(x)=\lfloor 1/x\rfloor-1$, and let $Y_x$ be a binomial variable with $K(x)$ trials and probability $1/2$.

For any continuous $\phi$ on $[0,2]$ with $|\phi(y)|\le C|y-1/2|$,
\[
 \lim_{T\to\infty} {\mathbb E}\!\!
 \sum_{p\mid n-i}\phi\!\left({v_p\binom{2n}{n}\log p\over\log n}\right)
 = \int_0^1 {\mathbb E}\,\phi(xY_x)\,{dx\over x}. \tag{5}
\]
The same proof allows bounded piecewise-continuous functions with finitely many discontinuities on each relevant positive beta band, whenever their discontinuities have zero mass under the law on the right. In particular one can count primary parts outside $[n^{1/2-\eta},n^{1/2+\eta}]$ for any $0<\eta<1/2$. The integrability at zero follows from the bounded truncation estimate (4), or directly from $\mathbb E|xY_x-1/2|\ll\sqrt x$. The latter follows from the variance bound $x^2 K(x)/4\le x/4$ and the mean error of at most x.

To prove (5), fix $u>0$. Formula (4) of the main proof removes $p\le T^u$ at a cost $O(\sqrt u)$ in the limiting first moment. For $p>T^u$ eventually $p>2i$. Values divisible at the shifted site have $n=i+pm$. For $\beta=\log p/\log T$ bounded away from the finitely many reciprocal-integer boundaries in $[u,1]$, write $k=\lfloor1/\beta\rfloor$. There are no carries at level 1 or at levels above k. The remaining $k-1$ level indicators are jointly, up to $o(1)$, independent fair bits. Indeed the m-interval has length comparable to $T/p$, whereas $p^{k-1}$ is power-smaller; thus the low $k-1$ digits of m are jointly close to independent uniform base-p digits. Each carry at level $j+1$ agrees with the upper-half test on the j-th digit of m, except on a middle digit, because p is odd and the incoming carry changes the comparison by at most one. Such a middle digit occurs with probability $1/p$. The difference between $\log p/\log n$ and $\beta$ is uniformly $O(1/\log T)$.

The mass per prime is $1/p+O(1/T)$. Summing the error for $p\le2T$ costs $O(1/\log T)$. Reciprocal prime sums on fixed exponent intervals converge to $\int d\beta/\beta$. Trims around the finitely many shell boundaries and near 1 have arbitrarily small total harmonic mass; $p\in[T,2T]$ likewise contributes $o(1)$. First remove these trims, then let u decrease to zero. This is a single-prime expectation and uses no independence across different primes or sites. The large-prime binomial marginal is familiar from Ford and Konyagin's analysis of divisibility by powers of n. [Ford and Konyagin](https://arxiv.org/abs/1909.03903)

For $\phi(y)=y-1/2$ the limit is
\[
 {1\over2}\int_0^1\left(\lfloor1/x\rfloor-1-{1\over x}\right)dx
 =-{1\over2}\left(1+\int_0^1\{1/x\}\,dx\right)
 ={\gamma\over2}-1.
\]
The last identity follows by integration on $[1/(k+1),1/k]$: the sum through k=m is $\log(m+1)-\sum_{k\le m}1/(k+1)$, tending to $1-\gamma$. For $\phi(y)=|y-1/2|$ equation (5) instead gives a convergent positive absolute-error constant.

For a union of w consecutive sites, duplicate primes must divide a difference smaller than w. Their individual tracking errors tend to zero in $L^1$ by the fixed-prime argument. Consequently the signed limiting error relative to half the number of **distinct** window primes is $w(\gamma/2-1)$. For each shift, the mean number of distinct prime divisors is $\log\log T+B_1+o(1)$ by prime Mertens and the floor estimate. For each $p<w$ every length-w window includes that prime, whereas the sum over individual sites counts it an average of $w/p+o(1)$ times. These are all duplicates. It follows that
\[
 {\mathbb E}\,{\log S_W(n)\over\log n}
 ={w\over2}\log\log T
 +{w\over2}(B_1+\gamma-2)-\frac12\sum_{p<w}(w/p-1)+o(1).
\]
The constant can be calculated for any fixed w without evaluating large binomial coefficients.

The absolute constant in (5) has a rapidly computable quadrature. Put $c_\ell=4^{-\ell}\binom{2\ell}{\ell}$, and let $A_k$ be the contribution of $1/(k+1)<x<1/k$ for $\phi(y)=|y-1/2|$. For each integer $m$ the sign of $mx-1/2$ is constant inside this interval. Summing the two tails of the binomial law at $m=\lfloor k/2\rfloor+1$ gives
\[
 A_{2\ell}=c_\ell\left[\log(1+1/(2\ell))-\frac1{2(2\ell+1)}\right],\quad
 A_{2\ell+1}=\frac{c_\ell}{2}\log(1+1/(2\ell+1)).
\]
Indeed the upper-tail first moment is $(k-1)/2$ times the corresponding tail probability for $\operatorname{Bin}(k-2,1/2)$ with threshold one smaller. Symmetry at the binomial center gives the displayed formulas; $k=1$ follows directly. For $a>0$ define
\[
 F(a)=\sum_{\ell\ge1}c_\ell\log(1+a/\ell)
     =\int_0^a\left(\mathrm B(s,1/2)-1/s\right)ds.
\]
The equality follows by differentiating and integrating the binomial series $(1-z)^{-1/2}$. Also $\sum_{\ell\ge1}c_\ell/(2\ell+1)=\pi/2-1$. Adding odd and even k yields the limiting single-row mean absolute error
\[
 A=\tfrac12\,[\log2+F(1/2)+F(1)-\pi/2+1]
   \simeq 0.9528768651840315 .
\]
The union of w ordinary shifts has limit $wA$ for the sum of absolute prime-level errors, since the finite duplicate primes contribute a vanishing error. Run `python3 constants.py` with mpmath to replay the binomial identities directly for the first 80 intervals and evaluate the constants by quadrature.
