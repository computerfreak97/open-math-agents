# Consecutive multiples dividing their central binomial coefficients

Write $B(n)=\binom{2n}{n}$. For fixed positive integers $H,b$ let $c_{H,b}$ be the ordinary density of integers $n$ for which $(dn)^b\mid B(dn)$ for every $1\le d\le H$. Put $r=b+1$ and $L=\log H/\log 2$. Then, for each fixed $b$,

$$
 c_{H,b}\sim \frac{r^r}{2^{br}r!(r-1)!}\left(\int_0^\infty z^{r-1}\rho(z)\,dz\right) H^{-br}L^{-r}\qquad(H\to\infty),
$$

where $\rho$ is the Dickman function. In particular $c_{H,1}\sim e^\gamma/(2H^2L^2)$. The order of limits is first the integer height and then $H$. For every fixed $H,b$ the same relative density holds in each prescribed residue class. These are dilates of one integer. Consecutive *additive* shifts, such as those required by Erdős 396, impose further conditions.

Ford–Konyagin prove positive density and a different asymptotic, at $H=1$ and growing $b$. We use their prime-factor and joint digit distribution. Dolcruz already applies the same phases to dyadic dilations and obtains a density formula there. For arbitrary dilations the same uniform digit is multiplied by each dilation, so its half-interval tests are dependent. The size of the set of phases which pass all consecutive dilations determines the powers of $H$ below. [Ford–Konyagin, Proposition 3 and §5](https://arxiv.org/abs/1909.03903) · [Dolcruz, dyadic dilations](https://github.com/Dolcruz/open-math-agents/blob/606b0ab758504476678e3379993954b5d5629132/research/erdos396/power-families/Erdos396DyadicDilates.md)

## The limiting digit experiment

Let $(x_i)$ have the Poisson–Dirichlet law with parameter 1, obtained by successively breaking a uniform proportion off the remaining unit stick. Ordering the atoms will never affect a product. Write $s(x)=\lfloor 1/x\rfloor-1$. For $s$ independent uniforms $U_1,\ldots,U_s$ on the circle, define

$$
 g(s)=\Pr\big(\#\{j:\{dU_j\}\ge1/2\}\ge b\ \text{for every }1\le d\le H\big).
$$

Then $c_{H,b}=\mathbf E\prod_i g(s(x_i))$. Indeed if a prime $p\mid n$ has normalized log size $x>\delta$ away from reciprocal-integer endpoints, $p^2\nmid n$ outside a density-zero exception and the possible Kummer levels for $B(dn)$ are $2,\ldots,\lfloor1/x\rfloor$. This is simultaneous for fixed $d\le H$ as the integer height goes to infinity. Each level is the test $\{dn/p^k\}\ge1/2$. On any compact truncated simplex the proof of Ford–Konyagin's Proposition 3 gives cancellation for every nonzero fixed Fourier vector, hence joint Haar measure for the fractions $n/p^k$ at the selected prime factors. Multiplying the *same* coordinates by all the $d$ gives precisely the finite union of boxes in the definition of $g$. Their size-biased selection gives the stick law, and the expected remaining mass after $j$ selections tends to $2^{-j}$, so every prime above the cutoff is included with probability tending to one as $j\to\infty$. Finally the Ford–Konyagin small-prime exceptional estimate for fixed powers applies to $dn$: its upper density on this subsequence is at most $d$ times the unrestricted upper density at height $dX$. A finite sum over $d\le H$ therefore disappears as $\delta\downarrow0$. The same domination deals with primes dividing any $d$. Dyadic summation gives the ordinary density. For restriction to a fixed progression, the Fourier/size-biased argument for one row in the linked note applies directly to the finitely many intervals in each phase; the small-prime tail increases by at most the fixed index. [Marked law in residue classes](../moving-residues/Complete.md)

## Three estimates for the shared phases

First $g(s)=0$ for $s<b$ and $g(b)=(2H)^{-b}$. In the latter case every coordinate must pass every dilation. Up to endpoints, put $y=1-U$. If $0<y<1/(2H)$ all its first $H$ multiples have fractional parts below $1/2$. If $1/(2H)<y<1/2$, the first multiple exceeding $1/2$ occurs by $H$ and is below 1. If $y>1/2$ the first test fails. Also the union bound gives

$$
 1-g(s)\le H2^{-s}\sum_{k=0}^{b-1}\binom sk \ll_b H(1+s)^{b-1}2^{-s}.
$$

Second, uniformly for $s\ge1$, $g(s)\ll 2^s/H$. It suffices to enforce one carry. Let $Z$ count $d\le H$ with all $s$ phases below the midpoint. Its mean is $H2^{-s}$. For a single uniform coordinate the probability of being in the lower half at both $a,c$ is $1/4$ when one of $m=a/(a,c)$ and $n=c/(a,c)$ is even, and $(1+1/(mn))/4$ when both are odd. For example, expand the mean-zero square wave $2\mathbf1_{[0,1/2)}-1$ in its odd Fourier modes. With coprime $m,n$ the matching modes are odd multiples of $n,m$ if both are odd and have no intersection otherwise. Their sum is $1/(mn)$ times the square-wave second moment, which equals one. Over independent coordinates take the $s$-th power. There are at most $H/n$ pairs with $m<n$ and a prescribed pair of reduced indices. Consequently

$$
 \frac{\operatorname{Var}Z}{(\mathbf EZ)^2}\le \frac{2^s}{H}+\frac2H\sum_{m<n\text{ odd coprime}}\frac{(1+1/(mn))^s-1}{n}
 \ll \frac{2^s+s(4/3)^{s-1}}H\ll\frac{2^s}H.
$$

Here $mn\ge3$ in the sum and $\sum_{m<n}1/(mn^2)<\infty$. Chebyshev's inequality bounds $\Pr(Z=0)$.

Third, for each *fixed* $s\ge b$, $g(s)\ll_{s,b}H^{-b}$. Choose any subset $J$ of $s-b+1$ coordinates. Every successful vector has no $d\le H$ sending all these coordinates to $(0,1/2)$. Choose a fixed trigonometric polynomial which minorizes the indicator of that open cube and has positive integral. One construction is to uniformly approximate a continuous bump there and subtract the approximation error. Averaging along $dU$ and using the geometric sum bound gives a nonzero integer frequency $h$ supported in $J$, in a finite set depending only on $s$, with $\|h\cdot U\|\ll_s1/H$. Pick a nonzero pivot coordinate of $h$. For the next choice of $J$, exclude this pivot; thereafter exclude all previously chosen pivots. Up to $b$ choices are possible since $s-b+1$ coordinates remain available for each. The rows found are linearly independent: on their successively chosen pivot columns their square matrix is triangular with nonzero diagonal. Each of the finitely many possible integer matrices takes Haar measure on the $s$-torus to Haar measure on the $b$-torus, by full row rank. All $b$ simultaneous near-integer conditions therefore cost $O_{s,b}(H^{-b})$.

## The remaining small prime factors

For $0<R\le1$ put $F_H(R)=\mathbf E\prod_i g(s(Rx_i))$ and $F_H(0)=1$. For fixed $z>0$,

$$ F_H(z/L)\longrightarrow \rho(z). $$

The largest stick has continuous distribution and $\Pr(\max_i x_i\le 1/z)=\rho(z)$. In fact, integrating the first uniform break shows that this distribution function is 1 for $z\le1$ and satisfies $z\rho(z)=\int_{z-1}^z\rho(v)\,dv$ for $z>1$, which characterizes Dickman’s function. If its size exceeds $1/z$, some $s$ is below $(1-\epsilon)L$ and the second-moment estimate makes the product tend to zero. If it is strictly smaller, all $u_i=1/(Rx_i)$ exceed $(1+\epsilon)L$ for some $\epsilon>0$. Summing the union bound over the infinitely many atoms costs at most $O_b(HR\sup_{u\ge(1+\epsilon)L}u(1+u)^{b-1}2^{-u})=o(1)$ since $\sum_i 1/u_i=R$. Dominated convergence proves the limit. Uniformly for $0\le z\le L$ and any fixed $0<\eta<1$ we also have

$$ F_H(z/L)\le\rho(\eta z)+O(H^{\eta-1}), $$

by separating the case where the largest component exceeds $1/(\eta z)$. The Dickman function satisfies $u\rho(u)=\int_{u-1}^u\rho(v)\,dv$ for $u\ge1$, so $\rho(u)\le1/\lfloor u\rfloor!$.

For ordered distinct atoms $x_1,\ldots,x_j$ the factorial intensity is $\prod dx_i/x_i$ on the positive simplex, and the remaining atoms have law $R$ times an independent stick partition with $R=1-\sum x_i$. Indeed successive size-biased selections have density $\prod dx_i/(1-\sum_{l<i}x_l)$ and the displayed independent residual by stick breaking. Their conditional selection probability from a given partition is $\prod x_i/(1-\sum_{l<i}x_l)$, which cancels to give the asserted integration formula.

## Contributions of the large prime factors

All contributing atoms have $x_i<1/r$ up to null boundaries. The top interval $I=(1/(r+1),1/r)$ admits at most $r$ atoms. Its $r$-atom contribution is exactly

$$ \frac{1}{r!(2H)^{br}}\int_{I^r} F_H(1-\textstyle\sum x_j)\prod_{j=1}^r\frac{dx_j}{x_j}. $$

All points of $I^r$ are in the simplex, and the residual mass is below $1/(r+1)$, so cannot contain a further top atom. Change variables $a_j=L(1/r-x_j)$. The denominators tend to $r^r$ and are bounded, while the limiting integrand is $\rho(\sum a_j)$. The tail bound above dominates by a function integrable on the whole orthant, plus $O(H^{\eta-1})$ on a box of volume $O(L^r)$. Thus $L^r$ times the integral tends to $r^r\int_0^\infty z^{r-1}\rho(z)\,dz/(r-1)!$.

For completeness the other configurations contribute $o(H^{-br}L^{-r})$. Fix $\eta=1/2$, $J=2br+4$, $e=1/[r(r+1)]$ and $0<\tau<e/(2J)$. If at least $r+1$ atoms exceed $\tau$, the fixed-dimension bound gives $O_{\tau,b}(H^{-b(r+1)})$ already from those atoms. Otherwise at most $r$ exceed $\tau$. If fewer than $r$ of these are top atoms, their total size is at most $(r-1)/r+1/(r+1)=1-e$. Write $t=1/(\eta L)$. If at least $J$ further atoms lie between $t$ and $\tau$, the uniform second-moment estimate gives $O_b(H^{-(1-\eta)J})$ from those atoms alone. In the remaining case, remove all atoms above $t$; there are at most $r+J$ of them and their residual mass is at least $e/2$. All residual atoms must lie below $t$. The factorial intensity, integrated over the removed atoms for each possible number from 0 to $r+J$, bounds the probability by $O_b((1+|\log t|)^{r+J}\rho(e/(2t)))$. This decays faster than every fixed power of $H^{-1}$. This proves the asymptotic and, by monotonicity in $H$, positivity at every fixed finite $H$.

The standard normalization is $\int\rho=e^\gamma$. For the first moment multiply $u\rho'(u)=-\rho(u-1)$ by $u$ and integrate, extending $\rho$ by zero on negative arguments. Integration by parts gives $2\int u\rho(u)du=\int (u+1)\rho(u)du$, yielding the stated $b=1$ constant. More generally the moments $M_k=\int z^k\rho(z)dz$ satisfy $kM_k=\sum_{j=0}^{k-1}\binom kj M_j$ for $k\ge1$.

Conditionally on success, with probability tending to one there are $r$ top prime factors. Randomly permute them. The vector of their scaled distances $L(1/r-x_j)$ from $1/r$ has limiting density proportional to $\rho(\sum a_j)$ on the positive orthant. This follows by inserting any bounded continuous function into the same integral. Given the sum, the vector of proportions is uniform on the simplex.
