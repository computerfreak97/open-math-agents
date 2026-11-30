# Recovering missing polynomial digit levels at a quadratic factor

Let a fixed integral polynomial $P$ with fixed denominator $D$ define an endpoint $P(t)/D$, integral on its prescribed class. At a simple moving prime $p\mid G(t)$, let the fixed irreducible quadratic $G$ divide one of the rows after clearing $D$. For $h\ge2$ write $L_h=P^{(h)}/h!$. At a shell $p\asymp T^\beta$, $0<\beta<1$, a level $P(t)/(D p^{h+1})$ already has the earlier rational Weyl test for $\beta<h/(h+1)$, or the algebraic leading-coefficient test when $L_h$ is nonconstant modulo $G$. Suppose instead that $L_h\equiv c\bmod G$ for a nonzero constant $c$, and let $b$ be the slope of the linear remainder $L_{h-1}\bmod G$ in the same variable. If
$$
 h c\ne b ,
$$
this level still supplies a jointly independent upper-half cut on compact shells $h/(h+1)<\beta<1$. The input stride may be a sufficiently small fixed power of $T$, and the original parameter interval power-short in $T$. The criterion is invariant under a fixed rational affine coordinate change: both compared quantities acquire the same factor. It concerns one simple moving prime; bounded primes, repeated primes and near-height transition strips have their own estimates.

Clear a fixed coordinate change to reduce the factor to $r^2-d$, with $d$ a fixed nonsquare of either sign. Modulo $(r^2-d)^2$ write
$$
 L_{h-1}(r)=a+b r+(e+f r)(r^2-d).
$$
Higher powers are suppressed in this identity. Differentiate and reduce modulo $r^2-d$. Since $L'_{h-1}=h L_h$, the constant-remainder assumption gives $e=0$ and $2d f=h c-b\ne0$. All fixed rational denominators can be cleared; fixed bad primes are omitted.

Fix a Fourier mode with highest nonzero frequency $s_h$ at this level. At $0\le r<p$, $r^2=d+p v$, write $t=r+p z$ on its fixed class modulo $D$ and source progression; differences of successive $z$ are $D A$ with $A\le T^\epsilon$. Terms of degree above $h$ in $z$ are constant modulo one on this class. The degree-$h$ term from the top level has variable fractional part $s_h c z^h/(D p)$; all the lower levels give only periodic terms there. This variable part is $o(1)$ uniformly since $|z|\ll T/p$ and $\beta>h/(h+1)$ with slack. After dropping it the highest possible polynomial degree is $h-1$. Before substituting $z=z_0+DAu$, the coefficient at this degree is
$$
 \frac{s_h L_{h-1}(r)}{D p^2}+\frac{s_{h-1} L_{h-1}(r)}{D p},
$$
up to terms periodic modulo $D$. Using the displayed quadratic expansion, its varying residue in the index $u$ is a fixed-denominator multiple of
$$
 (D A)^{h-1}(s_h f r v + s_{h-1} b r)/p
$$
up to $O((D A)^{h-1}/p)$ and fixed rational denominator effects. More precisely multiply the actual leading coefficient by one fixed nonzero integer to clear all such denominators; any rational approximation required for it gives one for this multiple. The constants involving $a/p$ are in this error. If $R=r+p k$ is the lift modulo $p^2$, $r v\equiv-2d k\pmod p$. The mixed normalized root coefficient on $R/p^2$ is therefore nonzero. The replacement of $k/p$ by $R/p^2$ also lies within the stated error.

For a compact band the index interval length $U\asymp H/(DAp)$ grows by a power. At degree $m=h-1\ge2$ apply Dirichlet approximation to the actual leading coefficient with denominator at most $U^{m-\eta}$. If all possible denominators exceed $U^\eta$, the usual Weyl inequality gives a fixed power saving. The bad case gives some $1\le q\le U^\eta$ for which the distance of the mixed root phase (including this $q$ and the fixed clearing multiplier) to an integer is $O(U^{-m+\eta}+q(DA)^{h-1}/p)$. The [uniform projected-arc bound](HenselTower.md) summed over these $q$ gives $o(P_0/\log P_0)$ prime/root exceptions at $p\asymp P_0$. Indeed $U$ is between two fixed powers of $P_0$ on the band, and $\eta,\epsilon$ can be taken sufficiently small compared with the exponent saving and the band slack. The same estimate with $m=1$ uses the geometric sum directly. Intervals at the shell boundaries are trimmed as in the previous argument. In a joint Fourier mode any lower levels of degree at most $h-2$ do not affect this coefficient. When a higher level is already available by the earlier nonconstant or rational-coefficient test, retain that highest-level proof. This justifies simultaneous independent cuts, including all the newly admitted levels satisfying the criterion. [Original shell estimates](../nested-seven/README.md) · [Exact quartic expansion at $h=2$](LiftedDigit.lean)

