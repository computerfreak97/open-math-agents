# Averaging over the large-prime cofactor

Let a width-18 witness be given, and prescribe any two positions in the enlarged nineteen-term window. The [interpolation polynomial](README.md) supplies a joint prime-parameter and integer-parameter sample on which both chosen rows pay their entire demand, all original row valuations and Kummer cuts survive, and all nineteen positions pay at every prime through the indicated bound. For any η>0 the second column is the exponent in ≫X^(a−η) distinct endpoints up to X; the third gives the prime bound N^(b−η). All analytic estimates below are paper arguments. The script budget.py checks the displayed first moments.

| Coefficient scale δ | Count exponent a | All-row cutoff b | Lower parameter-pair fraction |
|---:|---:|---:|---:|
| 1/50 | 51/101 | 35/202 | >2% |
| 1/20 | 21/41 | 20/123 | >2% |
| 1/10 | 11/21 | 1/7 | >0.4% |
| 3/25 | 28/53 | 7/53 | >0.4% |
| 7/50 | 57/107 | 25/214 | >0.3% |

The complementary divisor switch already occurs in Dolcruz's upper-prime analysis of a fixed four-row quartic. Here the coefficient is a growing prime times a fixed constant, so the switching variable also allows one to average the prime progression errors and then apply an incomplete quadratic Gauss estimate directly to the cofactor. The earlier varying-coefficient proof counts all prime incidences beyond the parameter length by Brun–Titchmarsh. [Dolcruz's cofactor bands](https://github.com/Dolcruz/open-math-agents/blob/ff0d8170d144b1f4f5c1f74b08fa948734b5674a/research/erdos396/power-families/Erdos396CofactorBands.md) · [Earlier varying-coefficient proof](Varying.md)

## Fixed progression and bad reduction

Keep F=i+u(3Ku+3e−Kr) with K=K₀q, Q=U^δ, Q<q≤2Q a prime, U<u≤2U. First choose a large fixed Y. Include the primes through Y and of the original row product in K₀, except 3, and take 3∤K₀. A fixed choice of a unit class for q and a class for u modulo a fixed M prescribes the same seed residues and extra carries for every q. Indeed first take any auxiliary q₀ coprime to these primes with K₀q₀≡2 mod 3, solve the local lifting conditions as in the fixed proof, and require q≡q₀ mod M where M contains the entire chosen output precision and 3. The parameter length on its u class is W=U/M+O(1); the q sample has size asymptotic to Q/(φ(M)log Q). All constants may depend on the fixed data and Y. Eventually take Y large enough to fit the strict margins.

Outside the fixed data there are at most two roots per row. Exclude p=q and primes dividing the discriminants or resultants of the specialized rows and their linear factors. They divide explicit nonzero fixed-degree polynomials in q: row discriminants, the leading coefficient and the differences or linear resultants at the selected roots suffice. Any prime dividing the content of these polynomials comes either from K₀ or from fixed constants depending only on the rows; include the latter in the initial data. For Y<p≤Q^(1/2), a bad-reduction congruence costs O(1/p) of the q sample, uniformly by Brun–Titchmarsh for q modulo Mp relative to the prime number theorem modulo M. Constants in this comparison can be bounded independently of Y for large enough U. Conditional incidence in u costs O(1/p+1/W) for p∤M. The original F is always nonconstant modulo p, including at p=q, since there it is linear with coefficient 3e. For p>Q^(1/2) there are O(1) exceptional p per q by the fixed-degree product bound, and incidence costs o(1). For fixed exceptional primes in M the prescribed residue already pays. The total exceptional loss is O(1/Y)+o(1). At good p≤U the p² incidences cost O(∑_{p>Y}1/p²+π(U)/W), with absolute root multiplicity at most 38. A p>U in a selected linear factor cannot occur twice once U is large, since that factor is O(QU) and δ<1. A large p hitting two distinct factors of a selected row was already removed. These estimates allow a genuinely fixed modulus in the cofactor average.

## Two uniform digits in the transition range

Write β=log p/log U and trim a fixed arbitrarily short strip at each exponent boundary before taking limits. Below β=1/2 the ordinary quadratic digit argument of the fixed proof applies. At a selected linear root the first derivative of F is congruent to one of ±(3e−Kr), ±(3e+Kr) modulo p. Each has magnitude comparable to Q. On u=u₁+Mp v the interval in v has length V comparable to U/p. For the first digit of (F−a)/p the quadratic term is integral. At any fixed nonzero frequency the linear frequency, modulo one, has distance comparable to Q/p from the nearest integer when p≫Q. Hence the geometric sum divided by V is O(p²/(QU)). The first digit remains uniform until β=(1+δ)/2.

The second digit has quadratic coefficient 3K M²/p. In a joint Fourier mode of the first two digits with nonzero second frequency the first digit adds an integral quadratic coefficient and a linear term. The standard second-derivative estimate, after division by V, is O(sqrt(Q/p)+sqrt(p/Q)/V); the fixed frequency and M change only the constant. Thus the second digit stays uniform until β=(2+δ)/3. In particular all four roots cost only 1/4 each on the overlap from 1/2 to (1+δ)/2. Above this, the two deterministic factors pay automatically and the two other factors can fail only on a fraction θ=0.5001 of the prime residue classes, as in the [signed quadratic classes](README.md). The reduced-class harmonic estimate for growing q is averaged via Bombieri–Vinogradov as in Varying.md. Its averaging level holds here since δ≤7/50 and already p≥U^((1+δ)/2). In the first subband one also has the second uniform digit, including after restricting p to these classes.

The selected low and intermediate losses through U are consequently at most

    4 S(1/2) + log(1+δ)
      + θ log(2(2+δ)/(3(1+δ))) + 2θ log(3/(2+δ)).

Here S is the explicit quadratic shell sum in the fixed proof.

## Counting p>U by the complementary divisor

There are two potentially deficient forms H₁=3Ku+3e−Kr and H₂=Ku+e. On u=u₀+Mv divide H by its fixed content g. Indeed H=au+b is primitive before specialization, so the resulting content equals gcd(M,au₀+b), fixed by q mod M. Write H/g=mv+b_q with gcd(m,b_q)=1 and m=m₀q for a fixed m₀. For each p>U dividing H write H/g=pk with k≤CQ and (k,m)=1. In a dyadic block H₀<k≤2H₀ the prime has scale P=QU/H₀ up to fixed constants. For each k,q the permitted primes occupy one reduced class modulo m on an interval of length m(W+O(1))/k with endpoints comparable to P. Restricting at p=U just shortens this interval. One may instead use the full interval as an upper bound.

The maximal reduced-class error on all subintervals up to a fixed multiple of P, summed over the distinct m=m₀q, is O_A(P/log^A P) by Bombieri–Vinogradov, including the maximum over the upper endpoint and partial summation for prime counts. Its level condition holds uniformly since P≫U and δ<1/2. Summing over the k block costs O(H₀) times that error, including when only q-dependent subsets of k are wanted. Dividing by the q population leaves O_A(U/log^(A−1) U); relative to W this is o(1) even after summing the O(log U) blocks. For each retained k the main term divided by W is bounded above by (1+o(1))m/[φ(m) k log P]. On growing blocks the harmonic sum over (k,m)=1 has its ordinary factor φ(m)/m; summing across fixed residue classes modulo m₀ proves this uniformly since q itself removes only O((log U)/q) of the harmonic mass. Bounded k contribute o(1) after division by log P.

For k≤U^(δ/2) permit all incidences. When U^(δ/2+ε)<k≤CQ, the second cut equals respectively

    g² k²/(3K) + O(QU/p²),     3g² k²/K + O(QU/p²)

modulo one. The errors tend to zero for p≥U. On any fixed residue class of k modulo the constant part of the denominator (and m₀), the q-part of either rational phase is a nonzero quadratic modulo q. Its nonconstant fixed Fourier modes on any subinterval of a k block have sums O(sqrt(q) log q), uniformly in that residue. This is the completion bound from the classical quadratic Gauss sum; deleting multiples of q and the fixed congruence restrictions changes neither conclusion. The main terms over every block H₀≫U^(δ/2+ε) are therefore bounded by θ times their unrestricted harmonic weights, by fixed continuous majorants and partial summation. Let ε tend to zero after U tends to infinity; the short exponent strip has arbitrarily small mass.

Put γ=log k/log U. The factor 1/log P gives the integral dγ/(1+δ−γ), with weights one until γ=δ/2 and θ afterwards. Riemann sums over trimmed strips or partial summation on dyadic blocks give the same result. Both complementary forms together cost at most

    2 log((1+δ)/(1+δ/2)) + 2θ log(1+δ/2).

## Other rows and the denominator of the count

For each of the seventeen remaining rows the squarefree discriminant part b≤CQ² has multiplicity O(log U), by the fixed nonzero norm identity in Varying.md. On P<p≤2P, Heath-Brown's real-character large sieve, applied after separating residue classes modulo 8 and stripping the possible factor 2 of b, gives

    ∑*_{b≤CQ²} |∑_{p in an interval} χ_b(p)|²
        ≪ε (PQ)^ε (P+CQ²)P.

The star indicates squarefree b, and quadratic reciprocity converts the characters to the Jacobi symbols of the theorem. The bound is uniform in interval endpoints. Cauchy–Schwarz and the multiplicity bound make the q-averaged absolute discrepancy divided by P at most U^ε sqrt(1/Q+Q/P), after absorbing fixed log powers and adjusting ε. Hence every dyadic block P≥U^(1.1δ) has negligible summed harmonic error. Below that threshold use the two-root bound. The other rows cost at most 17[S(B)+S(1.1δ)] through p=U^B. Complete p-adic periods handle the lowest shells as in the fixed proof. [Heath-Brown, A mean value estimate for real character sums, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa72/aa7234.pdf) · [Bombieri, On the large sieve](https://www.cambridge.org/core/journals/mathematika/article/abs/on-the-large-sieve/4AE92826645F6F3393D30AF0D2767346)

Subtracting these three losses from one gives the fractions in the table; use B=7/20,1/3,3/10,7/25,1/4 respectively. The fixed Y can absorb the exceptional-prime error inside the strict margins. There are ≫U^(1+δ)/log U good pairs on the prescribed classes. Each u divides N−i and then determines q, so the divisor bound loses only U^o(1) on passing to distinct endpoints. Finally N is comparable to U^(2+δ). The interval of moving primes in the other seventeen rows above this cutoff remains the obstruction.
