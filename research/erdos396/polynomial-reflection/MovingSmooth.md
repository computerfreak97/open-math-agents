# Reflecting a polynomial input and smoothing every new prime power

Fix w≥2, k=w−1, an integer b≥1, and positive α,δ. Write W(n)=∏_{0≤i<w}(n−i). There is one increasing-at-infinity integer polynomial F such that the following hold.

* For every sufficiently large n, W(n) divides W(F(n)). Each n−i occurs in the reversed row, multiplied by a cofactor prime to the entire W(n); all w new cofactors are pairwise coprime.
* Every p-primary power in W(F(n)) is <F(n)^α, for all sufficiently large n.
* On any fixed progression of inputs, a lower fraction ≥1−δ has W(n)^b dividing B(F(n)) and every prime p≤n log n/log log n fully pays W(F(n))^b at F(n).

More generally, fix a positive-at-infinity nonconstant G∈ℤ[X] for which W(G(X)) is squarefree over ℚ. The same construction, with F allowed to depend on G, gives the first two conclusions at n=G(t) and the third on a lower fraction ≥1−δ of inputs t on every fixed progression, with cutoff t log t/log log t. This still pays **all** of W(G(t))^b, including repeated factors at primes above t. The product W(F(G(X))) remains squarefree. Thus the operation can be repeated any prescribed finite number of times. For a chain n₀=G(t), nⱼ=Fⱼ(nⱼ₋₁), 1≤j≤s, a common parameter fraction ≥1−δ suffices simultaneously for all preceding-window powers W(nⱼ₋₁)^b dividing B(nⱼ) and all tested primes of all s output windows. Any further fixed input condition of positive upper parameter proportion γ>δ still has a positive upper-proportion intersection; use lower proportion when the initial condition has lower proportion γ. In particular one may start on a family with several completely paid input rows and preserve its original fixed seed congruences on the parameter class.

This concerns a binomial at a larger endpoint. A current-window witness would require W(nⱼ) to divide B(nⱼ). The outstanding primes at nⱼ belong only to its mutually coprime new cofactors and lie between the stated cutoff and nⱼ^α. Classical compatible-power smoothing is due to Balog and Wooley, and Bober–Fretwell–Martin–Wooley treat products of binomials. The CRT reflection of i-kacba #416398 already pays whole varying input windows with individually selected output classes. Thunfischpirat #383567 gives a checked smooth-window and low-prime theorem on an aligned monomial family. Here the moving linear factors occur within the CRT exponent construction and remain actual divisors of a fixed polynomial output. [Balog–Wooley](https://doi.org/10.1017/S1446788700001750) · [Bober–Fretwell–Martin–Wooley, §2](https://www.math.purdue.edu/~twooley/publ/20171004smoothpoly.pdf) · [Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396)

## The exponents

Put A=deg G (take G=X for the first statement). Take w pairwise coprime squarefree indices d_i>1 such that φ(d_i)/d_i<α/2. Split the divergent prime reciprocal sum into w disjoint divergent subsequences and use a long finite initial segment from each. Write L=∏d_i. Independently raise the positive exponents e_i in their fixed classes modulo L,

    e_i ≡ 1 mod d_i,       e_i ≡ 0 mod d_j for j≠i,

until all e_i≥A+b+2, all e_i≥2 and D=∑e_i is as large as required below. For a fixed positive integer T yet to be specialized put

    H(X)=∏(X−i)^e_i,                 F_T(X)=k−X+T^L H(X),
    E_i(X)=∏(X−j)^((e_j−1_{j=i})/d_i).

The reversed output at n=G(t) has the exact factorization

    F_T(n)−(k−i)=(n−i)R_i(n),
    R_i=(T^(L/d_i)E_i)^d_i−1=∏_{l|d_i} Φ_l(T^(L/d_i)E_i).

For every p|W(n), each E_i(n) is a multiple of p since all exponents in E_i are positive (positive multiples of d_i before division). Hence each R_i≡−1 mod p. A common prime of two R_i would divide the difference of the output rows, at most w−1, so would divide W(n). Thus each input valuation persists exactly at its reversed row on every input. The largest factor degree is at most (D−1)φ(d_i)/d_i since l|d_i and d_i is squarefree. An original linear row has degree one. Taking D large also ensures 1<αD.

## The irreducible factor count

