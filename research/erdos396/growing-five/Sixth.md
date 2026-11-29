# Concentrating the sixth-row repair on one quadratic prime

Use the [K₀=28 source family](README.md) with m=((t²−1157)²+71·28²)/(24·28²), t≡59 mod 18816. Its five complete positions are 4,5,10,15,18. Put J={3,4,5,10,15,18} and let R be the least positive integer by which B₀(m) must be multiplied to pay the product of those six rows.

For every n>18 and fixed B≥5 there are polynomial-size outputs in every sufficiently large power-short output interval, with the same exact absorption into rows 10 and 18 as before, for which either R=1 or R is **one simple prime dividing t²−1185**. For some absolute η₁>0 the following bounds hold simultaneously on that growing source class. Proportions are ordinary relative lower proportions in the power-short parameter interval.

| All 19 paid through | If present, the one missing prime lies between | Lower proportion |
|---|---|---:|
| m^(29/200) | m^(1/4+η₁) and m^0.4993 | >0.45% |
| m^(3/20) | m^(1/4+η₁) and m^0.499945 | >0.04% |
| The six tested rows through m^(1/4+η₁) alone | m^(1/4+η₁) and m^0.4964 | >1.8% |

The first two lines require the other thirteen rows through the displayed all-row cutoffs. The possible remaining prime on row 3 is above the lower bound in all three lines. No large-prime hypothesis is imposed on the input. In particular, a sufficient additional condition for the sixth row on these populations is that t²−1185 is m^(1/4+η₁)-smooth. The open higher ranges on the other thirteen rows are unaffected by this local characterization.

## The two branches at 3

At this position the two quadratic factors of 18816(m−3) are G₊=t²−1185 and G₋=t²−1129. The corresponding outer x=(t²−1157)/28 roots are +1 and −1. With x₀=83, x₀+1≡12 mod 24 and x₀−1≡10 mod 24. The −1 branch thus has zero outer second-cut residue with negative correction and every p>C T there is simple and paid. The +1 branch has second-cut residue 4/24 and no such unconditional upper carry. Both quadratics have positive nonsquare discriminant. Through C T, each costs at most the same per-quadratic upper loss Q<.087156 as the five-row calculation: its first and third divided coefficients are nonconstant modulo that quadratic. Add the [uniform transition sieve](Transition.md) to pay G₊ through T^(1+γ), for sufficiently small γ>0, at arbitrarily small fixed extra loss. Choose C>3 and include all fixed root and coefficient exceptions. At most one prime above C T can divide G₊ because |G₊|<4T²+O(1) on the parameter block. It occurs only once and divides only row 3 for large T.

Before the extra γ-strip, taking the published five-row loss together with the two Q losses leaves >.075508 unconditionally. For all nineteen up to m^(29/200), the other labels are two quadratics and twelve quartics. Each costs
S+log(8/7)/64+log((29/50)/(4/7))/32 at this cutoff. Here S is the sum in the [five-row calculation](README.md). The remaining margin exceeds .016321. At 3/20 replace 29/50 by 3/5 and the margin exceeds .001489. Each positive margin survives uniform transfer on the growing source progressions.

## Excluding primes very close to the full branch size

For fixed 0<a<0.49, a fraction at most (2 exp(γ_E)a+o(1))/(1−κ) of the sample have no prime factor of G₊ in (T^a,T^((1−κ)/2)), with κ>0 as small as desired after the intended tolerance is fixed. Choose the progression exponent ε sufficiently smaller than κ and a. Indeed every prime in that interval exceeds the stride. For a squarefree product d of such primes the count relative to the sample is ρ(d)/d+O(ρ(d) A/H), where ρ counts roots of the fixed G₊ modulo d. The dimension-one upper linear sieve has level D=T^(1−κ) and sifting bound z=√D. The level remainders have sum o(1) because ρ(d)≤2^ω(d), and H/A≥T^(1−2ε). Its Euler product on (T^a,z) is asymptotic to log(T^a)/log z by Mertens for the quadratic splitting character; the dimension bound is uniform on all the intervening subintervals. The upper sieve F(2)=exp(γ_E) gives the claimed estimate. This uses only primes larger than the stride and works uniformly even if that stride contains many small primes splitting in the quadratic field. The linear sieve and fixed-progression smooth-part argument in Greg Martin's work are the related inputs. [Martin, §5](https://arxiv.org/pdf/math/9807102) · [Earlier prescribed-four repair comparison](../repair-moments/README.md)

Outside this exceptional fraction a prime at least T^a already divides G₊, so the sole possible missing p is ≪T^(2−a). Use a=.003, .00025 and .015 in the respective table lines. With κ small the corresponding losses approach at most .010687, .000891 and .05344. A sufficiently small common γ, followed by the source-stride exponent, preserves the stated margins. Strictly decrease a when converting to powers of the endpoint m~cT⁴, as done in the table.

On a **fixed** source parameter class the existing Ngo-based normalization and Martin's full smooth-part estimate give more explicit lower cutoff exponents. For example take the first all-window cutoff, γ=.001, κ₀=.48 and a=.004. Only G₊ needs the transition strip from C T to T^(1+γ), with upper loss 2γ/κ₀; the full rough-quotient bound is 2a/(1−a). Since .016321−2γ/κ₀−2a/(1−a)>.0041, the one possible prime lies in (m^0.25024,m^0.49901) on >0.41% of that fixed class. These explicit fixed-class inequalities use 13γ+2κ₀<1 and γ+κ₀<1. [Normalized transition bound](../nested-seven/transition-sieve.md) · [Martin smooth-part calculation](../repair-moments/README.md)
