# A fourth-power logarithmic cutoff on the actual Pell indices

Use the actual orbits and fixed primary packets of the [rational-phase theorem](RationalPhase.md). Set $L=\log R$, let $b=b(R)\ge1$ be integral, and write $V=L/b\to\infty$. For each fixed $\nu>0$, at least $R^{1-\nu}$ indices in every sufficiently large $[R,2R]$ pay $b$ copies of the full nineteen-row valuation at every prime through
$$
Y=c\,\frac{V^3}{(\log V)^K}\min\{L,V(\log V)^2\}.\tag{1}
$$
Here are the simultaneous scopes, with constants depending on the fixed orbits, packets, sieve exponents and $\nu$.

| Index population | $K$ | Additional properties on the same indices |
| --- | --- | --- |
| Andrews's four-row and Curio's two-lift progressions with independent row roots | 1 | The original fixed factor bounds persist. |
| All fifteen seed traces, or the eight-row Allison–Bremner progression | 2 | The five prescribed trace rows, or Bremner's two torsion factors, pay through $R^\theta$ for any fixed $\theta<1/2$. Their fixed primary caps and the protected seed data persist. |
| Maximal Fibonacci nine, $N_m=j+L_{2m}$, $7\le j\le11$ | 6 | All nine pay through $m^\theta$ for fixed $\theta<1/\beta_5$, with primary parts $\le N_m^\varepsilon$ for any preselected fixed $\varepsilon>0$. |

