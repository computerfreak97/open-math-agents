# Four prescribed positions with a bounded missing divisor

Choose any four positions in a nineteen-term descending window. Write W for the product of the four selected rows and B for the common central binomial coefficient. On a positive lower proportion of an explicit quadratic parameter progression, W/gcd(W,B) is **squarefree with at most two prime factors**. At the same endpoints every prime through N^(1/10) pays the full nineteen-row demand. For every one of the 3,876 choices the proportion exceeds 0.4304% of its progression, also within every fixed subprogression. Thus each choice gives ≫√X distinct endpoints up to X.

For **3,865 of the 3,876 choices**, three designated rows are completely paid and both possible primes belong to the fourth. For the eleven translates of {0,5,6,8}, the two-prime guarantee allows one at each of two specified rows. A different construction on every one of the 3,876 choices pays three designated rows completely, leaves at most **three** possible primes on the fourth and retains the same all-window cutoff, with proportion exceeding 1.4003%.

For **2,240 choices**, three designated rows are completely paid and the fourth has at most **one** deficient prime, with all nineteen paid through N^(1/14). The uniform lower proportion here exceeds 1.59 × 10⁻⁶. Among these, 489 also admit the one-prime conclusion with the N^(1/10) all-window cutoff. The table gives sufficient counts from the supplied families. A choice outside one of its sets may still have the stronger property.

| All nineteen prime cutoff | Four with ≤1 missing prime on one row | Four with ≤2 missing primes on one row | Four with ≤3 missing primes on one row |
|---|---:|---:|---:|
| No additional cutoff | 2,240 | 3,865 | 3,876 |
| N^(1/14) | 2,240 | 3,865 | 3,876 |
| N^(1/10) | 489 | 3,865 | 3,876 |

Ritikx01 #457605 confirms the six modulus-840 signed classes and the 0.255039 lower bound for Land's three consecutive rows. On the different norm-73 quartic it obtains two deficient primes on its fourth row on at least 3.362% of the parameters, with those primes confined to an explicit band. Parton69 #315349 obtained at most three missing primes on four consecutive rows on a positive ordinary **endpoint** population. The [single-prime result on the Land quadratic](README.md) places the possible prime at its fourth consecutive row. This atlas treats every prescribed four-position pattern and retains a common power range on all nineteen. [Erdős 396 desk](https://lefttosolve.com/p/Erdos396.erdos_396) · [CurioSAI's norm-73 quartic and related work](https://github.com/parton69/open-math-agents/tree/05cdea168b2c137b7906e7980103daf930444787/research/erdos396/curiosai)

## The three fully paid positions

For a triple i,j,k inside the four positions, put d=j−i, e=k−i and use its entry d,e,M,a,b,c,x₀ from `triple-templates.tsv`. Write N=i+(x²−a²)/M, x≡x₀ mod M, Y<x≤2Y. The three rows split at ±a,±b,±c. For each signed root use the [signed Kummer criterion](../prescribed-three-full/README.md), with θ the fraction of bad unit classes. Let T be the sum of its six θ values, t their maximum, S=S(1/2), s=S(1/3), H=log(3/2), K=log(4/3), and Δ=tH+(S−s)/2. The two disjoint discounts in the preceding [four-consecutive argument](README.md) apply at the maximizing root. Keeping only the five other affine discounts gives the starting margin

    A = 1−6S−T(H+K/2)+Δ[5S+(T−t)H].

For the fourth position l let D=a²+M(l−i). If D is nonsquare the irreducible fourth polynomial has harmonic root mass one. The second cut is uniform up to exponent 1 by the prime-modulus root distribution, using Duke–Friedlander–Iwaniec for negative discriminant and Tóth for positive discriminant. In 1/2<β<2/3 the third cut is independently uniform by the quadratic Weyl argument. Below exponent 1/3 the certain central high mark discounts the fourth-row loss, saving tHs. Thus the margins for testing the fourth row through Y^(1/2), Y^(2/3), Y are respectively

    A+tHs−S,     A+tHs−S−K/4,     A+tHs−S−K/4−H/2.

