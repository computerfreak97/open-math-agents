# Two prescribed complete positions and nineteen rows through the power .14725

Take any two prescribed positions in any nineteen distinct fixed nonnegative offsets. Write B(n)=binom(2n,n). On an ordinary positive relative fraction of **every** class r mod D, D=X^o(1), in **every** interval I⊂[X,2X] of length X^(1−o(1)), the product of the two rows divides B(n) and the entire nineteen-row product pays its full valuation at every p≤n^.14725. Prescribing just one complete position allows the all-nineteen cutoff n^.2548. These results allow arbitrary fixed separations. A polynomial-size old-input class can be imposed with the same joint old and new divisibility as in the [.319 cutoff theorem](README.md), for sufficiently small fixed powers in the class and interval constraints, as explained below.

| Complete positions chosen in advance | All-nineteen cutoff | Ordinary relative lower fraction |
|---:|---:|---:|
| 2 | .125 | 5·10⁻²² |
| 2 | .14 | 10⁻³¹ |
| 2 | .145 | 10⁻⁴² |
| 2 | .147 | 2·10⁻⁶⁵ |
| 2 | .14725 | 10⁻⁹⁷ |
| 1 | .20 | 2·10⁻⁶ |
| 1 | .24 | 7·10⁻¹² |
| 1 | .25 | 2·10⁻¹⁵ |
| 1 | .254 | 5·10⁻²⁹ |
| 1 | .2548 | 10⁻⁷⁷ |

The exponents in the middle column refer to n, and the proportions count distinct integers in the specified residue class. For three offsets one may prescribe two complete rows and the third through n^.185. Their larger primes can still fail. On nineteen offsets, seventeen still lack unrestricted payment in the two-row result.

Arminhomayouni-svg #432537/#548801 introduced the mobile mark and primitive-character arguments for two complete adjacent large-prime tests in a fixed designated progression. Their #551523 keeps both and pays the third through the power .03; it also evaluates the same-row giant–quadratic-rank intersection on a separate forty-mark measure. Parton69’s earlier paper gives a two-adjacent-row lower density in every fixed class, with a different moment argument. The full endpoint-height digit distribution below the parameter length of a changing progression allows the larger cutoffs here. The proof also transfers the paired weights to arbitrary moving classes and short intervals, with explicit slack and a one-row boundary argument. No joint law of two terminal giants or of three prescribed complete rows is used. [Arminhomayouni-svg, subsidiary board](https://lefttosolve.com/p/Erdos396.erdos_396.R2.H2.R3.H2) · [Parton69, fixed-progressions two-row result](https://github.com/parton69/open-math-agents/tree/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/registered-progress) · [Original Ford–Konyagin single-row law](https://arxiv.org/abs/1909.03903)

## Which height to use on the remaining rows

Choose a mark band J=(X^a,X^b] and k unordered marks on each of d designated sites, d=1 or 2. Set λ=log(b/a)^k/k!, f(u)=2^(1−floor(1/u)), T(v)=∫₀ᵛf(u)du/u. Let W_j=binom(ω_J(n−j),k) and take the single weight ∏W_j. If dkb<1 its normalized mean in every ambient (I,r,D) is λ^d+o(1) by ordinary CRT. Each W_j≤K=binom(floor(1/a)+1,k) for sufficiently large X.

