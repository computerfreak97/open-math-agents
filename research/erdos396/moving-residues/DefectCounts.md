# How many rows need a second prime in their repair?

Write Rᵢ=(n−i)/gcd(n−i,binom(2n,n)) for 0≤i≤18. In every residue class modulo D=X^o(1) and every interval of length X^(1−o(1)) inside [X,2X], the following lower proportions meet three requirements simultaneously. The whole nineteen-row window pays every prime through n^e. All nineteen repairs Rᵢ have at most two distinct prime factors, each to the first power. At most k of the repairs have two prime factors, so at least 19−k are prime or 1.

| e | k | Lower relative proportion |
|---:|---:|---:|
| .10 | 2 | .1574 |
| .15 | 2 | .0956 |
| .18 | 2 | .0088 |
| .20 | 3 | .1281 |
| .22 | 3 | .0292 |
| .24 | 4 | .0476 |
| .25 | 4 | .0123 |
| .26 | 5 | .00076 |
| .27 | 8 | .0150 |

For instance at the cutoff .18 the complete nineteen-row repair contains at most 21 primes, with no two different rows sharing a missing prime. The remaining comparisons still need to be paid to obtain a witness.

Let Yᵢ count failed distinct primes at exponents above e on row i. Repeated positive-exponent prime factors are absent on relative density one. Shared primes divide one of the fixed differences and their combined demand pays on relative density one. By the [single-row marked law](Complete.md), the j-th binomial moment of Yᵢ is

    Mⱼ = (1/j!) ∫_{xₗ>e, Σ xₗ<1} ∏ f(xₗ) dxₗ/xₗ,
    f(x) = 2^(1−floor(1/x)).

Consequently P(Yᵢ=k)=Σ_{j≥k} (−1)^(j−k) binom(j,k) Mⱼ. The sum ends at floor(1/e). Write p₂ for the probability of two failures and p₃₊ for that of at least three. For the full nineteen-row low cutoff use the odd Bonferroni bound C≥Σ_{j=0}^d (−19 T(e))^j/j!, where d is the largest odd integer at most 1/e. Its terms are the available mixed moments of small-prime failures, obtained first above a fixed positive truncation and below e. The tiny-prime cost tends to zero; if de=1 the common upper face is removed before taking limits. The result is a lower bound for the actual probability of passing the cutoff. By a union bound for triple failures and Markov for the number of double-failure sites, the simultaneous proportion is at least

    C − 19 p₃₊ − (19/(k+1)) p₂.

This uses the full marked law within each row and makes no independence assumption between the nineteen terminal factorizations.

The [integer calculation](check_defects.py) bounds each Mⱼ on a grid of 12,000. For a cell (m/N,(m+1)/N), the lower mass uses f at its left interior limit divided by m+1. The upper uses f at its right interior limit divided by m. Round these outward to multiples of 2^(−40). The lower convolution includes a term only if the sum of the upper bin ends is ≤1; the upper includes it whenever the sum of the lower ends is ≤1. The convolution coefficients are recovered as digits of an integer power, allocating more bits per digit than the sum of every coefficient can occupy. All probability subtractions are subsequently done by interval arithmetic over rational numbers. The finite calculation is exact; the distributional inputs above are analytic. [Numerical enclosures](defects.log)
