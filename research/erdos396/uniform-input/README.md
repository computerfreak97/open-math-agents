# A uniform polynomial-size extension for every input window

Fix a width w≥2, an integer b≥1, a primary-power exponent α>0 and an error δ>0. Write k=w−1, W(n)=∏_{i=0}^k(n−i), and B(n)=binom(2n,n). There are fixed positive exponents C,L,e₀,…,eₖ such that the following holds, **uniformly for every n>k**. Put

    H(n)=∏(n−i)^e_i,        m=k−n+H(n) z^L.

In every sufficiently large dyadic block Z≤z<2Z with Z≥n^C, at least a fraction 1−δ of the z have all these properties:

1. Each row n−i divides its reversed row m−(k−i), with exactly the same valuations at every old prime. The new cofactors are pairwise coprime and prime to W(n).
2. Every p-primary power of W(m) is <m^α.
3. The full W(n)^b divides B(m). Moreover v_p(B(m))≥b v_p(W(m)) for **every** p≤Z log Z/log log Z.

The first two properties hold throughout the block for large Z. In particular every arbitrarily specified input, including a previous width witness, has polynomially many such extensions of polynomial size in that input by taking Z of order n^C. The window at m can still have a deficit on genuinely new cofactor primes between the parameter cutoff and m^α. For increasing α close to one one may decrease the auxiliary degrees; for any fixed α>0 the polynomial-size exponent is uniform in n.

i-kacba #416398 gave an input-specific CRT output class of stride ≤W(n)² paying the whole old demand with the same coprimalities. Thunfischpirat #383567 gave smoothness and a small-prime cutoff on an aligned monomial family. The compatible powers come from the construction of Balog–Wooley for consecutive smooth values and Bober–Fretwell–Martin–Wooley for products of binomials. The parameter-scale high digits are due to andrewsmark8800 #363896 at b=1. Here the coefficient and constant terms vary with an arbitrary input window, while a single cutoff and lower proportion apply uniformly to every input. No number-field prime bound uniform in the input discriminant is required. [Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396) · [Balog–Wooley](https://doi.org/10.1017/S1446788700001750) · [Bober–Fretwell–Martin–Wooley, §2](https://www.math.purdue.edu/~twooley/publ/20171004smoothpoly.pdf) · [One-parameter reflection and compatible powers](../polynomial-reflection/MovingSmooth.md)

## Algebra and the uniform primary bound

Choose w pairwise coprime squarefree integers d_i>1 with φ(d_i)/d_i<α/2 using disjoint divergent subsequences of prime reciprocals. Put L=∏d_i. For each i choose e_i≥2 congruent to 1 mod d_i and 0 mod every other d_j. Enlarge the d_i first if needed to achieve

    2bw τ(L)/L < δ/4.

Adjoining one arbitrarily large fresh prime to a single d_i doubles τ(L) and multiplies L by that prime, while preserving the strict totient caps. Fix these indices and e_i hereafter. We will choose C last.

Writing E_i(n)=∏(n−j)^((e_j−1_{i=j})/d_i), the exact equations are

    m−(k−i)=(n−i)R_i,        R_i=(E_i(n) z^(L/d_i))^d_i−1.

Every exponent in E_i is positive. Thus each R_i is −1 at every prime of W(n). A common prime of two R_i divides a nonzero difference of rows of magnitude <w and consequently divides W(n), which proves the first claim.

Factor R_i into the cyclotomic polynomials Φ_l(u_i), l|d_i, at the integer u_i=E_i(n) z^(L/d_i). The resultants of two distinct Φ_l are fixed nonzero integers independent of n and z. By their integer Bézout identities, at any p all but the largest individual valuation in that list add to at most a fixed constant supported on those resultants. Since φ(l)≤φ(d_i) and u_i^d_i=H(n)z^L/(n−i)≤2m for large Z, the p-primary in R_i is O(m^(α/2)), uniformly in n,z. The original product is ≤n^w≤Z^(w/C), while m≫Z^L uniformly for n>k. Choose C large so that w/C<αL. This proves the cap in the entire product, with no irreducibility specialization.

## Paying the primes of the changing input

Fix n,Z as in the statement. For every old p|W(n), set v=v_p(W(n)), s=v_p(H(n)) and H₀=H(n)/p^s. Write z=p^t u with u a unit. Then

    m=k−n+p^(s+Lt) H₀ u^L.

Let J=⌊(3/4)log_p Z⌋ and sample initially modulo p^J. Its total variation error from the distribution in the dyadic z interval is ≤p^J/Z≤Z^(−1/4). The discarded classes t>(1/4)log_p Z cost O(Z^(−1/4)); constants are uniform since the integer exponent just above the threshold is used. Fix t below that threshold and a unit prefix u mod p^a for a=1+v_p(L). On that ball the map u↦u^L maps Haar measure to uniform measure on a single output ball starting at depth a+v_p(L). In fact the valuation of u^L−v^L is v_p(u−v)+v_p(L) when the two units agree modulo p^a, by Taylor expansion. This gives the corresponding finite uniform lift from precision J−t to precision J−t+v_p(L). Multiplication by H₀ and addition of the fixed k−n shift the free digit string without changing its distribution. After the fixed low s+Lt digits, at least

    J−t−a ≥ (1/2)log_p Z − 2 − max_q v_q(L)

