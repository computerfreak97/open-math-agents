# Two paid primes at the sharp square-root scale

Write B(n)=binom(2n,n). Fix any two distinct offsets i,j from 0,…,18. For every fixed 0<ε<1/8 and all large X there are ≫X/(log X)² distinct n∈[X,2X] with primes p|n−i and q|n−j satisfying

    (1−ε)2n < p²,q² ≤ 2n.

Both primes divide their rows simply and have exactly one binomial carry, at their square cuts. In the fixed sample described below, more than 37.55% also pay the full nineteen-row valuation at every prime through n^(1/200), and more than 6.99% do so through n^(11/2000). The assertions persist on every fixed progression.

There are two refinements of the marked pair.

* For each δ>0, on ≫X/(log X)² endpoints both selected positions pay **every** prime above X^(19/39+δ). On this population the two prime squares are still within the prescribed factor of 2n, and all nineteen positions pay through a fixed positive power depending on δ. Two additional growing marked divisors of the respective cofactors give the upper cutoff.
* For 0<τ<1/160, there are ≫X^(1−4τ)/(log X)² endpoints with 0<2n−p²,2n−q²≪X^(1−2τ). Both selected positions pay all primes above C X^(1/2−τ). For τ=1/200, more than 9.05% of the shrinking sample also pay all nineteen through n^(1/2000). This gives ≫X^0.98/(log X)² endpoints. The argument needs only the prime number theorem on a fixed proportional interval.

On the opposite side of the square-root boundary, for 1/2<b<20/39 put L=log(2b) and count the different positions with an obstruction at some prime between sqrt(2n) and n^b. The first two binomial moments in ordinary dyadic intervals approach 19L and binom(19,2)L². At b=20/39 at least 37.14% of ordinary endpoints have such an obstruction in this narrow band alone. This statement concerns two moments; it supplies no nineteen-way independence.

