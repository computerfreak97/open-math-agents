# Two leaves per divisor when many index primes are 1 modulo 3

For a>0 put A=a/2^v₂(a), let g be the number of distinct prime factors of A that are 1 modulo 3, and let L count complete ordinary leaves with stoppers 2 and 3. The uniform bound is

    L(2^a+1) ≥ 2τ(A) [1 − 2^(−g) Σ_(j=0)^min(11,g) binomial(g,j)].

Consequently liminf L(2^a+1)/τ(A)≥2 as g→∞. Both the individual prime multiplicities and v₂(a) may vary without bound. The earlier [bounded-rank limit](DoubleDivisorAsymptotic.md) applies to a different parameter range.

The individual statement is stronger. For squarefree odd M with at least five prime factors and 3^12|φ(M), Φ_(2M)(2^t) has at least two ordinary leaves for every t≥1. Here the entire finite affine certificate has been replayed with standard Lean axioms. The analytic and support-to-table transfers below are written. Two independent numerical implementations verify the finite coverage using different representations.

## The uniform congruences

First Φ_(2M)(2^t)≡1 modulo 5 when ω(M)≥5. If t is even, 2^t=±1 modulo 5 and both polynomial endpoints equal 1. For odd t, on the two fourth roots x of exact order four, each prime substitution acts either as identity on arguments, making the quotient 1, or as inversion. In the latter case apply (v,w)↦(w/v,v/w). After three substitutions its values are fourth powers of nonzero residues modulo 5.

At modulus 17 and odd t the four primitive eighth roots are 2,8,15,9. All odd primes permute them by multiplication on their odd exponents. Starting with values 1+x, the respective vector is (3,9,16,10). Adjoining p sends each entry f(x) to f(x^p)/f(x). The numbers of reachable vectors after 0 through 5 prime substitutions are 1,4,7,4,2,1. The fifth vector is identically 1 and stays fixed. The five-step claim is checked in Temp1052FiveStepSeventeen.lean. For t=2 the four certificate end divisors are all 5, so no mod-17 condition enters. Alternatively on the roots of order four modulo 17 the inversion formula above gives a sixteenth power after five substitutions.

Finally φ(M) is a multiple of 3, so some p|M is 1 modulo 3. Modulo 7, 2^t has order 1 or 3, fixed by raising to p. In the last quotient Φ_(2M/p)(X^p)/Φ_(2M/p)(X) the denominator is nonzero there. Removing a possible factor 7 from its index leaves a squarefree even index, which cannot be the order 1 or 3. Thus Y=Φ_(2M)(2^t) is 1 modulo 7.

For all t, Y≡1 modulo 3^13 by the following lifting observation. More generally, for odd prime ℓ, a≥1, and squarefree odd M with at least two primes, every coefficient of

    Φ_(2M)(ε+ℓ^a Z) − 1

is divisible by ℓ^(a+vℓ(φ(M))) for ε=1 or −1. This is an elementary coefficientwise version of the endpoint calculation; the normalization by divisor support also occurs in ZenithRains #323681. Related literature on cyclotomic endpoint derivatives includes Herrera-Poyatos and Moree, [Coefficients and higher order derivatives of cyclotomic polynomials](https://archive.mpim-bonn.mpg.de/id/eprint/1354/1/preprint_2018_46.pdf).

For the proof let T_p(Z)=((ε+ℓ^a Z)^p−ε)/ℓ^a. It satisfies T_p(Z)≡Z coefficientwise modulo ℓ^vℓ(p−1): the linear coefficient is p and the coefficient of degree k≥2 is, up to sign, ℓ^(a(k−1)) binomial(p,k). The identity k(k−1)binomial(p,k)=p(p−1)binomial(p−2,k−2), and vℓ(k(k−1))≤k−1, suffice. Thus H(T_p)−H(Z) gains vℓ(p−1) for every integral polynomial H. If F(ε+ℓ^a Z)=C+ℓ^b H(Z) with ℓ∤C, adjoining p by F(X^p)=G(X)F(X) gives G(ε+ℓ^a Z)≡1 coefficientwise modulo ℓ^(b+vℓ(p−1)). In the coefficientwise product F(G−1), division by F is permitted as a formal series because its constant term is a unit modulo this prime power.

At ε=1 start with F=1+X, C=2, b=a. At ε=−1 first choose an index prime p₀≠ℓ. The first normalized polynomial (1+X^p₀)/(1+X) is p₀ plus terms with coefficients, up to sign, ℓ^(ak)binomial(p₀,k+1) for k≥1. These are all divisible by ℓ^(a+vℓ(p₀−1)), using k(k+1)binomial(p₀,k+1)=p₀(p₀−1)binomial(p₀−2,k−1) and vℓ(k(k+1))≤k−1. Its constant p₀ is a unit. Every remaining prime now gives the stated gain. Finally take ε=±1 matching 2^t modulo 3.

## The three shallow scales

For t=1,2,3, use Y≡1 modulo 3^13,5,7. At t=1,3 use the established modulo 17 as well. For binary precision B, the plus Möbius formula gives Y modulo 2^B from the parity of ω(M) and the membership of primes p<B/t only. Indeed a factor 1+2^(td) for d|M drops out once td≥B. Each lower factor is a unit, and its exponent is (−1)^(ω(M)−ω(d)). An independent low-bit calculation instead starts from 1+X and iterates exact prime-index quotients.

The [finite table and standalone verifier](many-index-primes-replay.zip) split the two parities and consider membership of successive small primes only while a signature remains unresolved. At each leaf an explicit path of ordinary shifts reaches a proper multiple of 5, 7 or 17. The independently verified counts are:

| t | Terminal signatures | Greatest path depth | Greatest ternary cost | Greatest binary precision |
|---|---:|---:|---:|---:|
| 1 | 25 | 12 | 12 | 37 |
| 2 | 4 | 4 | 1 | 10 |
| 3 | 4 | 5 | 2 | 15 |

All large inputs belong to the displayed affine progressions because Y exceeds their common modulus plus their first representative. For u=2, Φ_(2M)(2)>2^φ(2M)/4 by its usual Möbius product; for u≥4 use Φ_(2M)(u)>(u−1)^φ(2M). At least five distinct odd index primes give φ(2M)≥2·4·6·10·12. The largest modulus is below 2^68. All 33 exact-affine obstructions are kernel checked in the [Lean archive](high-index-prime-count.zip). Each positive and negative membership choice is included in the separate integer replay.

## Higher scales and the sum

If t≥4 and ω(M) is even, use Y=1+2^t z with z≡1 modulo 2^(2t), Y≡1 modulo 9 and modulo 5. Then 45|z, z>225, and the checked [aligned dyadic descent](MixedPrimeGrid.md) rules out one leaf. If ω(M) is odd and t is even, apply the [full even-scale theorem](DoubleDivisorAsymptotic.md). For odd t≥5 and odd ω(M), 3|φ(M), so the complementary cofactor B in that theorem is prime to 3 and provides the second ordinary factor.

For each d|A choose M=rad(d) and t=2^v₂(a)d/M. Any d containing twelve or more of the g designated primes qualifies. Additivity with multiplicity now gives the bound: in a uniformly sampled divisor d, each such prime of exponent α is present independently with probability α/(α+1)≥1/2. The probability of at most eleven is bounded by the displayed binomial tail. The parent Erdős finiteness assertion remains open.
