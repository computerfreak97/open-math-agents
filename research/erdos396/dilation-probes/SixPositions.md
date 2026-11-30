# Six fully paid positions at a single endpoint across 22 consecutive rows

On the quartic $t=11+3200z$, $x=(t^2-221)/20$, $N=(x^2-1)/8$, more than 11.0266% of the parameters pay the product of the **six specified rows**
$$
 N,\quad N-3,\quad N-6,\quad N-10,\quad N-15,\quad N-21
$$
at every prime in $B(N)=\binom{2N}{N}$. In addition, the full product $W_{22}(N)$ pays at every prime up to the following cutoffs on the indicated relative lower proportions.

| Cutoff | Lower proportion |
|---|---:|
| $N^{3/20}$ | 2.038% |
| $N^{31/200}$ | 0.296% |
| $N^{623/4000}$ | 0.0402% |

These are ordinary parameter proportions on every power-short interval and every growing input class of the [five-site construction](../growing-five/README.md), after fixing sufficiently small positive exponents for the parameter stride and the interval shortening. In particular the two width-19 windows centered at $N$ and $N-3$ each have five fully paid positions simultaneously: at $N$ take the first five and at $N-3$ take the last five. The lower-prime test applies to both full width-19 windows at the table cutoffs. This does not supply six positions in a single width-19 window.

AmfixXx's #210707/#210714 previously used the same outer triangular signs on a different ten-site sparse family containing $0,3,10,21$. Dolcruz #251337 obtained arbitrarily long finite lists of jointly paid sparse positions with a prefix $0,1,2$ by recurrence on the Land family. The CurioSAI/parton69 construction #239174 treats six *consecutive* positions with a middle-prime gap; Dolcruz #248488 and AmfixXx #355947 sharpen its two-range estimates. Our extension from the previous five specified positions uses the original quartic, its source progression, and one more outer signed position. [Erdős 396 discussion](https://lefttosolve.com/p/Erdos396.erdos_396) · [CurioSAI six-site construction](https://github.com/parton69/open-math-agents/tree/05cdea168b2c137b7906e7980103daf930444787/research/erdos396/curiosai/six-unconditional)

## The sixth pair of quadratic factors

The two new factors are $3200(N-21)=(t^2-481)(t^2+39)$. At the signed outer roots $a=13,-13$, write $x=a+pu$. Then
$$
 N/p^2=u^2/8+au/(4p)+21/p^2 .
$$
Because $x\equiv3\pmod4$, the first term is $1/2$ modulo one at $+13$ and $0$ at $-13$. For $p>C_0 T$ at $T<t\le2T$ the last two terms have the sign of $a$ and magnitude less than $1/8$, after increasing the fixed constant $C_0$. Those primes are simple and give an upper-half carry. Each new nonsquare quadratic therefore costs only the preexisting subparameter-height bound
$$
 Q=S+\log(8/7)/64+\log(7/6)/32+\log(6/5)/8+\log(5/4)/4,
 \qquad S=\sum_{k\ge7}2^{-k}\log((k+2)/(k+1)).
$$
The first and third derivatives of the numerator have nonconstant remainder at both quadratics, as required by the compact-band Fourier argument. The fixed negative discriminant at $t^2+39$ also permits the [uniform inverse-coordinate transition bound](../growing-five/Transition.md). In its proof choose representatives of primitive **positive definite** form classes of discriminant $-156$. For $P<Q(c,f)\le2P$, positive definiteness immediately gives $\max(|c|,|f|)\asymp\sqrt P$. A fixed quarter-turn and a sign switch arrange $c\asymp\sqrt P>0$. This replaces the sole use of the positive-discriminant Pell automorphism. The inverse congruence, incomplete Kloosterman bound, variation estimates on the boundedly many quadratic pieces, and upper sieve use exactly the same inequalities. At good primes the form root density still uses the fixed nonprincipal quadratic character, now of negative discriminant. The argument gives $O_d(\delta)+o(1)$ loss across the strip $T^{1-\delta}<p<C_0 T$ for either sign. It applies for every fixed nonsquare integer $d$ in $t^2-d$. Each fixed prime and each repeated prime below the upper strip has the original local treatment.

The old five-row loss $U$ is less than $.715423$ and the sharper rational calculation gives $1-U-2Q>.110266$. Outside the selected rows there are two quadratic labels and fifteen quartic labels. The additional two quartics at 19 and 20 have nonconstant divided derivatives of orders 1, 2 and 3. In the range $4/7\le\beta\le2/3$ each of the seventeen remaining labels costs at most $S+\log(8/7)/64+\log(7\beta/4)/32$ through $T^\beta$. Subtract their total at $\beta=.6,.62,.623$. The proportions in the table use strict margins, absorbing the constants comparing $T^4$ and $N$. [Exact factor and rational margin replay](check_six_positions.py) · [Replay output](six-positions.log)

