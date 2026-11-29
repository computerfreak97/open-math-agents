# A resultant bound for primes with a single large period divisor

The linked-Pell endpoints of the [period sieve](README.md) pay the entire enlarged window through a constant times

    (log₂ N · log₃ N)²

on at least T^(1−ν) indices in [T,2T], for every fixed ν>0 after adjusting the constant. They retain the prescribed seed valuations, the original carries, and the upper range p>K N^(1/4) at the two specified positions, or at the three specified Salofe positions. On the five-trace rough-index population the same whole-window cutoff holds with the earlier five-row power of the index. The result concerns these orbit measures. It leaves moving primes in the middle of the window unresolved.

## A fixed polynomial for each position

Pass to the splitting number field of the fixed quadratic unit α. For each window position j, write the orbit equality N=j as Fⱼ(u)=0 with u the multiplicative displacement from the chosen initial point. The trace coordinate is C u+C′u⁻¹ for two fixed constants. Its square is used on the linked orbit and its first power on the direct trace orbit. Clearing a fixed denominator and a power of u gives Fⱼ in the ring of integers of the field, of degree at most four. Since the initial window consists of nonzero positive integer rows, Fⱼ(1)≠0. Enlarge the fixed exceptional prime set to cover all denominators, coefficient content and bad reductions. On a good residue field the roots of Fⱼ in the cyclic group have at most four possible displacements.

For every sufficiently large prime P put

    R(P)=∏ⱼ |Norm Res(Fⱼ(U),Uᴾ−1)|.

This is a positive rational integer. A complex root of unity of one of the finitely many Fⱼ can have prime order P for only finitely many P, and none has order one. Evaluating Fⱼ at the P-th complex roots of unity in every field embedding bounds log R(P) by O(P), since the absolute value of each evaluation is bounded by the sum of the absolute values of the fixed coefficients. When a good prime q admits a window hit at a displacement of order dividing P, the two polynomials have a common root in a residue field above q. Hence q divides R(P).

## Periods with one or two large prime factors

Set Y to be the ordinary prime cutoff and take z=C√Y/log Y with a sufficiently large fixed C. Use the same common core A as in the period sieve, containing every power ≤Y+1 of all primes ≤z, along with the finite seed and extra digit requirements. Its logarithm is O(z). The moving displacement of every endpoint in the free index progression is a power of αᴬ before the bounded seed digit conditions. Consequently, for each prime q≤Y outside the fixed set, its possible displacement order divides s=ρq/gcd(ρq,A₀), where A₀ is the core before those bounded digit conditions and ρq is the order of the unit. We have ρq|q±1. If s=1 every endpoint equals the starting one modulo q, where no row vanishes. As z³>Y+1 for large Y, the remaining s are either P, P², or PR with distinct primes P,R>z.

For s=P, use the original single-prime exclusion at P, comprising at most dW residue classes per relevant q, where W is the window size and d≤4. Every q whose exclusion is nonempty divides R(P), and q≥P−1. Thus the forbidden fraction u(P) is O(1/log P), uniformly even when there are many primes ±1 modulo P. For P>√Y use also the earlier Brun–Titchmarsh bound O(Y/(P² log Y)) until Y^(2/3), and the elementary O(Y/P²) afterwards. Summation over prime P gives

    S₁=∑ u(P) ≪ √Y/(log Y)².

Indeed the resultant bound up to √Y gives this estimate by Chebyshev and partial summation. The second range contributes O(Y/(√Y(log Y)²)) and the last O(Y^(1/3)/log Y). In particular every u(P) tends uniformly to zero. Also ∑_{P≥t}u(P)/P≪1/log t for every t≥2, from the resultant bound and partial summation. These estimates imply the dimension-one bound used for the rough-index statement below.

For each two-factor s keep the exact at most dW residue classes modulo s. The free index map is a unit affine bijection on the displacement subgroup since the extra multiplier is fixed and z tends to infinity. For s=PR the number of relevant q is at most 2((Y+1)/(PR)+1)≪Y/(PR), since q≡±1 modulo PR and PR≤Y+1. A corresponding bound holds for P². Compared to the population already passing all the one-prime exclusions, the total *main-term* proportion in these two-factor residue classes is at most a constant depending on the window times

    Y (∑_{P>z} P⁻²)² + Y ∑_{P>z} P⁻⁴ ≪ Y/(z²(log z)²)+Y/(z³ log z).

Fixing one class modulo PR dilates local conditional densities by at most (1−u(P))⁻¹(1−u(R))⁻¹≤4 for large Y. At P² the corresponding bound is 2. A forbidden class already excluded by a one-prime test has zero cost. The displayed bound can therefore be made arbitrarily small by increasing C.

## Counting indices

Take Y=c(log T · log log T)². The Bonferroni estimates of the [original argument](README.md#a-lower-count-and-a-level-of-distribution) apply to the one-prime restrictions, also in any one fixed class modulo s or after imposing d|ℓ. For a compatible class modulo s, there are the same independent factors at primes outside s and no one-prime factor at its prime divisors. Its absolute CRT counting error is still exp(O(H log Y)), since a fixed additional residue contributes no extra classes. Choose H a sufficiently large constant times S₁+log log T+1. Both H log Y and log A are O(√Y/log Y)+o(log T); c can make them at most δ log T for any prescribed δ>0. The relative error of the independent main term can be made O((log T)⁻¹⁰). Summing the absolute errors over at most O_W(Y) two-factor classes costs only a polylogarithm of T. Subtracting their total upper bound from the single-exclusion population leaves ≫(T/A)∏(1−u(P))≫T^(1−ν).

For the rough-index population fix η<1/2 and 2η<λ<1. Apply the lower linear sieve with level T^λ to the single-exclusion count as in the same argument. For the subtraction apply the upper linear sieve at that level to the population in each exceptional two-factor class. A class not coprime to its modulus cannot contain an index rough through T^η, since P,R≤Y+1. For a unit class the one-prime sieve product loses only the factors at its at most two prime divisors, with a factor bounded by 2 for large Y. Its dimension-one estimate is unchanged on deleting those two local densities. Thus the upper bound on the sifted exceptional main terms relative to the sifted lower bound has just one extra constant depending on λ and η. Increase C first, then choose c sufficiently small. Summing the CRT errors over d≤T^λ and the polylogarithmically many extra classes is admissible since λ<1. The remaining indices retain the original five-row bound p≳(log N)^η and the original bound N^ε on all primary parts there. [Linear sieve](https://doi.org/10.1016/0022-314X(88)90046-7)

The finite replay `python3 check_resultants.py` uses q≤7000 and small core 29 on Salofe’s linked orbit. It finds 418 active singleton-order primes and 13 active two-factor-order primes. It checks 216 exact integer Lucas-resultant divisibilities. Of the first 20,000 indices, nine pass the singleton conditions and eight also pass the composite conditions. Direct evaluation modulo all the moving primes verified those eight endpoints.

`LucasResultant.lean` proves the underlying equality of the squared Lucas traces at a displacement of exponent dividing P over any commutative ring. The locally checked theorem uses only propositional extensionality in its axiom report. The ensuing norm and analytic sieve estimates are paper arguments. From the Lean project run `lake env lean /absolute/path/to/LucasResultant.lean`.
