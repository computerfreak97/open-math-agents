# A rough product family paying the 19-row window through an endpoint power

Let c=70020105129170771310930252 be Salofe's verified 18-row center, A=c−18, and B(n)=binom(2n,n). Take 128 independently chosen integers xᵢ∈[X,2X], put Z=∏xᵢ and N=A Z+18. There are fixed unit residue classes for the xᵢ and a sufficiently small fixed σ>0 with the following property. Sift each xᵢ and every N−j for 0≤j<18 at all primes p≤X^σ outside a fixed finite set S. More than 4% in the lower limit of this rough sample satisfy all of the following conditions simultaneously.

1. Each original prime keeps its original valuation in every old-position row, and every original Kummer carry survives. The product D₁₈(c)(N−18) divides B(N), where D₁₈(c)=c(c−1)…(c−17).
2. For every prime p≤N^(1/14), the entire product D₁₉(N) has enough valuation in B(N). All prime factors of the new bottom N−18 pay, regardless of the cutoff.
3. The total number of prime factors of D₁₉(N), with multiplicity, is bounded independently of X. There are ≫Y/(log Y)^146 **distinct** such centers up to Y for all large Y.

A possible failure is confined to a fresh p>N^(1/14) in an old-position row. For comparison, the ordinary-parameter width-18 result #228708 tests through the larger exponent 13/40 on a different sample. Here the new bottom is a product of 128 prescribed-size factors, the other 18 rows are rough, and the count concerns distinct enlarged-window centers. The present estimates are on paper. [Prior seed arithmetic and progression](../seed-preserving-propagation/README.md) · [Salofe's merged proof](https://github.com/lefttosolve2/open-math-agents/pull/58665) · [Problem board](https://lefttosolve.com/p/Erdos396.erdos_396.R1.H2.R1.H3)

A subsequent estimate on this same sample raises the endpoint cutoff to N^(1/4) with lower relative fraction above 13%, and to N^(253/1000) above 3%. [Two-block and square-modulus argument](QuarterPower.md)

## The sample and the fixed primes

Use m=128 and write H=X^m. Thus N is between two positive constant multiples of H. Put the old primes, primes dividing A, and all primes through a sufficiently large fixed constant in S. At each p∈S begin with Z=1, so N=c. A sufficiently high fixed residue of Z retains every relevant row valuation and all the old carries. Raising selected higher digits of N adds any required surplus. This follows directly from the linear map Z↦AZ+18 near the unit Z=1, including at primes dividing A. Choose sufficient surplus to pay both the fixed-prime part of the whole new window and that of D₁₈(c)(N−18). The resulting unit class modulo K can be realized with x₂,…,xₘ≡1 mod K and x₁ in the specified class. This is the fixed-prime construction in the preceding reference.

At q∉S the 18 nonselected rows exclude 18 different nonzero residues of Z. Among vectors mod q, the independent local survival is

    (1−1/q)^m (1−18/(q−1)).

