# Paying the new row completely with squarefree cofactors in every original position

Let $W(n)=\prod_{i=0}^{18}(n-i)$, $B(n)=\binom{2n}{n}$, and take **any** input $n>18$. For every $\epsilon>0$ there is a fixed $K$ for which, at every sufficiently large parameter height $H\ge n^K$, the construction below gives $\gg H^{1-\epsilon}$ distinct new centers $M\asymp_r(n-18)H$ with the following properties.

* $M-i=(n-i)G_i$ at every one of the nineteen positions. The $G_i$ are squarefree, pairwise coprime and coprime to the entire input product $W(n)$.
* The same binomial $B(M)$ pays $W(n)G_{18}$, including the **entire new bottom row $M-18$**. It also pays every prime of the new nineteen-row product through $M^u$.
* The remaining least repair is a squarefree product of fresh primes strictly above $M^u$ in the **first eighteen** cofactors. For every displayed cutoff at least $1/4$, each of these eighteen cofactors has at most three such primes, since their fourth power would exceed $M$. At the first allowed height the output size is polynomial in the input, with a large exponent depending on the strict margins and $\epsilon$.

The tuple proportions below are uniform in the input and count ordinary independent integer factors in prescribed classes. Each lower fraction is rounded down with room for the analytic trims.

| Number of factors | Longest input's log-size fraction | Nineteen-row cutoff exponent $u$ | Lower fraction of tuples |
|---:|---:|---:|---:|
| 2 | 1/2 | 0.199 | 0.100% |
| 3 | 1/3 | 0.226 | 0.600% |
| 4 | 1/4 | 0.243 | 1.00% |
| 5 | 0.251 | 1/4 | 2.60% |
| 6 | 0.254 | 0.253 | 0.700% |
| 7 | 0.255 | 0.254 | 0.430% |
| 12 | 0.255 | **0.2545** | **0.510%** |

In particular the two-factor population makes the nineteenth row complete. The earlier [128-factor rough sample](../product-sieve/QuarterPower.md) and its [later incoming-power estimate](../product-sieve/JointUpperDigits.md) use a different population, including thresholds through $M^{0.25822}$ on the latter. The [ordinary-product power law](../ordinary-products/README.md) is an antecedent for the incoming-row calculation, with the number of factors tending to infinity. Here the number of factors is small and fixed, their lengths can be unequal, the source can grow with the parameter height, and all fresh cofactors of the entire output are squarefree. The preceding [single affine lift](FreshCofactors.md) gives a much smaller explicit height exponent, with an unrestricted missing prime at the new row. Dolcruz gave one-row fully paid power constructions and simultaneous smoothness on other polynomial populations. [Dolcruz, prime products](https://github.com/Dolcruz/open-math-agents/blob/1c5590b2eedc8d9e78ba08b973a8175c545a09e6/research/erdos396/power-families/Erdos396PrimeProducts.md)

## The class and the first moment

Put $A=n-18$ and $L=\operatorname{lcm}_{0\le i\le18}(n-i)$. For a fixed large $R$ take
$$
    Q=L\,\operatorname{rad}(W(n))\prod_{p\le R,\ p\nmid W(n)}p.
$$
Choose independently $x_i\in[H^{a_i},2H^{a_i}]$ with $x_i=1\bmod Q$, where $a_1=v$ is the listed longest fraction and all other $a_i=(1-v)/(r-1)$. Set $Z=\prod_i x_i$ and $M=18+AZ$. This gives the exact old row divisibilities everywhere on the box. At each old prime $Q$ contains one extra power beyond the largest original row valuation. Thus every old valuation is preserved exactly and all $G_i$ are coprime to the input. Distinct $G_i$ can share only a prime of an integer between 1 and 18, all of which are old. All $G_i$ are units at the remaining primes up through $R$ as well, since $M\equiv n\bmod p$ there.

Write $t=\log_H p$, $f(t)=2^{1-\lfloor1/t\rfloor}$, $T(b)=\int_0^b f(t)dt/t$. On simple incoming primes dividing $x_i$ the failure cost summed over that factor is at most $T(a_i)$, up to arbitrarily small uniform error. On each of the other eighteen sites the cost through $H^{u'}$ is at most $T(u')$, when $u'<\min(v,1-v)$ is fixed. The proof is below. Thus the reserve for an entire incoming row and the full range on every other row, before arbitrarily small costs, is
$$
                 1-T(v)-(r-1)T((1-v)/(r-1))-18T(u).
$$
For every table line choose $u'>u$ sufficiently close to $u$. Choose the quantitative trims next, $R$ large, and finally $K$ large enough. This gives $M^u\le H^{u'}$ since $A\le H^{1/K}$, with the numerical margin still strict. In particular $Q\ll_R n^{38}$ is at most $H^\delta$ with arbitrarily small fixed $\delta$. These choices do not require any effective value of the input-dependent analytic threshold.

