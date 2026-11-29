# The one-base transition and the sharp alignment cost of a periodic block

Fix a prime p. Let C(u)=v_p(binomial(2u,u)) and V(u)=v_p(W(u)), with W(u) the width-w descending product. The centered radius tests bV(u)≤C(u) throughout [m−R,m+R]. The width w and the power b are fixed.

## The Gaussian limit at the critical exponent

Choose m uniformly from the integers 0≤m<p^r. Centers whose test touches u<w can be declared failures. For any fixed real s put γ₀=1/(2b+1), h=⌊γ₀r+s√r⌋. Then

    Pr(the radius p^h passes at p) → Φ(−(b+1/2)s / (σ_p√(1−γ₀))),

where Φ is the standard normal distribution function, σ₂²=1/4, and σ_p²=(p+1)/(4(p−1)) for odd p. In particular the limiting passing fraction at h=⌊γ₀r⌋ is 1/2. The same limit holds for the one-sided interval ending at m.

For the upper bound use u=p^h⌊m/p^h⌋. Its supply equals C(⌊m/p^h⌋) and its demand is at least bh, except at negligible small endpoints. For the lower bound put d=⌈3log_p r⌉ and q=⌊m/p^(h+d)⌋. Except on O((p^h+w)/p^(h+d)) of the sample, all rows at all tested u lie strictly between the same consecutive multiples of p^(h+d). In particular every demand is at most b(h+d+v_p((w−1)!)), by the maximal-factor bound in the [interval theorem](README.md). Doubling the low digits can only increase the carry count among the high digits, so the supply at every u is at least C(q). Both high words are uniform full-block variables, with r−h and r−h−d digits respectively. The O(log r) difference in thresholds and digit lengths vanishes after division by √r.

For completeness, C on an unrestricted word of t binary digits is Bin(t,1/2). At odd p the carries generated from independent digits form a two-state Markov chain, initially zero. With a=(p+1)/(2p), the probability of retaining the current carry state is a in both states. Put g=1−a. The generating matrix for the total of the new carry states is

    [[a, g exp(z)], [g, a exp(z)]].

At z=0 its simple dominant eigenvalue is 1 and the second eigenvalue is 1/p. The characteristic polynomial is λ²−a(1+exp(z))λ+(1/p)exp(z). Implicit differentiation gives (log λ)'(0)=1/2 and (log λ)''(0)=a/(4g)=(p+1)/(4(p−1)). The coefficient of the dominant eigenvalue in the moment generating function is analytic and equal to 1 at zero. Substitution z=it'/√t in the two eigenvalue expansion proves the centered normal limit with variance σ_p². Applying this limit to the upper and lower probabilities proves the formula. These marginal limits do not assume a multibase joint normal law.

## The least exponent aligning an interval before every multiple

Let H≥1 and require every 1≤j≤H to satisfy bV(N−j)≤C(N−j) for **every positive multiple** N of p^K. In the range p^K>2(H+w), this holds if and only if

    K ≥ max_{1≤j≤H} [b v_p(j(j+1)…(j+w−1)) + C(j−1) + v_p(2j−1)].

Indeed the demand equals that of the indicated rising product throughout the class. At level d≤K, the residue of N−j is the digitwise complement of the residue of j−1. The two doubling indicators add to one except when p^d divides 2j−1, in which case both are zero. Since 2j−1<p^K, the number of guaranteed carries is exactly K−C(j−1)−v_p(2j−1). Positive multiples can contribute extra upper carries. The smallest multiple N=p^K contributes none above K and attains the bound, proving necessity. This complements the general low/high split of ashebson #262750 and the periodic finite-cutoff construction of csjune #373643. [Erdős 396 discussion](https://lefttosolve.com/p/Erdos396.erdos_396)

The last two terms together are ≤log_p(2H) because their charged levels are disjoint. The first is ≤b(log_p(H+w)+v_p((w−1)!)). Conversely, take j=p^a≤H<p^(a+1) once p^a>w. Its first term is b(a+v_p((w−1)!)) and C(j−1)=a. The least exponent K in the specified range is therefore (b+1)log_p H+O_{w,b,p}(1). For any nonempty fixed prime set S, taking M=∏ p^K over its individually least exponents in this range yields periodic intervals of length H before every positive multiple of M, with M comparable to H^((b+1)|S|). One prime attains the absolute optimal power 1/(b+1): any interval below X containing a multiple u of p^a where p^((b+1)a)>2X fails, since u/p^a has fewer than ba available carry levels. Such multiples have spacing O_p(X^(1/(b+1))). This is an extremal interval statement, in addition to the typical exponent 1/(2b+1).
