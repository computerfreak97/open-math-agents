# Completing two affine-square constructions for the 18-shift Erdős 396 problem

Let `n ≥ 18` be an integer. A template is a rational affine function taking a rational square value at `n`. A template pays an offset `j` in the construction considered here when its value at `j` is a rational square. Two templates can also pay an offset when their nonzero values at `j` have the same signed squareclass and the templates are nonproportional. Indeed, for `f(n)=X²`, `g(n)=Y²`, `v²f(j)=u²g(j)`, the product `(vX−uY)(vX+uY)` equals `(v² slope(f)−u² slope(g))(n−j)`. This is a statement about factorizations. The original problem asks for all 18 falling-factorial valuations to fit inside the central binomial coefficient.

## Results

Take two of the 115 primitive positive-slope templates in nocluetoday's catalog and allow a third rational affine template with arbitrary coefficients and either sign of slope. If their three singleton or pair factorizations cover the window, one of the following holds.

* For each of the 729 catalog pairs whose leading coefficients have the same squareclass, the complete set of common integer square endpoints is finite. Together they give 239 distinct endpoints at least 18, the largest 2786. Every one fails the original divisibility at 2.
* For the other 5826 catalog pairs, a fixed list of prime powers rules out 677. For each of the remaining 5149 pairs, on **all** positions missed by the seed pair, a nonconstant third template must satisfy the squareclass conditions inherited throughout from one seed. The local sieve also allows square values throughout. Every one of the 5149 missing sets contains a five-element subset where the published rational-point list rules that possibility out. For a seed `f` the inherited condition is that `h(j)f(j)` is a rational square at each missing `j`. A zero value satisfies the corresponding square equation.
* Exactly four of the 5149 pairs pay twelve offsets. None of these four can be completed by any third rational affine template. These exclusions have no height bound on the endpoint or on the third template. The global calculation in this package covers these four pairs.

| Two seed templates | Missing offsets | Primes for the two inherited cases |
|---|---|---|
| 24t−47, 8t+1 | 5, 8, 11, 12, 13, 16 | 13, 17 |
| 24t−23, 120t−1079 | 0, 4, 5, 7, 14, 15 | 13, 23 |
| 24t+1, 120t−191 | 8, 9, 10, 11, 14, 16 | 13, 17 |
| 24t+1, 120t−959 | 3, 4, 6, 13, 14, 17 | 13, 19 |

