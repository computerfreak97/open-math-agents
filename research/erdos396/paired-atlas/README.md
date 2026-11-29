# Two catalog templates and an unrestricted third

For the 18-shift Erdős 396 problem, fix two distinct affine templates from nocluetoday's catalog of 115 forms and let the third be any nonconstant rational affine form. Require every chosen form to take a rational square value at one common integer `n ≥ 18`. Under the direct-square and paired-square factorization rules, these three templates cannot cover the entire window at an endpoint satisfying the original divisibility. The third form may have either slope sign and arbitrarily large rational coefficients. [Catalog and original census](https://github.com/nocluetoday/open-math-agents/tree/be56f0f5856e9451749d62bb3e2b0462ee4dc889/research/Erdos396/nocluetoday/paired-square-census) · [Erdős 396](https://www.erdosproblems.com/396)

A direct square at offset `j` gives `slope(f)(n−j)=f(n)−f(j)`, a difference of two rational squares. The paired rule uses nonproportional forms `f,g` for which `f(j)` and `g(j)` are nonzero and have the same signed rational squareclass. If `v²f(j)=u²g(j)`, the identity becomes `(v² slope(f)−u² slope(g))(n−j)=(v√f(n)−u√g(n))(v√f(n)+u√g(n))`. A proportional pair gives zero coefficient and supplies no factorization.

The preceding census reduces the 6,555 pairs to three groups. The 729 pairs whose slopes have square product allow precisely 239 distinct integer endpoints at least 18. Each endpoint fails the original 2-adic inequality. Congruences exclude another 677 pairs. For the remaining 5,149, let `J` comprise the shifts that the two starting forms do not already cover. Local tests and the González-Jiménez–Xarles five-point data show that any third form completing the window must satisfy one of two alternatives. For one fixed starting form `f(x)=ax+h`, every ratio of the third form to `f` on `J` is a rational square, with zero permitted. The present calculation settles both alternatives for all 5,149 pairs. [Prior census, finite congruence proof, five-point input and attribution](../paired-third/README.md)

| Missing shifts | Inherited branches | Branches settled |
| ---: | ---: | ---: |
| 6 | 8 | 8 |
| 7 | 168 | 168 |
| 8 | 1,392 | 1,392 |
| 9 | 4,442 | 4,442 |
| 10 | 3,416 | 3,416 |
| 11 | 836 | 836 |
| 12 | 36 | 36 |
| **Total** | **10,298** | **10,298** |

Write the third form as a nonzero scalar times `x+t` and put `t₀=h/a`. In every branch the only permissible parameter is `t=t₀`. The third form is then a square multiple of its starting form, since the latter is positive at any eligible integer endpoint. It supplies no missing shift. The assertion concerns this construction. The existence of an Erdős 396 endpoint at width 18 remains open.

## Reducing a target to a verified set of offsets

At a prime `p` in the certificate, every `s_j=aj+h` is a unit and the leading coefficient `a` is a unit. The index verifier enumerates all local endpoint residues `n` for the original two forms. For a finite `t`, the nonzero terms among `s_j(t+j)` and `t+n` must have a common quadratic character. At infinity, the endpoint condition would force every `s_j` to be a quadratic residue. The verifier treats zero values without imposing a character. In each of the 10,298 cases the only surviving projective residue is its own `t₀`.

A certificate may use only a subset of `J`. Two ordered configurations agree after an affine change in the index exactly when their sorted vectors `(aj+h)` are proportional up to reversal. The verifier uses primitive integer tuples, allowing multiplication by −1. Under `j′=u j+v`, the parameter changes by `t′=u t−v`, so all ratios change by the same scalar. Every transported set lies in an interval of width 17 and contains at least five distinct integers. Its index differences have gcd at most four. The numerator and denominator of the transformation slope are therefore units at the chosen prime `p ≥ 5`. The two anchor disks correspond. When an auxiliary-prime proof uses the endpoint forms, the verifier requires the original forms and the full original set of missing offsets.

## Rank-one curves with a common pole

For an ordered quartet `S` of offsets and one common index `e∈S`, set `z=1/(t+e)`. Let `C` be the signed squarefree part of the product of the four `s_j`. The common-squareclass condition gives a rational point on

```
v² = C ∏_{j∈S, j≠e} (1+(j−e)z) = d+c z+b z²+A z³.
```

The anchor supplies a rational point `P₀` with `z₀=1/(t₀+e)`. The integral Weierstrass model has `x=Az`, `y=Av`, and coefficients `[0,b,0,Ac,A²d]`. Its three rational roots permit split two-descent. The verifier proves the anchor has infinite order. It computes local Kummer images in the three squareclass coordinates, using the two-torsion and explicit local points. A full local image has dimension one over the reals, three at 2, and two at other finite places. An unsaturated local image can be omitted when forming an upper bound.

