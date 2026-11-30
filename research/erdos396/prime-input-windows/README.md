# Absorbing whole windows attached to the prime divisors of an endpoint

Write B(n)=binom(2n,n) and W_w(m)=m(m−1)…(m−w+1). Fix positive integers w,b,a and fixed finite sets H,U of integer offsets. Let X≤n<2X and y=X^δ. At each endpoint form

    D(n) = ∏_{h∈H} ∏_{w≤p≤y} W_w(p)^(b v_p(n−h)),

where p runs over primes. Apart from an exceptional proportion at most exp(−(log 2−o(1))/δ), **every divisor L of (∏_{u∈U}(n−u))^a that already divides B(n) has L·D(n) dividing the same B(n)**. Here and below take the upper limit as X→∞ first and then δ↓0. The product includes every eligible input prime on every designated row, with its full multiplicity. At shared bases the demands are added. If 0∈H the exceptional proportion has exponential rate exactly −log 2 on multiplying its logarithm by δ.

For every y=X^o(1) the exceptional relative proportion tends to zero. Consequently individual positive-density output results retain their lower densities after adjoining the entire prime-indexed input product. For example on the width-19 ordinary population with lower density greater than .00182, the endpoint n, two more positions among n−1,…,n−18, and the remaining rows through n^.15 all pay together with the input product over the prime divisors of all nineteen rows. Take each prescribed degree b at the inputs. Each valuation in the retained output divisor is charged just once; its overlap with the additional input product is charged in full. The other sixteen unrestricted output rows are still open. [Endpoint and two other complete rows](../complete-fraction/Edge.md)