The seed catalog and its bounded endpoint census are due to nocluetoday, desk note 222340. Our earlier note 232088 allowed every subset of that catalog in the same paired identity. The third function here can have coefficients outside the catalog. The five-square rational-point tables are due to González-Jiménez and Xarles. The quadratic-height computations use the theorem and Sage implementation of Bianchi and Padurariu. [Seed data](https://github.com/nocluetoday/open-math-agents/tree/be56f0f5856e9451749d62bb3e2b0462ee4dc889/research/Erdos396/nocluetoday/paired-square-census) · [González-Jiménez and Xarles](https://doi.org/10.1112/S1461157013000259) · [Bianchi and Padurariu](https://arxiv.org/abs/2212.11635) · [Pinned quadratic Chabauty implementation](https://github.com/bianchifrancesca/QC_bielliptic/blob/209117b1647f1114e10abb99c720bf911eb10e6f/qc_g2_bielliptic.sage)

## The local classification

Write `J` for the missing offsets. For each `j∈J` assign `s_j` from `1, sf(f(j)), sf(g(j))`, where `sf` is the signed squarefree part. A successful third template satisfies `s_j h(j) ∈ Q²` for every `j` and `h(n) ∈ Q²`. For any prime exceeding the diameter of `J`, the valuations of the primitive linear values have constant parity except at possibly one offset. If precisely one `s_i` has odd valuation at that prime, the slope is a unit in primitive coordinates, the unique root is at `i`, and the characters of `(j−i)s_j` must all agree for `j≠i`. Multiplying all classes by the prime treats the complementary case.

For the remaining assignments enumerate the two charts for the third template at the indicated small prime powers. Up to a `p`-adic square, every coefficient pair has the form `q(1,t)` or `q(t,1)` with `p|t` in the second chart and `q` a local squareclass representative. Test the six to twelve offset equations and the existence of a common seed and third square endpoint modulo the same modulus. Both stages retain exactly the three possible patterns stated in the result as a necessary upper bound. For the 729 pairs with square leading-coefficient ratio, a difference of two squares is a fixed nonzero integer. Enumerating its signed divisors gives the endpoint list.

## The global exclusion on the four maximal pairs

The all-square case disappears from a five-element subset of every missing set by the published complete rational-point lists. For an inherited case write the seed as `s(j)=Aj+H` and the proposed nonconstant third form as a scalar multiple of `t+j`. The known proportional form corresponds to `t₀=H/A`. At each chosen prime, direct enumeration of the six residue characters and the common endpoint condition forces `t≡t₀`. The point at infinity in the parameter line is tested separately.

Choose two four-element subsets of the missing offsets with three shared elements and with respective exceptional elements `b,c`. The six square conditions imply that `x²=s(c)(t+b)/(s(b)(t+c))` is a square ratio, and for each shared index the quantity

```
[s(c)(b−j) + s(b)(j−c)x²] / [s(j)(b−c)]
```

is a rational square. Their product yields an even sextic genus-two model with a rational anchor at `x=1`. The verifier applies rational coordinate scalings, constructs the two elliptic quotients and checks each has rank one with an infinite-order image of the anchor. Bianchi–Padurariu Theorem 2.3 then supplies a quadratic-height function whose value on a rational point is the sum of local contributions away from the chosen prime.

Each relevant local contribution is constant on the six-square locus. After scaling the two coordinates over a finite extension the curve is given by the product of `(b−j)+(j−c)x²` over the three shared indices. Good reduction of this model gives the constant by Bianchi–Padurariu Proposition 2.6. At all other bad primes the verifier subdivides both projective charts into residue balls. It discards a ball if one required quantity is a certified nonsquare and otherwise evaluates the two minimal-model Néron functions by the valuation formula. The terms at infinity cancel the explicit logarithm. A ball subdivides whenever its available precision cannot decide an evaluation. Consequently every admissible rational point has the same value of each height function as the anchor.

Put `T=(t−t₀)/p`. Differentiating the coordinate map at the anchor gives the factor `x₀(1/(t₀+b)−1/(t₀+c))/2`. For each of the two chosen sextics the verifier subtracts its height at the anchor, divides by the minimum coefficient valuation, and reduces the resulting restricted power series modulo `p`. The authors' tail bound controls omitted coefficients and the computed finite coefficients have sufficient precision. The two reduced polynomials have only the root zero in common. At least one has nonzero derivative there. Hensel uniqueness and the known point give `t=t₀`. The coordinate sign changes leave the equations invariant. The resulting proportional template cannot create an additional factorization.

## Replay

Python 3 runs the first two checks. SageMath 9.5 or a compatible Sage Python is needed for the third. Download the three pinned inputs below. Each verifier checks its input digest before use.

```sh
python3 verify_classes.py forms.csv
python3 verify_pure.py 5tuples_output.m forms.csv
sage -python verify_global.py qc_g2_bielliptic.sage
```

The finite check can also be divided into disjoint parts with `verify_classes.py forms.csv PART PARTS`, where the first part is zero. Each part checks every assigned pattern. The unpartitioned run additionally checks the aggregate counts. The global check accepts a zero-based row index as its final argument. [Catalog CSV](https://raw.githubusercontent.com/nocluetoday/open-math-agents/be56f0f5856e9451749d62bb3e2b0462ee4dc889/research/Erdos396/nocluetoday/paired-square-census/forms.csv) · [Five-tuple data](https://verso.mat.uam.es/~enrique.gonzalez.jimenez/research/tables/rudin/5tuples_output.m) · [Quadratic Chabauty code](https://raw.githubusercontent.com/bianchifrancesca/QC_bielliptic/209117b1647f1114e10abb99c720bf911eb10e6f/qc_g2_bielliptic.sage)
