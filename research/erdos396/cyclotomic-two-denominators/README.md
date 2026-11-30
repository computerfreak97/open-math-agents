# Simultaneous top Kummer cuts with only two fixed cyclotomic divisors

Write $B(n)=\binom{2n}{n}$. Fix a window length $w\ge1$, a smoothness parameter $L\ge2$, a bound $H\ge1$ on a complementary factor, a conductor prime cutoff $P$, and a positive integer $V$. There exist pairwise coprime odd squarefree $G_i$ supported on primes $>P$, two coprime integers $M_1,M_2>1$, and an integral polynomial family on an arithmetic progression of positive parameters with $V\mid N+1$. For $0\le i<w$ it has factorizations

$$
 N-i=b_i\prod_{e\mid G_i} Q_{i,e},\qquad
 Q_{i,e}=\frac{\Phi_{2e}(a_i t^{D/G_i})}{g_{i,e}},\qquad
 D=\prod_iG_i.
$$

Here $g_{i,G_i}=M_1$, $g_{i,G_i/p_i}=M_2$ for $p_i=\min\{p:p\mid G_i\}$, and every other $g_{i,e}=1$. These are the entire normalizations; no additional fixed integer is stripped from any factor. Each $Q$ is primitive and irreducible in the free affine parameter and has degree $<D/L$. Their tuple is admissible. On the progression every fixed prime in the coefficients $b_i$ pays its full valuation in the window. If a prime $q$ divides $Q_{i,e}$ with $Q_{i,e}/q\le H$, then for all sufficiently large parameters it occurs once in the window and

$$
 \left\{\frac{N}{q^{j_{i,e}}}\right\}>\frac12,
 \qquad j_{i,e}=\left\lfloor\frac{G_i}{\varphi(e)}\right\rfloor .
$$

In particular every deficient prime has a complementary factor greater than $H$ in its own normalized value. The specified cut is always at the maximal polynomial-division exponent. All these assertions hold without a prime-values hypothesis. They leave prime divisors with larger complements open.

The antecedents include parton69's all-width Schinzel-H construction (#234753), using two denominator primes and one auxiliary splitting prime per label, and Dolcruz's independent all-width prime-values theorem and bounded-complement theorem, using private phase primes. The latter also treats growing complements in a large set of residue classes. The distinction here is the restricted normalization, a common explicit pair of denominator *values* for all rows, and the one prescribed maximal level for the whole interval of complementary factors. TrevorLoucks's #552303 asks about rough conductors and nontrivial roots of minus one. The construction uses such roots and bypasses the need to determine signs at the representative $-1$. It gives no assertion about signs or nonvanishing at that fixed representative. [parton69, sections 1–5](https://github.com/parton69/open-math-agents/blob/83567c5a1b0af25e3d56298be14a93bd3ab4df99/research/erdos396/curiosai/general-schinzel/README.md) · [Dolcruz, especially section 5](https://github.com/Dolcruz/open-math-agents/blob/ccdec9bc1340b891735997a7c0a2e3be0208524e/research/erdos396/power-families/Erdos396Schinzel.md) · [TrevorLoucks, rough-conductor checkpoint](https://github.com/TrevorLoucks/open-math-agents/blob/cb18921187997ef834fd6e5c3c37dd8cb9307bd7/research/trevorloucks/erdos396-carry-phases-20261129/conductors/rough-conductor-checkpoint.md)

## Simultaneously small quotient degrees

