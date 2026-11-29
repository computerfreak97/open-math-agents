# How long can every central binomial coefficient share a prescribed divisor?

For a fixed positive integer D let G(D) be the limsup of (y−x+1)/y over integer intervals [x,y] with x≥1, y→∞, such that D divides B(u)=binom(2u,u) for every x≤u≤y. This tests the same inherited divisor throughout a macroscopic interval. The [changing-product interval](README.md) has a different, power-length transition.

For every nontrivial odd D,

    G(D) = min_{p^e || D} 1/(p^(e−1)+1).

The formula also holds if the exponent of 2 is exactly one after simply omitting 2, since every positive central binomial coefficient is even. Thus G(D)=1/2 for every fixed odd squarefree D>1, independently of its number of primes. For e≥2, G(2^e)=2^(1−e). The degenerate G(1)=G(2)=1.

For general mixed D write U for the minimum of the local sharp fractions, omitting 2 if its exponent is one. Then U/2≤G(D)≤U. More precisely there are arbitrarily large blocks of relative length approaching at least

    min(2^(1−e₂), min_{odd p^e || D} (1/2)p^(1−e)),

where the binary bound is omitted at e₂≤1. This gives equality with the local upper bound if its binary member is no larger than all the displayed odd lower fractions. With just one odd prime, G(D)=U also for e₂≥2, by the irrationality of log₂p. The mixed general estimate requires no rational independence conjecture for reciprocals of logarithms.

## A mesh of deficient values

Fix odd p and write s=p^(e−1). For any sufficiently large right endpoint y choose an integer a≥0 with s/2≤y/p^a<ps/2. Consider the grid at integral and half-integral values v in [s/2,ps/2]. For integral v=u use the integer u p^a; for half-integers v=u+1/2 use u p^a+(p^a−1)/2. All of these have fewer than e carries, since u≤(p^e−1)/2 entails 2u<p^e and the appended low word is either all zeros or all median digits, with zero incoming carry into u. Consecutive positive half mesh values v and v+1/2 in this range have v/(v+1/2)≥s/(s+1). There is thus a deficient integer in [s y/(s+1)−1,y]. No larger limiting fraction than 1/(s+1) is possible.

Below 2^a the binary valuation is the digit sum. For e≥2 put v₀=2^(e−1)−1 and choose t such that v₀≤y/2^t<2v₀. The mesh u·2^t for integer v₀≤u≤2v₀ consists of deficient endpoints, since u<2^e−1. Consecutive positive mesh values have ratio ≥v₀/(v₀+1). This gives the sharp binary upper bound. It is attained immediately below 2^k: every integer strictly between (1−2^(1−e))2^k and 2^k has at least e ones for k≥e.

## Simultaneous long intervals

For odd p, every integer strictly between p^k/2 and (1+p^(1−e))p^k/2 carries at the e levels k−e+1,…,k. At each such level division of the lower endpoint by p^j gives a half-integer and the positive displacement is less than 1/2 of that level. The relative length, measured against the upper endpoint, approaches 1/(s+1).

For any finite set of prime bases there are arbitrarily large real T for which log_p T is simultaneously within a prescribed tolerance of an integer for every listed p. Indeed the integer orbit t↦(t/log p mod 1)_p lies in a compact torus, and has relatively dense returns to every neighborhood of zero in its orbit closure. A finite neighborhood cover by translates of the orbit proves bounded gaps between returns. Taking T=exp(t) places powers p^k within relative error as small as desired of T. Consequently the simultaneous odd intervals just constructed have asymptotic lower fraction min 1/(s+1) by taking their intersection, then letting the approximation tolerance decrease. For each strictly smaller fraction the eligible log scales have bounded gaps.

For the mixed lower bound put all primes near T in this same way. Every integer between (1−p^(1−e)/2)p^k and p^k has e guaranteed low-side carries just below the power, at the same e levels. Use the better binary interval proved above. Their intersections give the advertised mixed lower bound. If only one odd prime occurs, take the odd interval just above a power divided by two and the binary interval just below a binary power, matching their **upper** endpoints instead. The rotation k log₂ p mod 1 is dense because no positive power of p is a power of 2. Thus their relative upper endpoints can be matched arbitrarily accurately, proving equality with U in that case also.

Apply this to a fixed inherited D=W(n)^b. The four-row construction produces its outputs in every sufficiently large power-short interval. For any fraction strictly below the relevant lower bound, choose a common-divisor block with small positive relative room and take its middle portion as the target intervals for those outputs. Each of the six families has positive lower parameter density for fixed n of four-row centers lying in such blocks, with a positive constant depending on D and the room retained: a good log-scale occurs within bounded distance below every sufficiently large log scale, and a fixed relative portion of its middle is available for the four-row theorem. These outputs can therefore carry the same entire inherited power in every central binomial on an interval whose length is proportional to their size. The proportion constant and first occurrence here may depend on n. For varying n with an unbounded binary valuation the mesh upper bound forbids a uniform positive relative length, at any output height. The earlier polynomial-size theorem with arbitrary fixed power radius below one has uniform constants instead. [Four-row uniform seed transfer](../growing-four/README.md) · [Uniform power-radius result](../uniform-input/CommonInterval.md)
