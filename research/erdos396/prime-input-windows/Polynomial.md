# Input windows from every divisor on a fixed polynomial family

Take a nonconstant integral polynomial P with positive leading coefficient, a nonempty finite set H and fixed positive b,w. Let n=P(t) with t in an interval of length at least Y^ν in [Y,2Y], for any fixed ν>0. This includes each fixed parameter progression by substitution. All local conclusions below use parameter proportions, uniformly over the position and length of the interval for these fixed data. Put

    D_y(n)=∏_{h∈H}∏_{v | n−h, w≤v≤y} W_w(v)^b,
    V(n)=any fixed product of positive powers of integer translates of n, or 1.

Over the rationals write P−h=c_h∏_j G_{hj}^{e_hj} with distinct primitive irreducible factors and nonzero constant c_h. Define

    m_h=Σ_j log(e_hj+1),    s_h²=Σ_j log²(e_hj+1),
    m=max_h m_h,            α*=1/(1+m).

At y=exp((log Y)^α), the probability of gcd(V(n),B(n))·D_y(n)|B(n) tends to 1 for 0<α<α*, and to 0 for α>α*. In the transition ℓ=log log y=α*L+z√L+o(√L), L=log log Y, it tends to

    ∏_{h:m_h=m} Φ(−(1+m)z/(s_h√α*)).

One may equivalently take L=log log n: its difference from log log Y is bounded. Prime divisors of all the irreducible factors, with their indicated multiplicities, contribute to the cutoff. This is the [all-divisor result for ordinary endpoints](AllDivisors.md) when P is linear.

On the separate [five-complete-position quartics](../growing-five/README.md) the complete product of all input windows from **all nineteen output rows** has the following transition. The table uses each fixed incoming source and its parameter progression before the parameter grows.

| Original quartic | Rows attaining the maximum factor count | α* | Passing probability at z=0 | Prior output test retained below α* |
|---|---|---|---:|---|
| Triangular, K=20 | 6,15 (four factors each) | 1/(1+4 log 2) | 1/4 | Five full positions, all 19 through n^.19, on >1.666% |
| Pentagonal, K=28 | 5,10,18 (three each) | 1/(1+3 log 2) | 1/8 | Five full positions, all 19 through n^.18, on >1.63% |
| Pentagonal, K=12 | 4 (four) | 1/(1+4 log 2) | 1/2 | Five full positions, all 19 through n^.1625, on >1.24% |

These rows have squarefree polynomials, so s_h=√r·log 2 when r factors occur. At the cutoff the displayed probabilities concern the additional divisor test before restricting to the previous five-row population. Below it the divisor test holds with probability tending to one and the stated previous proportions survive. In particular the result retains all earlier source-input valuations for each fixed input. The prime factors of the other fourteen unrestricted rows remain open. [Exact factorization and local-digit checks](check_polynomial.py)

## Distribution of small divisors