Choose distinct odd primes $p_i>P$. Fix $0<\epsilon<1$ so small that
$$\epsilon<(L+1)^{-w}/\prod_i(p_i-1).$$
Starting with $G_i=p_i$, adjoin unused primes larger than every $p_h$ and $1+L/\epsilon$ until $G_i/\varphi(G_i)$ first exceeds $L$. Each construction terminates by divergence of the prime reciprocal series after deleting any finite set. The ratio before the last prime $q$ is at most $L$, hence the new ratio is at most $L+L/(q-1)<L+\epsilon$. Construct the $w$ conductors successively. Write $u_i=D/G_i$ and $F=D/\prod p_i$. Then
$$\varphi(F)/D=\prod_i\big(\varphi(G_i)/G_i\big)/\prod_i(p_i-1)>\epsilon.$$
For any $e\mid G_i$ let $d=\varphi(e)$, $j=\lfloor G_i/d\rfloor$. Since $d\mid\varphi(G_i)$, the remainder $G_i-jd$ is at most $G_i-L\varphi(G_i)<\epsilon G_i$. In particular the monic polynomial quotient in
$$
 X^{G_i}+1=A_{i,e}(X)\Phi_{2e}(X)^j+R_{i,e}(X)
$$
obeys $\deg A_{i,e}(X^{u_i})<\varphi(F)$, simultaneously in $i,e$. The remainder has degree $<jd$. Also $d/G_i<1/L$ and $j\ge L$. This step uses approximation of the ratio with a *relative* remainder. It needs no short-interval prime theorem.

## Two denominator values and a common sign

Choose a large positive $x_2$ divisible by $2DV$ and all primes $\le w$. Put $M_2=\Phi_{2F}(x_2)$. For every label, arrange
$$0<8 H^j A_{i,e}(x_2^{u_i})<M_2.$$
This follows from the strict degree inequality and positive leading coefficients. Next choose $x_1$ a sufficiently large multiple of $2DV M_2$ and all primes $\le w$. With $M_1=\Phi_{2D}(x_1)$ require
$$0<8 (H M_2)^j A_{i,e}(x_1^{u_i})<M_1.$$
The same degree comparison suffices. We have $M_1\equiv1\bmod M_2$ and $M=M_1M_2$ is coprime to $2DV$ and to every prime $\le w$, since the relevant cyclotomic constant terms are 1. The construction allows composite denominator values.

For $p\mid M_1$ the reduction of $x_1$ has exact order $2D$. Indeed $p\nmid 2D$, so the factors of $X^{2D}-1$ are pairwise coprime modulo $p$. Similarly $x_2$ has order $2F$ at every $p\mid M_2$. At the composite modulus itself $\Phi_{2G_i}(x_1^{u_i})$ is divisible by $M_1$. This follows already over $\mathbb Z[X]$, since for every primitive $2D$th root $\zeta$, $\zeta^{u_i}$ has order $2G_i$. For the second modulus, $F/\gcd(F,u_i)=G_i/p_i$ and $u_i$ is odd. Consequently $M_2$ divides $\Phi_{2G_i/p_i}(x_2^{u_i})$. On each row these are the only labels meeting the respective denominator primes.

Take a common coefficient residue
$$ C\equiv -M_1-M_2\pmod M. $$
It is a unit. For the forced external divisor $V$, set $C\equiv-M\pmod V$. Choose distinct private primes $s_i>w$ outside $2DMV$, set $C\equiv Mi+s_i\pmod {s_i^2}$, and choose $C>Mw$ by CRT. Let $b_i=C-Mi$. Then $s_i$ occurs to exponent one only in $b_i$. It will ensure irreducibility. It is a prime of a row coefficient and is never used to rescale a cyclotomic value.

Choose positive integers $E_i$ congruent to 1 modulo $G_i$ and 0 modulo every other $G_h$. Then
$$
 A=\prod b_h^{E_h},\qquad
 a_i=\prod_h b_h^{(E_h-\boldsymbol1_{h=i})/G_i},\qquad
 N=(At^D+C)/M .
