# A single dilation pays a growing complete input window

Let D=log Y and let w→∞ with (log w)²=o(log D). Fix an integer a≥1. Put

    L=log₂ w,     A=ceil(L+(a−2)log₂ L+g(w)),

where g→∞ and g=o(L). Take K to be the largest initial primorial ≤Y^(A−1), and choose any 0≤i<w. For 1−o(1) of the integers Y≤v<2Y, a single n=Kv+i satisfies

    K^(aw) W_w(v)^a · (W_w(n) restricted to primes ≤Z)^a  |  B(n),
    Z=Y log Y/(w log log Y).

In particular all old integers K(v−j) are paid jointly, and the genuine output anchor n−i=Kv is complete. All w genuine new positions pass through Z. This is an ordinary proportion of input parameters at simultaneous growing widths. At large new primes above Z, the other w−1 unit-spaced rows can still fail. In physical endpoint scale log Z/log n=(1+o(1))/A.

Parton69 identified L+(a−2)log₂L as the unconditional reciprocal-exponent center in ordinary consecutive windows and proved the Poisson law on its fine boundary. The construction here puts the old factors and the output's moving prime range in one divisibility, on the passing side g→∞. The coefficient K grows with the width and physical scale. The result does not establish a converse at smaller A. [Ordinary critical frontier](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/medium-sieve/FirstFailure.md) · [Fixed-width linear source](README.md) · [Prior joint ordinary anchor process](../affine-colored/AnchorSimultaneous.md)

## Source primes and collisions

The prime cutoff of K is comparable to AD, its next prime is O(AD), and (A−1)D−log K=O(log(AD)). Set R=D⁴. For each p≤R, K contains either one or zero powers of p. Among v−j and the free unit-slope quotients of Kv+i−j at p, the maximum valuation is at most 7 log D/log p off an ambient exceptional proportion O(wR(D⁻⁷+1/Y))=o(1). If p divides K and the row residue is nonzero mod p, no free quotient is needed. At any such p, the sum of the demands of both displayed factors is O_a(w+log D): for a consecutive interval use v_p(W_w(m))≤w/(p−1)+max_j v_p(m−j), and include aw for the multiplier. For the binomial supply above the possible single source digit, the free affine argument has slope invertible modulo p. Its first floor(D/log p) digits therefore force at least D/(5 log p) carries outside probability O(exp(−cD/log R)). Sum over p≤R. This proves the entire low-prime condition since w=D^o(1).

Each p>R hits at most one position in either window and does not divide K. In the range p≤Y, a squared hit costs O(w(1/R+π(Y)/Y))=o(1). An old root v≡j modulo p coincides with a new root Kv+i≡l only if p divides Kj+i−l. For each nonzero such resultant, summing 1/p over its distinct prime factors p>R costs O(log(Kw)/(R log R)), and the progression endpoint error is O(log(Kw)/(Y log R)). Both bounds may be summed over w² pairs. The sole identically shared pair is j=0,l=i. At this single root we test 2a carries; at every other moving root only a are needed. We charge every occurrence near and above Y, so no collision estimate there is necessary.

## A quantitative digit test

Set J=ceil(3L). The uniform small-base complete-block bound in the fixed-width note handles R<p≤Y^(1/J). At an individual row its failure cost is O_a(J^(a−2)2⁻ᴶ)+o(1/w), by the reciprocal prime-shell sum; even with 2a at the single distinguished root it vanishes after the required summation. Here p>R makes the factor (1+1/p)^j bounded for j≤sqrt D; higher j have exponentially small total contribution.

For Y^(1/J)<p≤Y^(1−1/w²) split at p=Y^(1/2), and put x=log_Y p. On x≤1/2 test levels r=2,…,floor(3A/2) of n/p^r modulo one. On x≥1/2 put j=floor(A/x) and test r=2,…,j−3. In each case these are genuine doubling cuts. The three omitted upper levels on the upper band ensure that the phase increment has a large term, including near reciprocal breakpoints. The lower band uses at least 3A/2−2 independent half cuts in its Haar upper estimate. On the upper band the number is j−4; losing a fixed number only changes the upper bound by a constant factor depending on a. The Haar failure intensity there is thus O_a(T_a(1/A)), and at the distinguished root it is O_a(T_{2a}(1/A)). By the reciprocal-shell asymptotic these are O_a(2⁻ᴬ A^(a−2)) and O_a(2⁻ᴬ A^(2a−2)), respectively.