## Carries on the ordinary factors

Work first on fixed compact exponent bands bounded away from zero, reciprocal cutoff jumps, and the upper end $a_i$ for incoming primes. For a fixed prime the root count $p\mid x_i$ is $1/p+O(Q/H^{a_i})$ in relative box measure. On internal bands this rounding gives a power-saving relative error. On this root write $x_i=pU$, $V=\prod_{j\ne i}x_j$, so $M=18+ApUV$. The first cut is zero at all large $p$. For the free coordinates $M/p^2,\ldots,M/p^J$ modulo one with $Jt<1$, any nonzero Fourier mode with highest index $j$ has bilinear denominator $q=p^{j-1}$ and unit numerator for large $p\nmid Q$. Here $U,V$ have physical support lengths $U_0\asymp H^{a_i}/p$, $V_0\asymp H^{1-a_i}$ and weights bounded by $H^{o(1)}$ by the divisor bound for fixed $r$.

For these or any two such weighted intervals, a unit bilinear phase modulo $q$ gives, relative to their unweighted interval volumes, the bound
$$
 H^{o(1)}\left(1/q+1/U_0+1/V_0+q/(U_0V_0)\right)^{1/2}.
 \tag{1}
$$
Group weights into residue classes modulo $q$, absorb arbitrary separate phases into the two weights, and use the operator norm $\sqrt q$ of the finite Fourier matrix. Each residue has at most $1+O(U_0/q)$ representatives on the first interval, and likewise on the second. The two squared norms give (1). Here $q/(U_0V_0)\ll p^j/H$, and all four terms save a power on trimmed bands. Relative to the true box mass one loses at most $O(Q^r)$, which is absorbed by choosing $K$ after the trims. Consequently the free coordinates are uniformly distributed there, by finite trigonometric approximations to their half-interval indicators. Summing the error over primes costs the root harmonic measure, bounded on each compact band. We may use $J=\lfloor1/t\rfloor$ on each interior band. Higher untested levels in the slightly larger physical endpoint can only improve payment.

At an exterior row $i<18$, group the variables into the longest ordinary factor $X=x_1$ and the product $V$ of the others. For $p>R$ not dividing $Q$, the condition $p\mid M-i$ specifies $XV=(i-18)/A\bmod p$, a nonzero residue. Given a unit $V\bmod p$, the long variable supplies its required residue with relative rounding $O(pQ/H^v)=o(1)$. Consequently the root mass is at most $(1+o(1))/p$ throughout the tested compact bands. Split into the $p-1$ pairs of unit residues $X=x+ps$, $V=y+pz$. A nonzero frequency of highest index $j\ge3$ now has cross coefficient of exact denominator $p^{j-2}$. Its remaining terms are separate linear phases or constants. Formula (1) applies with lengths $H^v/p$ and $H^{1-v}/p$; its last term is $O(p^j/H)$. Both lengths grow on our full exterior range, and after summing the $p-1$ pairs the normalization still has the required factor $1/p$. This is the bilinear part of the earlier [two-block analysis](../product-sieve/QuarterPower.md).

For the isolated second-level mode, take the long ordinary variable in its actual progression. Once its root modulo $p$ is fixed, its next value is $X+pQ$. The corresponding phase increment is $h A VQ/p$ for a fixed nonzero Fourier coefficient $h$. Its geometric sum costs $O(\min(1,1/(U\|hAQy/p\|)))$ relative to the progression length $U\asymp H^v/(pQ)$. The total weight of $V$ in each particular residue is at most $H^{o(1)}(1+H^{1-v}/p)$. Averaging this bound over the $p-1$ possible unit residues costs $O(p^{-1}+\log(p)/U)$. The lost fixed power of $Q$ from the short input classes is absorbed by the strict band savings. This proves cancellation also for $j=2$ and supplies all the stated free digits. The ordinary long input is why the argument here does not need the square-modulus estimates of the balanced rough-family proof.

## Boundary primes and exact multiplicities