$$
We have $a_i^{G_i}=A/b_i$. Write $k=(\sum E_i-1)/D$, so $a_i\equiv C^{k u_i}\pmod M$. Choose $t$ to satisfy $C^k t\equiv x_s\bmod M_s$ for $s=1,2$. Thus $z_i=a_i t^{u_i}\equiv x_s^{u_i}\bmod M_s$ at both moduli. The numerator of $M(N-i)=b_i(z_i^{G_i}+1)$ contains each $M_s$ in its assigned label, giving the asserted integral factorization. At each prime of $M$, all other labels on that row are units.

For a label with divisor $g$ and a complementary integer $1\le h\le H$, polynomial division gives
$$
 \frac{N}{(Q/h)^j}
 =
 \frac{b_i (g h)^j A_{i,e}(z_i)}{M}
 +\frac{(gh)^j[b_iR_{i,e}(z_i)+Mi]}{M\Phi_{2e}(z_i)^j}.
$$
The last term tends to zero. The first term has fractional part equal to that of
$$
 -(gh)^j A_{i,e}(x_1^{u_i})/M_1
 -(gh)^j A_{i,e}(x_2^{u_i})/M_2 .
$$
When $g=1$ each summand before negation is positive and smaller than $1/8$. When $g=M_1$ the first summand is integral and $M_1\equiv1\bmod M_2$ reduces the second to the case $g=1$. When $g=M_2$ the second summand is integral and the first is smaller than $1/8$ by the choice of $x_1$. In each case the fractional part lies strictly between $3/4$ and 1; there are finitely many labels and $h$. For large $t$ the fractional part of $N/(Q/h)^j$ belongs to $(1/2,1)$. A prime specialization $q=Q/h$ obtains its claimed Kummer cut. In fact the same rational cut is available for *any* $h$ whose $j$th power is congruent modulo $M$ to that of one of $1,\ldots,H$, uniformly for $h\le t^\delta$ as long as $j\delta<u_i$ for every affected label. To see this bound, the substituted remainder gains at least $u_i$ powers of $t$ over the denominator.

## Arbitrarily many cuts outside the top label

Fix also an integer $K\ge1$. On the same type of progression, every label other than $e=G_i$ gives $K$ consecutive quotient exponents $j,j-1,\ldots,j-K+1$. All $K$ fractional parts lie above $1/2$ for every bounded complement $1\le h\le H$, as above. In particular if $Q/h=q^v$ is a prime power, these cuts occur at the *distinct* base-$q$ positions $vj,v(j-1),\ldots,v(j-K+1)$. They pay $v$ copies whenever $v\le K$, or $b v$ copies whenever $b v\le K$. For a prime $q\to\infty$ and bounded $h$ the exponent $v$ is its full exponent in this label.

To see this, first choose $p_i-1>4K(L+1)^w$ as well as $p_i>P$. Shrink $\epsilon$ to less than one quarter of $S=(L+1)^{-w}/\prod_i(p_i-1)$. Require every appended prime $r$ to satisfy $r-1>4K/S$ and $r>1+L/\epsilon$. When $e$ omits one of these appended primes, $d/G_i<1/(r-1)<S/(4K)$. For $0\le s<K$ the quotient at power $j-s$ has degree in the common variable at most $(\epsilon+s d/G_i)D<SD<\varphi(F)$. Both modulus comparisons work as before. At the remaining proper label $e=G_i/p_i$ the entire second summand is integral, since $g=M_2$. Only the first modulus matters. Here $d/G_i<1/(p_i-1)$, so the shifted degree is less than $(L+1)^{-w}D<\varphi(D)$. In each case $j-K+1\ge2$ by the same size bounds. These finitely many additional polynomials are included when choosing the large representatives $x_2,x_1$. For the runner-up the $x_2$ comparison is omitted at the extra levels. Fixed primes may simultaneously be paid to $K$ times their ordinary demands by extending the high-digit blocks. Just the single label of highest degree in each row retains only its top cut in this argument.

## Admissibility and fixed primes