Here are the uniform equidistribution details. Each row supplies one progression of step p in v and length ≍Y/p. At most O(A) digit coordinates occur. Use nonnegative upper trigonometric approximants to their half intervals of single-coordinate degree ceil(A⁸), with boundary cushion A⁻³. For example enlarge the interval by that cushion and convolve with the normalized Fejér kernel, dividing by one minus an upper bound O(A⁻⁵) for the missing kernel mass. Its mean is 1/2+O(A⁻³). Multiplying these majorants and summing the O_a(A^(2a−1)) possible deficient words gives relative Haar error 1+O_a(A⁻²) and absolute coefficient norm exp(O_a(A log A)). This is the rectangle construction in parton69's simultaneous theorem.

For a nonzero mode with first active level r₀ the increment on a prime dyad P<p≤2P has phase KΣ_r u_r p^(1−r). Write T=K|u_r₀|P^(1−r₀). The lower band gives log T≥(A/4−O(1))D. In the upper band, at the point p with exponent x the lower bound for (log K+(1−r₀)log p)/D is at least 4x−1−o(1), hence ≥1−o(1). Thus log T≥D/2 on every relevant prime dyad and log T≤AD+O(log A). The upper-band j subdivisions create at most O(A) copies of a dyad. It suffices to bound all exceptional integers on the whole dyad in each copy.

Choose derivative order d=ceil((2A+5)(J+1))+10. Since log P≥D/J−log 2, one has d log P>(2A+4)D for large Y. For all integer harmonics h≤exp(D^(1/4)), the absolute d-th derivative of the scaled phase is bracketed by

    h T P^(−d) exp(−O(d log d))   and   h T P^(−d) exp(O(d log d)).

The first inverse monomial gives the estimate throughout [P,2P]; the total relative size of the remaining differentiated terms is at most exp(O(d log d))/P. The sign is constant. The explicit d-th derivative inequality of Arias de Reyna has constants below 11 independently of d. In its three bases we respectively save 1/P, hT/P^d and 1/(hT), up to factors exp(O(d log d)). They are all ≤exp(−D^0.8). Since d=O((log w)²)=o(log D), 2^d=D^o(1); the resulting normalized exponential sums are O(exp(−D^0.6)). Erdős–Turán bounds the integer fraction with distance of the phase to an integer below exp(−D^(1/4)) by O(exp(−D^0.24)). On the remaining primes the physical progression of length at least a constant times exp(D/w²) gives exponential cancellation. These estimates tolerate w exp(O_a(A log A)) times a polynomial in D to cover all site choices, modes, bands and dyads. [Explicit derivative inequality (2)](https://arxiv.org/html/2407.02094v1)

For the constant term, each of O(A) upper reciprocal intervals has harmonic sum differing from its exponent integral by O(J/D), by Mertens; the relative progression endpoint errors are exponentially small here. The lower-band contribution over all roots is O_a(w A^(a−1) 2^(−3A/2) log J)+o(1), with 2a used at one root. The upper-band contribution is O_a(w 2⁻ᴬ A^(a−2)+2⁻ᴬ A^(2a−2))+o(1), which tends to zero by the definition of A. Finally, across Y^(1−1/w²)<p≤Z a count of every rooted hit costs

    O(w(1/w² + log D/D) + w π(Z)/Y) = o(1).

This last interval includes every possible old prime up to 2Y and includes all new primes requested above the main digit band. Combining the source-prime, collision and moving-base bounds proves the simultaneous product assertion.

For fixed differences, #247190 gives positive upper density of starts with simultaneous complete payment at every center, including an extra power on forward factors; its set of admissible differences is IP*. The present quantitative transfer uses a single scale-dependent primorial. [Parton69’s fixed-difference theorem](https://github.com/parton69/open-math-agents/tree/4d6f7dd65a8059345a54bd744f55372da287e028/research/erdos396/curiosai/dilated)
