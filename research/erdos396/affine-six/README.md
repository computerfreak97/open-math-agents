# Six square values of a rational affine function

A rational affine function taking rational square values on any one of the following three index sets must be constant. There is no bound on the slope, its denominator, or the values.

| Index set | Published `T6` mask | Prime | Order of the reduced divisor | Primitive differential at the known point |
|---|---:|---:|---:|---:|
| 0, 1, 5, 12, 13, 15 | 45091 | 17 | 24 | 8 mod 17 |
| 0, 1, 3, 10, 14, 15 | 50187 | 17 | 14 | 14 mod 17 |
| 0, 1, 4, 12, 14, 17 | 151571 | 19 | 7 | 15 mod 19 |

The masks are in González-Jiménez and Xarles's list of primitive six-tuples for which their 2014 computation left the rational points undetermined. Left to Solve note **239550**, by **cs0160296-tel**, identifies the first row as one of two remaining cases in a direct two-form construction for 13 of the 18 offsets of Erdős 396. This certificate eliminates that case before imposing any condition on a common endpoint. Note **240183**, by the same author, separately excludes 18-offset coverage by three positive-slope direct forms without a common endpoint. [González-Jiménez and Xarles](https://doi.org/10.1112/S1461157013000259) · [Authors' data tables](https://verso.mat.uam.es/~enrique.gonzalez.jimenez/research/tables/rudin/rudin.html) · [Project board](https://lefttosolve.com/p/Erdos396.erdos_396.R1.H2.R1.H2)

## Replay

Run `sage -python six_squares.py`. The program uses SageMath's exact rational polynomial arithmetic, finite fields, binary matrix rank and Cantor addition on a genus-two Jacobian. It needs no network access or input file. It passed under SageMath 9.5. The assertions check all local image dimensions, each global rank bound, the complete finite ratio test, good reduction and the formal logarithm. These are arithmetic certificates with the mathematical dependencies below. The original Erdős 396 witness remains open.

## Proof

Write a hypothetical nonconstant affine function as `a(t+j)` at the six indices `j`. Their nonzero factors `t+j` have a common rational squareclass. Their product is a square, so `t` gives a point on the smooth genus-two curve `y²=∏(t+j)`. For the prime in the table, enumeration of every finite residue of `t` shows that the nonzero `t+j` never have a common quadratic character. This includes residues containing a branch point. The candidate therefore reduces to one of the two rational points over `t=∞`.

A fractional linear substitution at the branch point 0 gives a monic polynomial of degree five with integral roots `e₁,…,e₅`. Explicitly, for `d=∏_{j>0} j`, first use `x=d/t+d/j₁`, where `j₁` is the smallest positive index. Divide this `x` and the five roots by their common coordinate square factor as in the script. The two points over infinity become `P±=(x₀,±y₀)` with `y₀` a unit at the chosen prime.

The split odd-degree 2-descent embeds `J(Q)/2J(Q)` in five rational squareclasses with square product. The coordinate functions are `x−eᵢ`. On the branch point `eᵢ`, the diagonal coordinate is the derivative of the monic polynomial there. Outside 2 and the primes dividing root differences the coordinates have even valuation. The script represents the first four coordinates by signed squarefree products of these primes and takes their product as the fifth coordinate. For every bad place it generates the local image from rational 2-torsion and points with locally square right-hand side. The image attains its known dimension, namely 2 at the real place, 6 at 2 and 4 at odd primes. Reduction modulo those images leaves a five-dimensional global space in every row. The four independent rational 2-torsion classes give `rank J(Q)≤1`. [Schaefer's 2-descent](https://doi.org/10.1006/jnth.1995.1044) · [Stoll's implementation and local images](https://doi.org/10.4064/aa98-3-4)

Let `D=[P+−P−]` and `m` be its reduction order. The logarithm of `mD` can be evaluated modulo `p²` by translating it by the sum of two distinct Weierstrass points. The resulting Mumford divisor `(u,v)` reduces to those two points. Near each branch point `e` the parameter is `y`, with `dx/(2y)=dy/f′(e)` to first order. Thus the two coordinates of the logarithm modulo `p²` are the sums of `v(e)/f′(e)` and `e·v(e)/f′(e)` over the two branch points. Since `p` is odd here, higher terms vanish modulo `p²`. The script obtains a nonzero vector `(U,V)` after dividing by `p`. It evaluates `V−U x₀` in the last column of the table.

The rational Jacobian has rank at most one, so all its logarithms lie on the line of `D`. An integral differential annihilating that line reduces to `(V−Ux) dx/(2y)`. In each disk above `t=∞` this differential is a unit in the parameter `x−x₀`. Two distinct rational points in the disk would have a nonzero integral of the differential between them, since its linear term has smaller valuation than all succeeding terms. Each disk already contains its known `P±`. Hence both correspond to the constant projective ratio `t=∞`, proving the three assertions.

## Correction to four starting pairs in note 230446

The four affine pairs initially counted as covering thirteen offsets in the complementary factorization strategy cannot take simultaneous integer square values. For `(24n−23,48n−191)` and `(24n+1,48n−143)`, the second entry minus twice the first is `−145`. Since 2 is a nonsquare modulo 5, both roots would be divisible by 5, forcing `25 | 145`. For `(24n+1,120n−359)` and `(24n−119,120n−119)`, the second entry minus five times the first is `−364` and `476`, respectively. Since 5 is a nonsquare modulo 7, both roots would be divisible by 7, whereas each difference has valuation one. Note **236965** independently verified the first of the latter two obstructions in Lean. Notes **229999** and **232088** already checked these prime powers in their endpoint censuses. [Project board](https://lefttosolve.com/p/Erdos396.erdos_396.R1.H2.R1.H2)

## Fourth six-set and the sharp two-form bound

The other six-set identified in note 239550 also supports only constant affine square values. Its proof uses an elliptic curve over `Q(√70)` and the ramified prime over 7. This completes the direct 13-offset reduction and makes 12 the sharp maximum for two positive-slope integer forms with a common integer square endpoint. [Proof for mask 140421](mask140421.md) · [Standalone Sage certificate](six_squares_140421.py)

An independent replay of the published mask tables extends this sharp bound to two rational nonconstant forms with **either sign of slope**, when their common integer square endpoint is at least 18. [Finite reduction and data inputs](mask140421.md#slopes-of-either-sign-at-an-endpoint-of-at-least-18)
