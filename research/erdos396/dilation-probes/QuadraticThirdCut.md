# Five whole positions on a majority of the pentagonal quartic parameters

Set $t\equiv59\pmod {18816}$, $x=(t^2-1157)/28$, $N=(x^2+71)/24$. The positions $4,5,10,15,18$ all pay in $\binom{2N}N$ on a relative lower fraction exceeding **52.483%** on each source progression and power-short interval of the [pentagonal construction](../growing-five/README.md). The earlier bound was 24.98%. Including the full width-19 test at every prime $p\le N^{.1225}$ still leaves more than **50.054%**. Thus any two fixed translates of the same source parameter, preserving the progression, simultaneously pass both tests on more than **0.108%** of the starting parameters. The same conclusion holds for changing shifts for which both dyadic parameter sizes are comparable and the same admissible power-short interval fits both translates; apply the uniform half-density surplus on the common interval. This is a joint result at two generally different quartic endpoints.

At the original endpoint add position 3. The only potentially unpaid prime across these **six** positions is a simple divisor of $t^2-1185$. More than **42.910%** of the source parameters satisfy the conclusion with this prime, if present, above $C T$ ($T<t\le2T$ and $C$ any sufficiently large fixed constant). With both lower and upper size restrictions on that prime the following simultaneous lower proportions hold. Strictly trimmed exponents include fixed scale factors between $T$ and $N^{1/4}$.

| Every width-19 row paid through | Possible extra prime lies in | Lower fraction |
|---|---|---:|
| $N^{.2175}$ | $(N^{.250007},N^{.499876})$ | .00141 |
| $N^{.20}$ | $(N^{.25049},N^{.48751})$ | .03020 |
| $N^{.18}$ | $(N^{.25249},N^{.48251})$ | .01317 |
| Some fixed positive power | $(N^{.25008},N^{.45251})$ | .00474 |

In the last line make the additional small-prime cost less than the remaining strict margin. All original source-congruence and scale claims in [SeparatePrimes.md](SeparatePrimes.md) continue with these improved bounds, including the common binomial factor, the quotient tests, and an obstruction prime unique across the pool when present. The cross-site disjoint-repair selection uses the indicated all-row exponent. These estimates leave the possible sixth prime and the higher primes on thirteen further rows open.

## The extra digit on a positive-discriminant factor

Write $f(t)=(t^2-C)^2+b=DN$ and let a factor $t^2-d$ occur at a row of this quartic, with $d>0$ a fixed nonsquare. On $T^\beta\asymp p$ with $2/3<\beta<1$ in a compact band, condition on $0\le r<p$, $r^2\equiv d\pmod p$. Write $t=r+pz$. On a source class the $z$ form an interval progression of step $DS$ with $S\le T^\epsilon$, length $\gg T^{1-2\epsilon}/p$. Its absolute values are $O(T/p)$. For the mixed Fourier phase from the second and third Kummer cuts,
$$
 h_1 N/p^2+h_2 N/p^3,
$$
write $s=(r^2-d)/p$. Modulo an additive constant the phase as a function of the index of $z$ has linear slope
$$
 (4S/p)\{h_1(d-C)r+h_2 r s\}.
$$
The discarded variable part tends uniformly to zero. Indeed the terms $4r(d-C)z/(Dp^2)$ and $(6d-2C)z^2/(Dp)$ are $O(T/p^2+T^2/p^3)$. The remaining terms omitted by reduction are periodic in $z\bmod D$. The exact Taylor expansion and the next congruence are [checked in Lean](LiftedDigit.lean). If $R=r+p k$ is the square root modulo $p^2$ above $r$, then $r s\equiv-2d k\pmod p$. Replacing $k/p$ by $R/p^2$ costs $O(1/p)$ in slope, or $O(S/p)$ after scaling. This latter error is used only to test distance to the nearest integer. [Axiom report](lifted-digit.log)

For $h_2\ne0$ the [short-arc estimate for the lifted root](LiftedRoots.md) excludes $o(P/\log P)$ prime/root pairs on each dyadic $p\asymp P$, uniformly for the growing $S$ when $\epsilon$ is sufficiently small. Elsewhere the slope stays at distance $\gg(\log P)^{-4}$ from an integer. Its normalized geometric sum tends to zero on the available power-long interval. The small discarded variable term leaves this conclusion unchanged. The excluded primes have total reciprocal mass $o(1)$ on each compact exponent range after summing dyadically. For $h_2=0$ use the existing nonconstant first divided derivative at the factor, provided $d\ne C$, as holds at every root here. In mixed modes with a nonzero higher frequency the previous proof already gives the saving from the largest such level: the third divided derivative is nonconstant modulo each quadratic and, where present, the still higher rational leading terms satisfy the earlier Weyl inequalities. Thus the second and third cuts and every previously retained cut have their joint uniform distribution. On the complementary bands $\beta<2/3$ the old estimate already used this third cut. No further cut is counted on those bands. [Original digit conventions and joint-mode argument](../nested-five/README.md)

Tóth's equidistribution of roots at prime modulus, and the nonrational divided-derivative argument used by ritikx01/CurioSAI, cover the first-level roots. The present extra cut uses the second lift in a real quadratic order. The distinct Curio quartic squarefreeness and explicit-upper-band results are credited in [SeparatePrimes.md](SeparatePrimes.md).

## Numerical consequences

In the notation of [the earlier calculation](../growing-five/README.md), the real quadratic loss throughout the lower range becomes
$$
 Q_*=S_0+\log(8/7)/64+\log(7/6)/32+\log(6/5)/16+\log(5/4)/8 < .047868 ,
$$
where $S_0=\sum_{l\ge7}2^{-l}\log((l+2)/(l+1))$. The extra independent cut halves exactly the two terms on $2/3<\beta<1$. The two narrow transition regions and repeated-prime costs have their original treatment. On the five completed positions all seven irreducible quadratics have positive discriminant, as do the two at the sixth position. The six linear factors have former total loss
$$
 L=6S_0+2[\log(8/7)/32+\log(7/6)/16]+\log(9/8)/4+(2/7)[\log(16/15)/2+\log(5/4)].
$$
This gives $1-L-7Q_*>.524835$ and $1-L-9Q_*>.429100$. In the five-position case the other sixteen irreducible labels each cost at most $S_0-\log(50/49)/128$ at $\beta=.49$; the simultaneous single-parameter fraction exceeds $.500546$. The ordinary union bound gives the claimed two-parameter assertion.

In the six-position case the other two quadratic and twelve quartic labels each cost, through $2/3\le\beta\le1$, at most
$$
 S_0+\log(8/7)/64+\log(7/6)/32+
 \log(3\min(\beta,.8)/2)/16+\max(0,\log(\beta/.8))/8 .
$$
The quartics already had all three nonconstant divided derivatives. Continue the sixth exceptional branch to $T^{1+\gamma}$ at cost $2\gamma/.24$ for $.24+3(1+\gamma)/4<1$. Exclude primes larger than $T^{2-a}$ at cost $2\log(1/(1-a))$, using the [normalized growing-class complementary estimate](../growing-five/ThirdDigit.md). The four triples $(\beta,\gamma,a)$ are $(.87,.00003,.0005)$, $(.8,.002,.05)$, $(.72,.01,.07)$ and $(0,.00035,.19)$. All calculations use strict rationally enclosed margins. The anti-concentration, sieve bounds and distribution arguments are written proofs. The exact identities and finite arithmetic replays have the indicated checks. [Rational ledger](check_lifted_budget.py) · [Replay output](lifted-budget.log)
