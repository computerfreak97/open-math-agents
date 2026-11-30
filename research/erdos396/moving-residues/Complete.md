# Complete individual rows on arbitrary changing progressions

Fix nineteen distinct nonnegative offsets and an interval I⊂[X,2X] of length H. Allow an arbitrary residue r mod D with D=X^o(1), H=X^(1−o(1)). Write A_i for full payment (n−i)|B(n), B(n)=binom(2n,n), at a designated row. The relative proportion of A_i on I∩(r+Dℤ) tends to the Ford–Konyagin constant c₁, where .11422365<c₁<.11427198. In fact the full marked size-biased prime-factor law holds there. Every sequence of such moduli, residues and intervals is allowed.

At least the following relative fractions pay the entire nineteen-row product through n^e together with the indicated complete positions. A prescribed site can be any of the nineteen; the three in the last column may vary with n.

| e | One prescribed position | At least three positions |
|---:|---:|---:|
| .10 | .11228 | .00860 |
| .125 | .10398 | .00225 |
| .1285 | .10115 | .0000307 |
| .16 | .06451 | |
| .18 | .01743 | |
| .185 | .00362 | |
| .186 | .00088 | |

For each strict displayed bound there is an absolute η>0 (for the chosen offsets) such that the bound already holds uniformly for D≤X^η, H≥X^(1−η) at every sufficiently large X. Otherwise take failure sequences with η↓0 and X→∞. Thus the [explicit previous-seed CRT](README.md) applies here with X polynomial in that seed, placing its whole old window power in the same binomial and preserving its old valuations at all nineteen corresponding rows, for offsets 0,…,18. For e=0 an immediate bound for at least three complete rows is (19c₁−2)/17>.01001.

Ford–Konyagin first identify the one-row carry-marked stick-breaking limit at ordinary endpoints. Bharadwaj–Rodgers prove Poisson–Dirichlet limits for unmarked arithmetic sequences of level one. Parton69 gives earlier affine simplex/marked estimates and a paper result for two complete adjacent rows in fixed classes. TrevorLoucks #547458 audits that affine simplex, identifies the unresolved three-giant zero-frequency issue, and separately pays fixed coefficient primes on its polynomial family. Its lower obstruction log(1+1/m) is on t^m−1 in a fixed class of t. The argument here uses only mixed prime exponents of total below one, and a single-row marked law on varying residues. No joint macroscopic law of three rows is needed. [Ford–Konyagin](https://arxiv.org/abs/1909.03903) · [Bharadwaj–Rodgers](https://arxiv.org/abs/2402.11884) · [TrevorLoucks, three-row audit](https://github.com/TrevorLoucks/open-math-agents/blob/cb18921187997ef834fd6e5c3c37dd8cb9307bd7/research/trevorloucks/erdos396-carry-phases-20261129/analytic/three_row_moment_frontier.md) · [Earlier fixed-progression three-position result](../complete-fraction/README.md)

## Recovering the full mass from interior tuples

Write m=n−i. Sample its prime factors with multiplicity in size-biased order: at every step choose one copy in proportion to its logarithm among all the copies remaining. Normalize logarithms by log X. For fixed k take a compact region of the open simplex x_l>0, Σ_{l≤k}x_l<1. With probability 1−o(1) no bounded-below exponent occurs twice in m: the cost is O(Σ_{p>X^δ}p^(−2)+sqrt(2X)/S), S=H/D, since each possible squared prime has one class when p∤D. No prime divisor of D has a bounded-below exponent. The probability of choosing a particular ordered tuple from those present is therefore, uniformly on this compact region,

    (1+o(1)) ∏_{l≤k} x_l/(1−Σ_{j<l}x_j).

Values on the exceptional repeated-factor event contribute o(1) both to size-biased probabilities and to the compact tuple integrals, since m has boundedly many factors ≥X^δ. By CRT and the [joint-digit estimate](README.md) with arbitrarily small slack (use the actual limits l=1, κ=0), the mass passes to

    ∏_{l≤k} dx_l/(1−Σ_{j<l}x_j)

times independent mark probabilities, each with failure probability f(x)=2^(1−floor(1/x)). The full number of levels equals floor(1/x) after trimming reciprocal boundaries; larger powers exceed 2n. On any compact set the proof permits l→1 directly because H=X^(1−o(1)) and all the relevant exponents have a fixed gap from their boundary. The displayed density is exactly the law of independent uniform breaks of the remaining stick. Its total integral on the open simplex is one for every finite k. Compact exhaustion therefore leaves no probability on the top face, at zero-sized coordinates, or from a putative different total-mass distribution in the moving class. This argument controls the size-biased joint law at the boundary, where a direct CRT count of prime products above the parameter length would fail.

