# Minimal degree and the terminal row

Let w=k+1≥6, W(X)=∏_{i=0}^k(X−i), and let F∈ℤ[X] be positive and unbounded at large positive inputs. If W(n)|W(F(n)) for infinitely many n, then F modulo W is either a constant in [0,k], X, or k−X. In particular any nonlinear F with this divisibility has degree at least w. If also gcd(W(n),W(F(n))/W(n))=1 on a density-one set of positive inputs, then

    F ≡ X or k−X modulo W².

Conversely this congruence guarantees exact coprimality on all inputs n>k. Thus degree 2w is the smallest possible for a nonlinear integer polynomial with uniform exact preservation, even if that condition is imposed only at density one. The squared reflection achieves it.

For the separate prime-payment estimate, the degree-w reflected family in [README.md](README.md) has lower input proportion >0.94553898 at w=19. No degree-w integer polynomial satisfying the infinitely-often divisibility hypothesis above can exceed upper input proportion 0.94554622 at that width. Both bounds apply on any fixed input arithmetic progression. The narrow gap concerns the event that every prime through n log n/log log n pays W(F(n)) at F(n); the upper bound already applies to payment of W(n) there. At w=19 and degree 20 the sharpened lower proportion is >0.99999656. All these densities are relative to the input progression.

## Classifying the interval maps