The determinant estimate is due to Bettin and Chandee. Their first corollary counts a two-variable weighted determinant equation and their second concerns the inverse distribution on dense subsets. Teräväinen previously established logarithmically averaged independence of large-prime counts at consecutive integers on much broader ranges. The present small-prime and cofactor assertions specialize the determinant estimate to central-binomial carries at arbitrary fixed positions, with a residual congruence modulus whose product with the two primary moduli exceeds X. Note 382174 identified the separated-weight and nonzero-integer hypotheses as obstacles in a different cofactor sum. They are verified in the inverse formula below. The earlier single-prime sharp endpoint in note 317553 and the ordinary square-root transition in notes 382079/382250 have different sampling measures. Land's triangular signed second cut is a one-row precedent for the near-integer complement argument. The [earlier saturation theorem](../prime-power-marks/README.md) treats moving prime-power products below X and gives a substantially larger small-prime cutoff there. [Bettin and Chandee, theorem 1, Remark 1, and corollaries](https://sandrobettin.github.io/papers/kloosterman_fractions.pdf) · [Teräväinen](https://arxiv.org/abs/1710.01195) · [Erdős 396 notes](https://lefttosolve.com/p/Erdos396.erdos_396) · [Land's signed quadratic](https://github.com/beetree/math_erdos_727/blob/2c0f2bbbbba46f82011a232233bd0c852c197439/erdos_727_partial_proof.tex)

The September 2026 Joint Dickman theorem gives ordinary independent largest-prime bins at consecutive positions over the full range; in particular it already proves the unweighted upper-band pair formula at separation one. The determinant estimate used here treats arbitrary fixed separations, quantitative power savings on compact dyadic boxes, additional grouped cofactor marks, and oscillatory Kummer restrictions. [OpenAI, joint bin distribution](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/distribution.tex)

## The inverse and the residual modulus

Let m,l be coprime positive integers, with n≡i mod m, n≡j mod l. To impose n≡v mod s with gcd(s,ml)=1, split m into residue classes mod s. Write k₀=(v−i)m⁻¹ mod s, 0≤k₀<s, and n=i+m(k₀+s h). Then, with Δ=j−i≠0,

    h/l ≡ Δ·(ms)⁻¹/l − k₀·s⁻¹/l  (mod 1),

where both inverses in the numerators are taken modulo l. Within each m-class the second term depends only on l. The first is precisely a bilinear Kloosterman fraction at integer frequency dΔ for Fourier index d≠0, with numerator variable ms and modulus l. The input sequences may be prime indicators, or indicators of products of a large and a smaller prime. They are separated in m and l.

For m≈M,l≈N, Bettin–Chandee's bilinear estimate immediately before theorem 1 bounds the sum at frequency dΔ by the two square norms times (sMN)^(7/20)(sM+N)^(1/4), up to standard epsilon powers and the factor (1+|dΔ|/(sMN))^(1/2). This applies in the frequency ranges below. The sum of the m-class norms is at most √s‖α‖₂ by Cauchy–Schwarz. For bounded sequences the total bound is therefore

    X^η (MN)^(17/20) max(M,N)^(1/4) s^(11/10).                    (1)

An arbitrarily small exponent loss is denoted η. The possible support sparsity remains available through the actual norms. In particular M,N≈√X gives X^(39/40+η)s^(11/10). In this use of the theorem n is the endpoint, while l is the Kloosterman denominator.

## Fixed prime boxes, Poisson summation and real digit phases

Choose a small fixed physical interval [X,(1+c)X] and disjoint fixed prime boxes just below sqrt(2X) so that every p,q in the boxes meets the desired inequalities throughout the interval. The root pair contains at most one such p and q per endpoint, since both exceed sqrt(n). Put

    C_X = Σ_p 1/p · Σ_q 1/q ≍ 1/(log X)².

Let w be a fixed compactly supported smooth function of the scaled physical endpoint. On the sample cut out by these two boxes, and additionally n≡v mod s, the weighted sum of exp(2πiωn) has the uniform estimate

    (X/s) C_X · ŵ(−Xω) + O(X^(39/40+η) s^(11/10) (1+X|ω|)).       (2)

Here e(u)=exp(2πiu), ŵ(t)=∫w(x)e(−tx)dx, s≤X^0.02 and 1+X|ω|≤X^0.05 suffice. The constants may depend on w, the fixed boxes and η. The zero-frequency formula gives the unweighted fixed-interval sample asymptotic by smooth approximation. In particular the distribution modulo s is relatively uniform, for every v, whenever s≤X^κ with κ<1/84.

To prove (2), for a fixed pair apply Poisson summation to its progression n=n₀+psq h. The term at dual integer d has prefactor X/(psq) and smooth amplitude ŵ(Xd/(psq)−Xω). Its phase e(d n₀/(psq)) is, by the inverse formula above, the product of a Kloosterman fraction, a q-only factor after fixing p mod s, and the smooth e(di/(psq)). The d=0 term gives the asserted main term. Rapid decay permits restriction to |Xd/(psq)−Xω|≤X^ε, at negligible total cost, bounding the discarded individual tails before summing the pairs. One can insert a smooth cutoff of twice this width.

Write K=1+X|ω|. There are O(s(K+X^ε)) possible d. If K>2X^ε, divide each prime box into relative intervals of length ≍1/K. For fixed d and one p-subinterval the displayed product condition involves at most O(X^ε) q-subintervals, and conversely. On each participating rectangle the amplitude and the first and mixed derivatives, scaled by the side lengths, are O(X^O(ε)): the argument Xd/(psq) is O(K) and changes by O(1) over either relative side. The smooth prefactor is O(1/s) with the same scaled bounds, and the phase di/(psq) has smaller derivatives. For K≤2X^ε use the original boxes and the power-small derivative allowance. Two-variable partial summation now applies the unperturbed bilinear bound on every rectangle. The sum of the square-norm products over a bipartite graph of maximum degree O(X^ε) is at most O(X^ε) times the total norm product, by Cauchy–Schwarz on the edges. The split into p-classes costs the same √s as in (1). Thus the result for each d is at most (1)/s times X^O(ε). Sum d and choose ε small in terms of η. This avoids treating the endpoints of many rapidly oscillating digit intervals as independent sawtooth errors.

The smooth formula also holds after a fixed extra progression, by the Chinese remainder theorem outside its finitely many primes. At its prime divisors, every allowed fixed class has the usual uniform higher digits. Smooth approximations to the two sides of the physical interval extend proportion statements to its sharp cut: keep the test weights fixed before letting X grow, then let their integral gap decrease.

## The nineteen small-prime tests

Put β=log r/log X for another prime r. First exclude repeated moving row primes: their total cost above a fixed bound is O(19Σ1/r²)+o(1) using (2) with ω=0,s=r², since 2·11/2000<1/84. Distinct positions differ by at most 18. The finitely many small primes pass with probability tending to one by fixing the window valuations to high precision, then taking arbitrarily many uniform high p-adic digits on each fixed residue class.

There are two estimates for the remaining one-copy failures. Fix B=249/10000<1/40 and c₀=21/10. A low test can use s=r^j for j≤floor(B/(c₀β)), via the residue equidistribution from (2). Given a row root, its j−1 free lower digits are uniform asymptotically at a growing r. Alternatively impose s=r for the row root alone and use all fractional parts n/r^j with

    1−B+c₀β < jβ < 1.

On compact exponent intervals avoiding the finitely many shells, any fixed nonzero Fourier mode on these upper coordinates has ω=Σ m_j/r^j. Its smallest active j dominates, so X|ω| grows by a fixed power and is at most X^(B−c₀β). Formula (2) makes the main Fourier coefficient negligible. Its error divided by the unweighted sample's expected mass in a residue mod r saves a power since B<1/40. Hence the upper cuts, on the r-root sample, are jointly fair. This is independent of the low-test estimate, and we take the better of the two bounds. For good primes the failure weight per row is at most 2^(−m(β)) in harmonic prime measure, where

    m(β)=max(0, floor(B/(c₀β))−1, floor(1/β)−floor((1−B)/β+c₀)).

Use finitely many compact shells above any fixed positive lower exponent and remove narrow neighborhoods of the boundaries. For omitted boundary neighborhoods, uniform residue incidences alone bound the harmonic mass. To send the lower exponent to zero, use the low-modulus estimate in dyadic exponent bins: at fixed small β the number of available free digits grows like 1/β, each bin has bounded reciprocal prime mass, and their exponential losses are summable. Finite fixed primes are handled separately as above. This establishes the upper first moment 19∫2^(−m(β))dβ/β. The rational replay gives the claimed fractions through 1/200 and 11/2000. Fixed constants when converting from X to n cost o(1) additional harmonic mass.

## Marking the two complements

Keep the fixed primary boxes and the physical interval. Choose primes u|((n−i)/p) and v|((n−j)/q) in the exponent band X^a< u,v ≤X^b with 0<a<b<1/78. Group the two congruences at the first row into m=pu, those at the second into l=qv. An index value m has at most one representation with p in its primary box, since u is prime and smaller than p; the same holds at l. Thus these two coefficient sequences are separated and bounded. The coprimality condition only removes u=v, whose harmonic mass is o(1). At s=1, Poisson summation with ω=0 and a fixed smooth physical weight now has O((1+MN/X)X^η) relevant dual modes, each with prefactor ≍X/(MN). Partial summation on full dyadic boxes costs X^O(η) because Xd/(ml)=O(X^η) for these modes. Consequently (1) bounds the entire error. The largest possible scale exponent is (39/20)(1/2+b)<1. After the polylogarithmically many dyadic boxes are added, the main term is the fixed sample's mass times (log(b/a))²+o(1). The labels per endpoint are bounded, giving ≫X/(log X)² distinct endpoints.

On both selected rows the residual integer after removing the primary and cofactor marks is O(X^(1/2−a)). The small cofactor marks themselves and all prime factors of those residual integers are below that range, and the large primary mark is paid. The residual small-prime conclusion follows from the ω=0 calculation with a growing s: choose κ>0 with (39/20)(1/2+b)+(21/10)κ<1, and include only s≤X^κ. When s shares a prime with a marked modulus the inverse formula must exclude that tuple. For the small-prime application choose the actual small-prime cutoff X^c with c<a, so no growing tested prime is a marked prime; its powers are still coprime to the marks. The uniform low-digit argument gives positive relative mass by taking c sufficiently small compared with κ. Take a arbitrarily close to 1/78 to obtain 19/39+δ.

## Shrinking near the square boundary

Let L=X^(−2τ). Partition the primes in [1.5√X,1.6√X] into cells of relative width ≤L and comparable to L. In a given cell take distinct primes p,q and write n=i+p a=j+q b. Impose

    a/q ∈ [1/2+4L,1/2+5L].

The resulting n lie in [X,2X] for large X. Since p/q=1+O(L) with variation at most 2L, both 2a−p and 2b−q are positive and comparable to √X L. The full sample's expected count is W_X=L Σ K_u(K_u−1), where K_u is the number of primes in its cell. Cauchy–Schwarz across O(1/L) cells and the ordinary prime number theorem give W_X≫L²X/(log X)². Each selected endpoint has just one possible p and q since p²,q²>n.

For n≡v mod s use the same inverse for h/l, here l=q. Its interval endpoints are (1/2+4L)/s−k₀/(sq) and (1/2+5L)/s−k₀/(sq). The variable endpoint term now depends on q alone inside each p-class, so it can be included in the q-coefficient at every Fourier frequency. Apply the bilinear bound and the finite sawtooth discrepancy bound to count this interval, taking Fourier height X^(1/2). The truncation across all cells is at most O(X^(1/2)); dΔ remains much smaller than psq. The sum across cells of the two square norms is O(√X), independently of the number of cells, by Cauchy–Schwarz or directly from K_u. Splitting p into classes costs √s as before. The count in each residue mod s is

    W_X/s + O(X^(39/40+η) s^(11/10) + X^(1/2)).

Thus any level s≤X^κ with 4τ+(21/10)κ<1/40 gives relative uniformity. This permits every τ<1/160. The sample has 0<2n−p²,2n−q²≪X L. Further, d=2a²−n=a(2a−p)−i is positive and O(X L). If r|a and r²>2d, then n/r²=2(a/r)²−d/r² has upper-half fractional part. All such r>C X^(1/2−τ) are simple since a≍√X. Apply the same argument to b. This proves the common selected-row upper cutoff. For τ=1/200 use κ=1/500 and all nineteen low positions through β≤1/2000. The ordinary low-digit first moment is at most 19∫₀^(1/4) 2^(1−floor(1/u))du/u<0.909485. This argument uses residue uniformity alone. The remaining middle or unselected positions are uncontrolled.

## The ordinary two-position obstruction beyond the product budget

For different positions, take p,q between X^(1/2) and X^b, b<20/39. In any dyadic pair of boxes the ω=0 determinant computation just used for grouped marks gives error O(X^η(PQ)^(17/20)max(P,Q)^(1/4)), hence a power saving relative to X since (39/20)b<1. One may first use smooth physical weights and then approximate the interval sharply, retaining a thin boundary contribution bounded using the same nonnegative two-position count. The diagonal p=q gives no simultaneous root; its harmonic product weight is negligible. Summing boxes and applying Mertens yields joint limiting frequency (log(2b))². The single-position frequency is log(2b) by elementary counting. The small constant-factor bands between sqrt X,sqrt(2n), and the moving upper limit n^b have vanishing single-position mass. Each row has at most two primes exceeding sqrt X and at most one exceeding sqrt(2n), so these replacements cost o(1) also in the pair moments. Above sqrt(2n) every such prime automatically has valuation zero in B(n). Consequently first-minus-second Bonferroni gives 19log(2b)−binom(19,2)log(2b)² as a lower bound on the bad fraction. Let b approach 20/39 and use inclusion of bands. This application is an ordinary dyadic calculation localized at two specified scales.

Run python3 check.py to replay the rational probability enclosures. Transfer.lean checks the near-square complementary carry and the strict scale inequalities. The determinant estimate is a published theorem; the applications and ordinary density deductions here are paper proofs.
