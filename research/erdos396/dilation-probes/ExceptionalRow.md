# Full payment of the sixth position on the original quartic smooth population

On $t\equiv59\bmod18816$, put $x=(t^2-1157)/28$, $N=(x^2+71)/24$ and $W=\prod_{j=0}^{18}(N-j)$. There is a relative lower proportion greater than **0.357%** in each growing source progression and sufficiently long power-short interval of the [quartic transfer](../growing-five/README.md) where **every prime divisor of $N-3$ pays the full valuation of $W$**. The six positions $3,4,5,10,15,18$ all pay above $C N^{1/4}$, and every primary part of $t^2-1185$ is at most a prescribed positive constant times the parameter height. In particular both quadratic branches of row 3 are paid simultaneously in the original quartic parameter. The [five-complete-row estimate](QuadraticThirdCut.md) has a larger lower proportion on a different subset of this progression. Joint completion of these six specified rows remains open.

Here are several simultaneous choices. Each additional factor listed pays the full nineteen-row demand at every one of its prime divisors. The incoming window can be placed in the factor $t+25$ at its primes $p\ge23$ on the reflected source progression.

| All nineteen through | Six positions paid above | Fully paid extra factors beyond row 3 | Lower proportion |
|---|---|---|---:|
| $N^{.085}$ | $C N^{1/4}$ | | 0.107% |
| $N^{.08}$ | $N^{.24975}$ | | 0.097% |
| $N^{.075}$ | $C N^{1/4}$ | $t+25$ | 0.117% |
| $N^{.06}$ | $C N^{1/4}$ | $t+25,t+31$ | 0.016% |
| $N^{.06}$ | $N^{.2493}$ | | 0.025% |

Indeed $18816(N-3)=(t^2-1185)(t^2-1129)$. The [summed spectral estimate](../growing-five/SpectralAverage.md) gives a common lower proportion $c>.09930772$ on which the exceptional first factor has no primary part above $C_0 T$, with any prescribed $C_0>0$. The second factor has unconditional signed payment for $p>C_1 T$. Each factor loses at most $Q<.04786760$ throughout $p\le\max(C_0,C_1)T$, using the [second Hensel lift and all three upper levels](QuadraticThirdCut.md). Subtracting these two unconditional upper losses leaves $c-2Q>.0035725$. The argument compares counts in a single measured population. The two factors include all row-3 primes, including primes of the fixed denominator since the small-prime tests apply to the joint demand. The ordinary source and fixed primes supply their whole requested valuations outside sets within the strict error margins.

For $B$ four times the lower cutoff exponent, $s$ four times the upper cutoff exponent, and $a$ fully included negative-root affine factors, subtract an additional $(27-a)S(B)+aS(1/2)+(7/8+2/7)\log(1/s)$. Here $S$ is the original quartic small-prime loss, seven other quadratic factors each cost $1/8$ in the terminal lower band, and the six affine factors have aggregate residual signed proportion $2/7$. The indicated negative-root factors have no signed loss above $T^{1/2}$; the formula safely includes the whole upper charge. At $s=1$ keep the fixed upper constant $C$. [Exact rational replay](check_exceptional_row.py) · [Output](exceptional-row.log)
