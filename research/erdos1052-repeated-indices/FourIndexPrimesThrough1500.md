# Four distinct prime divisors through binary exponent 1500

Let \(n\) be unitary perfect, let \(3\) be its only repeated odd prime, and let \(e=v_3(n)\) be odd. Write \(a=v_2(n)\). Then

\[
 a\le1500\quad\Longrightarrow\quad \tau(e)\le31,\quad\omega(e)\le4 .
\]

At \(a\le10^4\) we obtain \(\tau(e)\le35\). A second certificate gives \(\tau(e)\le119,405,739,1131\) at \(a\le10^{12},10^{50},10^{100},10^{150}\), respectively. All the displayed finite inequalities have two exact arithmetic replays. The complete application at a≤1500 now also has a standard-axiom Lean proof in the accompanying kernel replay. The other finite cutoffs below have a written deduction and independent computational checks. The earlier all-divisor-budget archive verifies the ordinary-forest decomposition, Möbius inversion, the three-terminal minimum, and the restrictions on small index primes in Lean.

## The possible small terms

For each \(\ell\mid e\), let \(W_\ell=\Phi_{2\ell}(3)\), and let \(A_\ell\) be the abundance product of the ordinary primes in the expansion of \(W_\ell\). The forest identity gives \(W_\ell A_\ell=2^{u_\ell}3^{v_\ell}\). The ordinary forests are pairwise disjoint. The total binary weight over all blocks is at most \(a+1\). The first block is \(4\) and spends two units. Every other block has \(u_\ell\ge3\) by the previously checked TernaryBlocks.each_three.

There is at most one prime factor of \(e\), counted with multiplicity, below 877. It belongs to \(\{3,5,7,11,13,19\}\). This uses the certified index periods, including earlier work of adammcarter. For nontrivial \(\ell\), the identity
\[
 \log W_\ell-\varphi(\ell)\log3
   =\sum_{j\mid\ell}\mu(\ell/j)\log(1+3^{-j})
\]
therefore has only the \(j=1\) term and possibly the term at the unique small prime \(q\) before 877. All the others together have absolute value at most
\(\epsilon=\sum_{j\ge877}3^{-j}=1/(2\cdot3^{876})\).
If \(q\mid\ell\), its coefficient is \(-\mu(\ell)\), because \(q\) then occurs exactly once in \(\ell\). Put \(\nu=\mu(\ell)\), \(U=u_\ell-2\nu\), \(y=\log2/\log3\), \(\beta_q=\log(1+3^{-q})/\log3\). We have \(1\le U\le a+3\). For some integer \(E\),
\[
 \big| \log A_\ell-(Uy-E+\gamma)\log3\big|\le\epsilon,
 \qquad \gamma=0\ \hbox{or}\ \nu\beta_q.
\]
This follows by substituting \(\log(4/3)=2\log2-\log3\) into the Möbius identity. In particular \(\operatorname{dist}(Uy+\gamma,\mathbb Z)\log3\le\log A_\ell+\epsilon\).

## Divisor bound at large finite cutoffs

For each of the fourteen values \(A\) in the inhomogeneous-divisor-bounds JSON certificate, take the supplied integers \(R,Q\) for each possible shift. They satisfy \(Q>A+3\), \(\gcd(R,Q)=1\). Put \(d=|Qy-R|\). When \(\gamma=0\), the integer \(UR-EQ\) is nonzero, so \(|Uy-E|\ge(1-(A+3)d)/Q\). For \(\gamma=\pm\beta_q\), the distance of \(Q\beta_q\) from the integers gives
\[
 |Uy-E+\gamma|\ge\frac{\operatorname{dist}(Q\beta_q,\mathbb Z)-(A+3)d}{Q}.
\]
Each resulting lower bound exceeds \(6(k+2)2^{-k}+\epsilon\) in its row. We used \(\log3>1\). A block without a terminal prime through \(2^k\) would have \(\log A_\ell\le6(k+2)2^{-k}\) by the chain and grid bound in the companion note DivisorBoundsForASoleRepeater. Thus every nontrivial block needs its own terminal prime through that cutoff. Counting the survivors \(T\) in the certified sieve gives \(\tau(e)\le T+1\). The extra unit counts the first block.

