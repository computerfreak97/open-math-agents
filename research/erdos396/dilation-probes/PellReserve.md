# A squared-logarithmic full-prime cutoff on the double-lift orbit

In the [two-lift construction](DoubleLift.md) keep the original $s_0=1061$, $t_0=456503$, $u=73/90$, $h_0=t_0-6$. Use the second coefficient
$$a=624,\qquad v=(a^2-73)/(2(h_0-a))=389303/911746.$$
The seed square coordinates are $X_0=us_0$ and $Y_0=v+a$. Choose the same norm-one Pell progression returning to the original octic class and fixing the exceptional valuations. Write $N_k$ for its endpoint and $W_k=\prod_{j=0}^{18}(N_k-j)$, where $k$ is the index. The selected half $H_-=(t-6)^2-73$ still has every primary part $O(N_k^{1/8})$ at every sufficiently large index.

For $R\le k\le2R$ let $L=\log R$. For each fixed integer $b\ge1$ and each $Y=o(L^2\log L)$, **a proportion tending to one of these indices pays $b$ copies of the full nineteen-row demand at every $p\le Y$**. In particular take $Y=L^2\log L/\log\log L$. For a sufficiently small fixed $c_b>0$, a positive lower proportion pays the same demand at every $p\le c_b L^2\log L$. Here $L=\log\log N_k+O(1)$.

For the more distant primes fix $0<\rho<1/2$ and put
$$I(\rho)=\rho\log(2\rho)+(1-\rho)\log(2(1-\rho)).$$
On a density-one set of indices, **every demanded prime $p\le\exp(A\sqrt L)$ receives at least $\lfloor\rho L/\log p\rfloor$ carries**, for any $A<\sqrt{2I(\rho)}$. In particular any fixed number of copies of the radical pays for $A<\sqrt{2\log2}$. These are estimates in the index of an exponentially growing Pell sequence. The unproved range extends from these small cutoffs to the moving primary bound and beyond on the other rows. Dolcruz #259417 supplies a power-of-index cutoff on a different seven-position Lucas orbit with indices selected by its own sieve. Pomerance gives a critical $\sqrt{\log 2}$ scale in his growing-binomial problem at ordinary integer centers. [Dolcruz's Lucas construction](https://github.com/Dolcruz/open-math-agents/blob/4859f362401e6c650e97eff0817bd435236dbc1c/research/erdos396/power-families/Erdos396FibonacciWindow.md) · [Pomerance, Theorem 2 and final remark](https://math.colgate.edu/~integers/aa47/aa47.pdf)

## Keeping the row roots away from multiplicative dependence

Let $\lambda^2=u/v=33278729/17518635$, a nonsquare by its odd valuation at 73. Take $K=\mathbb Q(\lambda)$, $z_0=X_0+\lambda Y_0$, and let $\epsilon>1$ be the chosen norm-one unit. The Laurent expression for the first square coordinate is
$$X(Z)=(z_0 Z+\bar z_0 Z^{-1})/2,\quad
t(Z)=6+[X(Z)^2-u^2-73]/(2u),\quad
F(Z)=((t(Z)^2-109)^2-144)/3456.$$
At $Z=\epsilon^k$ this is exactly $N_k$. Every nonzero root $\gamma$ of $F-j$ for $0\le j\le18$ is simple by the critical-value test in the earlier note: $6-(u^2+73)/(2u)$ and $6-(v^2+73)/(2v)$ are nonintegral rationals (for the latter use the prime 389303 in the numerator of $v$, or its prime divisors, coprime to $2\cdot 73$). Neither can map to an integral $j$. The two other critical values of the outer quartic are $11737/3456$ and $-1/24$.

There is a common obstruction to all of these $\gamma$ being algebraic units. At every place above 1061, both $X_0$ and $Y_0$ vanish modulo the place, and $\lambda^2\equiv1$. Thus for **every** local unit $Z$ in every finite extension one has $X(Z)\equiv0$ and $F(Z)\equiv968\bmod1061$. This residue differs from every $j$. Hence each $\gamma$ has nonzero valuation at such a place. In particular $\gamma$ and the algebraic unit $\epsilon$ are multiplicatively independent. Any word $\epsilon^r\gamma^s=1$ would first give $s=0$ from this valuation, then $r=0$ since $\epsilon$ is nontorsion. The local checks only use rational arithmetic. [Arithmetic replay](check_pell_reserve.py) · [Output](pell-reserve.log)

## A short relation for two simultaneous deep lifts

Exclude finitely many primes accounting for bad reduction or denominators in the fixed splitting field of all the $F-j$ over $K$. At a remaining prime let $d=d_p\le p+1$ be the order of $\epsilon$ in the residue field of $K$ and $h=h_p=v_p(\epsilon^d-1)$. The same $d,h$ apply at either place when $p$ splits in $K$. Suppose $p\mid W_k$ and put $e=v_p(W_k)$. The offset $j$ is unique since $p>19$. In a fixed splitting field choose a place above the selected $p$-adic place. The Laurent polynomial $F-j$ has unit leading and trailing coefficients and distinct reduced roots. Exactly one root $\gamma$ is congruent to $\epsilon^k$ and $v(\epsilon^k-\gamma)=e$, by the factorization and unramifiedness.

