# Relative frequency of a macroscopic paid divisor at further sites

Use the [two complete powered rows](LargePowerDensity.md), with $b$ the common required power and ordinary height tending to infinity before $b$. For distinct exterior positions put $Y_i=2b\log D_i/\log N$, where $D_i$ is the product of the primary factors of $N-i$ whose entire $b$-fold demand is paid. As in the [conditional mass law](PaidMassLaw.md), take upper and lower proportions or arbitrary subsequential height-limit measures on the fixed progression.

Let $\overline F(z)=e^{-\gamma}\int_z^\infty\rho(u)du$ and let $\xi=\xi(z)>0$ solve $e^\xi=1+z\xi$ for $z>1$. For any fixed number of growing thresholds $z_i\to\infty$ satisfying $\sum_i z_i\le (1/8-\eta)b$ for some fixed $\eta>0$,
$$
\Pr(Y_i\ge z_i\ \hbox{for all }i\mid\hbox{two complete powers})
\sim \prod_i \left[\overline F(z_i)
\exp\!\left(\frac{(\xi(z_i)-1)e^{\xi(z_i)}+1}{4b}\right)\right].
\tag{1}
$$
Formula (1) gives the relative ordinary frequency of several paid divisors $D_i\ge N^{\alpha_i}$ whenever the positive, fixed $\alpha_i$ sum to less than $1/16$ (put $z_i=2b\alpha_i$). To get the unconditioned joint frequency multiply by $c_b^2(1+o(1))$. The preceding [stopped-selection result](ThirdRowMass.md) only determined two terms of its logarithm. For $z(\log z)^2/b\to\tau<\infty$, the relative factor compared to the unmodified Dickman tail tends to $e^{\tau/4}$. Conditional on all the displayed threshold events, the overshoots $\xi(z_i)(Y_i-z_i)$ converge jointly to independent mean-one exponentials.

