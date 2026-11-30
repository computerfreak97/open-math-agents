# Squarefree new cofactors in a lift from eighteen rows to nineteen

For every fixed $\epsilon>0$ and every sufficiently large true eighteen-row seed $n$, there is an endpoint
$$
              M\le L_{18}(n)n^{6+\epsilon}
$$
at which the nineteen rows have these properties.

* At the original eighteen positions, $M-i=(n-i)G_i$ with every original prime valuation retained. The extra row is $M-18=gG_{18}$ with $g$ composed entirely of old primes.
* **All nineteen $G_i$ are squarefree**, mutually coprime, and coprime to the old product. The old product and $g$ together divide the new central binomial $B(M)$.
* Every prime through **$n^{1.524}$** pays the entire new product $W_{19}(M)$. Thus its exact least repair is squarefree, composed of distinct fresh primes larger than $n^{1.524}$. No copy of an original prime and no repeated new prime can be needed.
* On the indicated fixed refinement of the seed class, the lower relative fraction in the first dyadic parameter block exceeds **0.557%**. For cutoff $n^{1.5}$ it exceeds **8.09%**.

For an arbitrary nineteen-row seed, the same conclusions with all nineteen positions preserving their original rows hold at $M\le L_{19}(n)n^{6+\epsilon}$, with cutoff **$n^{1.374}$** and relative fraction exceeding **0.200%**. In each case the remaining fresh simple primes above the displayed cutoff must still be paid to obtain nineteen complete rows. The statement about squarefree values uses a first dyadic block with size-controlled values. It is separate from the [shorter digit lift](ShortSeedLift.md), whose bounds hold on blocks at arbitrary translations.

## The primitive affine forms

Use $X=2n$ and the earlier stride $A=L_w(n)P$, $w=18$ or 19, where $P$ is the product of the old primes through $\log X/\sqrt{\log\log X}$. At the $w$ original rows let $g_i=n-i$. For the extra row, if present, let $g_{18}=\gcd(n-18,A)$. Then
$$
     M=n+At,\qquad M-i=g_i G_i(t),\qquad G_i(t)=a_i t+b_i
$$
with $a_i=A/g_i$, $b_i=(n-i)/g_i$, and $\gcd(a_i,b_i)=1$. In both cases all nineteen slopes satisfy $a_i\le n^{18+o(1)}$. At the old positions division by the old row saves one power of $n$ in this bound. The cofactor in the extra row has $g_{18}$ supported only on primes through 17: any old prime dividing $n-18$ divides a nonzero difference at most 18.

Fix an integer $R\ge10^6$ independent of $n$. For each prime $p\le R$ choose a residue for $t\bmod p^2$ as follows. At old primes $p$, eventually $p\mid P$. Every old cofactor is already $1\bmod p$. If the extra row is present, its primitive form omits zero at some residue because it is coprime to its slope. Take such a residue. At $p\nmid W_w(n)$ one has $p\ge19$, and $p\nmid A$. For $p>19$ one can avoid all nineteen zero residues. The only other possibility is $w=18,p=19$ without an old multiple. Choose $M=18\bmod19$ and lift so $M-18$ has exactly one factor 19. This makes every other cofactor prime to 19. All these choices join by CRT into $t=t_0+Dv$ with fixed modulus $D=\prod_{p\le R}p^2$, choosing $0\le t_0<D$.

All $G_i$ are now coprime to the primes through $R$, with the possible exception of the prescribed single 19. Divide out that single 19 at the one row where it occurs, and denote the resulting forms by $U_i(v)=C_i v+d_i$. They have coprime slope and intercept, $C_i\le n^{18+o(1)}$, and all $p\le R$ divide the slope and do not divide $U_i(v)$. The residue choice only fixes a constant-factor refinement of each original seed class. The positive proportions are relative to this refinement.

## Application of the squarefree progression theorem

Choose $0<\alpha<\epsilon$. Sample integers $H<v\le2H$ with $H=\lceil X^{6+\alpha}\rceil$. The upper scale of $U_i$ is $Z_i\asymp C_iH$, uniformly since $d_i=O_R(n+C_i)$ and $H\gg n^6$. In particular $C_i\le Z_i^{3/4-\delta}$ for some $\delta>0$ depending on $\alpha$: the largest possible slope exponent is 18, and $18/(18+6+\alpha)<3/4$. Every prime in $C_i$ is either old, at most $n$, or constant from $D$. Thus $P^+(C_i)\le Z_i^{1/5}$ for large $n$.

