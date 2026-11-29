# Seven five-square classifications and the incoming octic row

Let F(i)=H+Ai be rational. The following table lists all normalized slopes s=A/H for which F takes rational square values at every indicated index, up to the choice of a nonzero square H. The zero function is also allowed. The projective local sieve in the proof excludes nonconstant solutions with H=0. Each mask is Σ 2^i in the index set I. González-Jiménez and Xarles mark all seven entries false in both their main and extended five-tuple data, indicating their algorithm did not determine all rational points. Our computation uses Bianchi and Padurariu's bielliptic quadratic Chabauty theorem and their published Sage implementation. [González-Jiménez and Xarles, paper](https://doi.org/10.1112/S1461157013000259) · [Authors' data](https://verso.mat.uam.es/~enrique.gonzalez.jimenez/research/tables/rudin/rudin.html) · [Bianchi and Padurariu, Theorem 2.3 and precision estimates](https://arxiv.org/abs/2212.11635) · [Pinned height code](https://github.com/bianchifrancesca/QC_bielliptic/blob/209117b1647f1114e10abb99c720bf911eb10e6f/qc_g2_bielliptic.sage)

| Mask | I | Prime | All s |
|---:|---|---:|---|
| 528465 | 0,4,6,12,19 | 11 | 0 |
| 532547 | 0,1,6,13,19 | 17 | 0 |
| 532561 | 0,4,6,13,19 | 11 | 0 |
| 557123 | 0,1,6,15,19 | 37 | 0 |
| 565251 | 0,1,13,15,19 | 11 | 0 |
| 565257 | 0,3,13,15,19 | 17 | 0 |
| 38917 | 0,2,11,12,15 | 17 | 0, −56/841 |

The nonconstant entry is represented by 841−56i, with square roots 29,27,15,13,1 in the indicated order. The conclusion is its exhaustiveness.

## The six diagonal masks

For a candidate point put t=H/A projectively. If t is p-integral, all nonzero t+i must have the same quadratic character modulo p. For the six masks and primes in the table no such finite class exists. All points consequently lie in the original diagonal disk s=A/H in pZ_p. For b,c∈I the ratio of corresponding square roots gives x=x₀√((1+bs)/(1+cs)). Multiplying the three remaining square conditions yields the even genus-two model and its two elliptic quotients, as in the [earlier one-mask calculation](../nested-square-obstruction/README.md). This step chooses x and its opposite sign, and the sign of the sextic square root, freely. The height function is invariant under these choices.

The replay verifies the rank-one bounds by PARI, the infinite order of the anchor images, good ordinary reduction at p, and constancy of the combined away height on the five-square locus for every model. Apply the cited quadratic-height function, subtract its value at s=0, and set T=s/p. In the authors' series the scaled local coordinate (x−x₀)/p equals x₀(b−c)T/2 mod p. Divide by the minimum coefficient valuation, invoke the certified tail bound, then reduce. The ordered pairs below are (b,c). All polynomial coefficients are in F_p.

| Mask | Pairs and reduced polynomials |
|---:|---|
| 528465 | (0,6) gives 10T²+7T, (0,12) gives 4T²+10T |
| 532547 | (0,6) gives 15T², (6,13) gives 3T²+4T |
| 532561 | (0,13) gives 6T |
| 557123 | (1,19) gives 15T²+4T, (6,15) gives 31T²+35T |
| 565251 | (1,13) gives 4T²+5T, (1,19) gives T²+8T |
| 565257 | (0,3) gives 3T²+14T, (0,13) gives 10T²+10T |

In each row zero is the only common F_p-root and one equation has nonzero derivative there. Hensel uniqueness forces s=0.

## Mask 38917

Here the projective sieve at p=17 admits exactly the diagonal disk and the finite disk t≡12 mod 17. Use T=s/17 on the former and T=(t−12)/17 on the latter. For the latter choose x*=x₀√((12+b)/(12+c)) and the corresponding square root of the sextic at x*, both in Q₁₇. Both coordinates are units, and the regular local x coordinate has derivative x*(1/(12+b)−1/(12+c))/2. The elliptic height normalizations continue to use the infinite-order rational images of the diagonal anchor. The script checks the good ordinary reduction and both rank-one conditions on both curves.

The (0,15) model has a constant away height on the required locus. The (0,2) model admits exactly two allowed differences from the anchor, 0 and (2/3)log₁₇3, as upper possibilities. The same finite p-adic ball traversal used in the earlier calculation now records all terminal local values. The only varying local coefficient occurs at 3. The finite shifted disk always uses the original rational anchor's height as its normalizing constant.

| Disk | (0,2), away difference 0 | (0,2), away difference (2/3)log₁₇3 | (0,15), away difference 0 |
|---|---|---|---|
| diagonal | 15T²+7T | 15T²+7T+1 | 8T²+16T |
| t≡12 | 16T+5 | 16T+6 | 12T²+13T |

The union of the first two root sets intersects the last root set only at T=0 or T=6 respectively. The last polynomial has nonzero derivative at the corresponding residue in each disk. Hensel uniqueness allows at most one slope in either disk. Both occur, since t=−841/56 has (t−12)/17≡6 mod 17.

## Consequence for the seven upper ranges

Consider N=(x²+71)/24, with seven candidate offsets 3,4,5,8,10,15,18, as in the [two published octics](../orbit-seven/README.md). Orient x to grow positively and write x=(t²−C)/K with rational K>0 after square scaling. To get the uniform upper-prime cut at all seven sites, put in S each signed root a where the all-unit outer cut fails. Also include both a=±19 so that the entire incoming row 18 can be treated by small factors. For any two exceptional roots allowed a subsequent norm splitting, all other entries of S must have C+Ka rational squares under this particular construction. We are classifying this inner square requirement.

There are 228 choices across eight residue classes and all two-element exception sets. For 194, an earlier GJX exact five-subset rules out positive slope. For 18, a four-subset has rank zero and torsion eight, exhausted by the eight trivial sign points in GJX Lemma 7. The six diagonal classifications rule out twelve further choices. The negative-only nonconstant slope for 38917 rules out two. The remaining two are the same signed configuration at x≡7 or 19 mod 24. Its exceptions are −11 and 17 and its remaining five indices are −19,−7,5,7,19. After reflection and scaling they give mask 532673, I={0,6,7,13,19}. This last scalar possibility requires a *negative* normalized slope in the listed canonical orientation. The explicit progression 121+120i, with square roots 11,29,31,41,49, has the opposite sign. We have no all-height classification of that mask. The first 226 eliminations concern this square-substitution construction only.

In the research checkout containing the sibling paired-third and nested-square-obstruction directories, run Sage's Python on the following sources.

    sage -python verify_masks.py /path/to/qc_g2_bielliptic.sage
    sage -python check_shapes.py /path/to/5tuples_output.m

Both public inputs are pinned by digest. These are Sage and PARI proofs with finite p-adic precision checks. [GJX main input](https://verso.mat.uam.es/~enrique.gonzalez.jimenez/research/tables/rudin/5tuples_output.m) · [BP implementation](https://github.com/bianchifrancesca/QC_bielliptic/blob/209117b1647f1114e10abb99c720bf911eb10e6f/qc_g2_bielliptic.sage)
