# Growing consecutive output windows on polynomial families

Write B(n)=binom(2n,n), W_r(n)=n(n−1)…(n−r+1). For a fixed nonconstant positive-leading P∈ℤ[t] of degree d take parameters Y≤t<2Y and n=P(t); put X=lc(P)Y^d. For fixed z∈ℝ let

    r=floor((log₂ X + z√log₂ X)/2),
    b=(log r−log log r+g(r))/log 2,    g(r)→+∞, g(r)=o(log r).

The relative proportion for which **W_r(n) pays its full demand in B(n) at every prime p≤X^(1/b)** tends to 1−Φ(z). This includes every fixed parameter progression on which P has integral coefficients in the progression coordinate. If r=floor((1−η)log₂ X/2) with fixed 0<η<1, the relative proportion tends to 1 with the same definition of b. Thus the prime cutoff uses the full polynomial output size in the exponent, including primes whose output has many more digits than a uniform parameter block.

On the [three five-row quartics](../growing-five/README.md) fix any incoming input and its corresponding parameter progression. All previously obtained five complete positions and the previous nineteen-row cutoff retain their proportions when simultaneously testing **all r consecutive positions** through X^(1/b), for subcritical r. For K=20 this includes the full sites {0,3,6,10,15} and all nineteen through n^.19 on more than 1.666% of the original parameter class. Even at z=−3, the joint lower proportion for all these tests exceeds 1.52% by subtraction of Φ(−3)<.00136. The remaining primes on the unrestricted rows are open.

Andrews #404712 proved the uniform-interval version of this Gaussian binary transition with the indicated growing cutoff on **ordinary** endpoints (P linear); #404750 gives its one-prime transition mean. His #381052/#380873/#381294 obtain logarithmic widths from a Pell index and explicitly separate its singular critical values. The project’s earlier fixed-degree extra-digit estimates include #363896 and #412177. We use the polynomial digital central limit theorem of Bassily–Kátai at every fixed base. [Andrews' desk notes](https://lefttosolve.com/p/Erdos396.erdos_396) · [Bassily–Kátai, Acta Math. Hungar. 68 (1995), 353–361](https://real-j.mtak.hu/7467/) · [Drmota–Mauduit–Rivat, Theorem B](https://www.dmg.tuwien.ac.at/drmota/dmr4.pdf)

## Uniform arbitrary input progressions

Fix 0<ν≤1 and 0<η<1. There is ε>0 so that, in **every** interval of length H≥Y^ν within [Y,2Y] and every class modulo A≤Y^ε, a relative fraction 1−o(1) passes the true r-window at all p≤Z^(d/b), where

    Z=Y^(ν−ε),       r=floor((1−η)ν log₂ Y/2).

The convergence is uniform in the class and interval. The width here is in terms of the free parameter size. In particular the earlier uniform polynomial-size propagation from *every* input, with its specified incoming prime powers, five complete positions and fixed nineteen-row cutoff, can add this logarithmically growing width without reducing its strict lower parameter proportions. For any prescribed ν sufficiently close to one the earlier power-short intervals fit; shrink the permitted input-stride exponent to the minimum of the two bounds. The fixed-polynomial binary Gaussian statement above uses a fixed source before passing to the limit.

## Demands at small and prescribed primes

Write T=log Y. For any prime p,

    v_p(W_r(n)) ≤ r/(p−1) + floor(log_p r) + max_{0≤j<r} v_p(n−j).

Sum the counts of multiples of p^k: each level with p^k≤r costs at most r/p^k+1, and beyond them a hit can belong to only one fixed row through all higher levels. The analogous lower bound v_p(W_r(n))≥v_p(r!) follows from the binomial identity.

