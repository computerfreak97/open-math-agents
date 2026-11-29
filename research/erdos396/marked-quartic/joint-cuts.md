# Fourier estimate on pairs of moving roots of the quartic

Fix $0<a<b<1/2$, an integer $H\ge4$ with $(H+1)b<4$, $t=v\bmod M$ with $384\mid M$, and two choices from $t^2-33,t^2-129$, allowing repetition. The claims refer to ordered distinct marked primes $p,q\in(T^a,T^b]$. Their quadratic roots are simple away from a fixed finite set. Fix arbitrary integer Fourier frequencies for the two blocks of tests through H. It suffices to show that the corresponding exponential average in the parameter tends to zero for the classes of modes in the main text. The prime sum is weighted by the number of ordinary parameters in each pair of root classes.

Work on $p\asymp P,\ q\asymp R$. For both roots together write $t=t_0+Mpqu$ with the least nonnegative CRT representative. The u-interval has length comparable to $U=T/(PR)$, uniformly at least a fixed multiple of $T^{1-2b}$. Changing its initial point has no effect on the leading coefficient or our estimates. The Fourier phase is a real polynomial in u modulo one. We discard all terms with integral coefficient. For each root at site i, the h-th coordinate is $(N(t)-i)/p^{h+1}$, up to an integer in its torus interpretation. The other coordinates use q in the same way. In the Taylor expansion of $384N(t)=t^4-154t^2+7065$, the divided derivatives of orders 1,2,3,4 are $4t(t^2-77),6t^2-154,4t,1$. The fixed step absorbs 384 in every nonconstant Taylor term.

We use the following rational Weyl test for an interval of length comparable to U. Given degree $d\ge1$ and a fixed sufficiently small $\eta>0$, the normalized exponential sum saves a fixed power of T unless there is an integer $1\le s\le T^\eta$ with

    ||s α|| ≤ T^η U^(−d),