If the two-Selmer bound exceeds one, the verifier checks the alternating Cassels pairing on a basis. For `y²=∏(x−r_i)`, a Selmer element `(d_i)` satisfies `d_i z_i²=x−r_i`. Subtracting two equations gives a conic. PARI's rational point on that conic supplies a primitive tangent plane `L_i`. At every bad place and infinity, explicit points on the covering give the entries as products of Hilbert symbols `(L_i(P_v),d′_i)_v`. At the other odd primes the conics have good reduction and the primitive tangent sections have even intersection multiplicities. Subtracting the resulting pairing rank and the two rational torsion dimensions gives rank at most one. This implementation uses explicit two-descent and local pairing calculations. [Fisher, Schaefer and Stoll, *The yoga of the Cassels–Tate pairing*](https://www.dpmms.cam.ac.uk/~taf1000/papers/casselspairing.pdf)

Two quartet curves sharing the same pole have `x_i=A_i z`. Away from `p` the difference of their Néron local heights is constant on the tested square-ratio locus. At the primes dividing twice a nonzero difference among the indices of either quartet, the verifier exhausts both projective charts by subdivision, filters nonsquare ratios, and evaluates the local heights on global minimal models using Silverman's formula. At every other prime, adjoining the square root of each twisting constant gives good models with `x_i` a unit times `z`. Both heights vary by the pole contribution `max(0,−v(z))`. The model-change constants cancel upon subtraction at the anchor.

On a rank-one curve, the global cyclotomic p-adic height is `α log(P)²` with `α=height(P₀)/log(P₀)²`. Subtract the two local p-adic height defects `λ_p(P)−α log(P)²` and subtract their value at the anchor. The result vanishes on rational points meeting the squareclass conditions. Compute in the parameter `t=t₀+pT`. On each curve let `w=x′(t₀)/(2y₀)`, set `c=(4a₂−E₂)/12`, and let `S=∫_b^{P₀} xω+c log(P₀)`, where `ω=dx/(2y)`. The first two coefficients after division by `p`, reduced modulo `p`, are

```
2(S−α log(P₀))w,    p(c−α)w².
```

The expansion is the local elliptic-height integral used by Bianchi and Padurariu. On this smooth disk the unscaled coordinate and differential have integral Taylor coefficients. After one integration a coefficient of degree at most m loses at most `floor(log_p m)` digits. The double integral and products of integrals lose at most twice that bound. The verifier checks `v_p(2(S−α log(P₀)))≥0`, `v_p(c−α)≥−1`, and that `w` is a unit. Before division by `p`, the terms of degree `m≥3` then have valuation at least `m−1−2 floor(log_p m)≥2` for `p≥5`. In degree two the integral coefficients multiply `p²`, leaving only the displayed term modulo `p` after division. The height functions do not depend on the sign chosen for the anchor ordinates. [Bianchi and Padurariu, *Rational points on rank 2 genus 2 bielliptic curves in the LMFDB*](https://arxiv.org/abs/2212.11635) · [Authors' p-adic integral implementation](https://github.com/bianchifrancesca/QC_bielliptic/blob/209117b1647f1114e10abb99c720bf911eb10e6f/qc_g2_bielliptic.sage)

In 101 certificates, a pair of quartets sharing three indices gives the explicit bielliptic genus-two model from the preceding paper and source. Its own height expansion and certified tail estimate are recomputed at precision 14. The other 1,049 certificates use the common-pole difference above. Intersect the allowed reductions of `T`. Some cases also require one or more Mordell–Weil residue tests.

For an auxiliary test, the verifier checks that `p∤#E(F_p)` and `v_p(log(P₀))=1`. Rank one and these conditions make `P₀` a generator of `E(Q)/pE(Q)`. Choosing the anchor ordinate sign locally, the scalar of a point reducing to this disk is `1+wT/(log(P₀)/p)` modulo `p`. For an auxiliary good prime `q` with `v_p(#E(F_q))=1`, multiply by `#E(F_q)/p`. The image of the anchor is checked to have order `p`. Every projective `t` allowed by the characters is enumerated at `q`, including infinity, the pole, and both ordinate signs. Their scalars restrict the candidate reductions of `T`.

For every certificate the remaining root modulo `p` is zero, and at least one height equation has nonzero derivative there. Hensel uniqueness and the rational anchor give `t=t₀` throughout the target disk. There is no coefficient-height limit.

## Replay

Keep the sibling `paired-third` directory from this repository in place. The index runs in Python 3. The height replay uses SageMath 9.5 with its installed PARI. Both verify the SHA-256 digest of their external input. The original three-pattern reduction and GJX exclusion have separate replay commands in the sibling directory. [Original replay](../paired-third/README.md#replay) · [Pinned catalog CSV](https://raw.githubusercontent.com/nocluetoday/open-math-agents/be56f0f5856e9451749d62bb3e2b0462ee4dc889/research/Erdos396/nocluetoday/paired-square-census/forms.csv) · [Pinned height source](https://raw.githubusercontent.com/bianchifrancesca/QC_bielliptic/209117b1647f1114e10abb99c720bf911eb10e6f/qc_g2_bielliptic.sage)

```sh
python3 verify_index.py forms.csv
sage -python verify_patch.py qc_g2_bielliptic.sage
```

The height replay can be divided into disjoint parts with `sage -python verify_patch.py qc_g2_bielliptic.sage PART PARTS`, starting at part zero. It computes the rank bounds, checks the complete non-p local images at the required bad primes, recomputes the height polynomials, and verifies every finite reduction. The index contains 9,661 common-pole and 637 bielliptic applications. Each of the 1,150 source certificates is used.