## Width nineteen on the octic

Apply the criterion to $P(z)=((z^2-133)^2-1232)^2+71\cdot4096$, $D=98304$. It supplies 12 additional quadratic labels at $h=2$, ten at $h=4$ and ten at $h=6$. No existing level is recounted. On $z\equiv69\pmod D$ more than **94.425%** of the original fixed-class parameters pay the full 19-row product through parameter height (also through $T(\log T)^a$ for fixed $a<1$ by the original transition estimate). On $z\equiv123\pmod D$ the lower proportion exceeds **94.339%**. The seven positions $3,4,5,8,10,15,18$ retain their upper-prime guarantees above $C N^{1/4}$. On growing input progressions in power-short intervals the all-row cutoff here is $N^{1/8-\tau}$ for any fixed $\tau>0$; near-height transitions on every residual octic have not been used.

The same source class at $v=77883$ gives **complete row 10**, all nineteen lower ranges $N^{1/8-\tau}$ and the seven upper ranges, together on a lower proportion exceeding **4.70%** of each admissible power-short input interval. For row 10 itself keep all the lower levels through $CT$ using the uniform inverse-coordinate transition on its four quadratics. On the two shifted quadratics $(z\pm2)^2-129$, the [summed spectral transition](../growing-five/SpectralAverage.md) bounds the next range $CT<p\le T^{1+\gamma}$ at total cost $4\gamma/k_a(1+\gamma)$, $k_a(\beta)=(1/2-(7/64)\beta)/(1-14/64)$. Both are fixed affine translations of real quadratics. At $\gamma=1/128$ add the [existing cofactor integral](../growing-seven/Cofactors.md) on its full remaining range. The centered factors pay beyond $CT$ by the original exact sign calculations. The resulting lower fraction is $.0470108\ldots$. The elementary, nonspectral near-height estimate at $\gamma=1/250$ alone gives the weaker positive lower fraction $.0025019\ldots$. On a fixed class the first four quadratic transitions and all other factors through $CT$ have the original fixed-class treatment; the earlier fixed-class large-prime ledger at $\gamma=1/160$ already gives $.0401458\ldots$ with every row through parameter height. Dolcruz's cofactor switch, AmfixXx's twisted quadratic weights and the earlier septuple calculations are used unchanged. [Prior octic proof and attributions](../growing-seven/README.md) · [Exact finite coefficient and cost replay](check_hermite_levels.py) · [Output](hermite-levels.log)

## Narrower prime ranges and further complete triangular sites

The signed triangular case has both real and imaginary quadratic factors. The preceding criterion at $h=2$ gives the same loss $Q_*<.047868$ from [the pentagonal application](QuadraticThirdCut.md) for either sign. On the [triangular quartic](SixPositions.md), the six specified sites in the 22-window are now completely paid on more than **38.528%** of each growing parameter class. All 22 positions simultaneously pay through $N^{1/5}$ on more than **4.57%**, or through $N^{817/4000}$ on more than **0.103%**. The common-divisor and disjoint-repair conclusions there persist at the new cutoffs.

Adding the signed outer roots of magnitude $17,21,25,29$ successively gives the following joint full-payment proportions, each after source absorption in the original row 3.

| Complete positions | Lower proportion |
|---|---:|
| $0,3,6,10,15,21,36$ | 28.95% |
| Those seven and 55 | 19.38% |
| Those eight and 78 | 9.80% |
| Those nine and 105 | 0.234% |

Each newly included site $j=(a^2-1)/8$ has two irreducible inner quadratics. Since $a\equiv1\pmod4$ both high outer signs pay. Each added site costs at most $2Q_*$, including its near-height transitions by the positive- and negative-discriminant form estimates. The ten listed sites include two interleaved positions, 6 and 15, beyond the overlapping signed sites of AmfixXx's earlier ten-site construction; Dolcruz already supplied arbitrarily many sparse positions by a different recurrence. These are explicit offsets and uniform relative estimates on this source family. The rank-zero obstruction for six inside a width-19 triangular window is unaffected. [Earlier six-position comparison](SixPositions.md)
