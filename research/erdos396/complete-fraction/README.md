# Three full positions and all nineteen through a fixed cutoff in ordinary density

Fix nineteen distinct nonnegative offsets and any fixed arithmetic progression for n. On positive ordinary lower relative density, at least three of the rows n−i divide B(n)=binom(2n,n) jointly, and the entire nineteen-row product pays every prime through n^0.17175. The three successful positions can depend on the endpoint. Here are certified lower densities on the chosen progression.

| Cutoff exponent | Lower density | Cutoff exponent | Lower density |
|---:|---:|---:|---:|
| .10 | .00985 | .165 | .00265 |
| .12 | .00922 | .1675 | .00191 |
| .14 | .00757 | .17 | .000797 |
| .15 | .00584 | .171 | .000344 |
| .16 | .00373 | .1715 | .000115 |
| .1625 | .00319 | .1717 | .0000240 |
| | | .17175 | .00000115 |

The result applies to arbitrary nineteen distinct positions, including consecutive positions, and to the fixed progression preserving the enlarged width-18 seed. The two predetermined positions in the [shared-tag sieve](../affine-colored/SharedTags.md) and the [three predetermined polynomial rows](../prescribed-three-full/README.md) have different quantifiers. Land’s first three consecutive rows run on a quadratic family. Desk notes #350805/#350834 already obtain finite unspecified configurations by Ford–Konyagin and Szemerédi. Parton69's work gives a fully paid adjacent pair in positive density, and a bound on prime failures at a prescribed third position. The published Ford–Konyagin one-row density and parton69’s shared-tuple Kátai theorem are analytic inputs here. [Land](https://github.com/beetree/math_erdos_727) · [Parton69, third position](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/near-windows/complete-adjacent/ThirdSite.md) · [Desk notes](https://lefttosolve.com/p/Erdos396.erdos_396)

## Exact single-row input

Ford–Konyagin's Theorem 1 gives c₁, the density of n dividing B(n), as the expectation of the infinite product of 1−f(x) over a uniform stick-breaking partition of unit mass. Apart from null boundaries f(x)=2^(1−floor(1/x)). Each break is uniform on the mass still available. The same c₁ applies to n−i at a fixed offset against the common B(n), in each fixed progression, by the one-row marked simplex with its finite-prime tail. A prime p>2 max i dividing a row has identical doubling cuts at that row and at n; the finitely many remaining primes pay the sum of all row demands in probability. [Ford–Konyagin, equation (1.1)](https://arxiv.org/abs/1909.03903) · [Fixed-progression transfer](../affine-colored/AnchorWidth.md) · [Jdehorty's checked carry invariance](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean)

The following directed calculation gives 0.11422365<c₁<0.11427198. Write f as the sum of 2⁻ʲ 1_{x>1/(j+1)} over j≥1. Truncate at j=J to get f_J, and let F_J(s) be the mean survival product starting with mass s≤1. The effect of all omitted jumps is at most Σ_{j>J}(j+1)2⁻ʲ=(J+3)2⁻ᴶ: at most j+1 fragments can exceed 1/(j+1). Conditioning on the first uniform break gives

    s F_J(s) = ∫₀ˢ (1−f_J(x)) F_J(s−x) dx,
    s F_J'(s) = − Σ_{j≤J, s>1/(j+1)} 2⁻ʲ F_J(s−1/(j+1)).

The second equality holds away from threshold endpoints, by differentiating the first after reversing the integration variable. F_J equals 1 until the first threshold, is positive and is nonincreasing. On the grid [i/N,(i+1)/N], upper-bound the lost mass by allowing every jump active anywhere in the cell, using 1/i after scaling the cell and the upper value at the floor of the left delayed grid point. The lower loss counts jumps active throughout, uses 1/(i+1) and the lower value at the ceiling of the right delayed point. The first cell is constant. Integer scores with outward rounding, J=29 and N=100000 give the bracket above after adding the omitted-jump error on the lower side. Parton69 used a different direct stick-breaking lower minorant 31/10368 for its independent reference. [Directed delay computation](one_row.py) · [Parton69, independent reference](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/registered-progress/bonferroni/BonferroniReference.md)

## Charging a failure at a different site

Let x=log_X p for a single deficient prime at a second site. Its limiting intensity is f(x)dx/x at ordinary scale X. Let A_i denote complete payment at the designated first site. For a strip x≤v, put t=1−2v. If A_i holds, all first-site prime factors have exponents ≤1/2, up to a vanishing boundary. Select its largest prime for a carry test, then consider its second and third largest in that order. Include each when the total selected exponent, including the new one, is at most t. Only the first three are considered. We use v≤.18, so the largest on this smooth event always fits. A_i implies every selected test passes.