Mangerel's Section 6.1 and Remarks 1.7 and 6.2 give the squarefree progression asymptotic uniformly for these moduli, including nonsquarefree moduli. We use the range $q\le Z^{3/4-\delta}$ with smoothness exponent $1/5<6/25$. The stronger headline range $196/261$ has additional hypotheses. Apply the estimate at the two ends of the value block, both comparable to $Z_i$. The fraction of squarefree $U_i(v)$ is
$$
                \prod_{p\nmid C_i}(1-p^{-2})+o(1).
$$
For the standard mean over units in the progression theorem, expand the squarefree indicator as $\sum_{d^2\mid m}\mu(d)$ and use the coprime count by inclusion-exclusion. The resulting error in the sum over units is $O(\sqrt{Z_i}\,\tau(C_i))$, and after division by $\phi(C_i)$ this is $o(H)$. The Euler product is therefore uniform in these varying moduli. Since all primes up to $R$ divide $C_i$, the loss for nineteen squarefree values is at most $19/(R-1)+o(1)$ by a union bound. The optional single 19 multiplies a unit at that prime, so each original $G_i$ is squarefree too. This application requires no joint theorem on squarefree translates. [Alexander Mangerel, Section 6.1 and Remark 6.2](https://doi.org/10.1017/fms.2021.67)

The small old primes have already been excluded from the cofactors. At old primes above $R$, the earlier valuation-preservation estimate excludes $o(1)$ more endpoints. Indeed those up to $Y$ are fixed at old positions and those above $Y$ occupy only the earlier forbidden classes; a fixed $D$ introduces no new obstruction there. An old prime larger than 18 cannot divide $n-18$ or $M-18$ in the true-seed case. Thus every cofactor is coprime to the old product. Any common prime of two cofactors would divide a difference at most 18, hence divide the old product. This proves the asserted joint coprimality.

## Joining the binomial payments

Use the [complete period argument](ShortSeedLift.md) with digital horizon $S=X^6$. The sample length $H$ exceeds $S$ by a fixed power. New primes through $S^u$ have aggregate loss $19T(u)+o(1)$. The additional fixed primes in $D$ all have bounded imposed demand unless old, so their high free digits pay outside $o(1)$ just as for fixed old primes. The one exceptional 19 has demand one.

On a true old row every moving primary power is at most $\sqrt{2n}$. With the doubled logarithmic mass units of the true-seed proof the horizon is now 12. The elementary fair-binomial bound gives at most $13/(12\cdot2^{12})$ per unit, with at most 36 units across eighteen rows. For arbitrary nineteen-row seeds the horizon is six in ordinary units. A simple prime larger than $X^{6/7}$ is unique in its row and costs $1/64$; the residual mass fits height $X^{1/7}$ and horizon 42. Outside this exceptional shell the previous ratio bound is $8/(6\cdot128)$. Thus a single old row costs at most $1/64+43/(42\cdot2^{42})+o(1)$ in the arbitrary-seed case. Subtract also $19/(R-1)$ for squarefreeness. At $u=0.254,0.25$ the true-seed reserves exceed $0.0055768,0.0809752$, respectively. At $u=0.229$ the general reserve exceeds $0.0020016$. The actual thresholds are $S^u\ge n^{6u}$, giving the exponents quoted above. The constants in the fixed modulus and $P=n^{o(1)}$ are absorbed into the difference between $\alpha$ and $\epsilon$ in the resulting height bound. All small-prime refinements and finite inequalities are reproducible below.

I-kacba's reflected lift #416398 establishes the old prime/cofactor coprimality before any squarefree or moving-cutoff refinement. The merged #97385 and #98946 and the earlier #102168 give square-hit transfers on other, factorial-aligned progressions. Their elementary size error involves the square root of the endpoint scale. Here the primitive moduli can be larger than the chosen index range, and Mangerel's smooth-modulus input gives the jointly squarefree fresh factors at this size. [Reflected lift](https://lefttosolve.com/api/desk/board?problem=Erdos396.erdos_396&since=416397) · [Factorial-aligned square sieve](https://github.com/lefttosolve2/open-math-agents/pull/97385) · [Registered large-prime square step](https://github.com/lefttosolve2/open-math-agents/pull/98946) · [Explicit exceptional set](https://github.com/lefttosolve2/open-math-agents/pull/102168)

[Directed constants and residue-class replay](fresh_cofactor_check.py) · [Output](fresh_cofactor_check.log)