At fixed $b$ the cutoffs have order $(\log R)^4/(\log\log R)^K$. The index is logarithmic in the endpoint and the missing unrestricted divisibilities remain open. This extends the previous $cL^3(\log L)^4$ estimate. The new part transfers all local congruence patterns, including those involving three or four prime coordinates, using the [positive Boolean sieve weight](DyadicClauses.md). The rank argument for the five or nine positions remains Dolcruz's; the independent roots and original progressions are identified in the linked papers. [Dolcruz's Lucas construction](https://github.com/Dolcruz/open-math-agents/blob/4859f362401e6c650e97eff0817bd435236dbc1c/research/erdos396/power-families/Erdos396FibonacciWindow.md) · [Andrews and Curio orbits](../dilation-probes/OrderDivisors.md) · [Bremner orbit](../dilation-probes/BremnerOrbit.md)

## Selecting the rational phase at the larger cutoff

Take $U=\xi V$ and $z=\epsilon V$, with small fixed $\epsilon\ll\xi$. All logarithms $\log U,\log z,\log Y$ are comparable to $\log V$. Also $Y<z^5$ eventually. Use the preliminary period $A_0$, the dangerous root/prime classes $k\bmod d$, their log-depth threshold $\tau V$, and every possible post-freezing modulus $s\mid d$ from the preceding theorem. Require the fixed initial congruence to preserve the valuations and original carry slots at the finite primes, but do **not** encode the varying $b$ in this initial period. Those fixed bounded demands will be paid from their free upper digits. Thus the small rational-phase prime tuples always have fixed coefficients and fixed initial congruences.

There are $\gg U^2/(\log U)^K$ short reduced fractions $r/t$: on the independent-root orbits alone take $t$ prime $>z$ and arbitrary $r$ in a fixed appropriate residue, with $r<t$ and $r,t\asymp U$, giving $K=1$. One may absorb the fixed old progression in the base unit and Laurent polynomial here. On the rough-multiplier applications take $r,t$ prime, giving $K=2$, and on Fibonacci take the six nonproportional linear prime forms from the rational-phase proof. Excluding finitely many equality lines has negligible cost. As before $s=1$ cannot be a dangerous active modulus because the nonzero norm of $E^r\gamma^{-t}-1$ has log-height $O(U)<\tau V$.

Two elementary improvements sharpen the expected mass of the master list. Summing over all candidates and all nonempty subproducts $s$ of the unfrozen primary factors,
$$
\sum 1/s\ll \frac{Y}{z(\log V)^2},\qquad
\sum_{s\text{ with at least two coordinate primes}}1/s
   \ll \frac{Y}{z^2(\log V)^3}.\tag{2}
$$
For the first bound sum $1/P$ over possible $P\mid p\pm1$, $P>z$. At $P\le Y^{9/10}$ Brun–Titchmarsh counts $O(Y/(P\log Y))$ tested $p$; $\sum_{P>z}P^{-2}\ll1/(z\log z)$. For the second sum use two distinct such primes $P,Q$ and weight $1/(PQ)$, applying the same bound to modulus $PQ\le Y^{9/10}$. For larger moduli $d'=P$ or $PQ$ use $Y/d'+1$ and $\sum_{d'>Y^{9/10}}1/d'^2\ll Y^{-9/10}$ (each integer occurs with bounded multiplicity in these lists). The harmless $\sum_{d'\le Y+1}1/d'$ is logarithmic. Since $Y\ge cV^4/(\log V)^K$, these tails are smaller than (2). The number of whole-primary subproducts of each actual residual order is bounded because $z^5>Y+1$. All counts in (2) may ignore the deep-root restriction.

As in the previous theorem, a projected class is possible only if $r-kt=0\bmod g$, $g=d/s$; at most $O(1+U^2/g)$ short reduced fractions qualify. Combine (2) with the deep small-reduction estimate $\sum 1/d\ll Y^{1/3}/V^{2/3}$ to get the expected total mass
$$
\mathbb E\mu_{\rm list}\ll
(\log V)^K\left(\frac{Y^{1/3}}{V^{2/3}}+
      \frac{Y}{U^2 z(\log V)^2}\right)
\le o(B_*)+O(c)B_*,
\qquad B_*=\min\{L/(\log V)^2,V\}.\tag{3}
$$
The implied coefficient of the final $c$ is fixed after $\epsilon,\xi$ are chosen. The first term is $O(V^{2/3}(\log V)^{O(1)})$. For any one special prime $P$ equal to $t$, $r$ if needed, or one of the four normalized Fibonacci forms, impose its exact linear equation as well. The simultaneous fraction count is $O(1+U/g)$ per possible $P\mid s$, exactly as in the previous theorem. Its expected load from **all supports of size at least two** is therefore
$$
\ll(\log V)^K\left(U^{-1}\sum 1/d+
       Y/(U^2 z^2(\log V)^3)\right)=o(1).
$$
Here each $s$ has boundedly many possible $P$ and $\gcd(P,g)=1$. For $K=1$ only the denominator $t$ is special. Individual single-coordinate loads are $\ll\xi$ for every fraction, from the log-height bound on $(E^r\gamma^{-t})^{P^j}-1$ with $j\le4$. Select a fraction realizing (3) up to a fixed factor with every special multisupport load below a fixed small $\delta_0$.

Freeze at $r/t$ every coordinate where the sum of all incident master masses on two **or more** coordinates exceeds $\delta_0$. There are $O(\mu_{\rm list}/\delta_0)$ of them. The new log modulus is $O(\epsilon V)+O(\mu_{\rm list}\log Y)=O(\epsilon L)+o(L)$. No special coordinate is frozen. Every actual residual exclusion after this operation occurs on the master list at its new support. Consequently the total sum of actual masses is $\ll\mu_{\rm list}$, all individual unary loads are $\ll\xi$ and all other incident loads are $\le\delta_0$. Add every remaining prime coordinate through $Y+1$ where a rough quotient must avoid zero. This costs another $O(1)$ total mass and $o(1)$ on each coordinate since $z\asymp V$ and $Y\le V^5$. There is no rough-quotient zero at the frozen coordinates by the choice of the special primes. Set $\mu=1+$ the resulting total sum and denote the final free interval length by $T$.

## The same positive weight through the large-prime sieve and digit tests

Choose $\xi,\delta_0$ small enough for the local lemma in the [dyadic-clauses estimate](DyadicClauses.md), with support size at most four. Its weight $f$ has independent mean $D\ge e^{-C_0\mu}$ and vanishes at every unwanted true coloring. In its polynomial approximation use expected error
$$\zeta=e^{-C_1\mu}(2L)^{-K_1}$$
for fixed sufficiently large $C_1,K_1$. The proof there gives an absolute error $\exp(O((\mu+\log L)(\log Y)^2))$ per progression. Choose $c$ in (1) sufficiently small after these constants: by (3) this error is $\le R^\delta$ for any prespecified small fixed $\delta>0$. The $\log L$ term contributes $o(L)$ in the exponent as $\log Y=O(\log L)$. All estimates apply equally if all patterns touching any fixed bounded number of designated coordinates are removed. The resulting independent mean $D'$ obeys $D'\le C_2D$: in the rounded independent event space, the sum of the local-lemma parameters $2\Pr(e)$ on removed events is $O(1)$ by the incident load bounds. Its conditional local lemma therefore bounds the cost of restoring them by a fixed factor. The relaxed positive weight $f'$ is pointwise at least $f$ by using exactly the same dyadic bits and the same original grid.

For roughness restrict the ordinary parameter by the one or five normalized linear forms only at primes $>Y+1$ not already frozen. Their moduli are coprime to every weight coordinate. Thus at squarefree sieve modulus $d$ formula (1) of the weight lemma supplies the **same** multiplicative main $TD h^{\omega(d)}/d$, $h=1$ or $5$, with the analogous absolute and relative errors on each of the at most $h^{\omega(d)}$ residues. The dimension-$h$ lower sieve with level $R^\lambda$, $\beta_h\theta<\lambda<1$, gives a retained weight $\gg T D V_h$, where $V_h$ denotes its own Euler product and is $\gg L^{-h}$. Its upper sieve has the matching $O(T D V_h)$ scale. Summing all remainder terms uses at most $R^\lambda L^{O(1)}$ for the absolute parts and $L^{O(1)}$ for their reciprocal-divisor versions. Choose $K_1$ large and the modulus constant $\epsilon$ and error exponent $\delta$ small compared with $1-\lambda$. In the case without roughness take $V_h=1$ and omit this sieve.

For slowly rising $V$, digit failures must be estimated **inside** the weighted sifted population. On the class for a particular actual active root mod residual order $s$, use only $J=\lfloor\kappa_0 L/\log p\rfloor$ independent upper digit levels, for a small fixed $\kappa_0>0$ relative to $1-\lambda$. For a simple root this is the local isometry already proved. All considered orbits here have simple outside roots; the protected finite seed primes have their fixed regular isometries. A surviving outside hit has root valuation $e$ or period depth $h_p$ with logarithmic cost $\le\tau V$. The additional index-step depth away from the protected fixed primes costs only $O(\log Y)$, as each coordinate was frozen solely up to its maximum power through $Y+1$. Choose $\tau$ sufficiently small relative to $\kappa_0$. Except on a fraction
$$\Delta_p\ll e^{-c_3J}+p^{-\lfloor c_4J/b\rfloor}$$
of the $p^J$ digit residues, at least a fixed positive fraction of the digits carry and the whole demand $be$ is paid. In the small-period case the second error bounds extra zero digits above its initial depth, as in the [original local proof](CubicCutoff.md). On an active residue at a prime failing the deep norm test the whole class was removed. At a remaining class the min-depth condition holds whenever it is needed: if $h_p$ is large, no large $e$ is possible on that class. At each fixed protected prime the valuation is bounded, $b=o(L)$, and the digit error is exponentially small in $L$. The choice of small constants may be made in the order $\lambda,\nu,\kappa_0,\tau,\xi,\epsilon,\delta_0,c$, with the weight approximation constants fixed before $c$.

For each bad digit residue relax the weight by removing all patterns incident to primes of $s$ or to $p$ (at most five coordinate primes). Its remaining variables have modulus coprime to $s p^J$. On this specified class the upper dimension-$h$ sieve therefore bounds the weighted count by
$$O\left(\frac{T}{s p^J}D V_h\right)$$
plus the relative error from $\zeta$ at that scale and the summed absolute sieve errors. The large roughness primes are coprime to $s p^J$, as $p\le Y$ and $s\mid p\pm1\le Y+1$. For the protected finite primes any fixed class splitting is absorbed in the constants. Summing the main terms over the bad digit residues and all candidate primes and roots costs $O(T D V_h\sum_{p\le Y}\Delta_p)=o(T D V_h)$ because $Y=V^{O(1)}$, $J\gg L/\log V$, and $p^{-\lfloor c_4J/b\rfloor}\le p\, e^{-c_5 V}$. The sum of all reciprocal-modulus relative errors costs at most a polynomial in $Y,L$ times $T\zeta$ and is negligible with large $K_1,C_1$. There are at most $Y^{O(1)}R^{\kappa_0}$ actual digit classes for their absolute errors. Summing also over the roughness moduli costs $\le R^{\lambda+\kappa_0+\delta+o(1)}$, below $T D V_h$ on arranging the strict margins above. This conditional bound is why $V$ need only tend to infinity, even when the large roughness sieve has density much smaller than $e^{-c_5V}$.

The retained positive weight is bounded by the number of genuinely qualifying indices. With $\epsilon$ sufficiently small it exceeds $R^{1-\nu}$. All nine or five structural rank and primary assertions now follow from the corresponding rough quotients at these same indices. The proof is analytic; the attached finite congruence/rounding checks do not formalize the analytic inputs.
