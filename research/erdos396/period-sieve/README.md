# Sifting the large prime divisors of quadratic orbit periods

Put log₂N=log log N and log₃N=log log log N. On the linked Pell orbit through any seed, the entire enlarged window pays all primes through

    c₁ (log₂N)² log₃N

at the same endpoints where the two prescribed positions pay their entire upper ranges p>K N^(1/4). The three specific positions 1,8,18 remain available at Salofe’s seed. For any ν>0 there are at least T^(1−ν) such orbit indices in [T,2T] for all large T, after choosing c₁>0 depending on ν and the fixed data. Every old cut and original row valuation survives, and any fixed multiple b of the low-prime valuation demand can be paid.

The five-consecutive-row trace construction has a second index population with this stronger whole-window cutoff. There the five specified rows have every primary part ≤N^ε and all their primes up to a constant times (log N)^η pay, for every fixed η<1/2. It has at least T^(1−ν) indices in a comparable index interval. The earlier prime-index population reaches the larger five-position cutoff (log N)(log log N) with a smaller whole-window cutoff. [Linked Pell construction](../linked-pell/README.md) · [Five chosen consecutive trace positions](../five-traces/README.md)

## Periods and excluded classes

Write Y for the desired low-prime cutoff. Include in a fixed set S every original prime and the finite primes dividing the discriminant, denominators and initial norm of the orbit expression. For the five-trace construction start at the fixed positive index Q chosen there, and include every prime of the full enlarged window at that point. On the linked Pell orbit start at c. Outside S the underlying quadratic unit modulo a prime q has order ρ_q dividing q−1 or q+1. For each window position there are at most d index residues modulo ρ_q which hit it, with d=4 for the squared trace of the linked orbit and d=2 for the direct trace. Indeed a fixed trace value gives a quadratic equation in the group element, using the inverse for its conjugate. A squared trace has at most two possible trace values. Split and nonsplit quadratic algebras give the same bound by taking one field component at a split prime.

Let W=w+1 be the number of positions. Choose z=C_W√(Y/log Y), with C_W a sufficiently large fixed constant. Into the common period A put a fixed initial modulus for the finite-prime construction, and the largest power ≤Y+1 of each prime P≤z. Chebyshev's upper bound gives log A=O_W(z), since the sum is at most π(z)log(Y+1) plus a fixed constant. As in the linked Pell argument a bounded number of additional index digits at each fixed p∈S supplies every requested carry. The remaining free index variable m lies in an interval; the physical index is a fixed residue plus A times a bounded fixed multiple of m. For the five-trace orbit we write the physical time as Qℓ with ℓ in a unit class modulo A times a fixed bounded modulus, since the original free form was ℓ=1+A v. We enlarge the notation A to include this bounded modulus.

If ρ_q divides the unadjusted common period, the orbit agrees with its starting point modulo q and q outside S cannot hit the window. Otherwise assign q to the largest prime P|ρ_q which exceeds z. Such a prime exists by construction, even if ρ_q is divisible by a high power of a small prime. For sufficiently large Y every such P is coprime to A. Project each root index at q onto its residue modulo P. After the fixed affine index substitution there are at most dW forbidden classes modulo P per assigned q. Avoiding all the projected classes implies that none of the corresponding q divides any window row. This implication holds when ρ_q has several prime factors larger than z.

Write ω(P) for the number of distinct forbidden classes and u_P=ω(P)/P. An assigned q is ±1 modulo P. For z<P≤Y^(2/3), Brun–Titchmarsh gives

    u_P ≪_W Y/(P² log Y).

For larger P the elementary progression count gives u_P≪_W Y/P². These apply up to P≤Y+1. Choosing C_W large ensures u_P≤1/4 everywhere. Chebyshev's bound on primes and partial summation give ∑_{P>x}1/P²≪1/(x log x), so

    S₁=∑_P u_P ≪_W Y/(z(log Y)²) + Y^(1/3)/log Y ≪_W z/log Y.