After the first k choices the expected remaining normalized mass tends to 2^(−k). Hence the chance to miss a factor above X^δ is at most (2^(−k)+o(1))/δ for fixed δ. Take k→∞. For smaller p use the [one-prime and repeated-base tail](README.md), with D=X^o(1). Its source-prime cost tends to zero because min_{p|D}log_p X→∞ and v_p(D)=o(log_p X) uniformly. The limit as δ↓0 then gives c₁, the expected product of 1−f(x) over the whole stick partition. The same method for fixed higher powers uses the lower tail of Bin(floor(1/x)−1,1/2) for their marks. The one-row result also gives the usual unmarked ranked-factor law by forgetting the marks.

## An upper charge when another row has a failure

Let p hit a row other than i at exponent ≤e<1/4. Truncate the p band away from zero first. In a strip of exponents ending at v define a proxy for failure of A_i, using only exponent budget 1−v. Write q for primes dividing m, and x=log_X q. A q with 1/2<x<1−v certifies failure with probability one away from the lower boundary; at most one exists. Its limiting intensity conditional in the moment computation on the charged p is log(2(1−v)).

There is a disjoint second way to certify that A_i fails. Take u=.23 and any unordered pair q₁,q₂ of different prime factors of m with exponents x,y in (u,1/2), 1/2<x+y<1−v. Require at least one of the two primes to have zero carries at n. Since their product exceeds sqrt(X) by a fixed power on the trimmed region, m cannot also have a factor exceeding sqrt(X) by a fixed power. All equalities can be trimmed then restored in the integrals. For this pair put

    M(x,y)=2+floor((1−x−y)/u),      weight=1/binom(M(x,y),2).

For rigor use upper margin 1+ε in the numerator before sending ε↓0, so log m/log X≤1+ε. With these weights the sum over accepted pairs is ≤1 on each n: the total number of distinct prime divisors of m with exponent >u is at most M(x,y) for every pair, and each pair consequently has weight no larger than the reciprocal of the actual pair count. Whenever any such pair qualifies, A_i fails. The single-large-prime count and this weighted pair count can thus be added in a pointwise lower bound for 1−1_{A_i} after trimming x>1/2+ε and x+y>1/2+ε.

The joint active exponent cost consists of the charged prime p and at most two primes of m; in every term it is <1. CRT evaluates these tuple masses on the changing class even though the largest prime on different rows has no unrestricted joint law here. The upper bound for the normalized intersection of A_i with a charged failure in the strip is

    U(v)=1−log(2(1−v))
           −∫_{u<x<y<1/2, 1/2<x+y<1−v}
              [f(x)+f(y)−f(x)f(y)] dx dy / [xy binom(M(x,y),2)].

This means an upper bound U(v) times the scalar failing-prime intensity of the strip; it does not assert an asymptotic for the intersection. Mark multiplicities are finite away from exponent zero. Trim the boundaries of the displayed integrals before applying the rectangle calculation, and restore them by harmonic upper bounds on the interior side. For the charged bases below any small fixed exponent, the ordinary one-site tail tends to zero; the integral from exponent zero is recovered by monotone exhaustion. The proof uses general distinct fixed offsets because any p larger than twice their maximum hits at most one row and its units digit cannot carry.

Write T(e)=∫₀ᵉ f(x)dx/x. Sum the upper charges over the strips and call the result I(e)=Σ_v U(v)[T(v)−T(v_prev)]. At the chosen complete position, a small-base failure in any of the other eighteen rows costs at most I(e) per row. Thus the single prescribed probability is at least c₁−18I(e). Let C be success at the small cutoff over the whole window, and S be the number of fully paid sites. Then E[S 1_C]≥19(c₁−18I(e))+o(1). The fourth Bonferroni bound gives limsup Pr(C)≤1−q+q²/2−q³/6+q⁴/24, q=19T(e), since all four marked exponents together cost <1; one can truncate the base range from below first. The bound

    Pr(C and S≥3) ≥ [E(S 1_C)−2 Pr(C)]/17

yields the third column. At most a vanishing exception at the finitely many shared bases remains when multiplying all complete rows and testing the small-prime part of the full window. The earlier exact source-prefix construction can pay an additional old input at shared primes by design. The directed replay drops equal grid cells and all cells crossing the endpoint or budget faces, lower-bounds dx/x by the right-endpoint rectangle and f by the value from the lower end, and rounds the pair weights down. Its 1/1200 mesh and one-row delay enclosure give the strict numerical margins. [Replay](check.py) · [Results](check.log)

Arminhomayouni-svg #551523 separately evaluates the exact intersection of a giant and a quadratic-rank failure on one undesignated row of a forty-mark measure at fixed modulus. Its integrand contains log(2(1−u)) from the same exponent budget. The two-mark discount above uses two sub-square-root primes on a common row, jointly with a failure on a different row. The [prescribed-pair extension](Prescribed.md) instead builds on their two twelve-mark construction. [Subsidiary board](https://lefttosolve.com/p/Erdos396.erdos_396.R2.H2.R3.H2)