consecutive independent base-p digits are therefore available. This remains valid at p=2 since a>v_p(L). A digit ≥⌈p/2⌉ supplies a Kummer carry regardless of its predecessors, with probability ≥1/3. Also bv≤bw log_p n≤(bw/C)log_p Z. Take C so large that this demand is below one sixth of the number of free digits, and that the displayed number is ≥(1/3)log_p Z even at p near n. The binomial lower tail bounds failure by O(exp(−c log_p Z)+Z^(−1/4)) with an absolute c>0.

For 2^j≤log_p n<2^(j+1), the actual number of p|W(n) is at most w 2^(j+1), since W(n)≤n^w. Summing gives O(w ∑_{j≥0} 2^j exp(−cC2^j))+o(1), uniformly in n. The rounding errors also tend to zero uniformly because the number of old primes is O(w log Z). Increase C so the upper loss is <δ/4. The argument places no assumption on the input's primality structure or on whether it was already a witness.

## The moving new primes

Every prime ≤w divides W(n), so a new prime p∤W(n) satisfies p>w. The multiplier H(n) and every n−i are units at p. For p∤L a divisor in a reversed row is a unit root of

    z^L ≡ (n−i)/H(n) mod p.

There are at most g(p)=gcd(L,p−1) roots per row, all simple. A prime can hit only one row. For any absolute threshold A, Hensel lifting shows the total proportion with some p>A, p≤2Z, occurring twice is O(wL ∑_{p>A}p⁻²+wLπ(2Z)/Z); take A large after the limits. The fixed primes dividing L and any fixed initial list have zero asymptotic cost uniformly in n. Indeed non-old primes hit only on units, on which the preceding unit-power ball calculation gives a single output ball with at most 1+2v_p(L) constrained digits after specifying u mod p^(1+v_p(L)). Thus valuations of all rows beyond depth h have uniformly O_{p,L,w}(p^(−h)) probability, and the free subsequent digits supply every fixed demand with probability tending to one. Nonunits hit no rows.

For moving p and β=log p/log Z on a compact trimmed subinterval of (0,1), write z=r+p v on one of those roots. At the extra positions with moduli p^(L+1),…,p^(L+h), h=⌊L/β⌋−L, the cuts are asymptotically jointly uniform, **uniformly also in n**. A fixed Fourier combination with highest active extra index a has degree L in v and leading coefficient of exact denominator p^a, since p∤H(n) and only the highest fixed nonzero frequency contributes to its numerator mod p. Weyl's inequality depends on this denominator and the interval length ≍Z/p, not on the size of the other coefficients. The conditions p^a→∞ and p^a≪(Z/p)^L Z^(−c) hold on each trimmed shell. This gives upper root failure fraction Pr(Bin(h,1/2)<b). The large size of the output does not harm this lower count of available Kummer cuts.

The average upper root weight can be taken uniformly in n: g(p)=∑_{d|L}φ(d)1_{p≡1 mod d}. Fixed-modulus prime Mertens on any fixed power band gives ∑g(p)/p→τ(L) log(β₂/β₁). It suffices to sum over all primes in the band; this overcounts the omitted old primes. The total upper loss for the new ones is at most

    w τ(L) ∑_{h≥0} log(1+1/(L+h)) Pr(Bin(h,1/2)<b)
       ≤ 2bw τ(L)/L.

The last identity for the sum of the tail probabilities is the mean waiting time to b fair successes. To justify the lower edge uniformly, at p∤L above a fixed threshold a simple-root ball has uniform high digits modulo p^a for a=⌊(1/2)log_p Z⌋. The rounding error per prime, even counting arbitrary unions of residues mod p^a, is ≤Z^(−1/2). For p≤Z^ε the total of these errors is o(1), and at each root the failure upper bound from the remaining digits decays exponentially in log_p Z for fixed b. The harmonic sum over each dyadic interval of exponents is bounded, so its sum tends to zero with ε. Near β=1 the crude root count costs O(wL ε)+o(1); compact boundaries can then be trimmed and restored. For 2Z<p≤Z log Z/log log Z the total incidence is O(wL(∑1/p+π(Z log Z/log log Z)/Z))=o(1). These estimates, with the old-prime bound above and a strict margin in choosing the constants, prove the assertion.

The interval strengthening is given in [CommonInterval.md](CommonInterval.md).

TrevorLoucks #483913 proves (j−1)deg F≤deg R for a negative-leading remainder R of aX^g+b modulo F^j when b≥0 and deg R<g. On these fixed-input reflections the constant in the z-binomial is k−n<0. Their new-prime estimates use high digit frequencies, and their old-prime estimates use the independent unit-power digits. [Checked degree barrier](https://github.com/TrevorLoucks/open-math-agents/blob/1ce2ae4d66808f10fd97e29c53f9f9388eade042/research/trevorloucks/erdos396-extended-20261129/lemmas/Constructive396CyclotomicDegreeBarrier.lean)