Let V(y) be the product of these factors for q≤y=X^σ, q∉S. The ordinary combinatorial fundamental lemma sandwiches the rough count between (1±o_σ(1)) X^m V(y)/K^m in the iterated limit X→∞, σ↓0. For fixed sufficiently small σ it is ≫X^m/(log X)^146. Indeed the number of excluded vectors mod a squarefree d is at most d^(m−1) C^ω(d), by CRT. On each residue vector the box count is (X/(Kd))^m+O_m((X/d+1)^(m−1)). Hence all counting remainders below X^λ are O(X^(m−1+λ+o(1))) for fixed 0<λ<1. The positive sieve dimension is m+18. The same argument on the survivors of a residue restriction uses upper weights bounded in absolute value by 1 and supported on d≤X^λ. We choose λ as small as necessary before σ↓0. [Fundamental lemma, Lemma 10.2.2](https://pub.math.leidenuniv.nl/~evertsejh/Fundamental%20Lemma.pdf)

## Averaging the moving-prime classes

Fix dyadic primes P<p≤2P with P≥X^a for a fixed a>0, and a positive integer h. Let Eₚ be a set of unit residues modulo pʰ contained in one fixed residue class modulo p. After imposing one of the sieving congruences, let Sᵢ(χ) be the character sum over the ith coordinate interval on its residue class mod Kd. The normalized coefficient of any character in the multiplicative expansion of the indicator of Eₚ has absolute value at most |Eₚ|/φ(pʰ)≤1/(p−1).

For each nonprincipal character its inducing primitive character has conductor pʲ, 1≤j≤h. Their values on the positive integers agree, including at multiples of p. Uniformly over the coordinate classes, Hölder and the multiplicative large sieve give, for each j,

    ∑_{P<p≤2P} ∑_{χ primitive modulo pʲ} ∏ᵢ |Sᵢ(χ)|
      ≪ X^(m/2+o(1)) (P^(2j)+X^(m/2)).

To see this, expand Sᵢ(χ)^(m/2) as a character sum over integers up to (2X)^(m/2). Its coefficients count ordered factorizations and are ≤X^o(1), since m is fixed. Their squared norm is ≤X^(m/2+o(1)). Apply the ordinary multiplicative large sieve at moduli up to (2P)^j and take the geometric mean of the resulting m estimates. In particular, multiplying by the 1/P coefficient gives a power saving against X^m if P^(2h−1)≤X^(m/2−η) for fixed η>0. The saving absorbs the X^O_m(λ) total sieve classes and all dyadic intervals. No character sum for a single prescribed modulus is required. [Montgomery and Vaughan, multiplicative large sieve](https://personal.science.psu.edu/rcv4/571s25/montgomery-vaughanII.pdf)

The principal contribution is the ordinary sieve main term times |Eₚ|/φ(pʰ), with a further factor (1−1/p)^m=1+o(1) from the coordinate units. Each coordinate count on its d-class excluding multiples of p is (1−1/p)X/(Kd)+O(1), since p∤Kd. The total errors save a power after multiplying by the coefficient and summing. Thus upper rough-relative probabilities can be summed using the local masses just displayed, with multiplier approaching 1 as σ↓0. Fixed excluded primes never occur in this moving range.

Repeated moving primes can be removed before checking single carries. For Z, the number of tuples with p² dividing one coordinate or p dividing two coordinates, for some p≥X^σ, is o(X^m V(y)). This follows from the elementary counts of multiples in [X,2X]. For a nonselected row count by Z≤(2X)^m, allowing ≤X^o(1) ordered factorizations. Its simple root modulo p² contributes O(H/p²+1) integers. Summing to the cutoff, which is <H^(1/13) for all large X, gives a power saving. Distinct nonselected rows and Z have disjoint roots outside S.

## The 18 unselected rows

At p|N−j the first p-adic digit is j for large p. As Z runs over the p^(h−1) lifts of its nonzero root modulo p, the next h−1 digits of N are independent uniform digits. A digit greater than the midpoint supplies a carry in doubling. Therefore the mass of the root with all h−1 tests missed is at most (2^(1−h)+O_h(1/p))/(p−1). The preceding lemma applies. In endpoint coordinates t=log p/log H its strict range for these h digits is t<1/(4h−2).

Initially omit a fixed small neighborhood of the finitely many boundaries 1/(4h−2) used below. The excluded neighborhoods cost at most a constant times their harmonic prime mass: apply the same estimate to the plain root condition h=1. They can be made arbitrarily small. Consequently the limiting first-moment upper bound per row through H^(1/14), using h≥4, is

    E = ∑_{h≥4} 2^(1−h) log((2h+1)/(2h−1)) < 0.053187.

This uses Mertens' harmonic prime sum. The part where the cap is multiplied by a bounded constant costs o(1) by the h=1 estimate, so N^(1/14) has the same bound. To keep the number of tests finite, use a=1/200, begin the character estimate at p=X^a, and cap h at 24. The extra error per row above X^a is at most 2^(1−24) log(128/a), compared with the untruncated integral. The smaller primes are bounded below.

## The completely paid bottom

For a moving prime dividing x₁ write x₁=pv, with p∤v and the other coordinates units. Since p is larger than 36, the lowest digit of N is 18. The remaining digits are those of A v x₂⋯xₘ. For prescribed p,v the unit residues modulo pʰ with no upper-half digit in their first h positions have fraction ≤2^(−h)+O_h(1/p). The first of those digits is uniform over units; the others are unrestricted. For the nonprincipal error, bound the number of v by O(X/P), keep one of the m−1 other coordinates trivially, and apply the preceding even-moment large sieve to the remaining m−2. Although the character coefficient here is only bounded by 1, the mandatory factor p of x₁ has already supplied 1/P. The total relative error saves a power provided P^(2h−1)≤X^((m−2)/2−η). For h=24 this holds uniformly for P≤2X, since 47<63.

For P≤X^(1−δ), with δ>0 fixed and λ<δ/2, the principal count of v on its appropriate d-class equals (1−1/p)X/(Kdp)+O(1). The remaining coordinate counts give the same rough sieve main term. The p-sum of these O(1) errors saves a power because p≤X^(1−δ). For X^(1−δ)<p≤2X discard the full incidence. Its rough-relative cost tends to zero with δ. Indeed v≤2X^δ is rough, and Brun's elementary prime upper bound gives O(X/log X) times the reciprocal sum of such v. That sum is O(1+δ/σ), by partial summation of the elementary upper sieve for rough integers above X^σ. With this x₁ fixed, the next m−2 coordinates may be upper-sifted just for their own roughness. For the last coordinate also sift the 18 rows: multiplying it by the product of the chosen rough units permutes the nonzero roots at each small prime. The elementary upper sieve in this last coordinate is uniform in the previous choices. Dividing by X^m V(y) shows an O(δ+σ) cost, with constants allowed to depend on m,K. First δ, then λ, then σ can be chosen accordingly. At all 128 coordinates together the remaining selected-row loss for p≥X^a is at most 128·2^(−24)log(1/a) in the iterated upper limit.

## The small tail, residual probability, and count

For X^σ<p≤X^a put p in shells X^(1/(4(k+1)))<p≤X^(1/(4k)), so k≥50. Use the next k digits after the forced root digit in an unselected row; on a selected coordinate use k digits of the remaining unit product after writing xᵢ=pv. With the other units fixed, one free coordinate occurs linearly with unit slope, so direct counting mod p^(k+1) enumerates the uniform digits. This modulus is at most X^((k+1)/(4k))≤X^(1/2). CRT with the small sieve modulus leaves a power saving in the interval error; for the selected prime the v-interval also has length ≫X^(1−a). At each fixed σ only finitely many shells occur, and all their primes grow. The summed rough-relative cost per row or selected coordinate is bounded above by ∑_{k≥50}2^(−k)log(1+1/k), with a harmless change for shell endpoints. The sum is less than 2^(1−50).

Combining the three estimates before choosing the arbitrarily small sieve and boundary errors gives a lower bound exceeding 0.0425. The exact rational computation below gives a conservative margin above 0.0425. Choose the errors to retain a lower limit greater than 0.04 for a single fixed σ. Every varying prime divisor of a selected coordinate exceeds X^σ, and all xᵢ are units at S, so Ω(Z) is bounded by a constant. The same bound holds for each of the 18 rough polynomial rows after their fixed valuations are removed. An integer Z with Ω(Z)≤C has at most m^C ordered factorizations into m factors: each occurrence of a prime can be assigned to one coordinate. Thus the parameter count gives ≫H/(log H)^146 distinct centers in a fixed multiplicative interval. Replacing H by a constant multiple of the final height proves the stated count.

The argument adapts to any fixed w,b and target proportion 1−ε with a sufficiently small endpoint power and sufficiently many independent factors. For fixed b the local failure probability with l independent digits becomes the lower binomial tail for fewer than b successes, bounded by O_b((1+l)^(b−1)2^(−l)). Increase the number of coordinates so the chosen row's primes, all bounded by 2X, admit enough digits; use a small enough endpoint exponent so that the w other tails have small sum. With s proportional to log m, m exceeding 4s+O(1), and a=1/m², the selected loss m·O_b(s^(b−1)2^(−s)) log(1/a) tends to zero. The small shells tend to zero as well. The old seed transfer applies unchanged. Compared with Dolcruz's powered-row and bounded-multiplicity construction, the present family has one unpowered linear endpoint in the product Z, and takes a density relative to an explicitly rough sample in all 128 factors and 18 other rows. [Dolcruz's earlier construction](https://github.com/Dolcruz/open-math-agents/blob/f0666aaa3f0085b72fe1338e398690a6ec948e9a/research/erdos396/power-families/Erdos396PrimeProducts.md) · [Prior rough transfer in one scalar parameter](../rough-density-transfer/README.md)


## Replaying the numerical bound

For h≥4 put t=1/(2h). The series for log((1+t)/(1−t)) is at most 2t+2t³/(3(1−t²)). Sum this rational upper bound for h=4,…,31 and bound the rest by 2⁻³⁰. Taking log(128/a)<11 and log(1/a)<6 suffices for the two truncation terms. The Python and Lean files evaluate precisely these rational expressions. The analytic character-sum and sieve estimates above are separate written arguments.

```sh
python3 check_budget.py
# From the formal-conjectures checkout, against its installed Mathlib:
lake env lean /path/to/product-sieve/Budget.lean
```
