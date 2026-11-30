# Exact prime supply over two independently perturbed binomial arguments

For $1\le L\le U$ set
$$G(L,U)=\gcd_{L\le x,y\le U}{x+y\choose y},\quad G_0(L,U)=\gcd_{L\le x\le U}{2x\choose x}.$$
For every prime $p$,
$$v_p(G(L,U))=\#\{j\ge1:\lfloor L/p^j\rfloor=\lfloor U/p^j\rfloor,\ 2(L\bmod p^j)\ge p^j\}.\tag{1}$$
This is a specialization of Kaplan and Levy's exact truncated-row gcd. Thus on $[N-R,N+R]$, the supply for *every* independent choice of the two perturbations is precisely the count of levels $q=p^j$ with
$$q/2+R\le N\bmod q <q-R.\tag{2}$$
In particular $q>4R$ is necessary for a contributing level. For ordinary central binomials alone,
$$G_0(L,U)\in\{G(L,U),2G(L,U)\}.$$
The ratio can be two, as $L=1,U=2$ shows. All odd-prime supplies therefore coincide exactly for the two perturbation models.

**Deriving (1) from the classical row theorem.** Pascal recursion shows the gcd over the square equals the gcd over its lower and left edges; the two edges agree by symmetry. Along one edge the function is ${2L+i\choose L}$, $0\le i\le U-L$. Its $k$th forward difference at zero is ${2L\choose L-k}$, with value zero beyond $k=L$. The finite-difference transform and its inverse are integral, hence preserve the gcd. By symmetry this is the gcd of the consecutive entries from column $t=\max(0,2L-U)$ through $2L-t$ in row $2L$. Joris–Oestreicher–Steinig treated general row segments. Kaplan–Levy's Theorems 7 and 9 evaluate exactly this symmetric gcd. [Joris, Oestreicher and Steinig](https://doi.org/10.1016/0022-314X(85)90013-7) · [Kaplan and Levy, Theorems 7 and 9](https://math.colgate.edu/~integers/e14/e14.pdf)

When $U\ge2L$ the truncated gcd equals one and the set in (1) is empty: a carry with $L=hq+r$, $2r\ge q$, puts $(h+1)q\le2L\le U$. For $U<2L$, Kaplan–Levy give one copy of $p$ per $q=p^j$ and nonnegative integer $s$ with $(2s+1)q\le2L$ and $(s+1)q\ge U+1$. Indeed their triangle entries have indices $(i,j')=((2s+1)q,sq)$, with $i\le2L$ and $i-j'\ge U+1$; column zero is their prime-power boundary (5). As $U\ge L$, the inequalities force $s=\lfloor L/q\rfloor=\lfloor U/q\rfloor$ and $2(L\bmod q)\ge q$, and conversely. Formula (2) follows by adding $R$ to the residue of $L=N-R$ on exactly these levels.

**An attaining edge point and comparison with the diagonal.** Fix $L\le x\le y\le U$ and choose the smallest $z\in[L,y]$ at which $v_p$ is maximal on that interval, say $k=v_p(z)$. It is the first multiple of $q=p^k$ at or above $L$. On levels $j\le k$ the pair $(L,z)$ cannot carry, since $z$ is zero modulo $p^j$. At levels $j>k$ there is no multiple of $p^j$ in $[L,y]$, so ordinary remainders increase throughout that interval. Both remainders for $(L,z)$ are no larger than those for $(x,y)$. Kummer gives $v_p{L+z\choose z}\le v_p{x+y\choose y}$. Consequently the minimum is attained among the $O(1+\log_p U)$ edge candidates $z=q\lceil L/q\rceil\le U$, including $q=1$.

Set $m=\lfloor L/q\rfloor$, $n=\lceil L/q\rceil$. At an edge candidate the two high quotients are $m,n$ and the low $k$ digits of $z$ vanish, so $v_p{L+z\choose z}=v_p{m+n\choose n}$. Its associated diagonal candidate has valuation $v_p{2z\choose z}=v_p{2n\choose n}$. When $m=n$ the valuations agree; when $n=m+1$ the second coefficient is precisely twice the first. Thus a minimizing edge candidate gives a diagonal valuation at most $v_p(G)+v_p(2)$, proving the ratio claim. The same argument gives a short direct algorithm for (1). [Lean check for removing aligned powers and the factor of two](AlignedEdge.lean) · [Axiom report](aligned-edge.log) · [11,520 interval–prime comparisons](check_binomial_box.py)

mv2sa #617914 uses the interior $[5/8,7/8)$ for a simultaneous constructive lower bound at both perturbed arguments on its changing cyclotomic polynomial. Formula (2) supplies the exact local criterion on an arbitrary interval; the fixed-polynomial distribution in the companion argument also uses mv2sa's stable Fourier majorant for the very-small-prime tail. [Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396)

For a prescribed divisor $M$ of $\binom{2N}N$, the greatest allowed integer square radius follows without searching centers. For each $p^a\Vert M$ and each central carry level $q=p^j$, compute
$$d_q=\min(N\bmod q-\lceil q/2\rceil,\ q-1-(N\bmod q)).$$
Take the $a$th largest $d_q$ at that $p$, then the minimum of these cutoffs over $p\mid M$ (also cap by $N$ if nonnegative arguments are required). This is exactly the last radius at which $M$ divides every binomial in the square, by (2). In the other direction, if $2M$ divides every central coefficient on an interval then $M$ divides every off-diagonal binomial there as well. If $M$ is odd, the same conclusion already follows by testing $M$ itself centrally. Thus in the earlier [common-divisor constructions](CoprimeRepairs.md), a spare binary copy suffices to upgrade a simultaneous central-divisibility conclusion to independent argument shifts at the same output centers and radius.