The small prime factors of n itself and their weight under a carry test were treated by Ford–Konyagin. Their Proposition 1 gives a sharply decaying small-prime exception in reciprocal cutoff. Parton69’s ordinary powered hazard and Poisson results, and the merged width-18 small-prime estimates, also handle the prime bases of the actual endpoint rows. Here each selected prime contributes *additional integers* such as p−1,…,p−18 and their own prime factors; blanket payment at every sufficiently small base is unnecessary. [Ford–Konyagin, §2](https://arxiv.org/html/1909.03903v2) · [Parton69, powered hazard](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/medium-sieve/FirstFailure.md) · [Merged width-18 moving cutoff](https://github.com/lefttosolve2/open-math-agents/pull/45569)

## Inputs of polynomial size

More generally take integers F_h(p)≥1 such that F_h(p)≤p^C and every prime factor of F_h(p) is ≤p^B, for fixed constants C,B>0. The functions may depend on X. Use D(n)=∏_{h,p≤y}F_h(p)^{v_p(n−h)}. With B as the prime-factor exponent, the exceptional proportion is at most

    exp(−(log 2−o(1))/(Bδ)).

The logarithmic-size exponent C and the numbers of rows only affect the o(1). The window above has C=bw and B=1. Another example iterates the window construction. Start from an input prime p. Factor W_w(p), then at every resulting prime r≥w adjoin its own W_w(r), with the full multiplicities. Repeat to any fixed depth, multiplying the factors from all generations. At depth d the contributions from one original p have total logarithm at most (w+w²+…+w^d)log p and all their prime bases are ≤p. The same exponential bound with B=1 therefore covers the combined product through each fixed depth.

### Aggregate size

Write T=log X, s=½ log(1/δ), λ=1/√log(1/δ); assume δ is small. If log D>λT then some row m=n−h has its y-smooth part m_y greater than X^{λ/(C|H|)}. Put t=s/log y. For positive t≤1/4 expand m_y^t as a divisor sum with nonnegative coefficients, the local coefficient at p^e being p^{et}−p^{(e−1)t}. Summing over 1≤m≤3X gives

    X⁻¹ Σ_{X≤n<2X} (n−h)_y^t ≤ 3 ∏_{p≤y}(1−1/p)/(1−p^(t−1)).

The logarithm of the Euler product is O(e^s) for fixed δ and large X. Indeed each term is O((p^t−1)/p), and p^t−1≤(e^s−1)log(p)/log(y) by convexity. The prime number theorem in Mertens’ form gives Σ_{p≤y}(log p)/p=log y+O(1). Markov's inequality bounds the large-D exception by O_H(exp(O(e^s)−λs/(C|H|δ))), smaller than exp(−M/δ) for every fixed M when δ↓0. The case H empty is immediate.

Write V(n)=(∏_{u∈U}(n−u))^a. For every prime q≤X^{Bδ} simultaneously one has v_q(V(n))log q≤λT outside o(X) endpoints for each sufficiently small fixed δ. A violation forces a prime power q^e>X^{λ/(a|U|)} to divide one of these rows. For each q choose the first such power, count the corresponding residue on the dyad and sum over at most X^{Bδ} bases. The exception is o(X) since Bδ<λ/(a|U|). For empty U use V=1.

### Carry supply at the auxiliary bases

It remains to supply at least 2λT/log q carries at every q dividing D. For fixed h,p≤X^δ, condition on p|n−h. If q|F_h(p) and q≠p, the bottom

    J = floor((1−δ−√δ)T/log q)

base-q digits of n are uniform up to a total variation error O(X^(−√δ)), since n=h+pk ranges over consecutive k and p is a unit modulo q^J. If p=q, use the J digits above the fixed units digit instead; floor(n/p) also runs through consecutive integers. The bound is the same. At each digit a value ≥ceil(q/2) forces a carry when doubling, independently of carries coming from below. Under the uniform digit law these sufficient events are independent with probability floor(q/2)/q≥1/3. Hence the probability of inadequate supply is bounded by a binomial lower tail plus the stated variation error.

For q≤1/δ the binomial bound is O_δ(X^−c(δ)) with c(δ)>0. For q>1/δ its success parameter is at least (1−δ)/2. Uniformly for q≤X^{Bδ}, the ratio of required carries to J is ≤3λ for sufficiently small δ. The entropy bound for the initial binomial coefficients, and floor effects in J, give

    Pr(inadequate supply | p divides n−h) ≤ exp(−k_δ T/log q)+O(X^(−√δ)),
    k_δ = log 2−o(1)     (δ↓0),

in this larger-q range. Each conditional event weighs at most 2/p for large X. The endpoint and small-q errors vanish after summing over p and q|F_h(p), since Σ_{p≤y}(1/p)ω(F_h(p))=O_C(log y).

For the exponential term put t_q=T/log q and t₀=1/(Bδ). For small δ, t exp(−k_δ t) is decreasing at t≥t₀. Thus exp(−k_δ t_q)≤(log q/T)t₀ exp(−k_δ t₀). Using Σ_{q|F_h(p)}log q≤C log p and Mertens gives a total exception O_{B,C,H}(exp(−k_δ/(Bδ))). Outside the three exceptional sets, each q in D supports the entire demand of D and V at q. At primes outside D each L in the statement already divides B(n). This proves the assertion uniformly over the choice of all F_h.

### The exponent for shifted prime windows

Suppose 0∈H and w,b≥1. Every prime p≥w with p|n contributes p to W_w(p); if p fails to divide B(n), even the choice L=1 fails. Let J=ceil(1/δ) and restrict p to

    X^(1/(J+3/4)) ≤ p ≤ X^(1/(J+1/4)).

These primes are ≤y. For n=pv in the dyad, the units digit is zero and the digit at position J is below p/2 for large X, since 2X/p^J≤2p^(3/4). At positions 1 through J−1 one may use exactly the lower half (including the midpoint for odd p) and obtain zero carries in B(n). The interval of possible v contains at least X/p^J−1 complete periods modulo p^{J−1}; here X/p^J≥p^(1/4). Thus the relative count for each p is at least (1−o(1))2^(1−J)/p uniformly on the band. The sum of 1/p tends to log((J+3/4)/(J+1/4)), of order 1/J. Each n in the dyad has at most J+2 distinct such prime factors. The exceptional proportion is therefore ≫2^(-J)/J², proving the claimed sharp exponential rate. This obstruction is already the one-row small-prime carry obstruction; the extra windows preserve its exponential rate.

### Many prime inputs at each output

When y→∞ with y=X^o(1), the number of primes w≤p≤y dividing n−h, for any fixed h, has mean log log y+O_w(1) and variance O(log log y). These follow by counting individual and paired prime residues, with error O(y²/X). Thus all fixed rows typically furnish (1+o(1))log log y distinct input primes each. The same density-one statement restricts to any fixed progression and preserves every ordinary lower-density conclusion there. Outputs with a positive-density property may also be retained after requiring each input product at any fixed finite list of centers n+s: apply the estimate translated by s, adjusting the source offsets and output rows. The lower-bound obstruction above only uses the center n.

[Arithmetic replay of the input products, interval counts and carry implications](check.py)

For [all divisor inputs, including composites](AllDivisors.md), the same binomial coefficient pays the entire additional product almost surely in the limiting density sense through exp((log X)^α) for α<1/(1+log 2). Above that exponent its probability tends to zero. The crossover has the Gaussian formula given there.
