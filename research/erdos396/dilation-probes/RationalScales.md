# Joint multiplication, division and products over the divisors

Use $B(t)=\binom{2t}t$, fix $b\ge1$, and take ordinary densities in the integer height first. Write $T=\log\log H$ and $k_0=\sqrt{2T/\log T}$. Two changes to the [bounded division experiment](DividingSteps.md) give distinct asymptotic scales.

## Multiplying every eligible quotient

For every $q\mid n$ with $q\le H$ and every integer $1\le d\le J$ request $(dn/q)^b\mid B(dn/q)$. Denote the density by $R_b(H,J)$. If $J=J(H)\ge1$ and

$$ \frac{(\log J)\log k_0}{(\log2) k_0}\to\lambda\in[0,\infty), $$

then

$$ \log R_b(H,J)=-T+\big(\max(2-\lambda,0)+o(1)\big) k_0. $$

For $\lambda<2$, conditional on success the greedy accepted count $K$ of the earlier note still satisfies $K/k_0\to1$. For $\lambda>2$ it satisfies $K/k_0\to0$. The boundary value $\lambda=2$ gives the stated log probability without prescribing a concentration phase there.

For the lower bound take precisely $k=\lfloor k_0\rfloor$ small prime divisors, all simple. At most $J2^k$ tests occur. With $a=\log J/\log2$, impose largest prime atom at most $1/[k+a+C_b\log(k+2)]$. The union bound over all tests and atoms is $o(1)$ on this restriction, since $a=o(k)$ and each test has the fixed-$b$ binomial lower tail. The added log smoothness cost relative to $\rho(k)$ equals $-(\lambda+o(1))k_0$: the derivative of the de Bruijn saddle exponent is $-\xi(k)$ with $\xi(k)=(1+o(1))\log k$, and the saddle estimate has only $O(\log k)$ log error. This gives log density at least $-T+(2-\lambda+o(1))k_0$. A separate construction forbids every prime up to $H$ from dividing $n$, of probability $\exp(-T+O(1))$. In its fixed classes the remaining forward tests have density $c_{J,b}$ from [the fixed-power formula](MultiplicativeRuns.md). Its log is $O_b(1+\log J)=o(k_0)$, giving the other term of the maximum.

For the upper bound condition on the small-prime data and inspect a largest prime atom. At the initial stage of the grid recursion its one-carry success probability is $g_{J,1}(s)$. For $Z$ the number of failures among the $J$ tests the [shared-phase second moment](MultiplicativeRuns.md) gives $\mathbf EZ^2\le (\mathbf EZ)^2+C\mathbf EZ$ with $\mathbf EZ=J2^{-s}$. Hence

$$ 1-g_{J,1}(s)\ge c\min(1,J2^{-s}) $$

by Cauchy–Schwarz. After $k$ accepted divisions the upper probability equals $g_{J,1}(s)^{2^k}+O(e^{-T^2})$ for $s\le3T$. Indeed the boundary count in the grid proof grows by at most $O(J^2)$ and $\log J=o(T)$. For $k$ in a fixed compact multiple of $k_0$, if $s<k+a-4\log(k+2)/\log2$ the first term is at most $\exp(-c(k+2)^4)$. Otherwise smoothness supplies $\rho(k+a-O(\log k))$. Uniformly for $k/k_0$ in each such compact range, this carries the same extra log cost $-(\lambda+o(1))k_0$. Maximizing over those $k$ gives $2-\lambda$. The $k/k_0\to0$ and $k/k_0\to\infty$ ranges already have gains at most $o(k_0)$ and arbitrarily negative multiples of $k_0$, respectively, by the division-only bound. This proves both the formula and the two strict concentration statements.

## One full product tested at every eligible quotient

Let $V(n)=\prod_{q\mid n,\ q\le H}(n/q)^b$ and let $P_b(H)$ be the density for which $V(n)\mid B(n/q')$ for every $q'\mid n$, $q'\le H$. With $Y=\log T$,

$$ \log P_b(H)=-T+\frac{Y}{\log2}\big(\log Y-\log\log Y\big)+O_b(Y). $$

For fixed $H$ the finite set of small primes is harmless in the density limit. Its demands are tight under each small-prime residue pattern, and the Kummer supply tends to infinity in probability at each of finitely many quotients. For every macroscopic prime the demand is $b\tau_H(n)$ copies at every quotient, where $\tau_H(n)=\#\{q\mid n:q\le H\}$. The fixed-residue argument gives existence of the density.

Take $L=\lceil10Y\rceil$, $K=\#\{p\mid n:p\le H^{1/L}\}$ and $k_1=(\log Y-\log\log Y)/\log2$. Every product of at most $L$ of these distinct primes is eligible, hence $\tau_H(n)\ge2^{\min(K,L)}$. At an atom of size $x$ there are at most $\lfloor1/x\rfloor-1$ available levels even for $q'=1$. Conditional on $K$, success therefore has probability at most $\rho(b2^{\min(K,L)})$. When $K\ge L$ this is $O(e^{-2T})$ because $L\ge10\log T$. For $k<L$, the no-hit factor and the elementary symmetric sum of weights $1/(p-1)$ give

$$ \Pr(K=k)\le \exp(-T+O(\log L))\,(T+O(1))^k/k!. $$

For $k\le k_1$ the log gain over $-T$ is at most $k_1Y+O_b(Y)$. For $k=k_1+t>k_1$, de Bruijn's bound $\log\rho(b2^k)\le-c_b k2^k$ loses at least $c'_bY2^t$ for large $T$. Thus the gain is at most $k_1Y+(t-c'_b 2^t)Y+O(Y)$, giving the claimed upper bound after summing.

For a lower bound take exactly $k=\lfloor k_1\rfloor$ distinct simple prime divisors up to $H$, hence at most $2^k$ tests and at most $b2^k$ copies demanded. Condition on largest atom at most $1/(5b2^k)$. At every quotient the $s$ bits at each atom are independent halves. Hoeffding's inequality and $\sum x_i=1$ bound the total failure probability by $2^k\sup_{v\ge5b2^k}v\exp(-cv)=o(1)$, adjusting $c>0$ at fixed $b$. Smoothness costs only $O_b(k2^k)=O_b(Y)$ in the logarithm. The probability of the small-prime pattern is $\exp(-T+kY-O(k\log(k+2))+O(1))$ as in the earlier squarefree lower bound. This proves the formula. On the same population the product can also be requested at every $B(n/q'+t)$ with $|t|\le f(H)$ for arbitrary fixed finite $f(H)$ in the height limit: at primes above $2f(H)+H+2$ the signed transfer preserves every old carry, while the remaining finitely many primes are paid outside density zero. [Fixed-offset transfer and full forward products](CompoundRuns.md)
