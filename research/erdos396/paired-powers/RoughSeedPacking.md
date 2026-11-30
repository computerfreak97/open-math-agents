# Many short lifts with disjoint prime obstructions

Write $W_w(n)=\prod_{i=0}^{w-1}(n-i)$, $L_w(n)=\operatorname{lcm}_{i<w}(n-i)$ and $B(n)=\binom{2n}{n}$. Fix $\epsilon>0$. There is a constant $\gamma>0$ such that, for every sufficiently large indicated seed, the following table holds. All prime exponents and the height exponent are relative to the input $n$.

| Seed | Upper height of the outputs | Every prime paid through $Y$ on all 19 rows | Excluded powers in each fresh cofactor |
|---|---|---|---|
| $W_{18}(n)\mid B(n)$ | $L_{18}(n)n^{3+\epsilon}$ | $n^{0.612}$ | sixth powers |
| any $n>18$ | $L_{19}(n)n^{5+\epsilon}$ | $n^{1.01}$ | fourth powers |
| $W_{18}(n)\mid B(n)$ | $L_{18}(n)n^{6+\epsilon}$ | $n^{1.524}$ | squares |
| any $n>18$ | $L_{19}(n)n^{6+\epsilon}$ | $n^{1.374}$ | squares |

The old valuations at their original positions are retained, their combined product is paid, and all nineteen fresh cofactors are mutually coprime and prime to the old product. In the eighteen-row case the new bottom is $M-18=gG_{18}$ with $g$ supported on old primes. With one explicit exception the fresh cofactors have **no prime below $z=n^\gamma$**. The exception occurs when none of the eighteen inputs contains 19. In that case the bottom receives exactly one 19, and this fixed prime is paid. Strip this optional 19 before describing distinct prime supports. Each fresh cofactor now has at most $(18+b+\epsilon+o(1))/\gamma$ prime factors counted with multiplicity, where $b=3,5,6$ is the corresponding height exponent.

Within the *same* first dyadic index block one can choose either of the following collections.

* At least $cY\log Y$ outputs have pairwise disjoint sets of **all primes above $Y$** in the fresh cofactors. In particular their exact missing divisors $W_{19}(M)/\gcd(W_{19}(M),B(M))$ are pairwise coprime.
* At least $cz\log z$ outputs have pairwise disjoint supports of **all** the stripped fresh cofactors across the collection, including primes already paid.

Here $c>0$ may depend on $\epsilon$ but is uniform in the seed. In the first two lines it is also possible to replace the height exponent $b+\epsilon$ by $b+o(1)$ and use $z=\exp(\log n/\sqrt{\log\log n})$. This last choice allows the bound on the number of prime factors to grow as $O(\sqrt{\log\log n})$. These are many compatible near-witnesses. The possible larger primes in the displayed range of permitted exponents still have to be paid at a single output to prove the full propagation step.

## Sifting without losing the old digital estimates

Use the primitive linear forms $U_i(t)=C_it+d_i$ from the [nineteen-cofactor construction](FreshCofactors.md). Thus $C_i\ll_R n^{18}\exp(O(\log n/\sqrt{\log\log n}))$, $\gcd(C_i,d_i)=1$, and no prime through a fixed arbitrarily large $R$ divides any $U_i(t)$. The optional single 19 has already been removed. The fixed refinement modulus depends only on $R$. Put $X=2n$, $S=X^b$, and choose $H=\lceil X^{b+\epsilon/2}\rceil$, $H<t\le2H$. The constants of the fixed class and the subpower prime product are absorbed in the stated height. Take a sieve level $D=X^{\epsilon_0}$ with $0<\epsilon_0<\min(\epsilon/8,1/10)$, and $z=n^\gamma$ for sufficiently small $\gamma>0$.