Fix a small c>0. Uniformly over all classes A≤Y^ε and over all p≤Z^(d/b), the logarithmically weighted maximum on the right is ≤cT outside o(1) of the parameters, provided ε is sufficiently small in terms of c,d,ν. Indeed the first power p^j exceeding Y^c divides a specific P(t)−i in at most d residue discs of modulus ≥(Y^c/|lc(P)|)^(1/d), by factoring over the algebraic closure of ℚ_p. Conditioning on the class increases the density bound by at most O(A), and interval rounding adds O_d(A/H). Sum over r·Y^o(1) choices. The leading coefficient is independent of i. The same argument bounds v_p(P'(t))log p≤cT at all these primes outside o(1), with constant derivative treated directly. [Root-disc and polynomial digit proof](../prime-input-windows/Polynomial.md)

For any fixed small κ>0, and sufficiently small c,ε in terms of κ,ν, each p≤Z^(d/b) has a conditional block of at least (ν−κ)T/log p independent uniform digits of P(t), apart from the derivative exception and a total variation error O(Y^(−ε)). To see this fix J=floor((ν−2ε)T/log p); the class distribution of t mod p^J is uniform in its fixed p-power fiber up to O(Ap^J/H). Fix t mod p^s inside that fiber, with s≥v_p(A), s>v_p(P'(t)) and s≤(2c+2ε)T/log p+O(1), first discarding the derivative exception by the previous root bound. Writing t=t₀+p^s u, the map [P(t)−P(t₀)]/p^(s+e) with e=v_p(P'(t₀)) is unit-linear in u modulo p and bijective modulo each p^k. This supplies J−s uniform digits starting at position s+e. Floors cost o(T/log p) throughout the range.

A uniform block of j base-p digits supplies ≥(1/2−κ)j carries outside probability O(exp(−c_κ j)), uniformly in the prime. For p=2 count ones. For odd p let U be uniform mod p^j. Both s_p(U)/(p−1) and s_p(2U mod p^j)/(p−1) are sums of j independent digits in [0,1] with mean j/2. The digit-sum identity for doubling, subtracting the top carry divided by p−1, and Hoeffding's inequality give the claim by a union bound. Any incoming carry at the start of the block can only increase its supply.

Apply this bound at p≤r^C (any fixed C) and at every p|A up to the tested cutoff. In the first group T/log p≫T/log T absorbs every fixed power of T. In the second group use Σ_{p|A}log p≤εT and that x exp(−c'x) decreases for x≥T/log(Z^(d/b))≫log T. Thus its sum of e^(−c'T/log p) is O_κ(log T·exp(−c''log T))=o(1). The uniform-class demand bound now passes all such primes by taking κ,c,ε small in terms of η,ν, since log p/(p−1)≤log 2. The O(log r) rounding is o(T).

For a fixed P on full dyads the larger binary-transition width needs the full digit count at finitely many small primes. For fixed p, the maximum over the r shifts has weighted size O_P(log r) by the same root-disc estimate and a sufficiently large multiple of log r. Thus v_p(W_r(n))=r/(p−1)+O_P(log r), using Legendre’s formula below. Bassily–Kátai’s digital central limit theorem on P(t) and on 2P(t) gives s_p(P(t)), s_p(2P(t))=(p−1)log_p X/2+O_P(√log X). Subtract the two initial partial-sum asymptotics to obtain the dyadic statement, since replacing Y by 2Y changes the centering by O(1). Hence each fixed odd p passes with probability 1−o(1), by log p/(p−1)<log 2. At p=2 the exact supply s₂(P(t)) has normal limit with mean (log₂ X)/2 and standard deviation √log₂ X/2, which gives the asserted 1−Φ(z). For the rest of p≤r^C use the uniform block above, starting at a sufficiently large fixed prime in terms of d so that r log p/(p−1) is below its available supply by a fixed multiple of T.

## Primes above r^C

Fix C sufficiently large in terms of P. The nonzero discriminants of P−j at integers 0≤j<r have size O_P((1+r)^{O_d(1)}). The integer critical values at which this polynomial has repeated factors form a fixed finite set. At those values factor the polynomial once, removing the fixed contents, discriminants and pairwise resultants of its squarefree factors. Consequently every prime p>r^C under consideration is simple at all the other rows. It hits at most one row. Outside o(1) of the parameters all distinct irreducible components of any active P−j have valuation at most one at p>r^C, p∤A: Hensel gives at most d lifts modulo p² at every regular component, costing O_P(r Σ_{p>r^C}p^(−2)+r Z^(d/b) A/H). Thus the demand is one in ordinary rows and at most d in the fixed number of repeated-factor rows.

First consider p≤Z^(1/(K log r)), choosing fixed K>3/log 2. Write t=t₀+pu at a root modulo p; the additional class mod A is independent at this prime. With J=floor(log Z/log p), the count of each class modulo p^J, relative to the sample, is at most 2/p^J up to a fixed absolute harmless constant. For a simple root the upper J−1 digits of P above the fixed unit digit are uniform across complete lifts. At a repeated-factor row, after excluding p² in its primitive active component, the derivative valuation is e−1 when the factor has multiplicity e, by the product rule. Freeze t modulo p^(d+1) and use the unit-polynomial argument above. This leaves ≥J−d−1 uniform digits. Inadequate supply costs O_P(J^{d−1}2^(−J)/p) per root; for simple roots the polynomial factor is unnecessary. The harmless factor (1+1/p)^J is bounded since p>r^C and r is comparable to T. Summing the bound on the reciprocal bands J≥K log r, with the elementary mass O(1/J+J/log Z), makes all these failures o(1). For the finitely many repeated-factor rows the polynomial dependence on J is harmless.

For Z^(1/(K log r))<p≤Z^(d/b), recover the extra digit levels of P above the free parameter scale. Let j₁=floor(d log Z/log p)−3, and use all cuts {P(t)/p^j}≥1/2 at d+1≤j≤j₁. There are j₁−d cuts, of order log r throughout this range. On each root and parameter class, t=t₀+pAu with u in a consecutive interval of length U≫Z/p. A nonzero Fourier vector (h_j) with |h_j|≤(log r)^4 has last active index j₀. The leading coefficient of its degree-d polynomial phase in u has exact reduced denominator q=p^(j₀−d); the numerator contains the unit lc(P) A^d h_{j₀} mod p. Thus p≤q and q/U^d≪1/p³.

Here is a logarithmically uniform version of Weyl’s bound sufficient in this slowly changing range. For fixed d≥2 and rational leading coefficient with reduced denominator q coprime to d!, normalized Weyl differencing d−1 times bounds the 2^(d−1)-th power by

    O_d(1/U + (Q U)⁻¹ Σ_{m≤Q} τ_{d−1}(m) min(U,1/(2||a m/q||))),    Q≈U^(d−1),

with a a unit modulo q, and the minimum equal to U at an integer. The zero increments were included in 1/U. By Cauchy–Schwarz, Σ_{m≤Q}τ_{d−1}(m)²≪Q(1+log Q)^{O_d(1)} (coefficientwise τ_k²≤τ_{k²}). The other squared sum is ≪(1+Q/q)(U²+qU) by complete residue blocks. The normalized exponential sum is consequently at most

    (1+log U)^{O_d(1)} (1/q+1/U+1/Q+q/U^d)^(1/2^d).

For d=1 the geometric sum bound O(q/U) suffices since q/U≪p^(−3). All these errors are O_P(exp(−cT/log T)) in the active p range. The estimates are unchanged by shifting the start of the u interval.

Use nonnegative Selberg upper polynomials for the lower half-circle, of degree floor((log r)^4), integral 1/2+O((log r)^(−4)) and Fourier coefficient sum O(log log r). Majorizing the intersection of all lower halves multiplies the Fourier norm by at most exp(O_P(log r·log log log r)), absorbed by the error above. For fewer than e carries, sum over at most O_d(j₁^{e−1}) possible omitted positions. Thus for each simple root the relative failure cost is O_P(2^(−floor(d log Z/log p))/p), and the finite repeated-factor rows can cost an additional O_d((log r)^{d−1}). Root-count rounding is negligible since Z/p grows superpolynomially in T. The Selberg polynomials simply test the Kummer half-intervals; no independence assumption between different primes enters.

Finally the reciprocal mass of primes in a shell j=floor(d log Z/log p) is O(1/j+j/log Z) by Mertens. The simple-row total over j≥floor(b) is O_P(r 2^(−b)(1/b+b/log Z))=o(1). The finite repeated-factor rows cost O_P(2^(−b)b^{d−2}+2^(−b)b^d/log Z), again o(1). On fixed full dyads use Z=Y (or the fixed progression after substitution); the fixed leading factor in X changes no bound, and can be included at the upper edge. This proves the assertions for all odd primes and the uniform subcritical result. [Finite checks](check.py)

At bounded g the [joint Poisson and binary transition](Poisson.md) on each fixed polynomial source has passing fraction (1−Φ(z))exp(−λ_Y)+o(1), with the fractional-shell parameter given there.
