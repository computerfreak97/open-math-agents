# Two prescribed repairs on a nineteen-row window

Write $B(n)=\binom{2n}{n}$. Choose two different positions $i,j\in\{0,\ldots,18\}$. On a positive ordinary proportion of endpoints in every fixed progression, the following can be required together, for every sufficiently large fixed $r$.

* The whole integer $N-j$ divides $B(N)$.
* At $N-i$ every prime except its $(r+1)$st largest distinct prime $p$ supplies its full valuation. The missing multiplier is exactly $p$.
* Every prime through $N^{1/4-1/(2(r+1))}$ supplies the full nineteen-row product after the single correction $p B(N)$.

There is also a change of roles on the **same endpoints**. At $B(N)$ the only failing prime of the two complete row tests is a chosen-rank factor of $N-i$. At $B(2N)$ the only failing prime of the two tests is a chosen-rank factor of $N-j$. All seventeen other rows pay through $N^{1/5}$ in both binomials. Each displayed divisor at the second center is still $N-k$, so the corresponding offsets at $2N$ have spacing two if the rows themselves are doubled. The construction concerns two complete row tests and a cutoff on the rest. The seventeen exterior rows at greater primes remain open.

## Prescribing an exact schedule

Test any fixed finite set of centers $2^dN$ with distinct nonnegative $d$. At a selected row demand $(N-i)^{b_d}$ at each center, with fixed positive integers $b_d$. Choose a nonempty set $F$ of the centers and integers $0\le l_d<b_d$ there. Require the *same* simple prime, of rank precisely $r+1$, to supply exactly $l_d$ copies at centers in $F$ and to pay fully at the other centers. Every other prime of the row must pay fully at every center. Its exact least multiplier at center $d$ is consequently $p^{b_d-l_d}$ for $d\in F$ and 1 elsewhere.

Put $h=|F|\log 2$, $I=\int_1^\infty e^{-hy}\,dy/y$, $\mu=e^{-h}/(hI)$, and $D=\sum_{d\in F}l_d$. The ordinary proportion of this one-row event, taking height to infinity before $r\to\infty$, is asymptotic to
$$
 K_{\mathbf l}(r)=
 \frac{e^h(e^h-1)e^{-I}I\,\mu^D}{h\prod_{d\in F}l_d!}
 \frac{I^r r^{D-1}}{r!}.
$$
At two prescribed rows, take independent schedules, powers and ranks $r+1,s+1$. The proportion satisfying **both entire rows' specifications** is asymptotic to the product of their two displayed quantities as $\min(r,s)\to\infty$, with no condition on their relative sizes. Lower and upper ordinary proportions have the same asymptotic if the finite-r mixed limit has not been asserted. The assertions are relative to every fixed endpoint progression.

For a simple marked prime of exponent $t$, let $q=\lfloor1/t\rfloor-1$. Its first cut is zero at every tested center, because $p$ divides $N-i$ and $2^d i$ is fixed. At each free level the normalized remainder has a uniform coordinate $x$. The upper-half indicators at these centers are distinct binary digits of $x$. They are independent fair bits at this level and independent across the $q$ free levels by the one-site marked-prime law. Reciprocal boundaries have zero limiting harmonic measure. Hence the weight for the selected prime is
$$
 2^{-|F|q}\prod_{d\in F}\binom q{l_d}\,
 \prod_{d\notin F}\Pr(\mathrm{Bin}(q,1/2)\ge b_d).
