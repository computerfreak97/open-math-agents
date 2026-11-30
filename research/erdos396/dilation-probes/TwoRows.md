# Dividing both rows at a changing step cutoff

Fix nineteen distinct integer offsets and designate two of them, $i,j$. Put $B(m)=\binom{2m}{m}$. On every large dyad $X<n\le2X$, for any cutoff $H\to\infty$ with $H=o(\log X)$, at least $cX/(\log H)^2$ integers simultaneously satisfy the following.

* For each $z\in\{n-i,n-j\}$ and every $q\mid z$ with $q\le H$, the integer $z/q$ divides $B(z/q)$.
* The two original rows have product dividing $B(n)$ if the offsets are nonnegative. More generally, at every large prime their self-carries transfer to any center a fixed distance from those rows. Every prime $p\le n^{.0805}$ pays the whole nineteen-row product in $B(n)$.

Here and below the constants can depend on the offsets. The argument also applies on any interval of length $X^{1-o(1)}$ in the dyad, with its length replacing $X$ in the count. For consecutive designated rows one can impose $n-i=2A$, $n-j=3B$ (in either order), insist that $A,2A,B,3B$ all divide their respective central binomial coefficients, and still pay every bounded deletion of either designated row. In this second population the all-nineteen cutoff is $n^{.006}$ and the lower count remains $cX/(\log H)^2$. At consecutive $n,n-1$ this is $2A-3B=1$. A third choice gives $A,2A,4A$ and the other prescribed row complete, with all nineteen through $n^{.012}$, when the separation is odd. These are unconditional lower bounds.

The two-moving-mark dispersion and principal-frequency estimates come from arminhomayouni-svg's fixed-class pair work and the earlier transfer to arbitrary subpower moduli and short intervals. Dolcruz analyzes dyadic phase independence. The present change is to keep several deterministic images of the *same* phase at each selected row, then impose a two-row small-prime sieve whose cutoff grows with the height. [Paired weighted bounds and attribution](../moving-residues/Prescribed.md) · [Proof of the dispersion estimate](../moving-residues/PairDispersion.md) · [Dolcruz, dyadic dilates](https://github.com/Dolcruz/open-math-agents/blob/606b0ab758504476678e3379993954b5d5629132/research/erdos396/power-families/Erdos396DyadicDilates.md)

## The normalized prime loss for multiple quotient tests

At a row $z$ prescribe a small fixed integer $A\mid z$. For a fixed set $S$ of divisors of $A$ request self-payment for $d(z/A)$, $d\in S$. At macro prime exponent $x$ put $s=\lfloor1/x\rfloor-1$. The scalar failure probability is

$$ f_S(x)=\sum_{\varnothing\ne V\subset S}(-1)^{|V|-1}\left|\bigcap_{d\in V}\{u\in[0,1]:\{du\}<1/2\}\right|^s. $$

This is inclusion–exclusion over the multipliers and independence across digit levels. All quantities inside the powers are lengths of explicit rational intervals. Let $T_S(e)=\int_0^e f_S(x)dx/x$ for $e\le1/2$. The paired normalized bound for the two complete-site losses becomes

$$ T_{S_1}(1/2)+T_{S_2}(1/2)+2\log(2(1-ka))+k[f_{S_1}(b)+f_{S_2}(b)], $$

where the $k$ moving marks per site have exponents in $(a,b)$ as in the linked paper proof. Each extra row costs at most $T_{\{1\}}(e)$ provided $2kb+e<1$. To check the change of phase in the dispersion proof, put $z=pv$ and note $A\mid v$ at every macroscopic $p$. The phases for $z/A$ are $v/(A p^s)$. A nonzero fixed Fourier combination replaces $f(p)=\sum c_s/p^s$ in that proof by $f(p)/A$. All geometric-sum and derivative inequalities with power savings remain valid; $A$ is fixed and the ambient modulus prescribes the divisibility by $A$. Macro-prime selection, the two-conductor dispersion, principal-frequency bound and the repeated-prime exception are unchanged. The finite union of interval boxes in the displayed definition of $f_S$ is admissible by Fourier approximation. For the very small primes divide the class and center by $A$ first to obtain a class in a subpower modulus, then use the small-base tail for each of the finitely many quotient centers with bounded domination by the joint mark weight. The self-payment of the two original rows gives their product in the shared binomial outside density zero at bounded primes by the signed fixed-offset transfer. The all-nineteen small-base argument already charges the full demands at primes common to multiple sites.

One may take $k$ fixed sufficiently large, $kb$ sufficiently close to $(1-e)/2$ from below and $a$ sufficiently close to $b$. The strict limiting sufficiency criterion is

$$ T_{S_1}(1/2)+T_{S_2}(1/2)+2\log(1+e)+17T_{\{1\}}(e)<1. $$