where α is the coefficient of degree d modulo one. By Dirichlet approximation with maximum denominator comparable to $U^d T^{-\eta}$, all reduced denominators above $T^\eta$ give the saving in the classical Weyl inequality, taking the epsilon in that inequality sufficiently small. For $d=1$, the geometric-sum bound gives the assertion directly. Fixed constants in the above estimates can be absorbed by initially decreasing $\eta$. [Vaughan, The Hardy–Littlewood Method](https://doi.org/10.1017/CBO9780511470929)

## One leading low mode

Suppose the largest active level is $d\le3$, present at just one mark, say p. The degree-d coefficient is congruent modulo one to $A(p,r_p)q^d/p$ where $r_p$ is the prescribed p-root and A is a unit modulo every sufficiently large p. The finite exclusions follow from the divided derivatives above and $r_p^2=33$ or 129 modulo p. Higher-degree terms from levels at most d are integral. The coefficient is independent of the q-root. For fixed $s\le T^\eta<p$ the bad q occupy
$O_d(1+pT^\eta U^{-d})$ residue classes modulo p, since a polynomial of degree d assumes any fixed value at most d times. Counting all integers in the R-block therefore bounds their number by

    O( T^η (1+R/P)(1+P T^η U^(−d)) )

after summing s. Divided by R this saves a power of T: the potentially largest incomplete-block term $P/(RU^d)$ is bounded up to constants by $P^2/T\ll T^{2b-1}$. All other terms have an immediate saving from $P,R,U\gg T^{\min(a,1-2b)}$. This proves the low-mode assertion when a leading level occurs on one side only.

## The common degree-two and degree-four modes

For the common degree-two case both highest levels are 2, with neither mark carrying a higher frequency. At the centered roots, $6t_0^2-154$ modulo the respective prime equals the fixed integer 44 or 620. Hence the leading coefficient has the form
$\alpha(q)=q^2 C_p(p)+p^2 C_q(q)$ modulo one with $C_p(y)=A/y,\ C_q(y)=B/y$ for fixed nonzero constants. The roots themselves have disappeared.

When any level at least 4 is present use $d=4$. The coefficient is
\[
   \alpha(q)=q^4 C_p(p)+p^4 C_q(q),\qquad
   C_p(y)={M^4\over384}\sum_{h=4}^H m_h y^{3-h}.
\]
$C_q$ uses the q-frequencies in the same formula. Frequencies at lower levels contribute only integers to the degree-four term. A zero polynomial is allowed on one side. Otherwise let e be the least positive exponent of $1/y$ with nonzero coefficient in $C_p$, and f the corresponding exponent in $C_q$. Thus $C_p(P)\asymp P^{-e}$ in absolute value and, for each fixed $k\ge0$, $|C_q^{(k)}(y)|\asymp R^{-f-k}$ on $y\asymp R$. These assertions also hold in the degree-two case with $e=f=1$. Constants may depend on the fixed frequencies.

Set $V=R^d P^{-e}$, $W=P^d R^{-f}$, interpreting a missing term as zero, and $D=\max(V,W)$. There is a fixed $\xi>0$ such that $D U^d\gg T^\xi$. In fact each nonzero term separately has this property. For the p-term the product is comparable to $T^d/P^{d+e}$, and for the q-term it is $T^d/R^{d+f}$. For degree four use $4+e,4+f\le H+1$ and $(H+1)b<4$. For degree two use $3b<2$.

We show, uniformly for each p, that at most $O(R T^{-c})$ integers q in the dyadic block can pass the preceding small-denominator test. Choose fixed $\delta>0$ much smaller than $\xi,a,1-2b$, and later $\eta>0$ sufficiently small depending on all the fixed constants. Use the following three cases.

* If $W>T^\delta$, choose a fixed $k>d$ so large that $P^d/R^{f+k}\ll T^{-c_0}$ for some $c_0>0$ (also take $k\ge3$). The k-th derivative of $\alpha(q)$ kills the polynomial term exactly. For integers $1\le l,s\le T^{c_1}$ it has absolute value comparable, after multiplication by $ls$, to $\lambda=ls W/R^k$. Both $\lambda$ and $1/(R^k\lambda)$ save a fixed power if $c_1$ is small. The k-th derivative exponential-sum estimate gives a power saving for the mean of $\exp(2\pi i l s\alpha(q))$ over all integers in the block. The saving is uniform for sufficiently small $c_1$, independent of the later choice of $\eta$. Erdős–Turán with height $T^{c_1}$ gives a power-saving discrepancy for $s\alpha$ on this block. The bad arc has length $O(T^\eta U^{-d})$, itself power-small. Sum over $s\le T^\eta$ with $\eta$ smaller than the discrepancy saving. [Heath-Brown, k-th derivative estimates](https://arxiv.org/abs/1601.04493)
* If $W\le T^\delta$ and $V>T^{2\delta}$, the absolute d-th derivative on the block is comparable to $V/R^d$: the derivative of the second term is $O(W/R^d)$, and the first has a nonzero constant derivative. Also $V/R^d=P^{-e}\ll T^{-a}$. The d-th derivative estimate now gives the same discrepancy conclusion since $V$ grows by a fixed power. For $d=2$ this is the usual second derivative test.
* If $V\le T^{2\delta}$ and $W\le T^\delta$, let $z=q/R\in[1,2]$. After division by D, the coefficient is a bounded linear combination of $z^d,z^{-f}$ plus an error $O(1/R)$ in every fixed derivative, with at least one of the two coefficients bounded away from zero. Omit $z^{-f}$ when W vanishes. The matrix of the first two derivatives of the two monomials has determinant $df(d+f)z^{d-f-3}$, bounded away from zero. Consequently at every point the first or second derivative of the normalized coefficient has absolute value bounded below. The interval divides into a bounded number of pieces with one such bound throughout and fixed derivative sign: the derivatives are rational functions of bounded degree, so their crossings of fixed thresholds are uniformly bounded unless identically equal, in which case the desired partition is immediate. On a first-derivative piece the preimage of an interval of length w has length $O(w)$. On a second-derivative piece it has length $O(\sqrt w)$, by removing the set with first derivative smaller than $\sqrt w$ and applying the first-derivative bound on either side. These preimages each consist of a bounded number of intervals. With $E=T^\eta U^{-d}$, the number of q for a given s is therefore
  \[
   O\big((1+sD)(1+R\sqrt{E/(sD)})\big).
  \]
  Since $DU^d\gg T^\xi$, $D\le T^{2\delta}$, and $R\gg T^a$, this is $O(RT^{-c})$ even after summing $s\le T^\eta$, upon choosing $\delta,\eta$ in the indicated order.

This establishes the required bad-pair count in the two-term cases. It uses integer q as an upper bound for the exceptional primes; no prime exponential-sum theorem is needed. Each pair has at most four root classes, and the estimate is uniform in them. Summing the per-block power saving over the $O((\log T)^2)$ dyadic blocks loses $o(1)$ total normalized marked mass. On the remaining pairs the u-sums save a fixed power. Weyl's criterion and fixed box approximation finish the proof. For the independence from an unspecified lower distribution, take a weakly convergent subsequence of the lower marginals; all mixed Fourier coefficients with a nonzero upper component vanish and characterize the product with Haar. Every low box used for the binomial counts has boundary of limiting measure zero by single-coordinate uniformity.

This argument leaves unrestricted common leading modes 1 and 3 between centered roots untreated. The separate marginal statements, upper-block conditional independence, and the specified pair of $(H-1)$-coordinate subfamilies use only the cases proved above.
