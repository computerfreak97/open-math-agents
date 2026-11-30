# Consecutive top cuts at every normalized factor

Given $w,H,K,L,V\ge1$ and a prime cutoff $P$, there is a family of the form in the [two-denominator construction](README.md) with two coprime integer normalizations $U_1,U_2$, common to all rows. In row $i$ only two labels have nontrivial fixed divisors: the top label has $g_{i,G_i}=U_1$ and one proper label $f_i\mid G_i$ has $g_{i,f_i}=U_2$. The other labels are the unscaled cyclotomic polynomials. Now **all labels, including the top one**, have the following property. Put $j=\lfloor G_i/\varphi(e)\rfloor$. If $Q_{i,e}/h$ is prime, for any $1\le h\le H$ it supplies a carry at every position $j,j-1,\ldots,j-K+1$ for sufficiently large parameters. More generally, if $Q_{i,e}/h=p^v$, these are $K$ actual carries at positions $vj,v(j-1),\ldots,v(j-K+1)$. Every fixed row coefficient can simultaneously receive $K$ times its full demand. The original bounds $P<\min\{p:p\mid D\}$, $\deg Q_{i,e}<D/L$, the admissibility, the prescribed divisor $V\mid N+1$ and the coprimality of the normalized values continue to hold.

The preceding literature already proves conditional all-width and fixed-power results and unconditional partial results by choosing auxiliary divisors at individual factors. This result keeps every raw factor except two per row, makes those same two divisors work throughout, handles all bounded cofactors at the top $K$ levels, and allows all conductor primes to be arbitrarily large. It proves no existence result for simultaneous prime values. [parton69, including the power extension](https://github.com/parton69/open-math-agents/tree/83567c5a1b0af25e3d56298be14a93bd3ab4df99/research/erdos396/curiosai/general-schinzel) · [Dolcruz, sections 3 and 5](https://github.com/Dolcruz/open-math-agents/blob/ccdec9bc1340b891735997a7c0a2e3be0208524e/research/erdos396/power-families/Erdos396Schinzel.md) · [TrevorLoucks, rough conductor problem](https://github.com/TrevorLoucks/open-math-agents/blob/cb18921187997ef834fd6e5c3c37dd8cb9307bd7/research/trevorloucks/erdos396-carry-phases-20261129/conductors/rough-conductor-checkpoint.md)

## The baseline for all proper labels

Choose an integer $J>\max(L,4K^2+4)$, put $S=(J+1)^{-w}$ and $0<\epsilon<S/(8K)$. Choose each least conductor prime $p_i$ larger than $P$ with $p_i-1>8K/S$. As in the preceding proof, complete them to pairwise coprime odd squarefree $G_i$ with $J<G_i/\varphi(G_i)<J+\epsilon$. Denote $D=\prod G_i$, $u_i=D/G_i$, so $\varphi(D)>SD$. For each label and each of its requested exponents $l$ write
$$X^{G_i}+1=A_{i,e,l}(X)\Phi_{2e}(X)^l+R_{i,e,l}(X),\qquad \deg R_{i,e,l}<l\varphi(e).$$
Put $d=\varphi(e)$ and $j=\lfloor G_i/d\rfloor$. For a proper label we can even use all the consecutive $l=j,j-1,\ldots,j-k_{i,e}+1$ with
$$k_{i,e}=\left\lfloor\frac{\varphi(D)}{4u_i d}\right\rfloor\ge K.$$
Indeed $d/G_i<1/(p_i-1)$, and $G_i-jd<\epsilon G_i$ by the divisor argument in the preceding proof. Thus $u_i\deg A_{i,e,l}<\varphi(D)/2$ throughout. All positions exceed one. The top labels will use $k_{i,G_i}=K$, at the common exponents $l=J,J-1,\ldots,J-K+1$.

Choose $x_0$ divisible by $2DV$ and all primes below a chosen threshold. Put $m=\Phi_{2D}(x_0)$. For large $x_0$, the fractions $h^l A_{i,e,l}(x_0^{u_i})/m$ for every proper label, its selected positions, and every $h\le H$, lie strictly between $0$ and $1/8$. All are now fixed. Choose $\eta>0$ so small that changing any of their *negatives modulo one* by a signed total of magnitude at most $(w+2)\eta$ leaves it strictly inside $(1/2,1)$.

## Two conjugates per row separate all its top coefficients

For the top label set $Q_{i,l}=A_{i,G_i,l}$. Its degree is $r_i+(J-l)\varphi(G_i)$, where $r_i=G_i-J\varphi(G_i)$ is positive since $G_i$ is odd and its totient is even. Thus $Q_{i,l}(X)-Q_{i,l}(-X^2)$ has degree exactly $2\deg Q_{i,l}$. Furthermore
$$
 \varphi(G_i)+\sum_{l=J-K+1}^{J}2\deg Q_{i,l}
 \le G_i\left(\frac{1+K(K-1)}J+2K\epsilon\right)<G_i .
$$
Among the $G_i$ distinct complex roots of $X^{G_i}+1$, there is a root $z_i$ outside $\Phi_{2G_i}$ at which all these differences are nonzero. Put $z_i'=-z_i^2$. The roots $z_i,z_i'$ have the same order $2f_i$ for a proper divisor $f_i$ of $G_i$: writing $z_i=-v$ with $v$ of odd order, the new root is $-v^2$. They therefore belong to the same cyclotomic label. For $K\ge1$ their values at the requested top quotient can differ only when $f_i>1$. Define $w+1$ root tuples. Tuple 0 is $(z_i)_i$, and tuple $s=i+1$ changes just the $i$th entry to $z_i'$.

Fix any nonzero integral vector $(h_{i,l})$ on the top positions. Take $i,l$ with $h_{i,l}\ne0$. The difference between the algebraic integers
$$E_{s,l}=\sum_a h_{a,l} Q_{a,l}(z_a^{(s)})$$
at $s=i+1$ and $s=0$ is nonzero. Hence at least one $E_{s,l}$ is nonzero. All tuples belong to the single cyclotomic field $\mathbb Q(\zeta_{2D})$. For a fixed finite collection of frequency vectors, the relevant nonzero norms exclude only finitely many primes.

## Choosing the two common divisors

Choose distinct sufficiently large primes $q_0,\ldots,q_w\equiv1\bmod 2Dm$, avoiding $V$ and all the finitely many excluded norm divisors specified below. At $q_s$ reduce tuple $s$ using any reduction map from the cyclotomic field, or equivalently a choice of primitive $2D$th root modulo $q_s$. The $i$th entry then has order $2f_i$. One common local root $x_s$ realizes the entire tuple by $x_s^{u_i}=z_i^{(s)}$. Indeed each entry is a negative $G_i$th root of unity; the $u_i$ are odd and the power map $\mu_D\to\prod_i\mu_{G_i}$ is an isomorphism by the pairwise coprimality of the $G_i$.

Write $U_2=\prod_{s=0}^w q_s$. At $q_s$ the new normalization for each proper label is either $1$ or $U_2$, independent of the remaining choice. There is a unit $c_s\bmod q_s$ making **every** proper-label term
$$ c_s (g h)^l A_{i,e,l}(z_i^{(s)})/q_s $$
within $\eta$ of an integer simultaneously for all $l,h$ under consideration. This holds for arbitrarily specified integral coefficients: partition the finite torus into cubes of side less than $\eta$, apply pigeonhole to the $q_s$ possible scalar multiples of the coefficient vector, and subtract two in the same cube. The difference is a unit since $q_s$ is prime. Choose each $q_s$ larger than the requisite number of cubes, a threshold determined by the already fixed baseline and number of labels.

The first common normalization will be $U_1=m r$ for one new prime $r$, congruent to $1$ modulo $2Dm$. At $q_s$ its residue $r_s=r\bmod q_s$ can be any unit. For top labels the vector of total local phases over these primes at $h=1$ is
$$
 \left(\sum_s \frac{c_s(mr_s)^l Q_{i,l}(z_i^{(s)})}{q_s}\right)_{i,l}
 \pmod1.
$$
Independent uniform $r_s\in\mathbb F_{q_s}^*$ make this vector equidistributed in the torus as the least $q_s$ tends to infinity, uniformly in the chosen nonzero $c_s$. For any fixed nonzero integral frequency vector the above separation gives at least one prime index where its polynomial in $r_s$ has a nonzero coefficient at some positive degree $l$. The norm exclusions ensure it remains nonzero modulo that prime. Distinct $l$ give distinct powers. A nonconstant polynomial of fixed degree over $\mathbb F_q$ has normalized additive sum tending uniformly to zero as the prime $q$ grows. For instance complete finite differencing bounds it by $((d-1)/q)^{1/2^{d-1}}$ for degree $d\ge2$ and $q>d$; degree one gives zero on the full field. Omitting zero changes the estimate by $O(1/q)$. All the other local Fourier averages have absolute value at most one.

Choose $0<\gamma<1/(8H^J)$ and put every top coordinate in $(1-\gamma,1-\gamma/2)$. The size requirements on the primes are finite and noncircular. Take a continuous nonnegative bump supported in this box with positive integral. Uniform trigonometric approximation, then subtraction of the approximation error, gives a polynomial minorant of positive integral. Only its finitely many frequencies require the norm exclusions and large-prime bounds. This yields allowable $r_s$ for the chosen $c_s$. Dirichlet's theorem supplies arbitrarily large primes $r$ with these residues and $r\equiv1\bmod 2Dm$, avoiding $V$. At $r$ take a primitive $2D$th root as the common parameter root. All top labels absorb $r$. Choose a nonzero $c_r\bmod r$ by the same pigeonhole argument to make all proper-label terms here within $\eta$ of integers. The terms include the now fixed $g=1$ or $U_2$.

Set $M=U_1U_2$ and choose $C$ by
$$
 \frac CM\equiv -\frac1m+\sum_s\frac{c_s}{q_s}+\frac{c_r}{r}\pmod 1.
$$
This prescribes a unit modulo $M$. At $m$ use the original common root $x_0$. At each $q_s$ and at $r$ use the common roots specified above. The exponent CRT of the preceding proof realizes all of them on one progression after imposing $C\equiv-M\pmod V$ and the private coefficient valuations. No prime factors of the numerator polynomials are stripped beyond $g=U_1$ on the top label and $g=U_2$ on $f_i$; $U_2\equiv1\bmod m$. For proper labels the first component at $m$ therefore supplies exactly its baseline, while the $w+2$ other components together change it by at most $(w+2)\eta$. For top labels the components at both $m$ and $r$ vanish, and multiplication by any $h^l$ with $h\le H$ preserves the upper half at the remaining primes by the choice of $\gamma$. All the finitely many resulting fractions are strictly inside $(1/2,1)$. The vanishing long-division errors, the fixed-prime local treatment, irreducibility and admissibility follow as in the preceding proof. This establishes the asserted cuts.

The direct finite replay in `separation.py` checks the top quotient at conductor 105, then selects a single conjugate pair separating three quotient levels of the factor $\Phi_{210}$ in $X^{315}+1$. It checks the cancellation test over split prime fields on a two-row model using identical polynomial coefficients before the conjugation. The general propagation and Fourier argument above is on paper.

`Separation.lean` kernel-checks both the common separating root under the stated degree budget and the single-coordinate frequency test over a field. Run `lake env lean /path/to/Separation.lean` in the pinned Mathlib checkout; the axiom reports are recorded in `lean.log`. The conductors, Fourier averaging, and parameter counterexamples are outside these two declarations.