The $(\lfloor\sqrt d\rfloor+1)^2>d$ pairs $(i,j')$ in the indicated square have residues $i+kj'\bmod d$. Two coincide, giving integers $(r,s)\ne(0,0)$ with $|r|,|s|\le\sqrt d$ and $d\mid r+ks$. Therefore $\epsilon^r\gamma^s\equiv1\bmod p^{\min(e,h)}$ at this place. The algebraic number on the left differs from one by multiplicative independence. Its absolute logarithmic height, and that of its difference from one, are $O(1+|r|+|s|)$. The height bound on a nonzero number at one nonarchimedean place gives, with a uniform constant over the finitely many roots,
$$\min(e,h)\log p\le C\sqrt d.\tag{1}$$
One can equivalently clear fixed prime denominators in the word and bound the nonzero absolute integer norm. Their contribution to the log is $O(|r|+|s|)$, and none of them is the tested prime.

Take $J=\lfloor\log_p(R/(2d))\rfloor$. First restrict to $p\le L^3$, so $J\log p=(1-o(1))L$. If $d\le\delta_b L^2$ for sufficiently small fixed $\delta_b>0$, (1) ensures $\min(e,h)\le J/(32b)$. The free-digit argument of [the first orbit proof](DoubleLift.md) simultaneously gives at least $J/4$ carries at every demanded prime in this range, outside $o(R)$ indices. If $h\le J/(32b)$, the same proof gives $e\le h+\lfloor J/(16b)\rfloor$ outside another $o(R)$ indices, by the uniform complete-block lifting count. If $h>J/(32b)$, inequality (1) gives the required bound on $e$ directly. For the finitely many excluded primes use the fixed-prime density-one result. Thus all the small-order primes pay the full demand on a density-one population.

For the remaining $d>\delta_b L^2$ the fraction of indices at any given prime dividing a row is $O(1/d+1/R)$. Indeed $\epsilon^k$ occupies $d$ distinct values at the selected place and only a bounded number can be zeros of the fixed-degree Laurent product modulo $p$. The upper fraction of indices hit by any such prime through $Y$ is $O_b(\pi(Y)/L^2+\pi(Y)/R)$. This tends to zero at $Y=o(L^2\log L)$ and is smaller than $1/2$ for $Y=c_b L^2\log L$ with sufficiently small fixed $c_b$. This proves the full-prime assertions.

## Order-weighted upper digits

The radical estimate uses only the norm-one orbit, squarefree fibers and the finite set of target offsets. In a dyadic prime block $P<p\le2P$,
$$\sum_p 1/d_p\ll_{\epsilon}\sqrt P/\log P.$$
For each $d\le\sqrt P$, all the primes with this order divide the nonzero integer norm of $\epsilon^d-1$, whose absolute log is $O(d)$. Their number is $O(d/\log P)$. Sum with weight $1/d$ and use the ordinary prime-counting upper bound at $d>\sqrt P$.

At each good prime only $O(1)$ residue classes of $k\bmod d_p$ can have a nonzero demand. On each such class the available $J$ high digits are independently uniform in a full block, which covers an interval with the constant loss already proved. A digit at least $(p+1)/2$ has probability $(p-1)/(2p)$. Fix $\rho'>\rho$ sufficiently near $\rho$. For all large enough $p$, the binomial lower-tail bound for fewer than $\rho'J$ such digits is $\exp[-(I(\rho)-\eta)J]$ for any prescribed $\eta>0$, after the choice of $\rho'$. Also $J\ge L/\log p-3$, so $\rho'J\ge\rho L/\log p$ uniformly at the stated cutoff. In summing the failure estimates, the proportion in each required index class is $O(1/d_p)$ because $d_p\le p+1\ll R$. The order-weighted dyadic total is at most a constant times
$$\sqrt P\exp[-(I(\rho)-\eta)L/\log(2P)].$$
For $\log(2P)\le A\sqrt L+O(1)$ the exponent is at most $-c_{A,\rho}\sqrt L$ after a sufficiently small choice of $\eta$. Summing $O(\sqrt L)$ blocks costs $o(1)$.

For any remaining fixed base the true Kummer carry fraction in independent uniform digits tends in probability to $1/2$, also at odd $p$ where an individually sufficient digit has smaller probability. One elementary lower bound resets the incoming carry to zero at the start of disjoint blocks of $m$ digits. At position $i$ of a block the incoming truncated number is uniform modulo $p^i$, so the mean carry there is $\lfloor p^i/2\rfloor/p^i$. The mean number in a block is $m/2-O_p(1)$. Independent bounded block counts concentrate, and taking $m$ sufficiently large gives any $\rho<1/2$. On the regular residue balls of the fixed-prime argument, $L/\log p-O(1)$ uniform upper digits are available; the initial exceptional measure can be arbitrarily small. This yields the assertion also at the finitely many fixed primes. For any $A<\sqrt{2\log2}$ take $\rho>0$ small; the reserve tends to infinity uniformly for all cutoff primes.