At each $R<p\le z$ forbid the union of the zero classes of the nineteen primitive forms. Their number $\rho(p)$ is at most 19 and is strictly below $p$. Put $V=\prod_{R<p\le z}(1-\rho(p)/p)\gg_R(\log z)^{-19}$. The dimension-19 fundamental lemma gives both lower and upper counts $(1+O(\eta))HV$, with $\eta$ arbitrarily small by taking $\gamma/\epsilon_0$ small. Indeed CRT gives remainder at most $19^{\omega(d)}$ per squarefree sieve modulus $d$. The dimension bound is uniform by comparison with the product with 19 forbidden classes at every $p>R$. [Kevin Ford, Sieve Methods, fundamental lemma](https://ford126.web.illinois.edu/sieve2023.pdf)

The precise transfer we need is the following upper bound for **any** event on a set of residues $E\bmod q$, $q=p^k\le S$:
$$
 \#\{t\text{ surviving the sieve}:t\bmod q\in E\}
 \le (1+O(\eta)+o(1))HV\,\frac{|E|}{q}
       (1-\rho(p)/p)^{-1}.
$$
Use $\rho(p)=0$ outside the sifted range. In each residue class, omit the prime $p$ from the sieve. Each remaining $d$ is coprime to $q$, so its remainder is again at most $19^{\omega(d)}$. The summed remainder is at most $|E|D^{1+o(1)}$, negligible relative to $HV|E|/q$ since $S D^{1+o(1)}=o(HV)$. The single local correction costs at most $(1-19/R)^{-1}$. This estimate handles *rare* digit events without replacing the final sifted denominator by the full interval.

Apply it individually to all prime-local losses in the [short digital lift](ShortSeedLift.md) and its [horizon-six extension](FreshCofactors.md), and subtract them from the lower sieve count. Shared small primes have the same free high words and exact product demand as there. New primes at most $z$ give no fresh demand except the fixed paid 19. The old-valuation exclusion at a moving old prime not sifted costs $o(1)$ relative to $HV$: there are $O(\log n)$ such primes above $z$, each with $O(1)$ forbidden classes, hence an absolute $O(H\log n/z+\log n)$ exceptions. At a smaller old prime fresh divisibility is already excluded directly by the sieve or the fixed refinement. For repeated new primes between $z$ and $Y$ the unsifted root bound $O(H/z+Y)$ is $o(HV)$. The other one-prime losses are exactly the digital events modulo at most $S$ used in those proofs. Choose $R$ large and the fundamental-lemma error sufficiently small compared with the strict reserves there. Each line retains $\gg HV$ actual outputs. The fixed-width construction of i-kacba #416398 supplies the original prime/cofactor observation. The prior necessary inequality $p^{2e}\le 2n$ on paid old large prime powers enters the eighteen-row bounds. [Reflected seed](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396&since=416397) · [Prior primary-power obstruction](https://github.com/TrevorLoucks/open-math-agents/tree/02fc2da56dcfbe795a03595026c9b5df9fa1a20e/research/trevorloucks/erdos396-first-principles-20261129)

## Controlling powers beyond the index height

First take $s=6$ for $b=3$, or $s=4$ for $b=5$. On the sifted set all stripped fresh prime factors exceed $z$. Put $J=H/(\log X)^{30}$. For one primitive form $Ct+d$ with values $O(CH)$, primes $z<p\le J$ giving an $s$th-power divisor account for $O(H z^{1-s}+J)$ exceptions, hence $o(HV)$.

For $p>J$ switch to $h=(Ct+d)/p^s\ll CH/J^s$. The congruence $hp^s=d\bmod C$ forces $h,p$ to be units modulo $C$. The number of possible residues of $p$ is at most $s^{1+\omega(C)}$ by the structure of the local unit groups (the units at a power of two can require two cyclic factors). Consequently summing $O(s^{1+\omega(C)}(1+(CH/h)^{1/s}/C))$ over $h\ll CH/J^s$ bounds the exceptions by
$$
 O_s\left(s^{1+\omega(C)}
      \left(\frac{CH}{J^s}+\frac{H}{J^{s-1}}\right)\right).
$$
Here $C\le n^{18+o(1)}$, while $H=n^{b+\epsilon/2+o(1)}$ with $bs\ge18$. The result is $o(HV)$. The repeated primes at *all* heights have now been accounted for up to the displayed maximum multiplicity.

For the $b+o(1)$ version use $E=\log X/(\log\log X)^{1/3}$, $H=\lceil S\exp(E)\rceil$, $D=\exp(E/3)$, $z=\exp(\log n/\sqrt{\log\log n})$. The fundamental-lemma ratio $\log D/\log z$ tends to infinity and the relative digital remainders still vanish. In the power switch the excess $sE$ dominates $\log(C/n^{18})=O(\log n/\sqrt{\log\log n})$, $\log(s^{1+\omega(C)})=O_s(\log n/\log\log n)$, and the fixed polylogarithms from $J$. This gives the same estimates.

For each $b=6$ line the smooth-modulus theorem used in FreshCofactors applies to $U_i$ on the full input interval with a **power-saving** error, by Mangerel §6.1 and Remarks 1.7, 6.2. In particular its squarefree count is
$$
       H\prod_{p\nmid C_i}(1-p^{-2})+O(H X^{-c})
$$
for some $c=c(\epsilon)>0$. The normalization of its mean over units has a power saving too, since $\sqrt{C_iH}\,\tau(C_i)/\phi(C_i)=o(H X^{-c'})$ for a smaller $c'>0$. Here $C_i\le (C_iH)^{3/4-\delta}$ and its prime factors are at most $(C_iH)^{1/5}$, as checked in the preceding paper. [Mangerel, Squarefree integers in arithmetic progressions to smooth moduli](https://doi.org/10.1017/fms.2021.67)

A comparison at the absolute scale $H/(\log X)^{20}$ is essential on the current sifted population. Let $B=(\log X)^{30}$ and truncate inclusion-exclusion for the squares $p^2$, $p\le B,p\nmid C_i$, at the consecutive orders $k,k+1$ with $k=\lceil\log\log X\rceil$. At these orders the sum of interval rounding errors is $O(B^{k+1})=X^{o(1)}$. The difference of the two product expansions is at most $H(\sum_p p^{-2})^k/k!$, eventually smaller than $H/(\log X)^{25}$. Hence the count having no small square agrees with its finite Euler product at that accuracy. Its Euler product differs from the full squarefree product by $O(1/B)$. Subtracting the full squarefree count proves that $o(HV)$ values have *no square up to $B$ but do have a larger square*. The sifted set has no prime at all through $z>B$ in any $U_i$, so this covers every possible square on it. This argument needs no asymptotic weighted by the simultaneous nineteen-row roughness.

## Disjointness in the first block

Let $\mathcal S$ be the remaining $\gg HV$ good indices, and let $A$ equal $Y$ or $z$. For $A<p\le\sqrt H$ the sifted upper bound in at most nineteen residues mod $p$ gives $O(HV/p)$ members with $p$ dividing some stripped cofactor. For this estimate the same proof uses $p\le\sqrt H$ in place of the digital modulus ($D^{1+o(1)}\sqrt H=o(HV)$). The number of unordered pairs sharing any such prime is
$$
         O\left((HV)^2 \sum_{p>A}p^{-2}\right)
            =O\left(\frac{(HV)^2}{A\log A}\right).
$$
The last bound follows from Chebyshev's upper bound on prime counts by partial summation. For $p>\sqrt H$, a fixed candidate has $O(1)$ such primes in its nineteen cofactors by their polynomial size. Each prime occurs on $O(\sqrt H+1)$ indices by the unsifted count of its linear roots. Thus this part costs $O(|\mathcal S|\sqrt H)$. In each line $Y\log Y=o(V\sqrt H)$, so this second bound is absorbed by the first at either choice of $A$. The elementary independence-number estimate $v^2/(v+2e)$ now chooses $\gg A\log A$ outputs with disjoint prime sets above $A$. At $A=z$ these are the entire stripped cofactor sets. At $A=Y$ they include the whole support of every possible repair. The [earlier quartic selection](../dilation-probes/CoprimeRepairs.md) establishes disjoint repairs by greedy deletion at another endpoint scale; the linear-root incidence sum gives the logarithmic factor for these short, moving seed classes.

[15,897 unit power fibres, complementary-divisor checks, and finite packing](rough_seed_check.py) · [Output](rough_seed_check.log)