For this upper proxy, the conditional mass per unit of the charged-prime intensity is at most U(v), computed below. The reason is parton69's peeled Kátai theorem with selected exponent cost at most t on the first side and v on the second: t+2v≤1. At the first site it permits an arbitrary bounded function of the entire unmarked prime-size profile, so the ranking and the budget decisions can be read there. Its product formula evaluates the charged intensity times the single-row mean of all selected carry tests and the profile restriction. Histograms on a finite logarithmic mesh reduce the rank constraints and choices to finite sums of the theorem's terms; refine the mesh, trimming equality surfaces first. Multiple primes in the same positive-size bin have probability tending to zero with the mesh by the one-site tuple integral. A fixed lower exponent cutoff can be removed since the carry hazard is summable. For any signed fixed gap and any fixed progression use the nonzero determinant and common-frequency argument in the earlier affine transfer. [Parton69, shared-tuple theorem](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/near-windows/PeeledKatai.md) · [Fixed separation and residue](../affine-colored/SharedTags.md)

Let ρ denote the Dickman function. Before accounting for ranks two and three, the first-site proxy has mean

    U₁ = Σ_{j≥2} (1−2^(1−j))(ρ(j)−ρ(j+1)) = Σ_{j≥2} 2^(1−j)ρ(j).

Indeed ρ(j)−ρ(j+1) is the probability that the largest exponent is in its jth reciprocal band, on which its passing probability is 1−2^(1−j). For ranks up to k, the density of ordered largest exponents x₁>⋯>x_k>0, Σ x_i<1, is

    ρ((1−Σ x_i)/x_k) ∏ dx_i/x_i.

To verify this, distinguish those k prime factors, integrate with their harmonic tuple measure, then impose x_k-smoothness on the remaining cofactor of exponent 1−Σ x_i. The cofactor's normalized smoothness probability is the displayed Dickman factor, by the one-site smooth-number theorem. Trimming away the last simplex face first suffices by its vanishing harmonic mass. This is also the order-statistic formula of the one-row prime-factor process.

Subtract the expected losses at the added tests. For rank 2 this is the integral of (1−f(x₁))f(x₂) on x₁≤1/2, x₁+x₂≤t. For rank 3 the integrand is (1−f(x₁))f(x₃) if rank 2 was skipped, multiplied by 1−f(x₂) if rank 2 was included. Count only the domain where rank 3 fits after that decision. The single-row joint mark distribution supplies the product probabilities. The arithmetic replay gives a lower integral in 1/350 boxes, restricting all exponents to ≥1/25, removing ties of bin indices and cells crossing the relevant budget or simplex boundary. On each retained cell, the Dickman factor is bounded below at the upper argument, each dx_i/x_i from below by its upper-denominator rectangle, and every cut weight from the appropriate side of its band. Hence all subtracted terms give genuine lower savings. The upper U(v) is obtained with the directed Dickman recurrence used in the shared-tag certificate. Each finite bin covers only some of the exact additional losses. [Integral and endpoint replay](certify.py)

## Recovering three sites

Let Z count deficient moving bases through X^e across all nineteen, and C be Z=0. Let Y count the fully paid sites. For an anchor i, on A_i any deficient base counted by Z occurs at one of the other eighteen sites. On a fixed progression the repeated moving bases and finitely many shared primes have vanishing exceptional probability. The weighted union bound just proved gives

    E[Y 1_C] ≥ 19(c₁−18 I(e)) + o(1),
    I(e)=Σ_v U(v) [T(v)−T(v_prev)],     T(v)=∫₀ᵛ f(x) dx/x.

Use the finite splitting up to e specified in the replay. Its first band starts at zero; the omitted tiny-base tail vanishes for fixed widths by the one-site bound. The marked affine simplex gives the first four factorial moments of the cutoff count on positive exponent supports, since 4e<1. Thus for q=19T(e) the fourth Bonferroni upper bound is

    limsup Pr(C) ≤ 1−q+q²/2−q³/6+q⁴/24.

For this upper bound it is enough to truncate the count away from exponent zero first, and then lower that cutoff to zero. If Y≤2 on C it contributes at most two, and otherwise it contributes at most nineteen. Consequently the limiting lower fraction of endpoints with C and Y≥3 is at least

    [19(c₁−18I(e))−2(1−q+q²/2−q³/6+q⁴/24)]/17.

The replay bounds the right side downwards. The polynomial is decreasing at all the q used here. Distinct sites hit by the same fixed small prime pay their joint demand outside an event of density zero; at every larger prime at most one of the fixed rows is hit. Thus all products stated in the theorem are simultaneously paid. Multiplicative-width boundary strips for the cutoff contribute zero limiting mass, and dyadic decomposition gives the claimed ordinary lower density. [Simplex moments and repeated-prime input](../affine-colored/AnchorWidth.md)

A [guarded translation count](Edge.md) can prescribe the endpoint m itself among the three successes, together with all nineteen through m^.1545. At m^.15 the ordinary lower density exceeds .00182. It also gives two consecutive centers sharing three complete integers.