For each i,l the displayed bivariate cyclotomic is irreducible in ℚ[T,X]. To see this fix a primitive l-th root ζ and consider T^h=ζ/E_i(X) over ℚ(ζ)(X), with h=L/d_i squarefree. For each prime p|h, take j≠i with p|d_j. At X=j the valuation of E_i is e_j/d_i, prime to p. For a root τ of the binomial and extension degree f, the norm applied to τ^h=ζ/E_i implies h divides f e_j/d_i. Thus p|f for all p|h and f=h. The equation recovers ζ from τ over ℚ(X), so [ℚ(X,τ):ℚ(X)]=h φ(l), the full degree in T. The constant term is ±1, making this a primitive polynomial over ℚ[X]. Gauss's lemma applies in either variable. Each of these factors is separable in X generically. Factors from different rows cannot share a zero since the rows differ by a nonzero integer, and the factors within one row are coprime by distinct cyclotomic indices; the old linear factors are coprime with the residuals.

Simultaneous Hilbert irreducibility over ℚ specializes T at arbitrarily large positive integers while keeping every displayed factor irreducible in X. Positivity can alternatively be obtained by replacing any negative T by its absolute value when L is even, or by choosing only positive parameters in the standard density form of the theorem. We may also avoid finitely many exceptional specializations. For the pullback by G, these include T for which a new output row meets a critical value of G at its zero. Indeed, at a critical value v, either v is an old row root or the row equation k−v+T^L H(v)−j=0 is a nonzero polynomial in T. In the former case W(G) squarefree precludes ramification at v. This yields W(F_T(G)) squarefree. The number of distinct rational irreducibles of W(F_T) is exactly

    r=w+∑τ(d_i),

independently of the later enlargement of e_i. Each irreducible factor f(X) splits into at most A rational factors in f(G(X)): any root of a factor of f(G) generates a field containing a root of f, hence has degree at least deg f, and the total degree is A deg f. Thus the new ratio of number of rational factors to the composed degree is at most r/D. Ordinary Hilbert irreducibility over the field suffices. [Bodin–Dèbes–König–Najib, introduction](https://arxiv.org/abs/2009.07254)

Fix T as above. Distinct coprime integer factors f,g satisfy uf+vg=C with u,v∈ℤ[X], C a nonzero integer. Thus at any integer input the smaller of v_p(f) and v_p(g) is bounded by v_p(C). On multiplying the finitely many factors, the largest p-primary part is at most a fixed constant times the largest absolute factor value, uniformly over p and inputs. Their degree bounds and F_T(n) asymptotic to T^L n^D then give the asserted primary cap in the entire product.

## Paying primes on the original parameter

For any polynomial of degree d and any squarefree collection of its shifted rows with r' irreducible factors, the upper-digit estimate gives upper failure fraction at most 2br'/d through t log t/log log t, on each fixed arithmetic progression of t. The b=1 estimate is andrewsmark8800's #363896. For b copies the dyadic shell h=⌊d/β⌋−d has weight log(1+1/(d+h)) and conditional upper failure probability Pr(Bin(h,1/2)<b). Since the latter probabilities sum to 2b over h≥0 (mean waiting time to the bth fair head), their weighted sum is bounded by 2b/d. The finite prime, repeated root, extreme shell and logarithmic endpoint estimates are detailed in the companion proof. Applying this after composition costs ≤2br/D. Choose D large so this is <δ. [General digit and tail estimates](../affine-smooth/HighDemand.md) · [Explicit reflection calculations](README.md)

For p>t dividing n−i, put v=v_p(n−i). For t large the old width has no other p-site. The reflection congruence gives

    F_T(n) ≡ k−n mod p^(e_i v).

Every 1≤j≤e_i v for which p^j>2(n−k) therefore gives an upper-half Kummer cut. Since n=G(t)=O(t^A), log_p(2(n−k))≤A+1 for large t. At least e_i v−(A+1)≥bv cuts result. This pays every large input prime deterministically, including repeated powers. The small tested primes already paid the output product, which contains the whole input product. Applying this argument to each successive composed polynomial, taking δ/s at each stage and using the union bound on the **same original progression**, proves the finite chain.

Even if the degree of the original polynomial is very large, its width and its degree are fixed before subsequent choices of e_i and T. The order of construction is essential. No independence of the stages or distribution in a thin image is assumed.
