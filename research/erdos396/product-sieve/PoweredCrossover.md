# The large-power crossover for a complete row and a truncated window

Fix distinct nonnegative offsets $j,i_1,\ldots,i_w$ and any fixed progression of centers $N$. Write $B(N)=\binom{2N}{N}$, $W(N)=(N-j)\prod_i(N-i)$, and $d_\pm(b;u)$ for the lower and upper relative natural proportions in the progression satisfying
$$(N-j)^b\mid B(N),\qquad b\,v_p(W(N))\le v_p(B(N))\quad(p\le N^u).$$
Thus every prime of one designated row is required, including those above the cutoff on the rest of the window. Let $c_b$ be Ford–Konyagin's ordinary density of the one-row event $m^b\mid B(m)$.

* If $0<u_b=o(1)$, including the scale $u_b=\lambda/b$, then as $b\to\infty$
$$\boxed{\displaystyle d_\pm(b;u_b)\sim c_b\,\min\{1,(2bu_b)^{-w}\}.}$$
In particular after conditioning on the completely paid row, the additional $w$ truncated rows have limiting pass fraction $1$ below $\lambda=1/2$ and $(2\lambda)^{-w}$ above it. For fixed $b$ the notation uses upper and lower proportions separately; the argument does not require them to coincide.
* Write $s_w=1+2/(e^{.53/w}-1)$. If $u$ is **fixed** with $0<u<1/(2s_w)$, then
$$d_-(b;u)\asymp_{w,u,K}d_+(b;u)\asymp_{w,u,K}c_b b^{-w}.$$
Here $K$ denotes the chosen fixed progression modulus, which is independent of $b$. At nineteen rows $u=1/136$ is allowed. Each of the eighteen additional rows then costs order $1/b$ jointly in the sense of the exponent of $b$. The full incoming row remains required, and the other rows' primes above $N^{1/136}$ remain open. A fixed subprogression can retain all old finite valuations and carry data from Salofe's seed; the displayed proportions are relative to that subprogression.