These bounds use orders only through their divisibility by q±1, and require no conjecture on multiplicative orders. [Brun–Titchmarsh, Lemma 2.4](https://arxiv.org/html/2609.15166v1#S2.L4)

## A lower count and a level of distribution

Let V=∏_P(1−u_P)≥exp(−2S₁). Impose the forbidden-class test by ordinary inclusion–exclusion through an odd degree H and the adjacent even degree. Their independent main terms enclose V, with difference at most S₁^H/H! after using the smaller of the two truncation degrees and increasing H harmlessly by an absolute constant. Each subset of h primes has ∏ω(P) bad CRT classes and contributes that much at most to its interval-counting error. Since ∑ω(P)≤O_W(Y²), the total error has size at most exp(O(H log Y)).

Take H a sufficiently large constant times S₁+log log T+1, choosing parity as needed. The exponential-series bound (eS₁/H)^H makes the relative error of the main term at most (log T)^−5. Set Y=c₁(log T)²log log T. For fixed sufficiently small c₁, log A and H log Y are at most δ log T, with δ>0 as small as required for sufficiently large T. In any physical index interval of length comparable to T the surviving count is therefore at least

    (1−o(1))(T/A)V − exp(O(H log Y)) ≫ T^(1−ν).

Here c₁ is chosen to absorb the fixed constants in the error, and S₁=o(log T). This already proves the linked-Pell assertion.

For the optional five-trace rough-index conclusion, the same estimate holds after imposing d|ℓ for squarefree d coprime to A. Otherwise the count is zero. Express the forbidden classes in the actual ℓ residues; this is a bijection at each P since P is coprime to A. If P|d and zero is forbidden, the count is zero. If zero is allowed, the P restriction disappears from the conditional product. Thus the normalized local divisibility density g is multiplicative, with

* g(p)=0 if p|A or the class zero is forbidden at p;
* g(P)=1/(P−ω(P)) at a remaining projected prime where zero is allowed;
* g(p)=1/p at every other prime.

The main term for d is (T/A)Vg(d), with relative error at most (log T)^−5 and absolute remainder exp(O(H log Y)), uniformly in d. To see the uniformity, apply the same Bonferroni estimates after deleting the projected primes dividing d. The loss of the residue zero at a prime is already reflected by g(d). The multiplicative corrections have ∑_P u_P/P≤S₁/z=O(1/log Y). Consequently ∑_{d≤T}μ²(d)g(d)≪log T, and the local sieve product has the dimension-one upper bound uniformly. Its lower size at a prime cutoff T^η is ≫1/log T, by Mertens and the same correction estimate. The vanished densities g(p)=0 can only increase this lower bound.

For η<1/2 fix 2η<λ<1. Sum absolute remainders up to d≤T^λ. Taking c₁ sufficiently small gives a total o((T/A)V/log T), including the relative-error terms. The dimension-one lower-bound linear sieve with λ/η>2 now yields ≫(T/A)V/log T indices ℓ with no prime divisor ≤T^η. The standard product bound on every prime interval follows from Mertens for 1/p, with extra factors exp(O(1/log Y)) on intervals meeting the projected primes. More locally, the correction for primes P≥s is O_W(Y/(s²log Y log s)) for z≤s≤Y^(2/3) and O_W(Y/(s²log s)) above that point, so it is O_W(1/log s) uniformly. This verifies the usual uniform dimension-one error condition. [Linear sieve at s>2, Diamond–Halberstam–Richert](https://doi.org/10.1016/0022-314X(88)90046-7)

At t=Qℓ the five-row identity still gives the primary bound because φ(Qℓ)/(Qℓ)≤φ(Q)/Q. A new prime hitting those rows has rank dividing 2Qℓ or 3Qℓ and not the corresponding 2Q or 3Q. Since ℓ has no prime factor ≤T^η, this rank is divisible by a prime >T^η. The rank divides p±1, proving p>T^η−1. Adjusting the fixed endpoint constant gives the stated (log N)^η cutoff.

## Finite check of the residue projection

The Python replay uses Salofe's original seed and its linked-Pell orbit. It examines q≤20000 with a small-prime cutoff 85, computes the exact period of 2+√3 in each quadratic algebra and enumerates the actual roots before projecting. It finds 1,279 nonconstant prime tests, including one period with two different prime factors exceeding 85. Among the first 10,000 free indices, 20 avoid all 456 projected prime moduli; every survivor was checked directly against all the original moving primes. The largest observed forbidden fraction was 25/113. This finite run is independent of the asymptotic upper and lower sieve estimates. Run `python3 check_periods.py` in this directory.

A resultant bound for singleton displacement orders and exact two-factor residue classes improve this entire-window cutoff to a constant times (log₂N · log₃N)² on the same two orbit types. [Proof and finite replay](Resultants.md)