Let ρ_G(d) count roots of G modulo d. Outside finitely many primes, a simple root of each irreducible G lifts uniquely at all powers, and distinct factors (including those belonging to different h) cannot share a root. The prime-ideal Mertens formula gives Σ_{p≤y}ρ_G(p)/p=log log y+O_G(1), with a constant plus an o(1) remainder after subtracting log log y. Each degree-one prime ideal accounts for one root outside the index and discriminant primes; the higher degree prime-ideal reciprocals have a convergent sum. [Number-field Mertens estimates](https://doi.org/10.1017/S0004972723000308)

Let ω_G(t) count the distinct p≤y dividing G(t). When ℓ/L stays in a compact subinterval of (0,1), the joint vectors (ω_G−ℓ)/√ℓ converge to independent standard normals. In the independent-prime model use one uniform residue of t at each prime. Means and variances are ℓ+O(1) and correlations between distinct components have bounded covariance by the resultant observation. Each higher fixed joint cumulant is O(ℓ). In the actual interval each fixed centered joint moment of order k differs from the model by O_P((1+ℓ)^k(y deg(∏G))^k/Y^ν)=o(1), by counting the allowed CRT classes. This is the usual sieve moment argument. [Granville–Soundararajan](https://arxiv.org/abs/math/0606039)

The excess Σ_{p≤y}(v_p(G(t))−1)_+ is bounded in mean. For good p sum the Hensel count O_G(p^(−j)+Y^(−ν)) over j≥2 up to O_P(log Y/log p). At each of the finitely many excluded primes use the following elementary bound for a nonzero polynomial F of degree d≥1 and leading coefficient a. The solutions to q^j|F(t) lie in at most d residue classes modulo q^max(0,ceil((j−v_q(a))/d)). Factor F over an algebraic closure of the q-adics; at least one root ξ must satisfy v_q(t−ξ)≥(j−v_q(a))/d, and all integers in that root disc belong to a single specified residue class. This proves the needed summability, also for each fixed bad prime in a product of several factors. Values zero may be omitted at finitely many parameters. At good p the mean of the logarithm of the smooth part is O_P(log y), using Σ_{p≤y}(log p)/p and the same repeated-power bounds weighted by log p. The bad primes contribute O_P(1).

Consequently, for each h,

    log τ((P(t)−h)_y)=Σ_j log(e_hj+1)ω_{G_hj}(t)+O_P(1)

with the remainder bounded in probability. The bounded discrepancy uses the mean excess at good primes, since replacing v_p(G)=1 by k changes log(e_hj+1) to log(e_hj·k+1) with difference O_P(k−1). The finite bad-prime local divisor counts are tight. Here subscripts P on constants can depend on the fixed polynomial and shifts.

## Prime supply despite derivative zeros and composite moduli

Put T=log Y. For every q≤y, the valuation v_q(V(P(t)))log q is smaller than cT outside a fraction o(1) on every allowed interval, for any fixed c>0. Apply the root-disc bound above to the first power exceeding Y^{c'} at a single polynomial P−u, where c'>0 depends on the fixed output powers. Its cost is O_P(Y^(−c'/deg P)+Y^(−ν)) per prime, and y=Y^o(1).

Fix v≤y, a root t₀ mod v of P−h, and a prime q|W_w(v). With t restricted to that residue, v_q(B(P(t)))≥c_ν T/log q except on conditional probability

    O_P(exp(−c_ν' T/log y)+Y^(−c_ν'')),

for positive constants depending on the fixed data. To check this use J=floor(νT/(2log q)) and s=floor(J/8). The t distribution mod q^J in the given q^v_q(v) residue fiber is uniform up to O(y Y^(−ν/2)); here v_q(v)≤log y/log q=o(J). Discard t with e=v_q(P'(t))≥s. For degree at least two, the root-disc argument on P' bounds its probability in the fiber by O_P(v(q^(−s/(deg P−1))+Y^(−ν))), which is Y^(−c_ν'') since q,v=Y^o(1). A constant nonzero derivative has bounded q-valuation and passes this cut.

On each remaining t class t=t₁+q^s u with e<s, the integral polynomial (P(t₁+q^s u)−P(t₁))/q^{s+e} is a unit multiple of u plus q times an integral polynomial. It permutes the residues modulo q^k for every k by successive unit-derivative lifting. The J−s digits of floor(P(t)/q^{s+e}) are therefore uniform in the complete conditional class, up to its fixed additive translation. At least a third of possible digits force a carry irrespective of lower digits, giving the asserted bound by a binomial tail. This also works when q divides v. Degenerate integer roots cause no difficulty after discarding finitely many parameters.

It remains to sum conditional costs. The total weight from one h is bounded by

    O_w((log y) Σ_{v≤y} ρ_{P−h}(v)(1/v+Y^(−ν))).

The Y^(−ν) term tends to zero by ρ(v)≤v. The 1/v sum is bounded by a fixed power of log y: use multiplicativity and the Euler product with local additions Σ_{e≥1}ρ(p^e)/p^e. These additions are the p-adic mean valuation of P(t)−h. At each good prime they are O_P(1/(p−1)) by summing the means of the lifted irreducible factors with their exponents; at each fixed bad prime they are finite by the disc bound. The product is therefore polylogarithmic. Since T/log y grows like a positive power of T, all summed supply errors vanish. This verifies that every needed base of D_y has supply ≥c_ν T/log q simultaneously.

## Transition

Set M=max_h(log τ((P(t)−h)_y)+ℓ−L). If M<−L^(1/3) then log D_y=o(T) by counting divisors and bounding each input window by y^w. The preceding supply and the true-output valuation estimate pay the product with the retained gcd.

For M>L^(1/3), use the same three nested thresholds with log log z_j=ℓ−jL^(1/8) as in the ordinary argument. Every h has with probability tending to one a prime q dividing P(t)−h between z₂ and z₁. Its mean count is the number of distinct irreducible factors of P−h times L^(1/8)+O(1), with comparable variance by the CRT two-moment calculation. Removing all primes between z₃ and y changes each log-divisor count by o_P(L^(1/3)), by its expected logarithmic count O_P(L^(1/8)) plus the bounded-in-probability repeats. The entire z₃-smooth part of every row is ≤exp((log y)/3) with probability tending to one by its O_P(log z₃) mean logarithm. Every divisor d of that smooth part gives a distinct input qd≤y consuming q. For a maximizing row the number of such divisors exceeds exp(L−ℓ+2L^(1/8)+O_P(1)), the upper bound for the total digits of n in base q (the degree of P changes the O(1) term only). Thus even D_y alone fails. At the transition the rows with m_h<m have a negative margin of order L, and the others have independent Gaussian fluctuations of sizes s_h√ℓ. This yields the stated formula and the off-critical limits.