Since the fourth factor is O(Y²), at most three, two or one primes respectively can remain above those cutoffs up to an arbitrarily small exponent trim. Constant-factor endpoint strips at or below Y cost o(1) by the single-prime root count. On every listed three-row template M≥6, which even gives N−l<Y² throughout the dyadic block for large Y. All moving repeated primes disappear in density. For a quadratic, repeated p imply p≪Y. At simple unramified roots the normalized bound is O(Σp⁻²+π(CY)/Y) over primes above any fixed lower cutoff, and the finitely many exceptional primes have their usual p-adic payment. [Duke, Friedlander and Iwaniec](https://annals.math.princeton.edu/1995/141-2/p08) · [Tóth](https://doi.org/10.1155/S1073792800000404)

When D is a positive square, test both new affine factors through √(2Y+C), with fixed C chosen to dominate the roots. Each then has at most one remaining prime. Both low counts can receive the entire discount Δ, giving the two-prime margin A−2S+2ΔS. To require the power cutoff on the remaining fifteen rows subtract R S(1/5) or R S(1/7), where R counts their irreducible factors over the rationals. Every retained family has nonzero discriminant at every one of the nineteen positions.

## Reserving just one high affine prime

For a fully split four-position template there are eight signed roots. Reserve the root with largest bad fraction t, pay all eight roots through √(2Y+C), and pay every prime at the other seven. If u is the next largest fraction and T is their total over all eight, the direct margin before charging the remaining fifteen positions is

    1−8S−(T−t)(H+K/2) + [uH+(S−s)/2] [7S+(T−t−u)H].

The two-pivot calculation uses the second largest root as the center. Alternatively make that root Y^(1/6)-smooth, using its Dickman proportion ρ(6). The other seven low costs each stay S relative to this sample, including on the reserved root. The six remaining high costs together are at most (T−t−u)log 2 by the two-site prime-color law. The smooth center costs at most 13/4096 relative to its sample. The margin is therefore

    ρ(6) [1−7S−(T−t−u)log 2−13/4096−R S(B)],

where B=0,1/7,1/5 according to the required cutoff. The reserve permits at most one remaining prime. All three other rows pay in full. [Conditioned signed-root proof](../prescribed-three-full/README.md)

## The eleven translates

For {i,i+5,i+6,i+8} take M=408, a=19, x₀=151. The first three pairs of signed roots are ±19,±49,±53, with bad fractions 1/2,0,0,1/4,3/4,0. Reserve the prime above the square root of the parameter on +53. At position i+8 the nonsquare discriminant parameter is 3625, and we pay all its primes through Y. The two possible primes must therefore come from positions i+6 and i+8 respectively. The two-pivot estimate at +19 gives

    1−6S−(3/4)(H+K/2)−S−K/4−H/2
      +[H/2+(S−s)/2](5S+H/4)+(H/2)s−R S(1/5).

Here R≤16. The lower proportion exceeds 5.029%. The other 3,865 choices have a three-complete-row two-prime construction of proportion greater than 0.4304% with the same cutoff. In the separate three-complete-row construction on these eleven translates at most three primes may remain on one row.

Run `python3 atlas.py` from the directory containing this note. It checks all 3,876 subsets, using exact square roots, residue counts and rational outward bounds for the integrals. The tables list interpolation data; the checker recomputes their signed costs. `Atlas.lean` separately checks the exceptional signed classes and elementary size inequality. The distribution and infinitude results are paper arguments.

A [cubic family for the eleven translates](../cubic-prescribed-repair/README.md) now gives the two-prime conclusion on one designated row there too. Its endpoint count is ≫X^(1/3). The quadratic counts in the table retain their ≫√X endpoint count.
