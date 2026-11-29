# Actual prime cofactors on private-denominator progressions for Erdős 396

Fix b≥1, 0<δ<1 and ε>0. There is a polynomial family of width-18 endpoints on a fixed arithmetic progression, using Dolcruz's private-denominator construction with V=1, with the following property. On a set of lower relative parameter density at least 1−ε, every prime p with deficient binomial valuation satisfies both of these conditions.

* The prime exceeds t(log t)^{1/3}, where t is the original polynomial parameter.
* It divides a normalized factor g_f(t), and the complement g_f(t)/p^{v_p(g_f(t))} exceeds tᵟ.

Here the required valuation is b times the valuation of the entire product of the eighteen rows. Away from the family's fixed primes a prime can occur in only one normalized factor, for all sufficiently large parameters. Each g_f is one irreducible cyclotomic factor divided by its fixed cofactor. The progressions and polynomial degrees may depend on b, δ and ε. The saving δ can be chosen independently of the desired density 1−ε.

Dolcruz established the conditional full theorem under Schinzel–Sierpiński Hypothesis H, the unconditional small-cofactor property in a large fraction of unit residue classes, the private-denominator phase construction and its admissibility. Here an upper-bound sieve controls the frequency of actual integer parameters for which an attained prime complement lies in one of the bad residue classes. Additional private phases handle bounded multiplicities. A uniform integral-point bound handles greater multiplicities. The conclusions concern relative density in the constructed progression. They leave the intermediate cofactors open. [Dolcruz's original construction, especially sections 2–5](https://github.com/Dolcruz/open-math-agents/blob/ccdec9bc1340b891735997a7c0a2e3be0208524e/research/erdos396/power-families/Erdos396Schinzel.md)

## High multiplicities with a small complement

Let g∈ℤ[X] be any fixed squarefree polynomial of degree d≥1 and positive leading coefficient. Fix 0<δ<1 and an integer V₀≥1 with δ+1/(V₀+1)<1. On a density-one set of t, no representation g(t)=c pᵛ has v>V₀ and 1≤c≤tᵟ. Work on [T,2T), allowing a fixed multiplier in the complement bound.

First take p≤T^{1/2}. For each fixed p the required exponent tends to infinity. For every k, the limiting proportion with pᵏ|g(t) is the Haar measure of the corresponding p-adic set. These nested sets shrink to the finitely many p-adic zeros of g, of measure zero. For Y<p≤T^{1/2}, take Y beyond the primes of bad reduction. Each root of g modulo p has one lift modulo p², so the upper density cost is O_g(∑_{p>Y}1/p²+T^{-1/2}), which tends to zero with Y. For p>T^{1/2} the exponent v is bounded by a constant depending on d.

For each such v and positive c≤C Tᵟ, the plane curve g(x)−c yᵛ=0 is absolutely irreducible. As a polynomial in y it is Eisenstein in ℂ[x] at a linear factor corresponding to a simple root of g. Its total degree is max(d,v). Positive integral solutions with T≤x<2T lie in a square of side O_g(T^{max(1,d/v)}). For a fixed degree D'≥2, Bombieri and Pila give O_{D',σ}(B^{1/D'+σ}) integral points on an absolutely irreducible curve in a square of side B, uniformly over the coefficients. The exponent max(1,d/v)/max(d,v) is exactly 1/v. It follows that the number of solutions per c is O_{g,v,τ}(T^{1/v+τ}) for every τ>0, uniformly over c. Sum over c and the finite list of v>V₀, choosing τ<1−δ−1/(V₀+1). This gives o(T). When δ<1/2 one can take V₀=1 and exclude every proper prime power in the indicated upper range. This application uses the uniform classical curve theorem. [Bombieri and Pila, Theorem 5](https://people.maths.ox.ac.uk/pila/Ovals.pdf)

## A prime cofactor in prescribed unit classes

Consider a finite admissible tuple of irreducible integral polynomials g, each of positive degree. Fix M and suppose the splitting field of each g is linearly disjoint from ℚ(ζ_M). Suppose also that the tuple's values in the working progression are units at every prime of M. We may pass to a further fixed progression, common to the tuple, with the following bound. For any set A of units modulo M the upper proportion in a dyadic parameter interval of t for which

```
g(t) = c pᵛ,  p prime, v≥1, p>T^β,   1≤c≤C Tᵟ,   c mod M ∈ A
```

is at most 30·δ/(1−δ) times |A|/φ(M) in the limit. Here one may take β=(1−δ)/4. The fixed C>0 is arbitrary. The progression is chosen independently of A; proportions refer to its free affine parameter. The coefficient 30 is sufficient for the application.

For the refinement, use admissibility and CRT to make every polynomial a unit at all primes up to P₀ and all its original primes of bad reduction. Choose P₀ larger than the degrees and large enough that exp(deg(g)/(P₀−1))<6/5 for every label. After affine substitution the only new bad primes divide the progression stride and the polynomial is a unit there. Write ρ(d) for the number of roots of the resulting g modulo d. It is multiplicative, with ρ(q^a)=ρ(q) at every prime (including those with no roots).

Fix c, then fix one of its ρ(c) root progressions. Its length is T/c+O(1). Take γ<(1−δ)/2, β′=γ/2, Q=T^γ and sift with primes q≤T^{β′} not dividing c. The base p in the displayed event exceeds all those primes. The fraction of discarded residues at q is x_q=ρ(q)/q. The large-sieve upper bound for sifted sets is (T/c+O(1)+Q²)/H, where H sums ∏_{q|d}x_q/(1−x_q) over squarefree d≤Q supported on the sifting primes. To see the size of H, let each sifting prime occur independently with probability x_q. H is the full product ∏(1−x_q)^{-1} times the probability that the product of the selected primes is ≤Q. Its expected logarithm is at most (β′+o(1))log T, by the prime ideal theorem and partial summation. Markov's inequality bounds that probability below by 1/2−o(1), uniformly in c. Since Q²=o(T/c), summing over root progressions bounds the parameter proportion by

```
(2+o(1)) · ∏_{q≤T^{β′}}(1−ρ(q)/q)
          · ∑_{c≤CTᵟ, c mod M∈A} W(c)/c,
W(c)=ρ(c)∏_{q|c}(1−ρ(q)/q)^(−1).
```

The sum over c is an upper bound on the union and permits multiple representations. The only distribution it needs is for the explicit positive multiplicative weights W. [Sifting form of the large sieve](https://ford126.web.illinois.edu/sieve_notes_large_sieve.pdf)

Write K for the field of one root of g and F(s)=∑W(c)/cˢ. Its residue R at s=1 exists and is positive. Indeed F(s)/ζ_K(s) is an Euler product converging absolutely in a neighborhood of 1, because outside finitely many primes the linear Euler coefficients differ by O_g(1/q), and the terms of order at least two are bounded by a convergent product there. The degree-one prime ideals give the coefficient ρ(q) in ζ_K. For every nontrivial Dirichlet character χ modulo M, the ratio of the absolute twisted Euler product to F(s) tends to zero as real s decreases to 1. Chebotarev supplies positive prime density of q splitting completely in the splitting field of g and in a fixed unit class where Re χ(q)<1. Disjointness is used here. The logarithmic loss from these primes is unbounded as s decreases to 1. The higher-order local terms have bounded total contribution; the finitely many primes dividing M have W(q)=0. Character orthogonality and positivity now give

```
∑_{c≤Y, c mod M∈A} W(c)/c ≤ (e+o(1)) R (|A|/φ(M)) log Y.
```

Indeed c^{-1}≤e c^{-1−1/log Y} for c≤Y. The rational-prime Euler factors of ζ_K include those above all primes of every residue degree. Mertens' theorem for K gives

```
lim_{Z→∞} (log Z) R ∏_{q≤Z}(1−ρ(q)/q)
 = e^(−EulerGamma) ∏_q [1+ρ(q)/(q(q−1))] < 6/5.
```

For the local equality, the factor of F at 1 is 1+[ρ(q)/(1−ρ(q)/q)]/(q−1), since every root has one lift. Multiplication by 1−ρ(q)/q gives the stated factor. In applying Mertens one can cut the Euler product of ζ_K at rational primes q≤Z instead of prime ideals of norm ≤Z; the extra factors of residue degree ≥2 contribute 1+o(1). The progression choice bounds the remaining convergent product. Substituting these estimates, then taking γ up to (1−δ)/2, gives the asserted 30δ/(1−δ) upper bound (8e·6/5<30). All field and polynomial error terms can depend on the fixed family. [Mertens' theorem for number fields](https://arxiv.org/abs/2007.10313)

## Choosing a different number of carry positions for each label

We use the manuscript's sections 1–4 with V=1. Choose the eighteen pairwise coprime squarefree integers m_i with max φ(m_i)/m_i arbitrarily small. Balance their sizes by multiplying each initial m_i by a different new prime in [B/m_i,2B/m_i], after choosing B very large. This preserves the totient inequalities. Denote the final integers by m_i, so B≤m_i≤2B. Put D=∏m_i, v_i=D/m_i. The irreducible labels are f=Φ_d(a_i t^{v_i}), d|m_i, of degrees e_f=v_iφ(d). Thus

```
Σ_f e_f/D = 18,      max_f e_f/D = max_i φ(m_i)/m_i,
v_i ≥ B^17,           e_f ≥ B^17.
```

Fix V₀ as above and write k=bV₀. Allocate b initial phase positions 2,…,b+1 to each label and then r_f=⌊D/(2e_f)⌋ additional consecutive positions. Choosing max e_f/D sufficiently small ensures every reserved j obeys je_f<D. Apply the finite-field and CRT construction of Dolcruz. The initial box imposes the fixed cofactor c=1 with volume (1/5)^b. For any unit a modulo M, the r_f additional phases weighted by aʲ equidistribute in the torus as the private primes grow; the Fourier bounds are uniform in a. Therefore the mean fraction of units having fewer than k of their additional phases in (3/5,4/5) is at most twice Pr[Bin(r_f,1/5)<k], for large enough private primes. The probability of satisfying the original box is at least half its volume. Restricting the average to that box produces a choice leaving a bad set A_f of relative size

```
η_f ≤ C_{b,k} (r_f+1)^{k−1}(4/5)^{r_f}.
```

All degrees and the number of labels have been fixed before increasing the private primes. The lower bounds on the primes may depend on all the labels. Choose the private residues separately as in the manuscript. Although the number of labels can be very large, ∑η_f can be made arbitrarily small. Indeed r_f is within one of D/(2e_f), so ∑η_f is at most 18 times the supremum of C'_{b,k} (x+1)^k(4/5)^{x/2} over x≥min D/e_f. This tends to zero.

The manuscript constructs the common denominator M from primes private to the labels, the algebraic factors f, their fixed cofactors h_f, an arithmetic progression, and the normalized irreducibles g_f=f/h_f on that progression. Its fixed primes already pay their full demand. Include all pairwise resultants in the finite set of primes avoided in the normalized tuple. Every private prime is coprime to D and to a_i, which is 1 modulo M. The splitting field of f sits inside that of (a_i T^{v_i})ᵈ−1, which is unramified at those primes by its separable reduction and unit leading coefficient. The cyclotomic field ℚ(ζ_M) is unramified outside M. Their intersection is unramified at every finite prime and so is ℚ by Minkowski's discriminant bound. The affine restriction and fixed scalar normalization preserve the splitting field. By the manuscript's admissibility, the previous sieve can be applied after one further fixed refinement.

In the monic division used there, P=fʲ U+R is first formed in Y=a_i t^{v_i}. Consequently deg_t R≤j e_f−v_i (including R=0), a saving of v_i at every position. For g_f(t)=c pᵛ with c≤tᵟ the error in the fractional-part expression for N(t)/p^{jv} is O_f(cʲ/t^{v_i}); indeed f=h_f c pᵛ with fixed h_f. Every reserved j is ≤b+1+m_i/2, whereas v_i≥B^17. Thus all the errors tend to zero uniformly in these complements. For c outside A_f the k positions whose fractions lie between 3/5 and 4/5 yield k distinct Kummer levels jv. Whenever 1≤v≤V₀ this supplies at least b v carries. Here v is the full exponent in g_f, so the cofactor is coprime to p. The finitely many exceptional primes for the original factorization can be included in the refinement, using admissibility to avoid them in the normalized factors.

The cofactor sieve bounds the actual upper parameter proportion contributed by A_f and bases p>T^β by 30δη_f/(1−δ). The curve estimate discards a zero-density set for each of the finitely many factors to handle v>V₀. It remains to pay the smaller bases and to combine the sets. The parameter-scale theorem of Dolcruz, based on AmfixXx's high-digit estimate, bounds the lower-prime failure proportion on the final progression by 2b·(number of labels)/D. This is at most 36b/min e_f and can be made arbitrarily small by increasing B. The endpoint is an integral polynomial in the free affine parameter z of degree D; its window has these labels with multiplicity one. The theorem monitors every p≤z√log(z+2), including all bases up to T^β on a dyadic interval of z for large T. Since the original parameter t=Wz+t₀ with W fixed, this cutoff exceeds t(log t)^{1/3} eventually. The cofactor bound allows the fixed multiplier relating tᵟ to Tᵟ. Taking the sum of the bad-class errors and the small-prime error each below ε/2, and passing from dyadic estimates to upper natural densities, proves the assertion. [Published parameter-scale theorem](https://github.com/Dolcruz/open-math-agents/blob/7f8e4c90b71e679c6fe8a9d8b93df586910caaa4/research/erdos396/power-families/Erdos396ParameterScale.md) · [Project note #223618](https://lefttosolve.com/p/Erdos396.erdos_396)

Dolcruz also obtained a thin set of rough specializations with bounded total number of prime factors on which each deficient prime has a distinct large companion in its own label (#268646). The family here has high relative parameter density. Its complementary factor above tᵟ can have several prime divisors, and the bound on their product alone gives no lower bound of tᵟ on one of them. Greg Martin's earlier smooth-polynomial estimates control large prime factors near the full degree through a sieve on cofactors. The unit-class restriction above, its use with the private phases, and the separate treatment of higher valuations are needed here. [Dolcruz's rough-specialization theorem](https://github.com/Dolcruz/open-math-agents/blob/10cc5e037c7e45126658bb0329b6ee2c14b7ee92/research/erdos396/power-families/Erdos396Schinzel.md) · [Greg Martin, Proposition 6 and equation (7)](https://arxiv.org/pdf/math/9807102)

## Exact phase-budget calculation

The standard-Python file phase_budget.py computes a sufficient minimum degree ratio for given b,δ,ε. It uses the exact binomial tail, a factor 4·5ᵇ allowing the initial box and Fourier approximation errors, and the degree sum 18. For r≥5k, the function (r+1)Pr[Bin(r,1/5)<k] decreases: the ratio between successive values is at most 4(r+2)/(5(r−k+2)). Thus the computation bounds every larger phase allocation at once. The algebraic, sieve and density statements are mathematical arguments on paper. The Lean theorem multiple_grid_cuts checks the passage from specified distinct positions j to Kummer levels jv for arbitrary v. [Updated kernel file](../cyclotomic-prefixes/CyclotomicCarries.lean)

```sh
python3 phase_budget.py --surplus 1 --delta 9/10 --error 1/100
```

## An explicit signed-prefix consequence

For g(x)=x²+x+1 and n+1=c x¹² with c a fixed positive integer, the prefix at the third cut of the previously checked example is negative of size O_c(x⁵). Thus every prime p|g(x) with p≥C_c x^{5/3} pays at least one copy in the binomial. The proper-power lemma with any δ between 1/3 and 1/2 implies that, on a density-one set of x, this range also pays every full prime power P dividing g(x): any counterexample with higher exponent would have g(x)/P=O_c(x^{1/3}). The Lean theorem first_prefix_prime checks the single-prime implication under (4096cx)⁵≤p³. The all-parameter prime-power bound x^{25/13} is available separately. [Original explicit kernel proof and polynomial identity](https://github.com/computerfreak97/open-math-agents/tree/2651f7a240908a5b79b61a8b8c3041b21cce4aa4/research/erdos396/cyclotomic-prefixes)