For any **other** row and any e with dkb+e<1, the mean number of simple failures through n^e on the normalized weighted population is at most T(e)+o(1), after discarding a set of weighted probability o(1) for squares and small shared bases. More precisely the macroscopic exponent bands have their usual limiting intensities f(x)dx/x. To see this, first fix the d products of k marks. Each tuple gives one ordinary progression of step D'=D∏P_i, taking the mark primes distinct and coprime to D, with length in parameters asymptotic to H/D'. Every mark prime fails to divide the additional row by the fixed differences of positions. For primes outside D' use the one-prime Fourier argument in [the moving-class proof](README.md) with slope D'. Its exponent κ is now merely bounded by dkb+o(1); the proof works at every non-modulus prime with x+κ<1. Indeed the progression length after imposing p is H/(D'p), while its phase increment at level j is D'p/p^j. Their product is H/p^j. Thus the active levels run through floor(1/x) even if H/D' is a much smaller power of X. The small/large increment analysis and the derivative bound are uniform in D', the CRT origin and the interval. Subsequence compactness in κ handles changes in the mark products. Omitted hyperplanes have vanishing harmonic weight uniformly, and the original tuple counts are asymptotic to H/D' since their moduli have fixed slack.

For remaining p≤X^δ use the elementary initial digits from the parameter length H/D' to obtain a vanishing tail as δ↓0, uniformly over the marks off the base primes of D'. The finitely small, repeated and D-prime exceptions can equally be discarded in the original ambient count before selecting marks by the uniform small-prime and square bounds: the weights are bounded by K^d and the normalizing mean tends to λ^d>0. This recovers **full joint valuations** at common primes, rather than requiring only one carry per row. For additional simple bases p>2 max j only one of the finitely many rows can be hit. The argument also applies when an eligible auxiliary prime equals a mark on another designated row: in that case it cannot hit the additional row. Fixed constants at exponent cutoffs have zero mass.

## Losses at the designated rows

For two sites assume kb<1/2 and (2k+1)b<1. The [paired-weight dispersion argument](PairDispersion.md) bounds the normalized failure mass at **each** designated row by

    T(1/2) + log(2(1−ka)) + k f(b).

It uses a primitive-character large sieve for the opposite marks and the size-biased boundary law in the starting class. The logarithm counts all possible residual giants between the exponents 1/2 and 1−ka. The k selected factors pay at all but total fraction k f(b). Thus a strict positive value of

    G₂=1−2[T(1/2)+log(2(1−ka))+k f(b)]−(w−2)T(e)

gives relative lower proportion at least G₂ λ²/K² for two complete positions among any fixed w sites. All strict lower bounds below this expression hold uniformly along every sequence of subpower moduli and intervals of exponent tending to one.

For one site the entire weighted prime-factor profile is already given by the [one-row boundary theorem](Complete.md). Distinguish the k selected factors and a further unselected failed prime of exponent x. The simplex factorial integral has x≤1−ka. Its mark contributes f(x), independently of the other prime sizes and selected factor marks. The total normalized cost is therefore at most T(1−ka), plus k f(b) for the selected primes themselves. This gives

    G₁=1−T(1−ka)−k f(b)−(w−1)T(e),

and the lower fraction G₁ λ/K whenever kb+e<1. The small-base costs vanish as before. These are union bounds on one normalized measure; neither requires independent failures at different positions.

For the general pair threshold choose kb just below (1−e)/2, b−a sufficiently small, and then k sufficiently large. The limiting criterion is

    2[T(1/2)+log(1+e)]+(w−2)T(e)<1.

Analogously the sufficient single-prescribed criterion is wT(e)<1. The strict margins give the stated nineteen-row exponents. At k=32 the pair example e=.14725 retains normalized margin >.00014, and the single example e=.2548 retains >.00016. The unweighted table uses shorter lists in wider mark intervals to improve its explicit ordinary fractions; the directed calculation lists a,b,k and divides by the full maximum weight. These finite checks do not formalize the analytic estimates. [Exact fractions and parameters](check_pair.py) · [Arithmetic replay](pair.log)

For every strict ordinary bound use the compactness observation from [Complete.md](Complete.md): failure of all positive power gaps would give a sequence with D=X^o(1), H=X^(1−o(1)) contradicting that strict bound. Apply the initial seed CRT with (b₀+1)E upper digits when a prior window to power b₀ must be paid in addition to the new valuations. The designated positions can be chosen independently of the old input, and the nineteen original row valuations at its primes are preserved.
