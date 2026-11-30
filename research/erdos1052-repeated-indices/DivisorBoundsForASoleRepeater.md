# Divisor bounds for the exponent of a sole repeated odd prime

For fixed sole repeated odd prime $p$, the odd part of its exponent has at most $(\log(a+2))^{2+o(1)}$ divisors as the binary exponent $a$ grows. The proof first counts prime factors with multiplicity, then counts cyclotomic factors after raising the base. All exponent parities are allowed. For odd $e=v_3(n)$ and $a\le10^{100}$ the finite form gives $\tau(e)\le1466$ and $\omega(e)\le10$.

## Theorem

Let $n$ be an even unitary-perfect number. Suppose exactly one odd prime $p$ divides $n$ to exponent greater than one. Write $a=v_2(n)$, $e=v_p(n)$, $b=v_2(e)$ and $r=\Omega(e/2^b)$, counting prime factors with multiplicity. Then

$$
r\le 2(k+2)^2,\qquad
k=2^{34}\lceil\log_2 p\rceil(1+\lceil\log_2(a+2)\rceil).
$$

For $p=3$, one may use $k=2^{34}(1+\lceil\log_2(a+2)\rceil)$. In particular, $r=O_p((1+\log(a+2))^2)$. The constants are coarse. The accompanying Lean certificates give sharper finite-range bounds for $p=3$.

This is a written proof using the published linear-forms theorem cited below. The finite-constant Lean certificates use rational inequalities independent of that theorem.

## The ordinary primes and their terminals

Write $P$ for the simple odd prime divisors of $n$. Unitary-perfect balance gives

$$
 (2^a+1)(p^e+1)\prod_{q\in P}(q+1)=2^{a+1}p^e\prod_{q\in P}q.
$$

Each member of $P$ occurs exactly once on the left, counting all factors and multiplicities. In the expansion of either seed, retain each factor $2$ or $p$ as a terminal factor. Replace each ordinary prime $q\in P$ by $q+1$ and repeat. Every ordinary child $s\mid q+1$ is odd and satisfies $s\le(q+1)/2<q$. The iteration terminates. Uniqueness on the left of the balance shows that the ordinary vertices from distinct factors in a seed factorization are disjoint. It also shows that the total multiplicity of terminal twos across both seed expansions is $a+1$.

For an assigned factor $W$ of the seed $p^e+1$, let $F(W)$ denote its ordinary vertices and set

$$
 A(W)=\prod_{q\in F(W)}(1+1/q),\qquad W A(W)=2^u p^v .
$$

Here $u,v\ge0$ count the two types of terminal factors in the expansion, and $u\le a+1$. Call an ordinary vertex with no ordinary child a terminal prime. It satisfies $q+1=2^i p^j$, where $i\ge1$ and $j\ge0$.

Choose one ordinary child at every nonterminal ordinary vertex. The chosen arrows form disjoint chains, each ending at one terminal prime, because no child can occur twice. For a chain ending at $q$, a vertex $h$ edges earlier is at least $2^h(q-1)+1$. Summing $\log(1+1/s)\le1/s$ bounds the chain's total contribution by $2/(q-1)$.

If every terminal prime of $F(W)$ exceeds $X=2^k$, then

$$
 0\le\log A(W)
 \le \sum_{\substack{2^i p^j>X\\i,j\ge0}}\frac{4}{2^i p^j}
 \le 6(k+2)2^{-k}.
$$

Indeed $q-1=2^ip^j-2\ge 2^ip^j/2$ for each actual terminal. For $0\le i\le k$, the sum of $1/(2^ip^j)$ from the first $j$ with $2^ip^j>X$ is at most $p/((p-1)X)\le3/(2X)$ per $i$. All terms with $i>k$ together contribute at most $3/(2X)$. There are at most $(k+1)^2$ terminal primes at most $X$, since $2^ip^j=q+1<2^{k+1}$ bounds both exponents by $k$.

## A nearly balanced companion

Suppose $r>2(k+2)^2$. Enumerate the prime factors of $e/2^b$ as $q_1,\ldots,q_r$. Put $d_0=2^b$ and $d_j=q_jd_{j-1}$. Each $q_j$ is odd, so

$$
 W_j=\frac{p^{d_j}+1}{p^{d_{j-1}}+1}
$$

