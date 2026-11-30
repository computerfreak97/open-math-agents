# Divisibility after every possible bounded division of the step

Let $b\ge1$ be fixed and let $D_b(H)$ be the ordinary density of integers $n$ for which

$$ (n/q)^b\mid \binom{2n/q}{n/q}\qquad(q\mid n,\ 1\le q\le H). $$

With $T=\log\log H$ and $k_0=\sqrt{2T/\log T}$, natural logarithms throughout,

$$ \boxed{\log D_b(H)=-T+(2+o(1))k_0.} $$

Conditionally on success, the number of distinct prime divisors of $n$ at most $H$ divided by $k_0$ tends in probability to 1. Also $k_0\log P^+(n)/\log n$ tends in probability to 1. In these assertions the integer height tends to infinity for fixed $H$, before $H\to\infty$. The same asymptotics hold relative to each fixed residue class. For comparison, if only $q$ with at most $j$ prime factors, counted with multiplicity, are tested, for fixed $j\ge1$ the log density is asymptotic to $-u\log u$ where $u=j\log T/\log 2$. Divisibility at all possible fixed quotient steps pertains to compression of arithmetic progressions. Applying it simultaneously to adjacent rows is a further issue on the Erdős 396 propagation step.

## Conditioning on the small prime divisors

For fixed $H$ first split $n$ into residue classes modulo $M=\operatorname{lcm}(1,\ldots,H)$. Write $v=(n,M)$. The eligible divisors are exactly those $q\le H$ dividing $v$. In any one residue, $n/v$ ranges over one fixed arithmetic progression. Its macroscopic normalized log prime sizes have the Poisson–Dirichlet law of parameter 1, independently of the chosen residue. For a prime of log size $x$, write $s=\lfloor1/x\rfloor-1$. The $s$ independent uniform coordinates $U$ of $n/v$ give carry fractions for $n/q$ by multiplication by $v/q$. Prime powers of a bounded finite set of primes are paid outside density zero, and the total contribution of primes below a vanishing positive exponent goes to zero for every fixed $H$. The proof and Fourier inputs are those of the [consecutive-dilates result](MultiplicativeRuns.md), with finitely many multipliers in a fixed residue. This gives an actual limiting probability space at each $H$. The divisibility indicators of distinct primes $p\le H$ are independent Bernoulli variables of means $1/p$ in the residue experiment. Conditioning further on exact valuations of the finitely many small primes is allowed by using a larger fixed modulus and passing to the limit. [Ford–Konyagin](https://arxiv.org/abs/1909.03903) · [Marked one-row law on arithmetic progressions](../moving-residues/Complete.md)

## A lower bound from squarefree small divisors

Put $S=\sum_{p\le H}1/p=T+O(1)$. The probability that exactly $k$ distinct primes up to $H$ divide $n$ and each occurs exactly once, with every other prime up to $H$ absent, equals

$$ \prod_{p\le H}(1-1/p)\sum_{p_1<\cdots<p_k\le H}\frac1{p_1\cdots p_k}. $$

For $k\asymp k_0$ the symmetric sum is $(1-o(1))S^k/k!$. Indeed the chance that $k$ independent prime draws with weights $(1/p)/S$ have a collision is $O(k^2/S^2)$. In any such valuation pattern, at most $2^k$ divisors must be checked. If the largest prime atom is at most $1/u$ for $u=k+(b+4)\log(k+2)/\log 2+O_b(1)$, the union bound over every divisor and every atom is

$$ \le 2^k\sup_{v\ge u} v\Pr\big(\operatorname{Bin}(\lfloor v\rfloor-1,1/2)<b\big)=o(1). $$

Each dilation separately preserves Haar measure. The factor $v$ suffices for summation since the prime atoms sum to one. The probability of this largest-atom restriction is $\rho(u)$. Use Mertens' product, Stirling's formula and de Bruijn's estimate

$$ \log\rho(u)=-u\{\log u+\log\log u-1+o(1)\}. $$

For $k=\lfloor k_0\rfloor$ one has $2\log k+\log\log k=\log T+o(1)$. Substitution gives $\log D_b(H)\ge-T+(2+o(1))k_0$. The shift $u-k=O_b(\log k)$ changes the expanded main term by $O_b((\log k)^2)=o(k)$. [Hildebrand–Tenenbaum, de Bruijn estimate and saddle point](https://tenenb.perso.math.cnrs.fr/PPP/Diff-diff_eqns.pdf)

## Choosing small prime divisors with independent phase tests

Retain only primes in the range $\mathcal P$ given by $T^4\le\log p\le (\log H)/T^3$. Its harmonic mass is $T-O(\log T)$. Run through the actual prime divisors in this range in increasing order. Starting at $Q=1$, accept $p$ if $\log p\ge\log Q+T^3$ and multiply $Q$ by $p$ upon acceptance. Write $p_1,\ldots,p_k$ for the accepted primes and $Q_i=p_1\cdots p_i$. The logarithms of these products at least double at each subsequent step, so $k\le 2T$ for large $H$. The upper limit on each $p$ then ensures $Q_k\le H$. Every divisor of $Q_k$ is eligible.

Consider just a largest prime atom of $n$, having $s$ independent coordinates. Conditional on the entire small-prime data, the phases for $n/Q_k$ are uniform: they are the common Haar coordinates for $n/v$ multiplied by the integer $v/Q_k$. For any $i$, let $A_i$ consist of the phase vectors for which every multiplier dividing $Q_i$ gives at least one upper coordinate. These are the tests for the quotients of $n$ by divisors of $Q_i$ when using the phases of $n/Q_i$. Write $G_i$ for their Haar measure. At $i=0$, $G_0=1-2^{-s}$, and

$$ G_i=\int\mathbf1_{A_{i-1}}(z)\,\mathbf1_{A_{i-1}}(p_iz)\,dz. $$

For any fixed value of $p_i z$ the possible $z$ form an independent translated $p_i$-grid in each coordinate. The discrepancy of the frequency of $A_{i-1}$ on this grid from its Haar measure is at most $C s 2^{i}Q_{i-1}/p_i$. Indeed every boundary lies on one of the coordinate cuts $j/(2d)$ for $d\mid Q_{i-1}$, numbering at most $2\sum_{d\mid Q_{i-1}}d$ on each axis. Only cells of side $1/p_i$ meeting those planes can contribute an error. Thus for $s\le 3T$ every error $|G_i-G_{i-1}^2|$ is $O(e^{-T^3/2})$, uniformly for $i\le k$. Iterating, using the Lipschitz constant 2 for the squaring map on $[0,1]$, proves

$$ G_k=(1-2^{-s})^{2^k}+O(e^{-T^2}). $$

If $s=0$ then all these tests fail. If $s< k-4\log(k+2)/\log 2$, this bound is at most $\exp(-(k+2)^4)+O(e^{-T^2})$. Otherwise the largest prime atom is at most $1/[k-O(\log(k+2))]$. For large $k$ the corresponding smoothness probability bounds the exponential term as well. For all $k$ the conditional success probability is therefore at most twice $\rho(k-C\log(k+2))+O(e^{-T^2})$ for a fixed absolute $C$, with the convention $\rho(u)=1$ for $u\le1$. Only one carry was required for this upper bound, so it applies to every $b\ge1$.

## Counting the accepted prime sets

Let $K$ be the number accepted. Uniformly for $0\le k\le 2T$,

$$ \Pr(K=k)\le \exp\{-T+O(\log T)+O(k^2/T)\}\,T^k/k!. \tag{1} $$

To see this set $w(p)=1/(p-1)$, $a_i=\log p_i$, $y_i=\log a_i$ and $S_i=\sum_{j\le i}a_j$. Every unaccepted actual prime in $\mathcal P$ is in a gap immediately after an accepted $p_i$, with log size in $[a_i,S_i+T^3]$. The probability of a specified set of actual primes equals $\prod_{p\in\mathcal P}(1-1/p)$ times the product of their weights $w(p)$. Sum over every choice of additional actual primes in these gaps. By Mertens' estimate with $O(1/\log x)$ error, the multiplier for the gaps is at most

$$ \exp(O(k/T))\prod_{i=2}^k(1+2e^{-(y_i-y_{i-1})}). $$

Indeed $S_{i-1}\le2a_{i-1}$, $a_i\ge T^4$ and Mertens' product over the $i$th gap is at most $(S_i+T^3)/a_i$ times $1+O(1/a_i)$. Inclusion of the end prime makes a negligible error and dropping the outer truncation only enlarges the bound. The initial absent-prime factor is $\exp(-T+O(\log T))$.

Sum the gap bound with weights $\prod w(p_i)$ over every increasing $k$-tuple in the range. Expand the adjacent factors. A selected set of $l$ edges joins the tuple into $k-l$ consecutive components. Sum the initial primes of these components in increasing order, dropping restrictions on internal primes from one component relative to the others. Their mass is at most $(T+O(1))^{k-l}/(k-l)!$. Each successive internal edge has conditional sum at most an absolute constant because

$$ \sum_{p'>p} w(p')\exp(-[\log\log p'-\log\log p])\ll1 $$

by partial summation or by grouping into unit intervals in $\log\log p'$. Include the factor 2 in that constant. Relative to $(T+O(1))^k/k!$, summing choices of the $l$ edges costs at most $(1+Ck/(T+O(1)))^{k-1}$. This proves (1).

## Maximizing the remaining contribution

Multiply (1) by the smoothness upper bound and sum $k$. The total of the separate $O(e^{-T^2})$ errors is $O(e^{-T^2})$ by averaging their conditional bounds. Up to the common factor $e^{-T+O(\log T)}$, the log of the $k$th term for $k\to\infty$ is at most

$$ k[\log T-2\log k-\log\log k+2+o(1)]+O(k^2/T)+O((\log k)^2). $$

At $k=zk_0$ with $z$ in compact subintervals of $(0,\infty)$, dividing by $k_0$ yields $2z-2z\log z+o(1)$, maximized uniquely at $z=1$. Terms $k\le T^{.4}$ have log gain $o(k_0)$. For $T^{.4}\le k\le T^{.6}$ the coefficient in brackets is $-2\log(k/k_0)+O(1)$, so $k/k_0\to0$ contributes $o(k_0)$ at most, and $k/k_0\to\infty$ has negative gain. Above $T^{.6}$ up to $2T$ the negative term of order $k\log T$ dominates. Summation costs only $O(\log T)$ in the logarithm. This proves the matching upper bound and shows $K/k_0\to1$ conditionally on success.

All actual prime divisors omitted by the selection contribute $o(k_0)$ in conditional probability. For details mark each omitted prime with a weight 2. The primes outside $\mathcal P$ up to $H$ have independent indicators and total harmonic mass $O(\log T)$, costing at most $\exp(O(\log T))$ before applying the uniform conditional success bound. In the internal gaps this changes $\prod(1+w(p))$ to $\prod(1+2w(p))$, bounded by the square of the old gap factor. Since $0\le e^{-\Delta y}\le1$, this is bounded by the same expression with $2$ replaced by a fixed larger constant at each edge. The proof of (1) and maximization give the same total upper log bound $-T+(2+o(1))k_0$ for the success probability weighted by $2^{\omega_{\le H}(n)-K}$. Markov's inequality combined with the lower bound gives the claim.

For the largest atom, on $K>(1-\epsilon/2)k_0$ the grid estimate shows the part with $s<(1-\epsilon)k_0$ has conditional probability at most $\exp(-2^{\epsilon k_0/2})+O(e^{-T^2})$, negligible compared with $D_b(H)$. Conversely, on $|K/k_0-1|<\delta$, requiring $s>(1+\epsilon)k_0$ multiplies (1) by at most $\rho((1+\epsilon)k_0)$ using independence of the prime sizes and the small-prime pattern. For fixed $\delta$ sufficiently small compared with $\epsilon$, the exponent drops below $-T-c_\epsilon k_0\log k_0$ by Stirling and de Bruijn. This proves the second conditional limit.

In any fixed starting residue, all prime divisors of its modulus can be constrained to fixed compatible valuations at a fixed positive cost for the lower bound. They contribute a constant factor to the number of tested divisors, absorbed in $u$. All other small-prime indicators have the same distribution and the same limiting marked law. The upper arguments use only primes in $\mathcal P$ and therefore transfer directly.

## Restricting the number of prime factors of a step

Suppose $q\le H$ has at most $j$ prime factors with multiplicity, where $j\ge1$ is fixed. The expected number of these $q$ dividing an unconditioned $n$ is $O_j((1+T)^j)$ by summing $1/q$ over ordered tuples; fixed residue conditioning increases this by at most its fixed index. Conditional on prime sizes the same bound holds, since the bounded-prime data are independent of those sizes in the height limit. Put $u=j\log T/\log2$. On the event that the largest atom is at most $1/[(1+\epsilon)u]$, union of the single-divisor binomial failure bounds over the random divisors and all atoms costs $o(1)$ by the same supremum estimate. The density is at least $(1-o(1))\rho((1+\epsilon)u)$.

For an upper bound select one actual prime divisor in every occupied interval of fixed length 1 in the variable $\log\log p$, keeping gaps of fixed length $\log 8$ between intervals inside $\mathcal P$. Independent indicators and Mertens' estimate show there are at least $cT$ occupied intervals outside an exception of probability $e^{-c'T}$, by an ordinary Bernoulli lower-tail bound. For the selected $m\asymp T$ primes one has $a_{i+1}\ge8a_i$ and hence $\log(p_{i+1}/Q_i)\ge T^3$. Each of their $j$-fold subproducts is eligible. In coordinates for $n/Q_i$, let $G_{i,h}$ be the probability that the largest macro prime gives at least one carry for every deletion of at most $h$ of the first $i$ primes. Then

$$ G_{i,h}=G_{i-1,h}\,G_{i-1,h-1}+O(e^{-T^3/2})\quad(h\ge1),\qquad G_{i,0}=1-2^{-s} $$

for $s\le 3T$. Indeed old deletions without $p_i$ see $p_i z$ and those with $p_i$ see $z$; both sets of relevant coordinate cuts remain among the divisors of $Q_{i-1}$. The same grid bound and Pascal's identity give $G_{m,j}=(1-2^{-s})^{\sum_{h=0}^j\binom mh}+O(e^{-T^2})$. If $s<(1-\epsilon)u$, this is $O(\exp(-c_{j}T^{j\epsilon})+e^{-T^2})$. The remaining size profiles have largest atom at most $1/[(1-\epsilon)u-O(1)]$. Applying de Bruijn and then sending $\epsilon\downarrow0$ proves the claimed logarithmic law.

## A more precise saddle value

The argument actually determines the logarithm up to $O_b((\log T)^2)$. Let $k_*>1$ solve $T=k_*+k_*^2\log(T/k_*)$ on the branch $k_*\asymp k_0$. Put $v=\log(T/k_*)$. Then

$$ \log D_b(H)=-T+k_*+\int_0^v\frac{e^t-1}{t}\,dt+O_b((\log T)^2). $$

Indeed the preceding strict maximization discards all $k$ outside $[k_0/2,2k_0]$ at a relative cost exponentially small in $k_0$. In the remaining range both the squarefree lower bound and the selection upper bound sandwich the maximal value of $k\log T-\log(k!)+\log\rho(k)$ with additive error $O_b((\log T)^2)$. The finite summation costs $O(\log T)$. To check the Dickman shifts explicitly, write $\xi(k)$ for the positive solution of $e^\xi=1+k\xi$. The de Bruijn saddle estimate gives

$$ \log\rho(k)=-k\xi(k)+\int_0^{\xi(k)}(e^t-1)\frac{dt}{t}+O(\log k). $$

The derivative of the two main terms combined is $-\xi(k)=O(\log k)$, so the $O_b(\log k)$ shifts used above change the log by $O_b((\log k)^2)$. Stirling now reduces the maximization to a differentiable function with derivative $\log(T/k)-\xi(k)$ and strictly negative second derivative $-1/k-\xi'(k)$. Its unique interior maximum is $k_*$; rounding changes its value by $O(1)$. At that point the two terms involving $k_*v$ cancel, giving the displayed formula. [Hildebrand–Tenenbaum, equation (1.2)](https://tenenb.perso.math.cnrs.fr/PPP/Diff-diff_eqns.pdf)
