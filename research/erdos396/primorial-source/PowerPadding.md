# A power of a fixed squarefree integer as multiplier

Fix a,w and an integer A≥2. Choose a fixed product Q of distinct primes sufficiently large that

    max_{p|Q} (A−1)log p/log Q < 1/(100aw).

For example the ratio on the left tends to zero for initial primorials Q. With a prescribed K₀≤Y^ε use K=K₀ Q^E, where E is the largest integer for which K≤Y^(A−1). Then all fixed-width lower bounds in the [linear-source theorem](README.md), the [additional first-digit saving](BeyondHeight.md), and the prime-incidence asymptotic above the parameter height apply. In the latter one may take **any fixed d<1/(250000 A²)**. This replacement uses a polynomial in A for the allowable reciprocal-sum saving. For example at A=5, w=19,a=1, take d=10⁻⁷. The complete stretched old product and the nineteen new positions through n^0.200000019 pay simultaneously on more than 44.06% of the input dyad for sufficiently small source tolerance. Every prescribed input window power can still be included in the full anchor.

First, K differs from Y^(A−1) by at most a fixed multiplicative factor. For p∣Q the fraction E/floor(log_p Y) is at most (A−1)log p/log Q+o(1), so the required total multiple of its supplied exponent fits below one fifth of the available digits after choosing ε sufficiently small. For every p≤(log Y)⁴ not dividing Q use the fixed-width small-prime argument from the growing-source theorem: bound the maximum excess valuation among all the fixed rows by 8 log log Y/log p, except on o(1) of the parameters; the free unit-slope digits supply ≫log Y/log p carries. If p divides K₀ include v_p(K₀)≤ε(log Y/log p). For p>(log Y)⁴ dividing K₀ use the summable source-prime Chernoff bound in the linear-source proof. The remaining moving-prime arguments only require log K=(A−1)log Y+o(log Y), a unit slope at that base, and the stated bounds on the low-prime and boundary ranges. They therefore apply to this choice of K as well.

## Polynomial reciprocal phase modulo high prime powers

Replace σ throughout the [Vaughan and discrepancy argument](BeyondHeight.md) by 1/(250000 A²). Only its integer reciprocal estimate needs a different proof. Put k=4A. Separate K=qR with q supported on Q and R coprime to Q, so R≤K₀. For every Fourier or Vaughan off-diagonal numerator c in that proof,
q'=q/(c,q)≥Y^(A−1−.72) and q'≤Y^(A−1). All constants below may depend on Q. Put

    D₀=∏_{p|q'} p^ceil(v_p(q')/k),    D₁=D₀ ∏_{p|Q,p∤q'} p.

Then q' divides D₀^k, and D₀^k/q'≤Q^k. In particular, for large Y,

    Y^.034 ≤ D₀/Q^k ≤ D₀ ≤ Y^.251.

The lower bound uses (A−1−.72)/(4A)≥.035 for all A≥2. Fix a unit class u=u₀+RD₁ z modulo RD₁. This freezes the R-phase and all coprimality restrictions. The reduced phase modulo q' is now exactly a polynomial in z, since

    u⁻¹ ≡ u₀⁻¹ Σ_{j=0}^{k−1} (−RD₁ u₀⁻¹ z)^j   (mod q').

The leading coefficient multiplied by the reduced numerator is a rational in lowest terms with denominator q'/gcd(q',D₀^(k−1)). This lies between D₀/Q^k and D₀, since R and D₁/D₀ are units modulo q'. These bounds hold independently of the unit class. Intervals shorter than M Y^(−200σ) were already trivial; otherwise the remaining z interval has length N≥Y^.07 for all sufficiently large Y. Here M≥Y^(1/3)/4, ε is small and RD₁≤Y^(.252+ε). Moving the lower endpoint of the z interval only changes lower coefficients. For a polynomial of degree k−1 with this exact leading denominator q₁, apply Wooley’s Theorem 1.5. Each of q₁⁻¹, N⁻¹, q₁/N^(k−1) is ≤Y^(−.03); even at k=8 the last has ample slack. The theorem, with exponent 1/(2(k−1)(k−2)), gives normalized saving greater than Y^(−200σ) on taking its arbitrary exponent loss small. Summing lengths over the residue classes gives the required Y^(−100σ) saving. The rest of the Type I, Type II, and prime discrepancy calculation needs no change. [Wooley, Theorem 1.5](https://annals.math.princeton.edu/wp-content/uploads/annals-v175-n3-p12-p.pdf) · [Exact reciprocal truncations and numerical margins](check_overheight.py)