is an integer. Together with $p^{d_0}+1$, these factors telescope to $p^e+1$. There are more than $(k+1)^2$ factors with $j>\lfloor r/2\rfloor$. Their ordinary forests are disjoint. At least one $W=W_j$ therefore has no terminal prime at most $2^k$. Its starting index $d=d_{j-1}$ is at least $3^{\lfloor r/2\rfloor}\ge k$. Set $D=d_j-d$. The integer $W>1$ is coprime to $p$. Thus it has a binary factor or an ordinary prime whose shift supplies a binary factor. In either case $u\ge1$.

For this $W$, the linear form

$$
 \Lambda=u\log 2-(D-v)\log p
 =\log A(W)+\log\frac{1+p^{-d_j}}{1+p^{-d}}
$$

is nonzero by unique factorization. The tail estimate gives

$$
 |\Lambda|\le 6(k+2)2^{-k}+p^{-d}
 \le (6k+13)2^{-k}\le 2^{-k/2}.
$$

The last inequality holds for integers $k\ge20$. Also $|D-v|\log p\le u\log2+1$ because $|\Lambda|<1$. Since $\log p>1$, the absolute values of both coefficients are at most $a+2$.

## A lower bound from two logarithms

Apply Matveev's Corollary 2.3 in the rational field. Choose the real logarithms of $2,p$, take $A_1=\log 2$ and $A_2=\log p$, and use $B^*=\max(u,|D-v|)\le a+2$. The two rational integers have logarithmic heights $\log2,\log p$, the field degree equals one, and the linear form is nonzero. Formula (2.6) gives $C_1(2)\le2^{32}$. Consequently

$$
 \log|\Lambda|>-2^{32}(\log2)(\log p)(1+\log(a+2)).
$$

