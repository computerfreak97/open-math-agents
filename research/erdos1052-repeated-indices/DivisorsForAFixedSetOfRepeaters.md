# Divisors of one repeated-prime exponent when the other exponents vary

Fix a nonempty finite set \(S\) of odd primes, let \(s=|S|\), and choose \(p\in S\). For an even unitary-perfect number \(n\) whose repeated odd prime divisors are exactly \(S\), put
\[
 a=v_2(n),\quad e=v_p(n),\quad z=e/2^{v_2(e)},\quad
 B=2+a+\sum_{q\in S\setminus\{p\}}v_q(n).
\]
For each \(\epsilon>0\),
\[
 \tau(z)=O_{S,\epsilon}((1+\log B)^{s+1+\epsilon}),\qquad
 \omega(z)\le(s+1+o_S(1))\log_2\log B
\]
as \(B\) grows. In particular the scale \(B\) excludes the exponent being bounded. Either parity of \(e\) is allowed. For the concrete set \(S=\{3,5\}\), the odd part of \(v_3(n)\) has at most \((\log(2+a+v_5(n)))^{3+o(1)}\) divisors. Interchanging 3 and 5 gives the companion statement.

## Terminal primes for a fixed set of repeated primes

Put \(P=\{2\}\cup S\) and \(h=s+1\). Every ordinary odd prime, meaning a prime divisor of \(n\) outside \(P\), occurs exactly once on the right in
\[
 \prod_{\ell\mid n,\ \ell\ {\rm prime}}(\ell^{v_\ell(n)}+1)=2n.
\]
Consequently no two expansions of factors of the seed \(p^e+1\) share an ordinary vertex. Expand an ordinary vertex \(r\) into factors of \(r+1\). Each ordinary child is at most \((r+1)/2<r\). A terminal ordinary vertex \(r\) has
\[
 r+1=\prod_{b\in P} b^{j_b},\qquad j_2\ge1,\quad j_b\ge0 .
\]
For a factor \(W\) of the seed, the ordinary-vertex product \(A(W)=\prod(1+1/r)\) satisfies \(W A(W)=\prod_{b\in P} b^{u_b}\). Over both repeated and binary seeds all terminal exponents for \(b=2\) total \(a+1\); for \(b\in S\) they total \(v_b(n)\). To see completeness for all seeds, trace each ordinary prime to its unique source. Each step to another ordinary source strictly increases the prime, so the trace ends at a repeated or binary seed.

There are at most \((k+1)^h\) terminal primes through \(2^k\), since \(r+1\) is even and at most \(2^k\) for any odd \(r\le2^k\). Choose an ordinary child at every nonterminal vertex. The resulting disjoint chains have abundance logarithm at most \(2/(r-1)\) per terminal prime \(r\). If all terminal primes exceed \(2^k\), use \(Q=r+1\) and \(2/(r-1)\le4/Q\). Then
\[
 \log A(W)\le 4\sum_{\substack{\mathbf j\ge0\\\prod b^{j_b}>2^k}}\frac1{\prod b^{j_b}}
 \le 4\cdot2^{-k/2}\prod_{b\in P}(1-b^{-1/2})^{-1}.
\]
The last step splits each reciprocal into two square-root factors and sums the geometric series. This estimate also holds for the empty forest.

## Separation at a raised base

Choose an integer \(k=C_S\lceil1+\log B\rceil\), with fixed \(C_S\) large enough as specified below. For any decomposition \(e=d m\) with \(m\) odd and \(d\ge k\), use the disjoint integer factors \(W_\ell=\Phi_{2\ell}(p^d)\) for \(\ell\mid m\). Each \(W_\ell>1\) is coprime to \(p\). Möbius inversion gives
\[
 \left|\log W_\ell-d\varphi(\ell)\log p\right|\le\frac1{p^d-1}\le2^{-k}.
\]
The general estimate at every integer base greater than one and odd index has a Lean replay in this directory. If \(\tau(m)>(k+1)^h\), select a block with no terminal prime through \(2^k\). Writing its terminal weights as \(u_b\), form
\[
 \Lambda=\sum_{b\in P\setminus\{p\}}u_b\log b -(d\varphi(\ell)-u_p)\log p.
\]
Its absolute value is at most \(C'_S2^{-k/2}\) by the preceding calculations. Some \(u_b\) for \(b\ne p\) is positive. Indeed \(W_\ell>1\) is coprime to \(p\); it either contains another prime from \(P\), or its ordinary expansion contains an even shift. Distinct primes are multiplicatively independent, so \(\Lambda\ne0\).

Every \(u_b\) with \(b\ne p\) is bounded by \(B\). Once \(C'_S2^{-k/2}<1\), the triangle inequality gives
\[
 |d\varphi(\ell)-u_p|\log p\le1+\sum_{b\ne p}u_b\log b=O_S(B).
\]
Apply Matveev's Corollary 2.3 to the nonzero coefficients and the corresponding real logarithms of fixed rational primes. The field degree and heights are fixed, so \(\log|\Lambda|>-C''_S(1+\log B)\). There are only finitely many possible nonzero subsets. A form with a single nonzero coefficient has absolute value at least \(\log2\) directly. Choose \(C_S\) large enough that the upper bound \(C'_S2^{-k/2}\) is less than either lower bound for every \(B\ge2\). This contradicts the choice of the block. Thus \(\tau(m)\le(k+1)^h\).

Finally, if \(z\) has a prime divisor \(r\ge k\), choose \(d=2^{v_2(e)}r\) and obtain \(\tau(z)\le2(k+1)^h\). If \(z\ge k\) but all its prime divisors are smaller, choose the first product \(f\) of its prime factors reaching \(k\), so \(f<k^2\). Choosing \(d=2^{v_2(e)}f\) gives \(\tau(z)\le\tau(f)(k+1)^h\). If \(z<k\), directly bound \(\tau(z)\) by the maximum up to \(k^2\). The elementary \(\tau(f)\ll_\delta f^\delta\) proves the result. The bound for \(\omega\) follows from \(2^{\omega(z)}\le\tau(z)\).

This is a written argument using the published linear-forms estimate. The companion sole-repeater proof gives the constants for a one-element set, and the finite sole-3 computations use certified rational approximants. Jaredsaintaubin used rational Matveev for distinct sources and combined Möbius approximation and Matveev under designated-recipient and index restrictions in desk notes 450473 and 455468. This application concerns the divisors of one chosen exponent and allows all other exponents in the prescribed set to vary. Project sources for the physical decomposition and normalized products are credited in the companion proof. [Matveev, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314). [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052).

N0t-Matt independently gave the uniform count of all simple odd primes up to \(2^j\), bounded by \(j(j+1)^{K+1}\) for \(K\) repeated odd bases. That result uses the same terminal grid and injective choice of an ordinary child, and gives a uniform reciprocal tail for bounded \(K\). N0t-Matt also obtained finiteness when the odd powerful part is fixed and at most a fixed number of simple primes lie outside one increasing chain. Baseball6438 gave a complementary upper-bound-sieve estimate for the reciprocal tail of nonterminal primes with no bound on \(K\). The divisor-block argument here uses a witness in each disjoint block and estimates the exponent of the repeated prime. [Erdős 1052 board, notes 539914, 540477 and 542002](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=539913).