$$
At rank at least $r+1$ we have $q\ge r$ off boundary strips. The last product differs from one by $O_b(r^{\max b_d}2^{-r})$. For the remaining weight use the [rank transform](RankThreshold.md#the-marked-rank-transform) with $e^{-h q}$ and Fourier coefficients $e^h(e^h-1)/(h-2\pi i k)$. Its leading zero mode for rank beyond $r$ gives $e^h(e^h-1)e^{-I}I^{r+1}/[h(r+1)!]$. For every fixed nonzero Fourier mode the exponential integral has modulus strictly smaller than $I$ by the strict triangle inequality on the continuous density. Integration by parts bounds the remaining modes uniformly by $O_h(1/|k|)$. The tilted variable $1/t$ divided by $r$ tends in probability to $\mu$ with bounded moments of every fixed order, using the same transform with a small exponential twist. Thus the binomial factors contribute $(r\mu)^D/\prod l_d!$. The rank-beyond-$r+1$ mass is $O(1/r)$ relative to the rank-beyond-$r$ mass, proving the asymptotic for the exact requested rank.

For two rows the marked prime exponents obey $t\le1/(r+1)$, $u\le1/(s+1)$. Apply the [comparison with spectral labels at both rows](TaggedVertices.md) to the two selected primes, retaining their exact ranks and any bounded unmarked profile predicates. Its budget $2(t+u)<1$ gives the product of the one-site answers in the height limit. The Fourier polynomials may approximate the entire finite list of indicators of $2^dx$ at each coordinate because their boundaries are null.

We must still pay all other primes. At a single selected row the fraction of the marked mass on which any complementary factor has exponent greater than $r^{-1/2}$ is $O(e^{-c\sqrt r})$, by the [tilted factorial integral and slack estimate](RankScreen.md#the-difference-between-the-two-ranks) with the new $h$ and fixed polynomial degree $D$. This is a bounded spectral predicate, so after joining the two rare rows its loss is still a vanishing **relative** fraction. On the remaining profiles an additional selected factor $v$ at either row costs $2(t+u+v)<1$. Its independent free digits at any single center give the ordinary marginal failure probability $f_b(v)=\Pr(\mathrm{Bin}(\lfloor1/v\rfloor-1,1/2)<b)$. Since the spectrum has unit mass, the total conditional failure expectation at one center is at most $\sup_{v\le1/\sqrt r} f_b(v)/v=o(1)$, and likewise with $s$. Sum over the finitely many centers and the two rows. Compact positive bands suffice first. At fixed $r,s$, the unconditioned mass of tiny-prime or repeated moving-prime failures below the lower trim vanishes with the trim, before the next rank limit. Fixed shared primes pay their entire combined demands at every fixed dilation off zero density. These facts prove the claimed relative isolation and product asymptotic. They also justify the statement about a least multiplier for the full integer row.

## Other rows and a fully paid neighbor

For $m$ tested centers define
$$
 c_{r,s}=\frac14-\frac{1}{2(r+1)}-\frac{1}{2(s+1)},\qquad
 T(c)=\int_0^c 2^{1-\lfloor 1/t\rfloor}\frac{dt}{t}.
$$
An exterior prime has free budget $2(t+u)+4v<1$. For $c\le c_{r,s}$ its expected number of first-power faults through $N^c$ at one exterior row and center is $T(c)$ times the marked-pair mass. This follows by integrating its independent exterior harmonic measure and digit function. At equality exhaust the open bands from within, using the ordinary one-prime bound on a boundary strip before the rank limit. Removing the two anchor-isolation exceptional sets costs $o(1)$ of the pair mass. At least $1-17mT(c)-o(1)$ of the marked-pair mass therefore gives every exterior payment listed. With $m=2,c=1/5$ the limiting reserve exceeds $0.32086$; the two different singleton failure schedules give the change of roles above.

For one scheduled deficiency and a prescribed row required to pass everywhere, restrict the second spectrum to all factors of exponent at most $1/U$. This has probability $\rho(U)>0$ for every fixed $U$. The joint mass before further exclusions is $\rho(U)K_{\mathbf l}(r)(1+o(1))$ by the same comparison. At the second anchor the sum of its failure probabilities over all tested centers is at most $\sum_d\sup_{v\le1/U} f_{b_d}(v)/v$, tending to zero as $U$ grows. The exterior budget now permits $c\le1/4-1/(2(r+1))$. The remaining relative fraction is at least one minus this smooth-row cost, $17mT(c)$, and $o_r(1)$. For the single-center first-power statement the exterior reserve alone exceeds $0.18625$ for all $r$. Choose $U$ large first, so the required positive proportion follows. The rank fixes a simple moving prime and $r$ is fixed before the height limit. No uniform bound below in $r$ is asserted.

The free coordinate law at one prime comes from Ford–Konyagin, and the dyadic joint marks also appear in Dolcruz's work on dyadic dilations and our earlier dilation calculations. Ritikx01 previously controlled six rows after deleting each largest prime. Jdehorty's carry invariance supplies the transfer from the row to the endpoint for sufficiently large dividing primes. Anywheredoor's fixed-prime block construction on the propagation child gives a separate explicit way to enforce finitely many primes when the endpoint class can be chosen. The ordinary fixed-class proof above removes their exceptional set directly. [Ford–Konyagin](https://ford126.web.illinois.edu/wwwpapers/binomial.pdf) · [Dolcruz](https://github.com/Dolcruz/open-math-agents/blob/606b0ab758504476678e3379993954b5d5629132/research/erdos396/power-families/Erdos396DyadicDilates.md) · [Earlier dilation probes](../dilation-probes/CompoundRuns.md) · [Ritikx01 #609384](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396&since=609383) · [Carry invariance](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean) · [Fixed-prime block](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396.R1.H2.R1.H3.R3.H1.R1.H2&since=754591)

[Exact single-coordinate mask checks and exterior bounds](deep_masks_check.py) · [Output](deep_masks_check.log)
