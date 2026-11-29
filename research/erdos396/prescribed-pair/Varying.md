# Varying the interpolation coefficient

Keep the seed, positions, symbols and polynomial of the [fixed-coefficient construction](README.md). Let the width be nineteen. The following bounds hold for every η>0, with any two prescribed sites completely paid and the original valuations and carries retained at all 88 seed primes. The second column is the exponent in a lower bound ≫X^(a−η) for distinct endpoints N≤X. The third column means that all nineteen positions pay each prime p≤N^(b−η).

| Coefficient scale δ | Count exponent a | All-position cutoff exponent b |
|---:|---:|---:|
| 1/100 | 101/201 | 35/201 |
| 1/50 | 51/101 | 15/101 |
| 3/100 | 103/203 | 4/29 |

Fix K₀ divisible by every specified prime except 3, with 3∤K₀. In a parameter interval U<u≤2U put Q=U^δ. Let K=K₀q for primes Q<q≤2Q in the fixed class modulo 3 giving K≡2 modulo 3. There are ≍Q/log Q choices by the prime number theorem in fixed progressions. Each selected form H₁=3Ku+3e−Kr and H₂=Ku+e has a coefficient of order Q. The two deterministically good factors are u and 3u−r.

At all original primes, prescribe the same local precisions as in the fixed-sample proof; the residues of u can depend on q. Include the remaining primes below a sufficiently large constant in K₀ as needed. At primes p up to Z=log U/(log log U)² above this fixed range, choose a residue u such that no row vanishes. This exists since F is nonconstant modulo p and 2(w+1)<p. Indeed the polynomial has unit quadratic or linear coefficient at every prime p. Together these choices give a parameter class modulo M=U^o(1), where M itself is independent of q. Its interval contains W=U/M+O(1) indices, with a possible one-index variation between q. The determinant-free count here needs only these scalar parameters.

Call a prime p>Z exceptional if it divides any leading coefficient, row discriminant, derivative resultant, or pairwise row resultant in the parameter polynomial after this progression change. The product has logarithmic size O(log U) by the fixed degrees, bounded coefficients and the nonsquare discriminant identity. If the polynomial is reducible use its separate linear factors for the internal discriminant check. All the relevant resultants are nonzero since row roots are distinct. The reciprocal sum of these primes is o(1), uniformly in q: use Mertens between Z and C log U, then use the product bound above C log U. Each row always has at most two roots modulo p, since p∤M and F is nonconstant modulo p. Dropping all exceptional incidences costs o(W). At good primes p≤W the square-incidence and interval-rounding bounds are o(W), uniformly. For each power band one may use β=log p/log U; replacing U by W changes arbitrarily small strip widths only. The degree-two Weyl estimates and complete-period tail in the fixed proof apply uniformly in the coefficients. These arguments concern the elementary Kummer quotient after specializing u to a root class; none assumes a distribution of prime values of a polynomial.

## The prime classes for the two complementary factors

At p greater than U^((1+δ)/2) by a fixed power, the rational main terms for H₁,H₂ have errors O(KU/p²)=o(1), and the two deterministic factors carry. The elementary Gauss bound from the fixed proof gives a potentially deficient fraction at most θ=0.502 of the reduced p classes modulo 3K or K, respectively, for every large q. The primes themselves acquire that harmonic upper proportion after averaging q.

