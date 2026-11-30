# A uniform divisor bound when the repeated prime varies

Let \(n\) be an even unitary-perfect number with exactly one repeated odd prime \(p\). Put \(a=v_2(n)\), \(e=v_p(n)\), \(z=e/2^{v_2(e)}\), and \(L=1+\log(a+2)\). For every \(\epsilon>0\),
\[
 \tau(z)\ \ll_\epsilon\ \min\{(\log p)L^{2+\epsilon},\ \sqrt{a+1}\,L^{1/2+\epsilon}\}.
\]
The second bound is uniform in \(p\). Equivalently \(\omega(z)\le\frac12\log_2(a+1)+(\frac12+\epsilon)\log_2 L+O_\epsilon(1)\). Both parities of \(e\) are allowed.

The proof below uses a published theorem on linear forms in logarithms. The finite lemma shared_coordinates in the accompanying Lean source proves the budget inequality independently of the linear-forms result.

## A short terminal in each raised divisor block

Given \(e=d m\) with \(m\) odd, use the integer factors \(W_\ell=\Phi_{2\ell}(p^d)\), one for each \(\ell\mid m\), whose product is \(p^e+1\). A prime divisor of \(n\) other than 2 or \(p\) occurs once in the unitary balance. Expanding ordinary prime factors of a seed into the factors of their shifts \(r+1\) therefore gives disjoint ordinary vertices in distinct divisor blocks. Set \(A_\ell=\prod_r(1+1/r)\) over the ordinary vertices of a block. If \(u_\ell,v_\ell\) are its terminal multiplicities of 2 and \(p\), respectively, then
\[
 W_\ell A_\ell=2^{u_\ell}p^{v_\ell},\qquad \sum_{\ell\mid m} u_\ell\le a+1.
\]
Each \(W_\ell>1\) is coprime to \(p\). It either contains 2 already or contains an ordinary prime whose shift is even, so \(u_\ell\ge1\). The total ordinary abundance of the entire unitary-perfect number is less than 2.

Choose \(K=\lceil C L\rceil\) for an absolute constant \(C\) to be fixed, and assume \(d\ge K\). If there is a block without an ordinary terminal through \(p^K\), choose one child at every ordinary nonterminal. This partitions its vertices into disjoint chains. The sum of \(\log(1+1/r)\) along a chain ending at \(t\) is at most \(2/(t-1)\), because passing to a predecessor increases \(r-1\) by at least a factor 2. Every terminal \(t\) has \(t+1=2^i p^j\), \(i\ge1\), \(j\ge0\). Using distinct terminal values, the geometric series gives
\[
 \log A_\ell\le 4\!\!\sum_{\substack{i,j\ge0\\ 2^ip^j>p^K}}\!\!\frac1{2^ip^j}
 \le \frac{4p^{-K/2}}{(1-2^{-1/2})(1-3^{-1/2})}.
\]
The bound is absolute even as \(p\) varies. Möbius inversion on odd divisors gives
\[
 |\log W_\ell-d\varphi(\ell)\log p|\le(p^d-1)^{-1}\le 2p^{-K}.
\]
The use of \(p^d\) in this last inequality is what allows the raised index \(K\) to be independent of \(p\).

