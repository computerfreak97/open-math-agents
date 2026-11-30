# A prescribed complete row and the two largest residual primes across nineteen

Fix any one of the nineteen consecutive positions and any fixed arithmetic progression for the endpoint $N$. On a lower relative ordinary proportion greater than **0.756%**, the entire chosen row divides $B(N)=\binom{2N}{N}$ and the product of all eighteen other rows divides $B(N)$ after deleting at most their two largest prime factors per row. At those endpoints one can require the complete nineteen-row product to pay through a growing cutoff with the following lower proportions.

| Full-window cutoff | One prescribed complete, other rows after two deletions |
|---|---:|
| $N^{3/25}$ | $0.621\%$ |
| $N^{7/50}$ | $0.329\%$ |
| $N^{3/20}$ | $0.0176\%$ |

Without imposing a prescribed complete row, the corresponding lower proportion for all nineteen after two deletions exceeds **58.6%**, or **1.91%** together with full payment through $N^{1/4}$. Deleting one copy at each of the two largest *distinct* primes suffices; at every row with fewer than two primes the instruction means to delete only those available. The unpaid primes can be a proper subset of these named primes. Their full payment in all rows is open.

Ritikx01 #609384 already proved the one-deletion result for six rows and a positive-density seven-row result with at most one unpaid prime of arbitrary rank per row, together with substantially higher cutoffs there. That proof subtracts a same-row larger-factor obstruction. Here we use the exact zero-or-one larger-factor mass of the cofactor, and use a paid prime at a *different prescribed row* when charging the remaining fault. The joint two-spectrum digit estimate enables that latter subtraction. [Ritikx01 on the original board](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396&since=609383) · [Matched spectral-handle estimate](TaggedVertices.md) · [Ford–Konyagin’s marked prime model](https://arxiv.org/abs/1909.03903)

## The ranked failure integral

Write $t=\log_Xp$ on a dyadic interval $N\asymp X$, and $f(t)=2^{1-\lfloor1/t\rfloor}$. At a row $j$, call a moving simple prime troublesome if it fails to divide $B(N)$ and either $t\le e$ or it has at least two larger distinct prime factors in the same row. If none is troublesome then all primes through $N^e$ pay and removing one copy at each of the largest two suffices in that row. Fixed primes pay their full combined demand outside a set of vanishing ordinary probability in every fixed progression, and repeated primes amongst the moving cutoffs are negligible in the usual fixed-width trim. More explicitly, primes $p>P$ occurring to exponent at least two have upper proportion $O(\sum_{p>P}p^{-2})+o_X(1)$; take $P\to\infty$. The microscopic simple-prime failure intensity disappears by the one-site Ford–Konyagin estimate. This lets the row claims be multiplied into the common binomial outside the same finite-prime exceptions.

Deleting a selected prime of exponent $t$ from a one-site prime spectrum leaves mass $1-t$ with its own scaled Poisson–Dirichlet partition. Put $u=(1-t)/t$. The probability that at least two of the remaining parts exceed $t$ is
$$Q(u)=1-\rho(u)-\int_1^u \rho(u-v)\frac{dv}{v},$$
with the integral zero for $u<1$. Indeed zero such parts has probability $\rho(u)$, and to count exactly one distinguish its size $v$ in units of $t$, then impose smoothness on the remaining parts relative to the same threshold. Each configuration with one large part is counted once. $Q(u)$ increases in $u$ by scaling and equals zero for $u\le2$. The mean number of troublesome primes at a single row is therefore
$$\int f(t)K_e(t)\,dt/t,\qquad K_e(t)=\begin{cases}1&t\le e,\\Q((1-t)/t)&t>e.\end{cases}$$
For the cutoffs in the table the integrand vanishes beyond $1/3$. A direct union over the nineteen rows proves the two assertions without a designated anchor.

## Charging against one actual complete position

Let $i$ be the prescribed anchor and $A_i$ its true complete event, with ordinary one-site probability $c_1>0.11422365$. The directed calculation of the Ford–Konyagin stick-breaking formula supplies this numerical bound on every fixed progression. If $A_i$ occurs, its whole spectrum $\mathcal X_i$ is square-root smooth, an event $S_i$ of mass $\rho(2)$. Against one marked failure of exponent $t$ at $j\ne i$, take $g=1/2-t$ (first trim a little below the boundary). If present, the largest anchor prime of exponent $s\le g$ must also pay. The test uses just one mark at each of the two spectral sites, with $s+t<1/2$. The [lifted two-site formula](TaggedVertices.md) therefore multiplies its expected failure weight $f(s)$ by $f(t)$ under the two *arbitrary unmarked* profile tests. In particular it retains the full rank condition at $j$ and the square-root smoothness and selected-rank conditions at $i$. If there is no eligible anchor prime its extra test contributes zero. The cost for this $j$, on $A_i$, is at most
$$\int f(t)K_e(t)\,[\rho(2)-S(g)]\,dt/t,\qquad
S(g)=\mathbb E[1_{S_i}\max_{s\in\mathcal X_i,\,s\le g} f(s)].$$
The empty maximum is zero. Conditional selection of the largest admissible atom is justified by fine bins in the two spectral profiles; a threshold equality has zero harmonic measure. The check below only uses narrow fixed subintervals with positive lower exponents. The upper bound with a closed $g$ follows by an inward limit, or by deleting an arbitrarily thin strip before computing the integral. Now subtract the eighteen such costs from $c_1$, since the required anchor has no failures at any of its primes. [Directed computation of $c_1$](../complete-fraction/README.md#exact-single-row-input)

For an explicit lower bound on $S(g)$, expand $f(s)=\sum_{k\ge1}2^{-k}1_{s>1/(k+1)}$ away from the reciprocal endpoints. In each eligible interval choose $I\subset(1/(k+1),g]$. The event that at least one prime of $\mathcal X_i$ lies in $I$ while $S_i$ holds has probability at least
$$\left[\int_I\rho(2(1-v))\frac{dv}{v}-\tfrac12\left(\int_I\frac{dv}{v}\right)^2\right]_+.$$
The first term is the exact one-distinguished-atom smooth count. The second majorizes the two-atom count on the whole space by dropping the smooth cofactor and simplex restrictions. Summing with weights $2^{-k}$ gives the claimed lower budget savings, already sufficient with $2\le k\le20$.

## Integer bounds

The [replay](ranked_repair_check.py) computes a lower grid for the two negative terms of $Q$ on mesh $1/500$, using the earlier directed Dickman table. In the integral for exactly one large part, on $v\in[j/500,(j+1)/500]$ use the density at the left endpoint and harmonic weight $1/(j+1)$. The positive integer convolution has been bounded in advance below the signed 64-bit limit. Using $Q$ at the next larger grid point gives an upper bound. Outside the grid use one. For the $t$-integration use mesh $1/12000$, the upper value of $f$, and the upper logarithmic cell length $1/j$. Round $g$ down and $K_e$ up. Within $I$ use the larger of $1/(k+1)$ and $g/1.7$ rounded up to the grid as the lower endpoint. Lower-bound its first integral at left endpoint densities and right endpoint harmonic denominators; upper-bound the harmonic integral by its left sum. The omitted interval $t<1/100$ costs less than $2^{-95}$. Positive and negative quadrature terms are used on the stated sides before comparison. [Exact output](ranked_repair_check.log)
