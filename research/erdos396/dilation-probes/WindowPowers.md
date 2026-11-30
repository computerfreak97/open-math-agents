# Several copies of all nineteen row valuations on an octic

Set $D=98304$, $P(z)=((z^2-133)^2-1232)^2+71\cdot4096$ and $N=P(z)/D$. Write $W=\prod_{j=0}^{18}(N-j)$, $B=\binom{2N}N$. The table gives simultaneous thresholds for $v_p(B)\ge b\,v_p(W)$ at **every** $p\le N^a$, on the original class $z\equiv69\bmod D$. Lower proportions are in the polynomial parameter $z\asymp T$. The seven individual positions $3,4,5,8,10,15,18$ retain their known first-power guarantees above $C N^{1/4}$.

| Demanded copies $b$ | Exponent $a$ | Lower parameter proportion |
|---:|---:|---:|
| 1 | 1/8 | 94.425% |
| 2 | 1/8 | 49.472% |
| 2 | 0.12375 | 51.561% |
| 3 | 0.10 | 32.283% |
| 4 | 0.075 | 60.109% |
| 5 | 0.0625 | 66.616% |
| 6 | 0.0625 | 5.669% |

For the growing source progressions and power-short intervals of the octic construction, take $a<1/8$ in the end rows that use that endpoint, with any fixed exponent slack. The other table entries apply unchanged, by choosing the input exponent sufficiently small relative to the strict margin and the fixed number of copies. In each instance the absorbed source divisibility may be imposed as in the original construction. The [source-valuation estimate](../growing-seven/README.md) handles a fixed multiplier of its required valuations by decreasing the permissible stride exponent.

On the separate class $z\equiv123\bmod D$ in that construction, the **entire row 10** and the other six upper ranges can be included with the following stronger low-prime requirements.

| Copies of the complete nineteen-position demand | Common cutoff | Lower parameter proportion |
|---:|---:|---:|
| 2 | $N^{3/32}$ | 0.217% |
| 3 | $N^{11/160}$ | 4.990% |
| 4 | $N^{1/16}$ | 0.618% |

## Single-prime valuation distribution

The nineteen octic fibers have 37 distinct rational irreducible labels. On any one of the 33 nonlinear labels and away from the finitudes of exceptional or double roots, let $p\asymp T^\beta$ with $0<\beta<1$ off shell endpoints. Conditional on a root $z=r\bmod p$, the valuation of $B$ converges in law to

$$\operatorname{Binomial}\!\left(\lfloor8/\beta\rfloor-1,\,1/2\right)$$

for all but $o(P_0/\log P_0)$ prime/root pairs in each dyad $p\asymp P_0$. For degree four and eight labels all the original reduced Taylor coefficients below order eight are nonrational. At every quadratic label all orders $1\le h\le7$ satisfy the [quadratic derivative criterion](QuadraticDigitCriterion.md); all original Taylor coefficients at these roots are nonzero. Thus the rational, algebraic and lifted tests together give every upper position up to $p^{\lfloor8/\beta\rfloor}$. Kummer's contribution at $p$ itself is zero since $N\equiv j\bmod p$ with $j\le18$. The normalized residues at all remaining positions are jointly uniform, so counting the upper half in every tested coordinate gives exactly the stated binomial law. Coefficients at unramified irreducible factors have harmonic root mean one. A fixed Fourier accuracy and exceptional $o(P_0/\log P_0)$ per dyad cost $o(1)$ in the harmonic shell sum, followed by removal of the fixed accuracy and trimmed boundary bands.

At each of the four linear labels $r\in\{-13,-11,11,13\}$, put $h_0=\#\{1\le h\le7:\beta>h/(h+1)\}$. The first $h_0$ positions after $p$ freeze with the exact signed successes of the [existing residue table](../nested-seven/check_seven.py). Write $s$ for their count; it varies with the prime class in the fixed modulus. At each reduced prime class the remaining $\lfloor8/\beta\rfloor-1-h_0$ carry indicators are jointly uniform. The local conditional loss is therefore the probability of fewer than $b-s$ successes in this shorter fair binomial experiment. Average over reduced classes by the fixed-modulus prime number theorem, retaining all correlations among the signed positions. A union bound over prime incidences and labels proves the lower parameter proportions without independence across primes.

Small primes and squares use the original short-interval estimates: for fixed $b$, complete Hensel blocks give exponentially small insufficient supply as $\beta\to0$, and any square divisor $p>A$ through a fixed multiple of $T$ costs $O(\sum_{p>A}p^{-2}+\pi(CT)/T)$ on the original fixed progression. A growing progression needs the strict upper cutoff below $T$ away from the four quadratics already covered by the near-height lemma for row 10. On its source primes the valuation of each demand is at most its prescribed depth plus a geometric tail, while a positive fraction of the remaining free digits carry except with exponentially decaying error. The original proof permits an arbitrary fixed factor $b$ by choosing a smaller admissible stride. For the common cutoff $N^{1/8}$, constants relating $N^{1/8}$ to $T$ fall in the fixed-class near-height band of vanishing harmonic cost.

For the rational replay, integrate each binomial lower tail against $d\beta/\beta$ on the constant shells. The omitted tail $\beta<1/16$ is bounded by $37\sum_{n\ge127}\Pr(\mathrm{Bin}(n,1/2)<b)/n$. For $b\le7$, successive binomial probabilities in this sum have ratio at most $(n+1)/(2(n+2-b))$, below $.51$ for $n\ge349$; the omitted part after 349 contributes less than $2^{-230}$ before multiplying by 37. For the row-10 table, beyond $\beta=1$ the two centered branches pay and the [existing cofactor and spectral costs](NonconstantNextCoefficient.md) leave $>.10360$ before any below-height losses. On $\beta_0<\beta<1$ spend the single-copy tail for its four quadratic factors, then spend the $b$-copy cost for all 37 on $0<\beta<\beta_0$. [Exact arithmetic replay](check_window_powers.py) · [Output](window-powers.log)

## Three-row and near-miss comparisons

Johan Land's quadratic for Erdős 727 gives three consecutive fully paid positions after the factorial transfer. mv2sa #611610 rebuilt Land's proof and checked the transfer, including a $1/50$ lower fraction on Land's narrower class. Its written larger-class bound exceeds $1/4$ and gives $\gg\sqrt X$ endpoints up to $X$. ritikx01 #457605 obtained a $.255039$ estimate on this quadratic. mv2sa #611603 retains the product of the same three factors throughout a growing neighborhood, with a doubled product at negative shifts. The octic table concerns the full nineteen-position demand up to a moving prime cutoff. [Land's source](https://github.com/beetree/math_erdos_727/tree/2c0f2bbbbba46f82011a232233bd0c852c197439) · [Project notes](https://lefttosolve.com/p/Erdos396.erdos_396)

ritikx01 #606153 and #608242 give growing-width, single-power Poisson estimates at ordinary endpoints, with an iterated limit and independence from one prescribed complete row. #609384 pays six ordinary rows with the largest prime of each removed at density above 5%, or leaves at most one simple prime on each of seven rows with a common lower range. The separate [K=28 construction](QuadraticThirdCut.md) completes five fixed rows and confines its sixth to a single possible simple prime dividing $t^2-1185$. mv2sa #611606's fourth Land row retains up to two possible primes; its nonrational-coefficient criterion is the original leading-coefficient branch of the octic proof. #611609 gives prescribed polynomial factors and small-prime coverage after designing new endpoint fibers. None of these conclusions gives full payment on the residual quadratic of K=28. [Project notes](https://lefttosolve.com/p/Erdos396.erdos_396)