The restriction concerns the *sum* of prescribed extra paid fractions across the window. A complete third row would have $Y_i\sim2b$ and is beyond this range. The hard Dickman saddle is classical. The argument below compares it with the soft carry threshold in the marked Ford–Konyagin model and transfers the resulting rare event under the two-row arithmetic conditioning. [Hildebrand–Tenenbaum, Dickman estimates](https://www.numdam.org/item/JTNB_1993__5_2_411_0.pdf) · [Ford–Konyagin](https://arxiv.org/abs/1909.03903) · [The arithmetic two-anchor input and prior sources](LargePowerDensity.md)

## The waiting-time perturbation at the Dickman saddle

Write $U=2b/(T_b+1)$ with $T_b$ the number of fair trials to the $b$th success. The independent soft jump process at one site has measure $q(u)du/u=\Pr(U\ge u)du/u$, supported on $(0,2)$. Its sum has cumulant function $K_b(s)=\mathbb E H(sU)$, where $H(s)=\int_0^1(e^{su}-1)du/u$ is that of the ordinary Dickman sum. For $s=\xi(z)$, $z\to\infty$, $z=O(b)$, we claim
$$
 K_b(s)-H(s)=\frac{(s-1)e^s+1}{4b}+o(1),\qquad
 K_b'(s)=z+O(zs^2/b),\quad K_b''(s)\sim z,\quad K_b'''(s)=O(z).
\tag{2}
$$
In fact, writing $V=U-1$, the [jump moment calculation](PaidMassLaw.md) gives $\mathbb E V=O(b^{-2})$, $\mathbb E V^2=1/(2b)+O(b^{-2})$. The sum of the $b$ geometrically distributed waiting times gives $\Pr(|V|>d)\le C e^{-c b d^2}$ for $0<d<1$; for example, use the exponential moment of one waiting time on a fixed neighborhood of zero and the reciprocal formula for $U$. We have $s=O(\log b)$ and $\mathbb E |V|^j e^{2s|V|}=O_j(b^{-j/2})$ for fixed $j\ge1$ by integration of that bound. Also $H^{(j)}(s)\sim e^s/s\sim z$ for $j\ge1$ fixed. This follows from $H^{(j)}(s)=\int_0^1u^{j-1}e^{su}du$. In Taylor's formula at $s$, the $j$th derivative at $s(1+\theta V)$ is $O_j(z e^{s|V|})$ whenever $|V|\le1/2$; the complementary event is exponentially negligible even after multiplying by $e^{2s}$. Thus the remainder after the quadratic term is $O(zs^3 b^{-3/2})=o(1)$. Since $s^2H''(s)=(s-1)e^s+1$, the first claim follows. The same expansion for $U H'(sU)$ and $U^2 H''(sU)$ proves the next two; a direct bound on $U^3H'''(sU)$ gives the last.

Under exponential tilting by $s$ the soft sum $S$ has characteristic function $\phi(t)=\exp(K_b(s+it)-K_b(s))$. The cumulative tail equals
$$
 e^{K_b(s)-s z}\,\frac1{2\pi}\int_{\mathbb R}
       \frac{e^{-itz}\phi(t)}{s+it}\,dt
 \ \sim\ \frac{e^{K_b(s)-sz}}{s\sqrt{2\pi z}}.
\tag{3}
$$
Here are the local-frequency details. On $I=[1-2/s,1-1/s]$ we have $q\ge1/2$ eventually by the concentration of $U$; $e^{su}/u\gg e^s$ there. For $|t|\le1$ the real loss in the characteristic exponent on $I$ is at least $cz t^2$. For $|t|\ge1$ it is at least $cz\min(t^2/s^2,1)$, by averaging $1-\cos(tu)$ over the interval: the absolute average of the complex exponential is $|\sin(t/(2s))/(t/(2s))|$. A disjoint interval $(0,1/2)$ has $q\ge1/2$ and supplies another loss $\ge \tfrac12\log(1+|t|)-O(1)$, by integrating $(1-\cos(tu))/u$. The integrand in (3) is therefore absolutely integrable. The tilted sum has no atoms: restrict its Poisson measure to $[\epsilon,1/2]$, where conditional on at least one jump the sum has an absolutely continuous component, then let $\epsilon\downarrow0$. Fourier inversion of the integrable tail kernel (or first smoothing it) gives the equality in (3).

For $t=v/\sqrt z$ the centered characteristic function tends to $e^{-v^2/2}$ for fixed $v$. The shift $K_b'(s)-z=O(zs^2/b)=o(\sqrt z)$, the variance is asymptotic to $z$, and the Taylor remainder in the exponent is at most $|t|^3K_b'''(s)/6$. Gaussian domination holds up to $|t|=1$. From $1$ to $s$ the suppression $e^{-cz/s^2}$ suffices, and beyond $s$ the suppression $e^{-cz}(1+|t|)^{-1/2}$ is integrable with the kernel. This proves (3). For the hard sum the same proof takes $q=1$ on $(0,1)$, $K=H$, $H'(s)=z$. Dividing the two estimates and using (2) yields the single-site factor in (1) for the independent soft model. This proof also evaluates the tail at $z+h$ with the *same* tilt $s$ when $h=O(1/s)$: its prefactor is unchanged and the ratio is $e^{-s h}(1+o(1))$. In particular the necessary absolute shifts $o(1/\log b)$ below preserve relative probabilities. The hard and soft tails both have log probability $-(1+o(1))z\log z$.

## Relative probability transfer up to the tagged exponent budget

Let $\epsilon=b^{-4}$, take the visible jumps $\epsilon\le x\le2$, $x=2b\log_Hp$, and choose a small constant $d>0$. Separate the jumps into low $x\le1+d$ and high $x>1+d$. The aggregate model intensities over the fixed list of sites satisfy
$$ M_0=O(\log b),\qquad M_1\ll e^{-c_d b}.$$
For the second bound use $\Pr(U>1+d)\le C e^{-c_d b}$. For every measurable nonnegative factorial integrand of $j$ low and $l$ high visible jumps (keeping site labels), the conditional arithmetic expectation after the height limit differs from the independent factorial measure by a *relative* $O(e^{-c_\delta b\log b})$, as long as
$$
 \frac{(1+d)j+2l}{2b}+4\delta+O(1/b)<\frac1{16}.
\tag{4}
$$
Here $\delta>0$ is the fixed budget per anchor from the [visibility proof](PaidMassLaw.md#visibility-and-the-growing-tail). This bound is uniform over the input integrands and degrees under (4): the pointwise relative errors in the two source envelopes multiply the same positive exterior factorial integrals. Only the limiting measures are compared. At each fixed $b$ there are finitely many degrees and finite exponent partitions can approximate the comparison as closely as needed before taking the height limit.

Pick $J=\lfloor(1/8-\eta/2)b\rfloor$ and $L=\lceil C_d\log b\rceil$. Choose $d,\delta$ sufficiently small that (4) holds for all $j\le J$, $l\le L$ at large $b$. Take $C_d$ large enough after fixing $d$. A probability error bounded by
$$
 E_b\ll e^{2M_1}(2M_0)^J/J! + e^{2M_0}(2M_1)^L/L!
\tag{5}
$$
is negligible relative to the desired tail. The first term is at most $\exp(-(1/8-\eta/2+o(1))b\log b)$, and the second has arbitrarily large constant in its negative $b\log b$ exponent. The model joint tail at the requested thresholds is at least $\exp(-(1/8-\eta+o(1))b\log b)$ by (3), since $z_i\le b$.

We give the relative comparison for any event $A$ of the labeled visible configuration, specifically the event that the visible masses exceed the thresholds. Sum over selections of exactly $j<J$ low and $l<L$ high atoms, requiring that the selected configuration belong to $A$ and that there are zero further atoms of each type. Include the unordered factorial divisors $j!l!$. Configurations with at least $J$ or $L$ atoms are bounded by the corresponding binomial moments, within (5). In the no-further-atom requirements use consecutive Bonferroni orders $J-j$ and $J-j-1$ for the first type, $L-l$ and $L-l-1$ for the second. For either type the consecutive partial sums bracket the indicator; the even-order (upper) sum is nonnegative. The product can be sandwiched above by the two upper sums and below by their product minus each difference times the opposing upper sum. The difference at an individual type is its last binomial term. On integrating these last terms and summing the selected sizes, even discarding $1_A$, the first contributes at most $(2M_0)^J e^{2M_1}/J!$ and the second at most $(2M_1)^L e^{2M_0}/L!$, up to absolute constants. This uses $\sum_{j=0}^J1/(j!(J-j)!)=2^J/J!$. The same bounds apply to the arithmetic factorial integrals by (4).

Crucially, *retain* $1_A$ in the source-comparison errors of the signed terms. Under the model, the extra factorial integrals after selecting the $j,l$ atoms have total absolute coefficient at most $e^{M_0+M_1}$. If $I_{j,l}(A)$ denotes the unordered integral for the selected configuration alone, then $\sum_{j,l} I_{j,l}(A)=e^{M_0+M_1}\Pr_{\rm model}(A)$ by the Poisson configuration probabilities. Therefore the absolute contribution of the errors in (4) is at most
$$ O\!\left(e^{-c_\delta b\log b+2(M_0+M_1)}\Pr_{\rm model}(A)\right).$$
Bounding these errors by the probability of the whole space would lose the stated range. In combination with (5), the argument gives upper and lower relative comparison on every visible event whose model probability dominates $E_b$.

It remains to account for unobserved jumps below $\epsilon$. Their per-site soft mass $S_{<\epsilon}$ satisfies $\mathbb E\exp(S_{<\epsilon}/\epsilon)\le\exp(\int_0^1(e^u-1)du/u)$. Its $r$th moment is consequently at most $C r!\epsilon^r$. Expanding the nonnegative $r$th raw moment of the arithmetic small mass into distinct-root factorial integrals gives at most twice this bound for $r=b$ and large $b$: each term costs at most $r\epsilon/(2b)$ and the anchor budget still fits. At fixed $b,r$ first exclude an arbitrarily small positive exponent interval and then restore it. Tiny mass tends to zero in conditional first moment in this inner limit, and the full scaled row mass is bounded by $2b+o_H(1)$, so the same restoration is valid in its fixed $r$th moment. Repeated primary factors have vanishing normalized mass at fixed $b$. With $h=(\log b)^{-2}$ the chance that any omitted mass exceeds $h$ is $\ll_w b!(\epsilon/h)^b=\exp(-(3+o(1))b\log b)$. This applies also in the model.

Sandwich the complete arithmetic tail between visible tails at $z_i$ and $z_i-h$, allowing the preceding error; sandwich those visible model tails between full model tails using the same estimate. The model shift check after (3) makes all their ratios tend to one. Equations (3)–(5) establish (1), and applying the same calculation with $h_i=v_i/\xi(z_i)$ gives the joint overshoots for fixed nonnegative $v_i$. The order of limits also allows replacement of $\log H$ by $\log N$ with the same arbitrarily small shifts.

[Finite saddle and two-color inversion replay](macroscopic_check.py) · [Output](macroscopic_check.log)

The [complementary divisor splits](ComplementarySplits.md) subsequently raise the total exponent for marked primes to $1/4$, extend the relative large-deviation law to that total fraction and give first-power payment throughout the nineteen-row window up to $N^{1/4}$ alongside two complete prescribed powers.