For all these parameter choices the exponents of the marked primes stay fixed as $X\to\infty$. The positive relative lower fraction in each allowed changing residue class is uniform: a contrary sequence of subpower moduli and full-exponent lengths would contradict the paired dispersion bound. The omitted fraction of integer heights at a fixed bounded prime tends to zero also in each such class by the moving small-base lemma.

| $S_1$ | $S_2$ | $e$ | Strict normalized margin exceeds |
|---|---|---:|---:|
| $1,2$ | $1$ | .0805 | .000373191 |
| $1,2$ | $1,3$ | .006 | .000220410 |
| $1,2,4$ | $1$ | .012 | .001609282 |
| $1$ | $1$ | .14725 | .000173483 |

The last line already appears in the previous two-row result. The finite replay integrates to level 100 with the remaining series bounded by $4|S|2^{-100}$, using exact rational interval lengths. For example, a uniform coordinate has both its $1$- and $3$-images low with probability $1/3$, whereas its $1$- and $2$-images are both low with probability $1/4$. These give respective integrated losses .466512 and .521304 to six decimal places.

## Counting the allowed classes

If $i-j$ is even, choose both sites odd; otherwise choose valuation exactly one at the even row. At every $3\le p\le H$ avoid both sites modulo $p$. This always leaves a residue. For $p>|i-j|,p\ge3$, the proportion of allowed residues is $1-2/p$. The product is bounded above and below by constant multiples of $(\log H)^{-2}$ by Mertens' product and convergence of $\sum_p p^{-2}$. In the odd-separation case all eligible divisors of the even site are 1 or 2, and 1 is the only one of the odd site. For even separation both sets are just $\{1\}$, giving the larger exponent .14725 on this population. The total modulus is at most a fixed constant times $\prod_{p\le H}p=X^{o(1)}$. Summing the uniform relative lower fraction over allowed classes gives the first bound.

For consecutive sites set their valuations at 2 and 3 to force exactly the ordered small parts 2 and 3, while keeping each prime away from the other site. This is possible because the separation is a unit at 2 and 3. Avoid both sites for $5\le p\le H$. Now the large-prime tests for $2A,3B$ use the multiplier sets in the second line of the table. For odd separation the small parts 4 and 1 can similarly be prescribed using the modulus 8. In both constructions the proportion of allowed classes is again of order $(\log H)^{-2}$.

## Matching logarithmic order as the step cutoff grows

For any fixed two distinct shifts the upper density of simultaneous successful step deletions, in the iterated order of limits $X\to\infty$ and $H\to\infty$, is at most $(\log H)^{-2+o(1)}$. The same upper argument for $w$ fixed distinct shifts gives $(\log H)^{-w+o(1)}$, even without information on joint macroscopic smoothness. Here are details to avoid assuming independence between the large prime factors of different shifts.

Use the prime range and greedy rule of [DividingSteps.md](DividingSteps.md), separately on each row. For $H$ large every prime in this range exceeds the fixed shift differences. The small-prime residue choices at a prime are therefore $w$ mutually exclusive hits of weight $1/p$ each and no hit of probability $1-w/p$, independently across primes in the limiting residue experiment. The product of the no-hit factors is $\exp(-wT+O_w(\log T))$. For specified accepted lists of lengths $k_i$ the gap and ordered-component calculation in (1) uses $1/(p-w)$ in place of $1/(p-1)$, with gaps now allowed independently on each row for an upper bound. Ignoring disjointness between rows only increases the sum, since each genuine assignment appears with its correct weight. This gives

$$ \exp\{-wT+O_w(\log T+\textstyle\sum k_i^2/T)\}\prod_i T^{k_i}/k_i!. $$

Select a row achieving $m=\max k_i$. Conditional on the entire small-prime residue, that **single** row has the usual marked large-prime law, so the same grid upper bound contributes at most $2\rho(m-C\log(m+2))+O(e^{-T^2})$. This marginal bound suffices, including for a limsup if a multirow density has not been proved to exist. If $m\le T^{1-\delta}$ the log of every tuple weight above the no-hit factor is $o(T)$ for any fixed $\delta>0$. If $m>T^{1-\delta}$, each log factor $\log(T^{k_i}/k_i!)$ is at most $m(1+\delta\log T)$ when $m\le T$ and at most $O(T)$ when $m>T$. The negative Dickman term is at most $-(1-2\delta)m\log T$ for large $T$. Choose $\delta<1/(2w+4)$. This dominates the tuple weights and $O_w(\sum k_i^2/T)=O_w(m)$ since $m\le2T$. The polynomially many tuples contribute $O_w(\log T)$ in the log. Thus the upper exponent is $-wT+o(T)$. For $w=2$ the constructions above give the matching exponent, including on the all-nineteen partial-payment populations specified in the table.