## Shared budget for \(a\le1500\)

Let \(S=2^{80}\). For each possible \(u\) from \(3\) to \(A+1\), both programs compute a certified lower bound \(g(u)/S\) for the distance of \((u-2\nu)y+\gamma\) from the integers, uniformly in the possible shifts. As \(\log3>1\), this guarantees \(g(u)\le S(\log A_\ell+\epsilon)\) whenever \(u_\ell=u\). Each row supplies nonnegative rational \(c\) and positive rational \(C\) such that
\[
 cu+g(u)-1\ge C\ge3c .
\]
Here \(S\epsilon<1\). For every nontrivial block this implies \(C\le c u_\ell+S\log A_\ell\).

Fix \(k\) and let \(M\) be the number of nontrivial blocks whose forest has a terminal prime at most \(2^k\). These use at least \(3M\) binary units. Distinct forests are disjoint, so \(M\le T\), the certified upper count of such primes. All unmarked blocks together have \(S\sum\log A_\ell\le B\). To check \(B\), the programs use \(2/(q-1)\) for each chain ending at \(q\), sum the upward-rounded contributions of all surviving terminal candidates between \(2^k\) and \(2^{68}\), and add \(6(68+2)S/2^{68}\) beyond that range. Fermat or trial division only discards proved composites. The bound allows all remaining candidates. With \(N\) unmarked blocks,
\[
 NC\le c(A-1-3M)+B,\qquad
 \tau(e)=1+N+M\le 1+T+\left\lfloor\frac{c(A-1-3T)+B}{C}\right\rfloor .
\]
The second bound uses \(C\ge3c\). The row \(A=1500\) takes \(k=15\), \(T=28\); its last floor is two. Since \(2^{\omega(e)}\le\tau(e)\), this gives \(\omega(e)\le4\). Four distinct primes therefore require a squarefree \(e\) or precisely one exponent equal to two, since each other multiplicity pattern has at least 32 divisors. Three distinct primes and \(\Omega(e)\ge9\) likewise give at least \(2\cdot2\cdot8=32\) divisors by transferring every exponent beyond one to the largest multiplicity.

The packets use standard-library Python only. Run small_index_divisor_bounds.py, finite_divisor_tariff.py, then recheck_small_index_bounds.py. The first program constructs the rational shifts and certified pairs. The second generates the shared-budget certificates. The verifier uses distinct series for \(\log3\), alternative rational enclosures, reverse terminal enumeration, additional trial and Fermat tests, and independently checks the tariff for every \(u\).

## Precedents

Masselorc counted cyclotomic blocks by the divisors of the index. Futurum-dev and ZenithRains used normalized Möbius truncations on binary packets. Intellicoins1 and zarnab222-dev used the terminal grid, and physical forest accounting is also due to IBaklanov, pwamsley2015 and proxical. Jaredsaintaubin’s notes 450473 and 455468 used rational Matveev on repeated-prime sources, the latter after Möbius truncation to count distinct sources when full-order recipients and designated index factors are restricted. The present finite calculation uses one ternary source and its disjoint terminal sets. Tctx used a shared Euler-product budget for coprime binary-seed factors at fixed core 257. [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052). [Tctx’s fixed-257 family charge](https://github.com/tctx/left-to-solve-public-proofs/blob/a6e6a6f3ce70fdd2095fb5ab8f874da96f278c78/research/erdos1052/Fixed257CanonicalFamily.lean).

N0t-Matt independently gave the uniform count of all simple odd primes up to \(2^j\), bounded by \(j(j+1)^{K+1}\) for \(K\) repeated odd bases. That result uses the same terminal grid and injective choice of an ordinary child, and gives a uniform reciprocal tail for bounded \(K\). N0t-Matt also obtained finiteness when the odd powerful part is fixed and at most a fixed number of simple primes lie outside one increasing chain. Baseball6438 gave a complementary upper-bound-sieve estimate for the reciprocal tail of nonterminal primes with no bound on \(K\). The divisor-block argument here uses a witness in each disjoint block and estimates the exponent of the repeated prime. [Erdős 1052 board, notes 539914, 540477 and 542002](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=539913).