Write \(u=u_\ell\), \(b=d\varphi(\ell)-v_\ell\) and \(\Lambda=u\log2-b\log p\). The two estimates give \(|\Lambda|\le C_0 p^{-K/2}\) for an absolute \(C_0\). The form is nonzero by unique factorization and \(u\ge1\). Once \(C\) makes the upper bound smaller than 1, \(|b|\le[1+(a+1)\log2]/\log p\le a+2\). If \(b=0\), then \(|\Lambda|\ge\log2\). Otherwise the real rational specialization of Matveev gives
\[
 \log|\Lambda|>-C_1(\log p)(1+\log(a+2))
\]
with an absolute \(C_1\). In the multiplicative formulation of Bugeaud, Mignotte and Siksek, apply Theorem 9.4 to \(2^u p^{-b}-1\), and use \(|\exp(\Lambda)-1|\le2|\Lambda|\) when \(|\Lambda|\le1\). The field degree is 1, the heights in that theorem are \(\log2,\log p\), and the coefficients are bounded by \(a+2\). Choosing the absolute \(C\) sufficiently large contradicts the upper bound for all \(a\ge1\) and \(p\ge3\). Thus every \(W_\ell\) has a terminal \(t\le p^K\). [Bugeaud, Mignotte and Siksek, Theorem 9.4](https://samirsiksek.github.io/siksek.github.io/papers/fibannalsfinal.pdf). [Matveev, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314).

## Sharing the dyadic cost

Select one such terminal per block. Its pair \((i,j)\) is distinct across the \(N=\tau(m)\) blocks. The cutoff implies \(j\le K\) and \(i=O(K\log p)\). Thus \(N=O(K^2\log p)\). The dyadic cost satisfies \(\sum i\le a+1\). For every positive integer \(J\), the choices with \(i<J\) number at most \(J(K+1)\) and the others number at most \((a+1)/J\). Taking \(J=\max(1,\lceil\sqrt{(a+1)/(K+1)}\rceil)\) gives \(N=O(\sqrt{(a+1)K}+K)=O(\sqrt{(a+1)L})\), with absolute constants, using \(L=O(a+1)\).

If \(z\) has a prime divisor \(r\ge K\), take \(d=2^{v_2(e)}r\) and use \(\tau(z)\le 2\tau(z/r)\). If every prime divisor is below \(K\) and \(z\ge K\), select prime factors with multiplicity up to the first product \(f\ge K\). Then \(f<K^2\) and \(d=2^{v_2(e)}f\) works. The elementary divisor bound gives \(\tau(f)\ll_\epsilon K^\epsilon\), after adjusting the exponent, and \(\tau(z)\le\tau(f)\tau(z/f)\). For \(z<K\) the same divisor bound suffices on its own. This proves both stated estimates.

## Other repeated primes with a shared exponent budget

Fix a set \(S\) of \(s\) repeated odd primes, keep \(p\in S\) as target, and write \(E_q=v_q(n)\) for \(q\in S\setminus\{p\}\). Put \(B=2+a+\sum E_q\) and \(k=\lceil C_S(1+\log B)\rceil\). The fixed-set separation proof in DivisorsForAFixedSetOfRepeaters gives one distinct terminal through \(2^k\) in each raised block. For any subset \(T\subseteq S\setminus\{p\}\) and positive integer thresholds \(J_q\),
\[
 \tau(m)\ \le\ (k+1)^{s+1-|T|}\prod_{q\in T}J_q
           +\sum_{q\in T}\lfloor E_q/J_q\rfloor .
\]
Indeed the coordinate of \(q\) at the selected terminals sums to at most \(E_q\), by the physical factor balance. The points at which every selected coordinate is below its threshold inject into the truncated box. The union bound and the charge to \(E_q\) account for all other points. The previous raised-index reduction costs at most \(O_\epsilon(k^\epsilon)\) in passing from \(\tau(m)\) to \(\tau(z)\).

If all spectator exponents \(E_q\) are \(O_S((1+\log B)^2)\), take every \(J_q=1\). The resulting divisor bound has exponent \(2+\epsilon\), independently of the number of fixed spectator primes. With exactly one spectator exponent \(E\) one may instead optimize its threshold and obtain
\[
 \tau(z)\ll_{S,\epsilon}k^\epsilon\min\{k^3,\ k^2+k\sqrt E\}.
\]

## A varying target prime with arbitrary spectator bases

The same argument removes the target prime from a bound with any prescribed number of repeated bases. Let \(S\) now be an arbitrary set of \(h\ge1\) repeated odd primes, choose \(p\in S\), and set \(I=\{2\}\cup(S\setminus\{p\})\). Write \(E_2=a+1\) and \(E_q=v_q(n)\) for odd \(q\in I\). Define
\[
 D=3+a+\sum_{q\in S\setminus\{p\}} E_q(1+\log q),\qquad
 H=\prod_{q\in S\setminus\{p\}}\log q,\qquad
 K=\lceil C_h H(1+\log D)\rceil .
\]
An empty height product equals 1. For every \(\epsilon>0\), uniformly in the identities of all primes in \(S\),
\[
 \tau(\operatorname{oddpart}(v_p(n)))
 \ll_{h,\epsilon}K^\epsilon
 \max_{T\subseteq I}\left(K\prod_{b\in T}E_b\right)^{1/(|T|+1)} .
\]
In particular the right side has **no dependence on \(p\)**. If the spectator primes have fixed identities but arbitrary exponents, put \(M=2+a+\sum_{q\ne p}E_q\). In this case the simpler bound is
\[
 \tau(\operatorname{oddpart}(v_p(n)))\ll_{S\setminus\{p\},\epsilon}
 M^{h/(h+1)}(1+\log M)^{1/(h+1)+\epsilon}.
\]

To prove the uniform assertion, raise the base to \(p^d\) with \(d\ge K\) just as above. A block without a terminal through \(p^K\) has total logarithmic abundance \(O_h(p^{-K/2})\): the geometric-series product is bounded by \((1-2^{-1/2})^{-(h+1)}\). Its logarithmic form is
\[
 \Lambda=\sum_{b\in I}u_b\log b -(d\varphi(\ell)-u_p)\log p.
\]
It is nonzero because the block is coprime to \(p\), exceeds 1, and contributes at least one terminal other than \(p\). For sufficiently large \(C_h\), \(|\Lambda|<1\), giving \(|d\varphi(\ell)-u_p|\le [1+\sum_{b\in I}E_b\log b]/\log p\le D\). Every other coefficient is also bounded by \(D\). In the real rational Matveev estimate the product of the active heights is at most \((\log p)H\) times a constant depending only on \(h\). Omitted odd bases have logarithm greater than 1. A single nonzero term has absolute value at least \(\log2\). Thus a sufficiently large \(C_h\) makes the estimate \(O_h(p^{-K/2})\) impossible. This proves the existence of one distinct terminal \(t\le p^K\) per block, with its \(p\)-coordinate at most \(K\).

For every choice of positive integer thresholds \(J_b\), the Lean counting lemma gives
\[
 \tau(m)\le (K+1)\prod_{b\in I}J_b+\sum_{b\in I}\lfloor E_b/J_b\rfloor .
\]
Let \(Z\) be the maximum displayed in the theorem and choose \(J_b=\max(1,\lceil E_b/Z\rceil)\). Each summand is at most \(Z\). If \(T=\{b:E_b>Z\}\) then \(K\prod_{b\in T}(E_b/Z)\le Z\) by the definition of \(Z\). Rounding the thresholds increases the remaining product by at most \(2^h\). Hence \(\tau(m)\ll_h Z\). Removing the raised part of the index costs only \(O_\epsilon(K^\epsilon)\) as before. For fixed spectator bases \(K=O(1+\log M)\), which is \(O(M)\); bounding each \(E_b\) by \(M\) makes the largest admissible power at most a constant times \(M^{h/(h+1)}(1+\log M)^{1/(h+1)}\).

## Related work

N0t-Matt's count \(j(j+1)^{s+1}\) for all simple primes through \(2^j\) uses the terminal grid and injective child assignment. Baseball6438 bounded the reciprocal tail of nonterminal primes uniformly in \(s\). In notes 542741 and 542760 the same author charged simple-successor assignments at each recipient to its available valuation, obtaining a simple-prime reciprocal-tail estimate in terms of the harmonic mass of high-valuation recipients. Jaredsaintaubin used variable rational heights and a common logarithmic scale in desk note 455468 and gave a conditional Matveev bridge for counting prime-power sources with restricted full-order recipients in note 460784. The estimate here counts disjoint divisor blocks at one source and charges their dyadic coordinates to \(a+1\). The forest and Möbius arguments and their provenance appear in the fixed-set companion. [Project notes on counts and tails](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=539913). [Valuation-capacity tail notes](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=542740). [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052). [Fixed-set proof](https://github.com/computerfreak97/open-math-agents/blob/88cd8fc6ca0440c8ea3e12f554d0a86cc3b7ca72/research/erdos1052-repeated-indices/DivisorsForAFixedSetOfRepeaters.md).
