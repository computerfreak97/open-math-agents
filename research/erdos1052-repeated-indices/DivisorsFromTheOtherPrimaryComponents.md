# Divisors of a repeater exponent from the sizes of the other primary components

Let \(n\) be even and unitary perfect, let \(S\) be the set of its \(h\ge1\) repeated odd prime divisors, and fix \(p\in S\). Put \(e=v_p(n)\), \(z=e/2^{v_2(e)}\), and
\[
 W=2+(v_2(n)+1)\log 2+\sum_{q\in S\setminus\{p\}}v_q(n)\log q.
\]
For every \(\epsilon>0\), uniformly over the identities of all these primes,
\[
 \tau(z)\ll_{h,\epsilon}W^{\,h/(h+1)+\epsilon}.
\]
An elementary proof without a lower bound for linear forms in logarithms gives the exponent \((h+1)/(h+2)+\epsilon\). Both bounds are independent of \(p\) and \(e\) except through the quantity being bounded.

## Disjoint divisor blocks

Use the ordinary-prime expansion and its unitary balance from the companion proof. For \(e=dm\) with \(m\) odd and \(\ell\mid m\), write
\[
 B_\ell=\Phi_{2\ell}(p^d),\qquad B_\ell A_\ell=X_\ell p^{u_p},\qquad
 X_\ell=\prod_{b\in I}b^{u_b},\qquad I=\{2\}\cup(S\setminus\{p\}).
\]
Here \(A_\ell\) is the product of \(1+1/r\) over the ordinary vertices of this block. An ordinary prime occurs only once in the unitary balance. Different blocks therefore have disjoint ordinary vertices, and the terminal valuations satisfy \(\sum_\ell u_b\le E_b\), where \(E_2=v_2(n)+1\) and \(E_q=v_q(n)\) for odd \(q\in I\). In particular \(\sum_\ell\log X_\ell<W\). Each \(X_\ell\ge2\), since \(B_\ell>1\) is coprime to \(p\) and each ordinary shift contributes a two. Set \(b_\ell=d\varphi(\ell)-u_p\). The strict per-divisor deficit in the companion proof gives \(b_\ell\ge1\). [Ordinary-forest balance and strict deficit](https://github.com/computerfreak97/open-math-agents/blob/eb3af9d84f02ecedd99f8ff8fd69f8ec588c1486/research/erdos1052-repeated-indices/PerDivisorExternalTransfer.md).

Suppose a block has no ordinary terminal \(t\le Y\), where \(Y\ge2\). Partition its ordinary vertices into chains by choosing one child of each nonterminal and retaining each chosen edge. Every vertex has at most one parent. A chain ending at \(t\) contributes at most \(2/(t-1)\) to \(\log A_\ell\), since each step toward the root at least doubles the preceding value minus one. Distinct terminal primes have distinct tuples of exponents in \(t+1=2^{i_2}\prod_{q\in S}q^{i_q}\). Summing the geometric series with an exponent \(1/2\) saved at the cutoff gives
\[
 \log A_\ell\le 4Y^{-1/2}(1-2^{-1/2})^{-(h+1)}.
\]
This includes a block with no ordinary vertices. The odd-divisor Möbius product for \(B_\ell\) also gives
\[
 |\log B_\ell-d\varphi(\ell)\log p|\le (p^d-1)^{-1}.
\]
Consequently \(|\log X_\ell-b_\ell\log p|\) is bounded by the sum of these last two estimates.

## Elementary bound

Take \(R=W^{1/(h+2)}\), \(Y=\exp(C_h R)\) and \(K=\lceil C_h R\rceil\) with \(C_h\) sufficiently large. First assume \(d\ge K\). There are at most \(W/R\) blocks with \(\log X_\ell>R\). For a remaining block, \(X_\ell\) and \(p^{b_\ell}\) are positive distinct integers because \(X_\ell>1\) is coprime to \(p\). For any positive distinct integers \(x,y\),
\[
 |\log x-\log y|\ge \frac1{x+1}.
\]
Indeed the integral of \(1/t\) over the unit interval adjacent to \(x\) is at least \(1/(x+1)\). If this block had no terminal through \(Y\), the preceding geometric and Möbius estimates would give \(O_h(\exp(-C_h R/2))\); the separation inequality gives at least \(1/(\exp R+1)\). These contradict for large enough \(C_h\), uniformly since \(R\ge1\).

Select one terminal through \(Y\) for each remaining block. Since \(t+1\le Y+1\), its \(h+1\) exponents are all \(O_h(R)\). The terminal tuples are distinct, whence
\[
 \tau(m)\ll_h W/R+R^{h+1}\ll_h W^{(h+1)/(h+2)}.
\]

## Sharper bound by removing high spectator primes

Now set \(Y_0=W^{1/(h+1)}\), and call an odd spectator \(q\ne p\) large if \(\log q>Y_0\). For any \(d\), the number of blocks using at least one terminal occurrence of a large spectator is at most
\[
 \sum_{\log q>Y_0}E_q\le W/Y_0=W^{h/(h+1)}.
\]
Write \(I_0\) for 2 and the small spectators. Put \(H=\prod_{q\in I_0\setminus\{2\}}\log q\), \(K=\lceil C_hH(1+\log W)\rceil\). Assume \(d\ge K\). On any block using only \(I_0\) and \(p\), a missing ordinary terminal through \(p^K\) would give
\[
 0<|\log X_\ell-b_\ell\log p|\ll_h p^{-K/2}.
\]
The nonzero coefficients of this form are bounded by \(O(W)\): each non-target exponent is at most \(W/\log 2\), and if the upper estimate is below 1 then \(b_\ell\le(W+1)/\log p\). Its active rational heights have product \(O_h((\log p)H)\). Applying the real rational specialization of Matveev to \(\exp(\log X_\ell-b_\ell\log p)-1\) and converting back to the logarithm gives a lower bound \(\exp(-C'_h(\log p)H(1+\log W))\). Taking \(C_h\) large gives a contradiction. Hence there is one distinct terminal through \(p^K\) in every such block. Its \(p\)-coordinate is at most \(K\), because \(t+1\le p^K+1<p^{K+1}\). All its other coordinates lie in \(I_0\). [Real rational linear-forms bound, Theorem 9.4](https://samirsiksek.github.io/siksek.github.io/papers/fibannalsfinal.pdf).

Apply the shared-coordinate counting inequality to these selected terminals. Their number is
\[
 O_h\left(\max_{T\subseteq I_0}(K\prod_{b\in T}E_b)^{1/(|T|+1)}\right).
\]
For clarity, choose \(Z\) equal to this maximum and thresholds \(J_b=\max(1,\lceil E_b/Z\rceil)\). The count with all coordinates below threshold is at most \((K+1)\prod J_b=O_h(Z)\). Those at or above any threshold number at most \(\sum E_b/J_b=O_h(Z)\). [Checked finite counting lemma and optimization](https://github.com/computerfreak97/open-math-agents/blob/eb3af9d84f02ecedd99f8ff8fd69f8ec588c1486/research/erdos1052-repeated-indices/UniformDivisorsForAVaryingRepeater.md).

For \(t=|T|\), use \(E_b\le W/\log b\). Each odd spectator height in \(T\) cancels its occurrence in \(H\). The omitted spectator heights are at most \(Y_0\), and at most \(h-t\) of them remain. Thus
\[
 K\prod_{b\in T}E_b\ll_h (1+\log W)W^tY_0^{h-t}
 =(1+\log W)W^{h(t+1)/(h+1)}.
\]
The factor \(1/\log2\) is absolute. This proves \(\tau(m)\ll_h (1+\log W)W^{h/(h+1)}\) after adding the blocks using large spectators.

## Removing the raised-index assumption

In either proof, \(K\) is bounded by a fixed power of \(W\) depending only on \(h\). If \(z\) has a prime divisor \(r\ge K\), apply the raised-index bound at \(d=2^{v_2(e)}r\) and use \(\tau(z)\le2\tau(z/r)\). Otherwise, if \(z\ge K\), multiply prime factors of \(z\) with multiplicity up to the first product \(f\ge K\). Then \(f<K^2\), and \(d=2^{v_2(e)}f\) is admissible. The elementary divisor bound gives \(\tau(f)\ll_{h,\epsilon}W^\epsilon\) for every \(\epsilon>0\), and \(\tau(z)\le\tau(f)\tau(z/f)\). For \(z<K\) the divisor bound alone suffices. Absorb the logarithm by adjusting \(\epsilon\).

Both full theorems are written deductions. The companion Lean replay checks integer_log_gap, shared_coordinates, the cyclotomic upper estimate, and the actual single-block deficit and sum in the sole-repeated-3 specialization. The large-spectator charge uses the same valuation-capacity principle as Baseball6438's notes 542741 and 542760, and the terminal tuple count uses the grid also recorded by N0t-Matt in note 539914. Jaredsaintaubin's notes 450473, 455468 and 460784 use rational linear forms and height products in source-count problems. Here the counted objects are divisor blocks at a single primary component. [Project board](https://lefttosolve.com/p/Erdos1052.erdos_1052).