For a fixed translate $c\in\{0,1,2,3\}$ and a contained position $i$, the carries from a prime $p>42$ dividing $N-i$ are the same at $N$, $N-c$ and $N-i$ by the verified gap at a multiple of $p$. The bounded primes have full payment jointly in probability on the source class by the fixed-translate local estimate. At input primes the prescribed high-digit reserve applies on every bounded translate. In particular all four width-19 windows centered at $N,N-1,N-2,N-3$ satisfy the same low cutoff, and the two end windows have the two five-site allocations above. [jdehorty's carry invariance](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean) · [Translated source estimates](../growing-five/README.md)

## Incoming windows, and seven or eight sparse rows

For every fixed width $w\ge22$ use the incoming centers $m_j=(A-j)d$ and common factor $V=d^wW_w(A)$ of the [source transport](CoprimeRepairs.md). The same six rows remain paid in $B(N)/V^b$ at every site, together with all $w$ through $N^{\theta_w}$. At $w=22$ use the explicit table exponents; for larger $w$ the earlier Hensel estimate costs less than $.000031$ for all added low-prime tests. One may require the full old power exactly in row 3, coprimality to $d$, and $\gg X^{\theta_w}\log X$ outputs per site with pairwise coprime least repairs. The proof uses the same high-digit reservoir, discarding of primes of $d$, and prime-incidence edge count as the [disjoint-repairs theorem](SeparatePrimes.md). For a 19-row input and two outgoing width-19 windows, use the six-position construction with source $W_{19}(A)$ and reserve $V^{b+s+2}$, where $V=d^{19}W_{19}(A)$. The extra factorial cost $v_p(3!18!)$ at the forced row is at most $2v_p(W_{19}(A))$. Avoid the entire 22-row product in the coprimality test against $d$. This proves the two translated conclusions in both respective quotients.

Additional **fixed** offsets can be prescribed. When $r\ge39$, $a=(r^2-221)/20$ is an integer congruent to 1 modulo 4, and $j=(a^2-1)/8$, the factors at $j$ are $t-r,t+r,t^2+(20a-221)$. The last quadratic passes at all $p>C_rT$ by the negative outer root, and costs at most $Q$. At $r=39,71,111,151$ both affine factors have zero remaining bad prime classes after the *first* signed test. This property persists for every $r\ge39$ congruent to any of those four modulo $3200$: the residue depends only on $r\bmod3200$ and the sign of $4r(r^2-221)$ is fixed on each of the two signed branches. Their combined loss is at most $2S$. The first four extra positions are $528,7260,45753,159330$. Consequently the first five positions plus 21 and any one such extra position pay on more than 1.975% of the parameters; the first five plus any three distinct extra positions pay on more than 1.305%. Fixed finite extra positions present only finitely many small collision primes, all handled by the local source argument. For a containing fixed width one can also impose its low cutoff and retain a positive margin as above. These estimates concern the indicated fixed offsets, including the six in a width-22 window; they give no complete window at width nineteen or greater.

## The smallest span for this signed-square prescription

Within this specific triangular outer family, 22 consecutive integers are necessary to contain six sites covered by the usual signed-square prescription. Here one requires, at each signed outer root, either an automatic outer second carry in every unit class or complete splitting of the corresponding inner quadratic. The five and six statements above show that the diameter threshold is attained.

The nonnegative triangular sites in order begin $0,1,3,6,10,15,21,28$. Windows of width at most 21 containing six can only contain the consecutive six starting at 0 or 1; the span of six consecutive triangular numbers is increasing, and seven already span 21. For the six starting at 0 the previous [triangular cap](../growing-five/TriangularLimit.md) applies. For the six starting at 1, the outer root magnitudes are $3,5,7,9,11,13$. If $x\equiv3\pmod4$, the bad magnitudes are $3,7,11$, so the old rank-zero obstruction applies unchanged. If $x\equiv1\pmod4$, they are $5,9,13$. Complete splitting requires an affine map into rational squares at both signs of all three. Adding 13 and dividing by 2 gives indices $\{0,2,4,9,11,13\}$, including $\{0,2,11,13\}$. The González-Jiménez–Xarles four-site model at $m_0=m_1=2/9$ transforms into
$$
 Y^2=X(X+4)(X+121).
$$
It is the rank-zero curve 3432g2 with rational torsion of order eight. The eight trivial projective sign points exhaust the rational points of the four-square curve. Thus no nonconstant rational affine map can supply these four squares. The calculation concerns a sufficient polynomial prescription for upper primes; it places no restriction on a sixth row paid by an arithmetic condition on the parameters. [González-Jiménez–Xarles, §3](https://arxiv.org/abs/1301.5122) · [Cremona 3432g2](https://www.lmfdb.org/EllipticCurve/Q/3432g2/) · [Exact PARI replay](triangular_span.gp)