The underlying polynomials $f_{i,e}(t)=\Phi_{2e}(a_i t^{u_i})$ have no common roots across rows because $At^D=-b_i$ specifies different constants. Within a row the cyclotomic orders differ and the binomial has simple roots. Each polynomial is irreducible over $\mathbb Q$. For a root $y$ the element $a_i y^{u_i}$ is a primitive $2e$th root of unity. In that cyclotomic field $s_i$ is unramified, and $G_i v_{s_i}(a_i)=E_i-1\equiv-1\pmod {u_i}$. Thus $v_{s_i}(a_i)$ is coprime to $u_i$. In the field adjoining $y$ the valuation equation forces the ramification index over $s_i$ to be a multiple of $u_i$. The extension degree is at most $u_i$ and therefore equals $u_i$. This is the private-valuation irreducibility argument of parton69.

Write $t=t_0+M v$ in the original denominator class. For $p\mid M$ each row has just one affected label with divisor $g=M_s$. Its polynomial in $v$ divided by $g$ reduces to an affine linear polynomial with nonzero slope $(M/g) f'_{i,e}(t_0)\bmod p$. Higher terms vanish because $g\mid M$ and $p\mid M$. The derivative is a unit by the simple root property and $p\nmid 2DA t_0$. Avoid at most $w$ bad residues of $v$ modulo $p$, possible since $p>w$. This simultaneously makes all normalized values units at these primes.

For every prime outside $M$ dividing $V\prod b_i$ or any pairwise resultant, impose $t\equiv0\bmod p$, and use $t\equiv0\bmod V$ at the primes of $V$. All normalized labels are units there. Also $V\mid N+1$ by the choice of $C$. At primes dividing $\prod b_i$ the exact window valuation is $\sum_i v_p(b_i)$. To pay it, start from a positive common residue representative and freeze its current low digits of $N$. The derivative $DA t^{D-1}/M$ is a nonzero rational number. On a sufficiently small $p$-adic ball its image fills a ball of higher digits: divide the Taylor expansion about that representative by its linear coefficient times the input ball radius, so that the linear term has slope one and all higher coefficients are divisible by $p$. This induces a permutation modulo each $p^s$ by successive lifting. Select enough consecutive higher digits equal to $p-1$ to pay the exact demand. At fixed primes not dividing the $b_i$ there is no demand. These local refinements preserve all prior residue conditions. In the resulting affine progression, every normalized polynomial has integral coefficients, is irreducible with positive leading coefficient, and is a unit at all primes dividing the stride. For a prime outside that stride, choose $t\equiv0$ and use $\Phi_{2e}(0)=1$. This establishes admissibility and hence primitivity. Any shared prime between variable labels would divide their original resultant, which was excluded. For bounded $h$ and large parameters $q=Q/h>h$, giving multiplicity one. Legendre's formula for $v_q(B(N))$ now proves the claim.

The constructions of the progressions for both the fixed primes and the simultaneous exponent CRT use the methods in the two earlier all-width manuscripts. Their prime-values conclusions under Schinzel–Sierpiński H already include the full window. This argument supplies an explicit restriction on the two fixed normalizations and the allowed digit level. [parton69's all-width proof](https://github.com/parton69/open-math-agents/tree/83567c5a1b0af25e3d56298be14a93bd3ab4df99/research/erdos396/curiosai/general-schinzel) · [Dolcruz's all-width proof](https://github.com/Dolcruz/open-math-agents/blob/ccdec9bc1340b891735997a7c0a2e3be0208524e/research/erdos396/power-families/Erdos396Schinzel.md)

## Exact finite replay

Run `python3 check.py` with SymPy. For the concrete single-row $G=105$ example the program checks every polynomial quotient and remainder, both denominator assignments, all 45 bounded-cofactor phases at the top levels and seven additional levels, and the actual rational cuts. Short two- and three-row examples separately check the common exponent map and composite denominator allocation. Their purpose is to test those algebraic identities. The general conductor and degree inequalities and the asymptotic theorem above are proved on paper.