The governing factor comes from sieving the $w$ affine shifts between the endpoint exponents $1/(2b)$ and $u$. The proof must carry this sieve through a population of probability $c_b$, exponentially small in $b\log b$. It uses factorial moments of failing source factors on an appropriate smooth truncation and two ordinary estimates for the exterior transition. The limits always take the height to infinity *before* $b$. The statements do not give a uniform rate along an arbitrary sequence of simultaneous heights and powers. [Weighted marked-smooth estimate and proof](MarkedSmoothSieve.md) · [Ford–Konyagin, Theorems 1 and 2](https://arxiv.org/abs/1909.03903) · [Earlier smooth lower bound](SmoothPoweredDensity.md)

## Successful sources in an exterior gap

Put $m=N-j\in(H,2H]$, $d_i=j-i$, $R=2b-A\sqrt{b\log b}$ and $y=H^{1/R}$. Given any fixed $D>w+3$, choose $A$ as in [the marked-smooth sieve](MarkedSmoothSieve.md). Outside a set of upper proportion $O(c_b b^{-D})$, every completely paid source has $P^+(m)\le y$. At primes $p>2j$ dividing $m$, carry cuts agree at $m$ and $N$. For all finitely many exceptions and at primes dividing two distinct rows, on every fixed progression the required finite-$b$ valuations are paid with relative density one. This follows by truncating the valuation of each fixed linear row and then using arbitrarily many free higher digits. We may therefore work with $m^b\mid B(m)$. [jdehorty, carry invariance](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean)

For $0<v<u$, let $G(v,u)$ mean that the exterior product has no prime divisor in $(H^v,H^u]$. The empty gap has indicator one. With fixed sieve level $H^\vartheta$, $0<\vartheta<1/2$, set $s=\vartheta/u$. Koukoulopoulos Theorem 19.1 supplies upper and lower weights at $s\ge s_w$. Their principal coefficients satisfy
$$.011V\le M_-\le M_+\le4.9V,\qquad M_\pm=(1+O_w(s^{-s/2}))V,\quad
V=\prod_{H^v<p\le H^u}(1-w/(p-1))\sim (v/u)^w.$$
The second estimate applies without pursuing its constant at a bounded $s$. The dimension bound holds with an absolute-in-$b$ constant depending only on $w$. Indeed the complete product between arbitrary two large endpoints is at most $(1+C_w/\log z_1)(\log z_2/\log z_1)^w$, by Mertens and the convergent $p^{-2}$ correction. Omitting primes from a subinterval makes the upper product condition easier. For the empty gap use $V=M_+=M_-=1$. The window height cutoff $H^u$ and the actual $N^u$ are interchangeable up to $o_H(1)$ exceptional proportion at each fixed $b,u<1$: their difference is contained in the primes up to a bounded multiple of $H^u$ above $H^u$, with vanishing harmonic mass, and summing endpoint errors costs $o(H)$.

Applying (1) of the marked-smooth note to the upper weight and upper-minus-lower gives the following bounds in that fixed progression, after normalizing by its size. The joint proportion for a completely paid source, $P^+(m)\le y$, and $G(v,u)$ is between
$$
c_b\{M_- - O(V b^{-D})\}+o_H(1)
\quad\text{and}\quad
c_b\{M_+ + O(V b^{-D})\}+o_H(1).
\tag{1}
$$
Using the difference is legitimate because it is pointwise nonnegative and its coefficient bound is at most two. Divide by two before using the lemma if needed. This avoids multiplying an alternating Bonferroni estimate by an unbounded-below signed weight. [Koukoulopoulos, Theorem 19.1](https://dms.umontreal.ca/~koukoulo/documents/publications/primes.pdf)

## Which exterior primes genuinely cost mass?

Take $B_b=b^{3/4}\log b$, $v_-=(2b+B_b)^{-1}$, $v_+=(2b-B_b)^{-1}$ and $v_0=1/(b(\log b)^2)$. For large $b$ these satisfy $v_0<v_-<v_+<2/b$. On the smooth-source population the upper ordinary proportions of the following two exceptions are each $o(c_b b^{-D})$ for any fixed $D$:

1. At some exterior site a prime $p\le H^{v_-}$ fails the $b$-fold demand.
2. At some exterior site a divisor $p>H^{v_+}$ *pays* the $b$-fold demand.

These bounds are for exceptional **incidences in the specified ranges**; in 2 only primes dividing that exterior row are considered. No conditioning on successful source carry marks is needed for these upper bounds.

For $p\le H^{v_0}$, the ordinary unconditioned exceptional proportion from 1 is $O_w(e^{-c/v_0})+o_H(1)$ by the explicit prime-power lift count in [the very-small-prime estimate](SmoothPoweredDensity.md#the-very-small-exterior-primes). This is $o(c_b b^{-D})$ by Ford–Konyagin Theorem 2. Fixed primes have the density-one property above. At $p>H^{v_0}$, squares at any site cost $o_H(1)$ in the ranges needed: for $p\le H^{2/b}$ sum $O(H/p^2+1)$; for larger $p$ the payment in 2 is already impossible. In fact if $p>H^{2/b}$, at most $\log_p(6H)<b$ powers can carry at any endpoint in this interval, for large $b,H$.

For $H^{v_0}<p\le H^{2/b}$, $p\mid m+d_i$ restricts $m$ to a single nonzero class modulo $p$. Among $y$-smooth $m$ its principal incidence mass integrated over a prime exponent interval $dt$ is $\rho(R)dt/t$ relative to ordinary integers, where $t=\log_Hp$. This follows from Harper Theorem 1 with $Q\le H^{2/b}$, as in the zero-mode calculation with no source marks. For finitely many test coordinates $s\ge3$ at this incidence, $st<1$, the fractional parts $\{N/p^s\}$ have product Haar law. Here only one exterior prime is selected and the proof is short. Split $m=UV$ using the canonical smooth prefix at $H^{1/2}$ as in [the two-block proof](MarkedSmoothSieve.md). A unit pair of residues modulo $p$ for the blocks has prescribed product. The mixed coefficient after that substitution is $p^2\sum_{s\ge3}a_s p^{-s}$; fixed added $j$ affects only the constant phase. Its size is comparable to $p^{2-s_0}$ for the smallest active $s_0$, hence tends to zero by a power at fixed $b$. Both block lengths in the residue pair grow by a power, and their product times the coefficient is $\asymp H/p^{s_0}$, growing by a power away from reciprocal boundaries. The reciprocal rational approximation and rectangular bilinear bound prove cancellation, uniformly on each trimmed band. The absolute rough prime sum is bounded. Restore boundaries after the height limit, using plain single-incidence counts. This works on the unrestricted smooth population; exceptions in a fixed congruence class may thus be bounded by the resulting ordinary count regardless of its residue.

For 1 in the remaining band use just positions $3\le s\le\lfloor2b+B_b/2\rfloor$. All lie below the physical endpoint with a strict gap when $t\le v_-$. The binomial number of cuts is less than $b$ with probability $O(\exp(-c B_b^2/b))$. For 2 use all $3\le s\le\lfloor1/t\rfloor$; even if both discarded positions carried, reaching $b$ needs an upper binomial tail of the same order when $t\ge v_+$. Levels above this range have zero cut on every trimmed band for large $H$. There are finitely many bands at each fixed $b$. Shell boundaries have zero limiting prime harmonic measure. Summation gives total loss at most
$$O_w\big(\rho(R)\log((2/b)/v_0)e^{-cB_b^2/b}\big)+o_H(1).$$
Since $B_b^2/b=\sqrt b(\log b)^2$ while $\log(\rho(R)/c_b)=O_A(\sqrt b(\log b)^{3/2})$, this is $o(c_b b^{-D})$. These comparisons retain full multiplicities in the tiny-prime band. They allow the middle interval to be treated as a gap for a lower estimate and as an unnecessary payment restriction for an upper estimate.

## Passing to the proportions

Except for the preceding losses, complete payment and $G(v_-,u)$ give success, whereas success implies $G(v_+,u)$. For the upper bound also remove successful sources outside the truncation, at cost $O(c_b b^{-D})$. Use (1) with the gap taken to be empty if $u\le v_\pm$. In a fixed progression the additive errors are multiplied by at most its fixed modulus before normalization, which leaves them negligible relative to $c_b b^{-w}$. A statement on dyadic intervals gives the same upper and lower natural bounds by summing successive dyadic intervals and discarding an initial interval of negligible relative size.

For fixed $u<1/(2s_w)$ choose $us_w<\vartheta<1/2$. Both main products are comparable to $b^{-w}$ by the explicit lower and upper sieve constants. When $u=u_b\to0$, take $\vartheta=1/4$, so $s\to\infty$ and both weights have main $(1+o_b(1))V$. For either $v=v_-$ or $v=v_+$,
$$\min(1,(v/u_b)^w)=(1+o_b(1))\min(1,(2bu_b)^{-w}),$$
including sequences crossing the transition. The additive losses are negligible even at the smallest comparison scale $\gg b^{-w}$. These inequalities prove both assertions. [Numerical checks of the binomial coupling, gap limits and rectangular bound](crossover_checks.py) · [Output](crossover_checks.log)