Divide W(F(X)) by the monic W(X) over the integers. Its remainder has degree less than w, so if W(n) divides it for infinitely many large n it is identically zero. Thus the remainder f of F modulo W maps {0,…,k} into itself. It lies in ℤ[X] and has degree at most k. The distinction between integer coefficients and integer-valued rational polynomials matters here; the latter support much more varied interval maps. [Doyle–Hyde, dynamical compression and integer-valued polynomials](https://pages.vassar.edu/thyde/files/2023/08/Doyle-Hyde-Polynomials-with-many-rational-preperiodic-points.pdf)

Suppose r=deg f≥2, with integer leading coefficient c≠0. At r+1 equally spaced grid points with spacing h=⌊k/r⌋ the rth difference has absolute value r!h^r |c|≤k 2^(r−1). For r≥6 this is impossible because k<2rh and r!>2^r r. For 2≤r≤5, k≥10, the same contradiction follows from k<r(h+1): here h≥5,3,2,2 respectively, and r!h^r>r(h+1)2^(r−1) starting at these respective minima and thereafter. For 5≤k≤9 the rational check in check.py finds, for every r=2,…,k, r+1 distinct grid points S with

    k ∑_{i∈S} max(0,1/∏_{j∈S,j≠i}(i−j)) < 1.

Lagrange interpolation bounds |c| by this quantity since the reciprocal weights sum to zero and 0≤f(i)≤k. Thus f is constant or affine. An affine map with nonzero integer slope into the same interval is X or k−X. This also gives a quick independent proof under the extra assumption of a permutation: dividing every Vandermonde factor f(j)−f(i) by j−i gives nonzero integers whose absolute product is one.

Write Q=W(F)/W∈ℤ[X]. If some Q(i) vanishes, n−i divides Q(n) for all n and eventual coprimality is impossible. Otherwise gcd(W(n),Q(n))=1 precisely when, at every prime p|∏_i Q(i), one avoids the residues i mod p for which p|Q(i). In particular the proportion is an exact finite Euler product, with factor 1−#{bad residues}/p. It is one exactly when all |Q(i)|=1. The derivative identity at each i gives

    Q(i)=W'(F(i)) F'(i) / W'(i).

If F=c+WA the right side is W'(c)A(i), and |W'(c)|=c!(k−c)!>1. For F=f+WA with f=X or k−X of slope σ, the absolute value of W'(f(i))/W'(i) is one. We need F'(i)=σ+W'(i)A(i) to have absolute value one. Since |W'(i)|>2, necessarily A(i)=0. Consequently W|A. Conversely the displayed derivative identity with A divisible by W gives |Q(i)|=1 everywhere, which proves exact coprimality.

## Every digit at a rational linear root

At n=i+z write F(i+z)=∑ c_a z^a. Our explicit templates have c₁≠0 and positive top coefficient c_d. For j≥2 let a(j) be the greatest index a<j with c_a≠0, allowing a=d when j>d. On the root p|z write z=pu and β=log p/log Y with Y<n≤2Y on its fixed progression. Off the finitely many relevant boundaries the jth cut behaves as follows.

* If β>a(j)/j, its fraction modulo one tends to the lower edge when c_a>0 and to the upper edge when c_a<0. All degrees ≥j are integral after division by p^j. The remaining polynomial has sign c_a for large positive z and magnitude O(Y^a)=o(p^j).
* If β<a(j)/j, the coordinate is uniform. For any fixed nonzero Fourier vector of these uniform coordinates, take J the largest active j. The polynomial in the parameter u (on another fixed progression) has effective degree a(J); coefficients above that are integral. The leading coefficient has exact denominator p^(J−a(J)) since smaller indices either have smaller effective degree or contribute extra factors of p to the numerator. This denominator grows by a power and is a power smaller than (Y/p)^a(J) on a trimmed compact shell. Weyl's inequality, or the geometric sum in degree one, gives joint uniformity.

Hence if any deterministic coordinate is negative the prime pays. Otherwise the probability of failure at its root is 2^(−u_i(β)), where u_i counts all uniform coordinates. Beyond d/β the positive leading term freezes all coordinates at the lower edge. The prime p itself contributes no first cut at large p since F(i) is a fixed output site. The proof and all limit passages are as in the companion note. This rational-coefficient calculation extends the linear-factor cuts used by ritikx01 #457605. [Root board](https://lefttosolve.com/p/Erdos396.erdos_396)

Integrate this piecewise constant exact local frequency in dβ/β, separately for each old row. For a cofactor keep the previous upper contribution 2^(1−d)M_d(1). The rational replay certifies the following lower bounds, successively for the falling factorials of degrees 19,20,24 and then the length-19 square.

| degree | full tested window success |
|---:|---:|
| 19 | >0.94553898 |
| 20 | >0.99999656 |
| 24 | >0.999999821 |
| 38 | >1−7.01·10⁻¹² |

For the universal degree-w upper bound write F=f+T W, with T a positive integer and f one of the classified constants or affine maps. At the last input row i=k all coefficients at degrees 1,…,w are strictly positive, since W(k+z)=z(z+1)…(z+k) and T k!−1>0. Here every deterministic cut misses. In β>1/2, a single row admits at most one prime p>√(2Y); the omitted band between √Y and √(2Y) has negligible relative frequency. Thus the mean number of these failing primes equals the fraction of inputs with one, up to o(1). On every fixed input progression that fraction tends to

    J_w = ∫_{1/2}^1 2^(−⌊w/β⌋+min(w,⌊1/(1−β)⌋)) dβ/β.

Each such prime divides W(n) and its supply in B(F(n)) is zero. Therefore the upper success proportion is ≤1−J_w. The rational check gives the quoted degree-19 ceiling. No independence among different rows or primes is used.

## Accuracy as the width grows

For the explicit degree-w family, every nonterminal old row has a negative coefficient by order h≤4log₂(w+1)+3, as shown in the companion note. For β>h/(h+1) that cut pays. Below this threshold all 2(h+1)<j≤w yield uniform coordinates. Indeed W has distinct real roots, so all its derivatives have simple real roots by strict interlacing. Its Taylor coefficients cannot have two adjacent zeros (such a pair would give a multiple root of a derivative). The first-order coefficient in F is nonzero and the others retain their zero pattern. Thus a(j)≥j−2 for j≤w. These low uniform coordinates are independent jointly with the extra ones. The total loss on all nonterminal rows is O(w^8 2^(−w)), using M_w(1)≤2/w and the finite bound on h. The small-prime β≤1/2 loss on the last row is at most M_w(1/2)≪2^(−w)/w. The cofactor loss is O(2^(−w)). For d=w+1 every input row is nonterminal and the full failure estimate is O(d^8 2^(−d)).

Consequently the upper and lower input success proportions for the degree-w family are both 1−J_w+O(w^8 2^(−w)). This is within the same error of the supremum among all eligible degree-w polynomials. The expansion starts with

    J_w = 1/w + 1/(2w²) + 7/(3w³) + O(w⁻⁴).

For β>w/(w+1) the contribution is log(1+1/w). For the adjacent bands in which a=⌊1/(1−β)⌋=w−s, 0≤s≤w/2−2, the uniform count is s+1. Their contributions are 2^(−s−1)log((w−s)²/((w−s)²−1)). The remaining β≥1/2 have at least w/2−O(1) free cuts and bounded total harmonic width. Expand the logarithm for s≤w/2−2 and sum the first moments ∑2^(−s−1)=1, ∑s2^(−s−1)=1; the higher geometric moments bound the remainder. Together with log(1+1/w) this gives the expansion.

For the cofactor roots of either template the upper-edge block w replaced by degree d also gives a strictly positive lower failure proportion for every fixed d: on d/(d+1)<β<1, the d−1 uniform lower cuts all miss with probability 2^(1−d) and no higher cuts occur. The mean on the w cofactor labels is w 2^(1−d)log(1+1/d). At one input at most wd primes from this range can divide those cofactors by their total degree w(d−1), using the size bound and trimming the edge. Thus the full failure proportion has lower limit at least 2^(1−d)log(1+1/d)/d. The degree-(w+1) estimate above therefore identifies the exponential rate of this template's failure as 2^(−w+O(log w)).