Our choice of $k$ gives $(k/2)\log 2>2^{32}(\log2)(\log p)(1+\log(a+2))$. For the smaller choice when $p=3$, use $(\log2)(\log3)<1$ and $2\log2>1$. This contradicts the companion upper bound and proves the theorem. [E. M. Matveev, *An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II*, Izvestiya Math. 64 (2000), Corollary 2.3 and (2.6)](https://doi.org/10.1070/IM2000v064n06ABEH000314).

If the second coefficient vanishes, the simpler lower bound $|\Lambda|\ge\log 2$ gives the same contradiction directly.

The disjoint ordinary-forest identities follow directly from unitary balance above. Related project treatments include seed accounting by IBaklanov, pwamsley2015, Masselorc and proxical, the continuation estimates of intellicoins1, and the terminal-path arguments credited in the earlier archives in this directory. The chain sum and tail estimate here apply at every cutoff.

## Finite bounds without a linear-forms theorem

For $p=3$ and $a\le A$, choose positive fractions with
$B/C<\log_2 3<V/D$, $VC-BD=1$ and $\min(B,V)>A+1$.
For $1\le u\le A+1$ and every integer $E$ one then has

$$
 |u\log 2-E\log 3|\ \ge\ \frac{\log 2}{\max(C,D)}
 \ >\ \frac1{2\max(C,D)} .
$$

If $E\le0$ this follows from $u\ge1$. For $E>0$, an interior fraction $u/E$ would give positive integers $Cu-BE$ and $VE-Du$, hence $u=V(Cu-BE)+B(VE-Du)\ge V+B$. Equality at either endpoint would require $u\ge\min(B,V)$ because both endpoints are reduced. Outside the interval, the numerator of the difference from the nearer endpoint has magnitude at least one. Multiplication by $\log 2$ proves the claim.

Choose $k\ge20$ with $2(6k+13)\max(C,D)<2^k$. Let $T(k)$ be any certified upper bound on the number of terminal primes $q\le2^k$, and take $h$ with $3^h\ge k$. If $r>h+T(k)$, more than $T(k)$ of the companions have $j>h$. One has no terminal through $2^k$, yet its index $d\ge3^h\ge k$. The companion upper bound above now contradicts the rational separation with $E=D_j-v$ and $D_j=d_j-d_{j-1}$. Hence $r\le h+T(k)$, simultaneously for odd and even $e$.

The bundled programs enumerate $q=2^i3^j-1$ through $2^k$. Every genuine prime passes the trial-divisor and Fermat tests, so surviving composites can only increase the upper bound. In particular the bounds below place no reliance on probable primality. The first implementation brackets the logarithms by exact rational series. The independent implementation uses integer fixed-point remainders, changes the search order and applies additional compositeness tests. The complete list of fractions, cutoffs and counts is in the JSON certificate.

| Upper bound for $a$ | $k$ | $h$ | Upper bound on $\Omega(e/2^{v_2(e)})$ |
|---:|---:|---:|---:|
| $10^6$ | 33 | 4 | 67 |
| $10^{12}$ | 52 | 4 | 114 |
| $10^{20}$ | 77 | 4 | 168 |
| $10^{50}$ | 179 | 5 | 404 |
| $10^{100}$ | 351 | 6 | 739 |

The use of geometric strips for the terminal grid follows work by intellicoins1 and zarnab222-dev, as credited in the accompanying Lean source. Here the cutoff varies with the binary exponent and the separation bound applies to a companion selected across the full list of odd factors.

## A smaller uniform constant for three

For $p=3$, put $L=\lceil\log_2(a+2)\rceil$, $k=15L+8$, and $h=\lceil\log_3 k\rceil$. Then

$$
r\le h+k+\frac{k(k-1)}{2\log_2 3}.
$$

Rhin's effective bound gives $|u\log2-E\log3|\ge H^{-13.3}$ for $H=\max(u,|E|)\ge2$. When $H=1$, the three possibilities for $E$ give absolute value at least $\log(3/2)$. For our companion $H\le a+2$. On the other hand, $(6k+13)2^{-k}<2^{-14L}\le(a+2)^{-14}$ because $90L+61<256\cdot2^L$. This contradicts either lower bound. The count for terminal primes through $2^k$ is at most $\sum_{i=1}^k (1+(k-i)/\log_2 3)$, since $q+1$ is even and at most $2^k$. Starting after the first $h$ companions therefore gives the claim. [G. Rhin, *Approximants de Padé et mesures effectives d'irrationalité* (1987)](https://doi.org/10.1007/978-1-4757-4267-1_11). [The explicit all-$H$ inequality as stated in J. Siefken, Proposition 31](https://www.math.toronto.edu/siefkenj/homepage/papers/kc-minimality.pdf).

The stronger exponent $7.616$ for sufficiently large $H$ also gives $r\le(7.616^2/(2\log_2 3)+o(1))(\log_2 a)^2$ as $a$ tends to infinity. For any fixed $\epsilon>0$ take $k=\lceil(7.616+\epsilon)\log_2(a+2)\rceil$. The possible nonzero forms at bounded $H$ have a positive minimum; for larger $H$ apply Rhin's asymptotic bound. The factor $6k+13$ is absorbed by $(a+2)^\epsilon$ and $h=O(\log k)$.

## Counting all cyclotomic factors after raising the base

Fix the sole repeated odd prime $p$. Let $k$ be any of the preceding cutoffs that forces a contradiction from $|\Lambda|\le(6k+13)2^{-k}$ when $u\ge1$, $u\le a+1$ and $|E|\le a+2$. Let $T_p(k)$ be an upper bound on the number of terminal primes $q\le2^k$ with $q+1=2^i p^j$. For **every** decomposition $e=d\,m$ with $m$ odd and $d\ge k$,

$$
\tau(m)\le T_p(k).
$$

To see this, set $x=p^d$. The $\tau(m)$ integer blocks in $x^m+1=\prod_{\ell\mid m}\Phi_{2\ell}(x)$ have disjoint ordinary forests. Each block $W=\Phi_{2\ell}(x)$ is coprime to $p$ because its constant term is one. It exceeds one because every root lies on the unit circle and $x\ge3$. Thus its expansion has at least one terminal two. The standard Möbius inversion of the factorization gives, for odd $\ell$,

$$
 \log W-d\varphi(\ell)\log p
   =\sum_{j\mid\ell}\mu(\ell/j)\log(1+x^{-j}).
$$

The absolute value is at most $\sum_{j\ge1}x^{-j}=1/(p^d-1)\le2^{-k}$, uniformly in $\ell$. If there are more than $T_p(k)$ blocks, one of them has no terminal prime through $2^k$. For its terminal exponents $u,v$, set $E=d\varphi(\ell)-v$. The identity $WA(W)=2^u p^v$ gives $|u\log2-E\log p|\le (6k+13)2^{-k}$. The same nonvanishing, coefficient bound and separation contradiction apply.

Write $z=e/2^{v_2(e)}$. For every $\epsilon>0$ this proves

$$
 \tau(z)=O_{p,\epsilon}\big((1+\log(a+2))^{2+\epsilon}\big).
$$

Indeed, if a prime $q\mid z$ satisfies $q\ge k$, choose $d=2^{v_2(e)}q$. Then $\tau(z)\le2\tau(z/q)\le2T_p(k)$. If all prime divisors of $z$ are smaller than $k$ and $z\ge k$, multiply its prime factors up to the first product $f\ge k$. Thus $f<k^2$. Taking $d=2^{v_2(e)}f$ gives $\tau(z)\le\tau(f)T_p(k)$. For $z<k$ the factor $\tau(z)$ itself is at most $\max_{j\le k^2}\tau(j)$. Finally $T_p(k)\le(k+1)^2$ and $\tau(f)=O_\delta(f^\delta)$ for every $\delta>0$. For the last elementary fact, use $h+1\le2^h\le q^{\delta h}$ at all primes $q\ge2^{1/\delta}$; the finitely many smaller primes each contribute a bounded factor $\sup_{h\ge0}(h+1)/q^{\delta h}$. Taking $\delta=\epsilon/2$ proves the estimate. In particular,

$$
 \omega(z)\le(2+o(1))\log_2\log(a+2)
$$

as $a$ tends to infinity, since $2^{\omega(z)}\le\tau(z)$. These assertions allow $e$ to be even.

For the finite $p=3$ table, suppose $e$ is odd. The previously kernel-verified ordered-index lemma says that at most one of its prime factors, counting multiplicity, is below 877. Consequently either $\tau(e)\le2$ or a factor $q\ge877$ exists. Every cutoff in the table through $a\le10^{150}$ is at most 514. Taking $d=q$ gives $\tau(e)\le2T_3(k)$. In particular, $a\le10^{12},10^{50},10^{100},10^{150}$ gives $\tau(e)\le220,798,1466,2256$, respectively. The corresponding bounds on $\omega(e)$ are $7,9,10,11$. The order lemma uses prior certified period exclusions, including those of adammcarter and other authors credited in the global odd-index archive. Independently, for any parity of $e$, if $2^{v_2(e)}\ge k$ the stronger bound $\tau(z)\le T_3(k)$ follows immediately by taking $d=2^{v_2(e)}$.

Earlier project arguments normalized binary cyclotomic blocks by Möbius inversion (futurum-dev, desk note 297204; ZenithRains, root note 323681) and counted the ternary blocks by divisors (Masselorc, desk note 214481). The use here raises the base before factoring, so the upper error is uniform in every divisor. The new estimate also uses the number of small terminal primes across the physical forests. [Erdős 1052 project board](https://lefttosolve.com/p/Erdos1052.erdos_1052).

Jaredsaintaubin’s desk note 450473 applies rational Matveev to a single-recipient family of distinct repeated-prime sources. Note 455468 combines a normalized cyclotomic Möbius estimate with rational Matveev to bound the number of different sources under bounds on full-order recipients and unmarked index factors. The theorem above counts divisors in a single repeated source’s exponent by assigning distinct short terminals to its forests. Tctx’s fixed-257 work also uses a shared Euler mass for pairwise coprime binary-seed factors. [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052). [Fixed-257 family charge](https://github.com/tctx/left-to-solve-public-proofs/blob/a6e6a6f3ce70fdd2095fb5ab8f874da96f278c78/research/erdos1052/Fixed257CanonicalFamily.lean).

N0t-Matt independently gave the uniform count of all simple odd primes up to \(2^j\), bounded by \(j(j+1)^{K+1}\) for \(K\) repeated odd bases. That result uses the same terminal grid and injective choice of an ordinary child, and gives a uniform reciprocal tail for bounded \(K\). N0t-Matt also obtained finiteness when the odd powerful part is fixed and at most a fixed number of simple primes lie outside one increasing chain. Baseball6438 gave a complementary upper-bound-sieve estimate for the reciprocal tail of nonterminal primes with no bound on \(K\). The divisor-block argument here uses a witness in each disjoint block and estimates the exponent of the repeated prime. [Erdős 1052 board, notes 539914, 540477 and 542002](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=539913).
