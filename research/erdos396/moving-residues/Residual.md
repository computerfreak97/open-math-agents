# At most two large-prime candidates on every one of the nineteen rows

Write W(n)=n(n−1)⋯(n−18) and B(n)=binom(2n,n). In any class modulo D=X^o(1) and any interval of length X^(1−o(1)) in [X,2X], a relative fraction greater than **.0000483** has both properties:

* All primes through n^.319 pay their entire W(n) valuation.
* Removing those prime powers from each row leaves 1, a prime, or a product of **two distinct primes**.

All remaining candidates in different rows are distinct. Thus complete width-19 payment on this population reduces to at most 38 tests. For a candidate q it suffices to check the half-cut at q² or q³, since the unit digit is the row index and q⁴>2n. No affirmative result for all these comparisons is claimed. As in the [moving-residue source theorem](README.md), each strict bound holds for some fixed η>0 when D≤X^η and the interval has length ≥X^(1−η). This includes polynomial-size extensions with all old valuations preserved and the prior window power paid together with the new tested part.

A second population, of relative fraction **>.00002194**, pays all nineteen through the larger cutoff n^.31932, and each individual row's actual missing factor (n−i)/gcd(n−i,B(n)) has at most two distinct prime factors. In this statement a completely paid third large factor can occur. At cutoff .3192 we get relative fraction >.0002101 and at least two of any three factors above n^.319 are already paid; at .3193 the two-prime repair holds on >.00009451. The unrestricted .31932-cutoff lower fraction is >.00005835.

For a fixed original class one can also require every row to have at most two prime factors above **n^.3155** while all nineteen pay through n^.319; the lower fraction is >.0000601. At n^.318 for the factor-count threshold the lower fraction exceeds .0004873. This last improvement uses the fixed-class peeled Kátai theorem of parton69. It does not require a product law for terminal prime factors at three different rows. [Parton69, peeled Kátai theorem](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/near-windows/PeeledKatai.md) · [Fixed-class and fixed-shift use](../affine-colored/SharedTags.md)

## Reevaluating the existing integer minorant

Use the same polynomial coefficients and integer-vector certificate as in the [.319 calculation](../prime-power-marks/README.md), with the lower edge .06 and the next four edges increased to .159984, .19998, .239976, .279972. Use one of the displayed final cutoffs for the top edge. Since none of the lower bin endpoints has decreased, every histogram satisfying the new weighted cap 19.02 also satisfies the original cap, so the old pointwise inequality needs no new vector enumeration. The maximum upper moment cost is at most .9999. The [moving-residue simplex argument](README.md) evaluates these moments for D=X^o(1), H=X^(1−o(1)) at the full exponent height. Below the first bin use the usual one-prime hazard and vanishing tail. The directed lower estimates at .319, .3192, .3193, .31932 are respectively .00122017983965, .00049384841992, .00013091828709 and .00005835096587. These fractions alone impose no factor-count cap.

For s near .319, a single row has at most three prime factors above X^s for large X, since 4s>1. Repetition above X^s costs o(1) uniformly on the moving class by the square-divisor bound. The [single-row marked prime-factor law](Complete.md) gives for the three-distinct-factor event the exact limiting simplex mass

    (1/6) ∫_{x,y,z>s, x+y+z<1} dx dy dz/(xyz).

The Kummer marks on these three factors, conditional on their sizes, are independent with failure probabilities f(x),f(y),f(z). Here the only probabilities are 1/4 below exponent 1/3 and 1/2 above. This is independence of three prime factors of **one and the same row**. Its proof uses the full one-row mass obtained by size-biased exhaustion, including the top boundary for changing classes.

At s=.319, summing these masses over the nineteen sites gives at most .001171786797 for any triple, .000816351309 for a triple with at least one failure, .000283658898 for at least two, and .000036396899 for three failures. Subtraction from the corresponding cutoff fractions proves the moving-class assertions. Changing from X^s to n^s or from X^c to n^c only adds a vanishing exponent strip. For a remaining simple prime q, the two tests are precisely 2(n mod q²)≥q² and 2(n mod q³)≥q³. This uses Kummer’s carry identity; the arithmetic cut itself is classical.

## A fixed-class conditional saving

For a specified row carrying an unmarked triple, let Z count simple failures through X^(1/4) on the other eighteen rows. Use the arbitrary bounded first-site profile in the cited peeled Kátai input, with no marked cuts on the triple's site. The other side needs one or two marked bases, possibly at distinct fixed shifts. Their total exponent costs at most 1/2, as required after doubling. Trim boundaries first and omit exponents below a positive ε; for an upper bound on zero failures it suffices to use the truncated count, and then lower ε to zero. The exact mixed first and second binomial moments tend to the unmarked triple mass multiplied by M and M²/2 respectively, M=18T(1/4). This is the multi-offset application previously used with an arbitrary smooth profile. The triple is likewise a bounded test of the ranked prime sizes; mesh approximation has no boundary mass by the one-site distribution. Consequently on the event of full .319-cutoff payment, each triple costs at most its raw mass times 1−M+M²/2. This conditional factor is less than .510. The fixed-class margins follow after summing over nineteen sites.

## Finite integrals

For m specified coordinates above t=1/3 and the other coordinates simply above s, write a_i=t or s accordingly. Put R=1−Σa_i. Translating the three-variable simplex to the origin, expand ∏(1+u_i/a_i)^(−1) by total degree. Its homogeneous magnitudes decrease pointwise by a factor at most R/min a_i<1. The outward error is bounded by the next alternating term. At degree k the absolute integrated term, including the unordered factor, is

    R^(k+3) / [6 (k+3)! ∏a_i] · Σ_{i+j+l=k} i! j! l! / (a₁^i a₂^j a₃^l).

Use the adjacent partial sums through degrees 11 and 12. Binomial inclusion–exclusion enforces exactly which of the three coordinates exceed t. The independent Bernoulli probabilities then give the four triple costs. The code uses exact rational arithmetic in these integrals and in the original logarithmic band minorant. The prime laws and distribution estimates are written arguments. [Exact arithmetic](check_residual.py) · [Numerical enclosures](residual.log)