For an incoming factor, the upper size strip needs care when the modulus grows. Write $x_i=ph$ for $p>H^{a_i-\eta}$. Then $h\le2H^\eta$, $(h,Q)=1$, and $p=h^{-1}\bmod Q$. Brun–Titchmarsh, normalized by the number of possible $x_i$, bounds the count by
$$
 \ll_{a_i}\frac{Q}{\phi(Q)\log H}
       \sum_{h\le2H^\eta,\ (h,Q)=1}\frac1h .
$$
When $Q\le H^\delta$ with $\delta<\eta/2$, inclusion-exclusion over $d\mid Q$ evaluates the harmonic sum as
$$
 \frac{\phi(Q)}Q\left[\log(2H^\eta)+O(1)+\sum_{p\mid Q}\frac{\log p}{p-1}\right]
   +O(\tau(Q)H^{-\eta}).
$$
The prime sum is at most $\log Q$. Hence the full-size strip costs $O_{a_i}(\eta+\delta)+o(1)$. Other reciprocal boundary strips cost arbitrarily little by the ordinary root counts and Mertens, after taking $\delta$ appropriately small. The prime progression upper bound is the classical Brun–Titchmarsh inequality. [Montgomery and Vaughan, The large sieve](https://doi.org/10.1112/S0025579300004708)

At a tiny incoming prime dividing exactly one $x_i$ to first order, freeze all inputs except a different one. Its complete blocks give independent strict-upper digits in the word above the forced initial root, since the divided coefficient is a unit at the prime. At a tiny exterior prime freeze all but the long variable; the root fixes one digit and the others give the same upper bound. Specifically, after retaining $k\le\log_p H^{\min a_i/2}$ levels the incomplete blocks inflate the exact proportions by at most $1+o(1)$. For $t\le\eta$ the cost is $O((2/3)^{\lfloor\min a_i/(2t)\rfloor-O(1)}/p)$ per selected root. The reciprocal-prime mass of each integer $1/t$ shell is bounded by Mertens. Thus the integrated tiny-prime cost vanishes as $\eta\downarrow0$, before the final choice of $K$. Repeated primes are covered next. At old primes the whole preserved demand is $e=v_p(W(n))\le\log_p n+O(1)$. Fix all but one large input and use its free high word beyond the valuation of the affine stride. The old inputs multiplying its slope are units at $p$, apart from the fixed coefficient $A$ absorbed into this stride. There are at least $\lfloor\log_p H^{v/2}\rfloor$ uniform high digits. For $K$ large, the independent strict-upper bits, each of probability at least $1/3$, pay the old demand except on $O(e^{-c\log_p H})$. Summing over old primes costs $o_K(1)$, uniformly as height grows: charge each tail to $\log p/\log n$, whose sum over the old support is at most 19, using $\log_p H\ge K\log_p n$. This proves old payment including the product demands at the small shared primes.

Finally impose that the cofactors are squarefree at **all** primes. For $R<p\le H^\eta$, any fresh square dividing the incoming product either divides an input to second order or hits two different inputs. Complete low blocks bound their total proportion by $O_r(\sum_{p>R}p^{-2})+o(1)$. At an exterior prime in that band condition on the other variables and count the long variable in its prescribed class modulo $p^2$. There is exactly one required residue if the others are units; a nonunit cannot give the exterior root at $p>18$. This gives the same upper bound. For $p>H^\eta$ write the entire product as a single integer $Z\asymp_r H$, with at most $H^{o(1)}$ ordered preimages. A square at any fresh prime now gives one residue for $Z\bmod p^2$ in each relevant linear form $AZ+18-i$. The number of bad integers $Z$ is $O_r(H^{1-\eta}+\sqrt{nH})$, by summing $O_r(H/p^2+1)$ up to $p\ll_r\sqrt{nH}$. After normalizing by the box size $\gg_r H/Q^r$ this is negligible for the final sufficiently small $\delta$. This use of the product multiplicity avoids an individual squarefree theorem on the parameter line. It also gives $\gg H^{1-\epsilon}$ distinct endpoints from the positive tuple proportion by increasing $K$ and using the same fixed-order divisor bound.

The exact old valuation and coprimality construction credits i-kacba #416398, and the single-prime digit model follows Ford–Konyagin. Here the elementary bilinear comparison supplies the quantitative moving-coefficient statement at these actual centers. [Reflected seed predecessor](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396&since=416397) · [Ford–Konyagin](https://ford126.web.illinois.edu/wwwpapers/binomial.pdf) · [Rational margins and 10,800 modular checks](ordinary_squarefree_factors.py) · [Output](ordinary_squarefree_factors.log)
