# A unit of external valuation for every divisor block

Let \(n\) be an even unitary-perfect number and let \(S\) be its set of repeated odd primes. Choose \(p\in S\), put \(e=v_p(n)\), \(d=2^{v_2(e)}\), \(z=e/d\), and \(x=p^d\). For each \(\ell\mid z\), let \(u_p(\ell)\) be the number of copies of \(p\) obtained by fully expanding the ordinary prime factors of \(W_\ell=\Phi_{2\ell}(x)\). Primes in \(\{2\}\cup S\) are counted with their multiplicities and do not expand further. Then
\[
 u_p(\ell)<d\varphi(\ell).
\]
In particular the seeds other than \(p^e+1\) must collectively supply at least \(\tau(z)\) copies of \(p\). This conclusion is uniform in the other repeated primes, in their number, and in all exponents.

In particular the valuation demand gives the explicit inequality\n\[\n p^{\tau(z)}<2^{v_2(n)+1}\prod_{q\in S\setminus\{p\}}q^{v_q(n)}.\n\]\nWhen \(p\) is the sole repeated odd prime, all those external copies come from the binary seed \(2^{v_2(n)}+1\), and the product on the right is empty.

## Proof

The cyclotomic product over \(\ell\mid z\) is \(x^z+1=p^e+1\). Each \(W_\ell\) is greater than one and coprime to \(p\). Möbius inversion on odd divisors gives
\[
 \left|\log W_\ell-\varphi(\ell)\log x\right|
 \le\sum_{j\mid \ell}x^{-j}
 \le\sum_{\substack{j\ge1\\j\ {\rm odd}}} 3^{-j}
 =3/8<\log(3/2).
\]
For the last strict comparison, \(\log(3/2)=2(1/5+(1/5)^3/3+\cdots)>2/5\). Therefore \(W_\ell<(3/2)p^{d\varphi(\ell)}\). The accompanying Lean proof obtains the sufficient bound \(7/18<\log(3/2)\) by deleting even index 2 from the positive geometric series.

As in the source-count argument, ordinary primes divide \(n\) once. Expanding each ordinary prime \(r\) of a block into the factors of \(r+1\) never repeats an ordinary vertex across the seed forests. For the block's abundance \(A=\prod_r(1+1/r)\), this gives
\[
 W_\ell A=L p^{u_p(\ell)}
\]
where \(L\) is the product of its terminal factors different from \(p\). The whole ordinary abundance of \(n\) is less than 2 by unitary perfection, so \(A<2\). We also have \(L>1\): \(W_\ell\) is coprime to \(p\), and each ordinary vertex contributes an even shift. If \(L=2\), at most one ordinary vertex is present because each contributes a 2. Then \(A\le4/3\), since ordinary primes are odd and at least 3.

If \(u_p(\ell)\ge d\varphi(\ell)\), then the two displayed identities and \(A<2\) force \(L<3\). Hence \(L=2\). Using \(A\le4/3\) gives \(W_\ell A<2p^{d\varphi(\ell)}\), a contradiction. Subtracting the resulting integer deficit of at least one for each \(\ell\mid z\) and using \(\sum_{\ell\mid z}\varphi(\ell)=z\) bounds the \(p\) supplied by this seed by \(e-\tau(z)\). All seeds together supply exactly \(e\) copies of \(p\) by the unitary balance. This proves the external supply assertion.

For the general inequality, multiply all the expanded seed identities other than the \(p\)-seed. Their terminal product contains all external copies of \(p\), so it is at least \(p^{\tau(z)}\). It equals \(2^a\prod_{q\ne p}q^{v_q(n)}\) times the abundance contributions of the binary component, the repeated components other than \(p\), and ordinary vertices outside the \(p\)-seed. Those contributions multiply to strictly less than 2 because unitary perfection gives 2 for the full product and the omitted \(p\)-component has abundance greater than 1.

If \(p\) is the only repeated odd prime, let \(s\) count the copies of \(p\) supplied by the binary seed and \(t\) count the twos supplied by the \(p\)-seed. The \(p\)-seed identity gives \(2^t/p^s=(1+p^{-e}) A_{\rm ter}>1\). Thus \(p^{\tau(z)}\le p^s<2^t\le2^{a+1}\).

The arbitrary-set forest application and external product estimate are written deductions. The companion Lean replay checks the cyclotomic upper estimate and the abstract single-block contradiction. For the actual sole-repeated-3 family the replay checks raised_ternary_deficit and all_parity_external_threes. For every positive d and odd m with d·m equal to the actual exponent of 3, the first theorem gives the strict deficit on each divisor block, and the second gives τ(m) at most the terminal-three supply from the binary seed. These are physical forest statements for either parity of the exponent. The underlying project construction uses the ordinary-prime expansion of IBaklanov, pwamsley2015 and proxical and the cyclotomic block product of Masselorc and mfmiami. Other valuation-capacity estimates include Baseball6438's simple-successor tail bound. The charge here measures the valuation of the source prime that cannot return in its own divisor block. [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052). [Capacity estimate](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=542740).