For a dyadic prime block P<p≤2P inside this region, write d(q)=3K or K. The total discrepancy for any subset of the reduced classes is bounded by φ(d(q)) times the maximal prime-counting discrepancy in one class. Sum over q, bounding φ(d(q)) by O(Q). The moduli d(q) are distinct and are at most a fixed multiple of Q. Bombieri–Vinogradov applies even with a maximum over partial block endpoints because Q≪P^(1/2−c) for the displayed δ. The sum of the maximal discrepancies over these moduli is O_A(P/(log P)^A) for any fixed A (using partial summation for unweighted primes). After dividing the resulting subset error by ≍Q/log Q choices of q, the error is O_A(P/(log P)^(A−1)). Partial summation, and then summation over O(log U) dyadic blocks, makes the total harmonic error o(1). The main term is bounded by θ times the prime harmonic mass on the band. The q-dependent choice of the original u congruence does not alter the bad p classes: the H₁ and H₂ residues of the complementary quotient are fixed by p alone modulo 3K and K. For each p, each linear root in u still has parameter frequency 1/p with the uniform digit estimates on its root class. [Bombieri’s large-sieve distribution theorem](https://www.cambridge.org/core/journals/mathematika/article/abs/on-the-large-sieve/4AE92826645F6F3393D30AF0D2767346)

The new band from 1/2 to (1+δ)/2 costs at most 2 log(1+δ), by one uniform digit on each of four roots. On the interval from (1+δ)/2 to 2/3 the two complementary factors cost at most θ log((4/3)/(1+δ)). Above 2/3 and through W they cost at most 2θ log(3/2). These are average losses across q. The two deterministic factors require no higher-prime exception even above W.

## A linear cofactor sieve beyond the interval length

Consider one complementary factor H(u) on its u class. Divide by the coefficient content G of the resulting linear polynomial in the interval index n. Its primitive part is mn+b with (m,b)=1, m≍KM/G and G|M since both underlying linear factors are primitive. The interval in n has length W+O(1). A p>W dividing H(u) cannot divide G, since M=U^o(1). Put mn+b=pk. Then 1≤k≤C KM/G≤U^(δ+o(1)), (k,m)=1, and the allowable p lie in one reduced class modulo m on an interval of length m(W+O(1))/k. The interval form of Brun–Titchmarsh bounds their count by

    [2m(W+O(1))]/[k φ(m) log((W+O(1))/k)].

It is harmless to count every such prime incidence. For A=C KM/G one has uniformly

    ∑_{k≤A,(k,m)=1} 1/k ≤ (φ(m)/m)(log A+o(log U)).

For clarity expand the coprime indicator over divisors of m. The main logarithmic term is (φ(m)/m)(log A+O(1)+∑_{p|m}log p/(p−1)). The prime sum is O(log log(3m)) by a split at log m and Mertens. Replacing truncated divisor sums by full sums and rounding the harmonic sums costs O(τ(m)(1+log m)/A), negligible here since m,A=U^(δ+o(1)) (G≤M). Thus, dividing by W, each form costs at most 2δ/(1−δ)+o(1). All primes p>W at either protected site have now been covered or charged. [Montgomery and Vaughan, The large sieve](https://doi.org/10.1112/S0025579300004708)

## Averaging the other seventeen quadratic root counts

For an unselected shift a the discriminant D=D_a(K)>0 is nonsquare for large K. Let b be its positive squarefree part. The primitive quadratic character attached to b has conductor ≤4D≪Q². Apart from the removed derivative divisors, the root count is 1+χ_b(p). The same b occurs for O(log U) choices of q, uniformly in b. To see this write D=b y². The exact discriminant-gap identity gives

    (Kr²+6h−3er)²−b(ry)²=−36h(er−h),

where h=a−i is fixed and the right side is a fixed nonzero integer. Each element on this fixed-norm orbit in ℚ(√b) generates an ideal dividing that fixed integer. There are O_{i,j,a}(1) such ideals, uniformly over the quadratic fields, by ideal factorization. Generators differ by units. Both embeddings have size between U^(−O(1)) and U^O(1), and the smallest positive real quadratic unit greater than one is at least the golden ratio. Hence each ideal gives O(log U) candidates. The first coordinate determines K and q.

Use the ordinary multiplicative large-sieve inequality on a prime block P<p≤2P. For any subinterval of that block it gives

    ∑_{b occurring} |∑_{p in subinterval}χ_b(p)|² ≪ (P+C Q⁴) P.

This follows by including all primitive characters of conductor up to C Q² and using the prime indicator as coefficients, whose squared length is ≤P. Cauchy–Schwarz, the O(log U) multiplicity, and the ≍Q/log Q available q show that the average absolute discrepancy divided by P is

    ≪ (log U)^O(1) sqrt(1/Q + Q³/P).

Consequently all dyadic blocks with P≥U^(3.1δ) have negligible total averaged harmonic error even after summing O(log U) blocks. Partial summation uses the uniform bound for each subinterval endpoint, so no maximum is needed inside the Cauchy–Schwarz estimate. On the lower shells use the uniform trivial two-root bound. The weighted contribution from the seventeen other rows through U^B is at most 17[S(B)+S(3.1δ)], using the small-shell function in the fixed proof. Here all displayed B are less than 1/2.

## Final count

Collecting the estimates gives the lower pair proportion

    1−4S(1/2)−2 log(1+δ)−θ log((4/3)/(1+δ))−2θ log(3/2)
      −4δ/(1−δ)−17[S(B)+S(3.1δ)].

For (δ,B)=(1/100,7/20), (1/50,3/10), (3/100,7/25) the margins are greater than 0.003, 0.05 and 0.025 respectively. These are proportions of the q,u pairs in the specified parameter congruences, not ordinary-integer densities. The script budget.py checks the numerical lower bounds with an explicit infinite tail.

Since N−i=u(3Ku+3e−Kr), each positive u associated to the same N divides N−i. Then K is uniquely determined for large u. The ordinary divisor bound gives multiplicity X^o(1) for N≤X. There are U^(1+δ−o(1)) good pairs and N≍U^(2+δ), so taking U a sufficiently small fixed multiple of X^(1/(2+δ)) gives the displayed count and cutoff, with arbitrarily small power slack. The larger-prime demands in the other seventeen rows remain open.
