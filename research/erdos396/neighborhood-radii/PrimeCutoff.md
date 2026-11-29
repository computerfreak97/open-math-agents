# The number of prime bases controlling the critical radius

Use the [finite-set theorem](ManyBases.md), with γ=1/(2b+1), L=log X, and set K_b=2√b/(2b+1)^(3/2). For a prime cutoff Y>e let ℓ=log Y. Give every base the same testing radius

    log R = γL − K_b √L (ℓ − a log ℓ + v),

where a,v are fixed real numbers. In the limit X→∞ first, then Y→∞, the proportion passing all the bases tends to **one if a<3/4** and **zero if a>3/4**. The inner limit exists for every fixed Y, uniformly along the polynomial parameter sequences of the finite-set theorem.

In particular, at log R=γL−c√L log Y the iterated passing proportion is zero for c<K_b and one for c≥K_b. Both the critical constant and the log-log correction follow from the normal variances and the number of primes near Y.

At a=3/4 put λ=exp(−2v)/(4√π). The failure count converges in the iterated limit to Poisson(λ), and the passing proportion tends to **exp(−exp(−2v)/(4√π))**. At v=0 this is about 86.84%. These sharp constants concern the iterated limit. A simultaneous sufficient bound with explicit parameter ranges follows below.

## The limiting failure count

For fixed Y let S count the failing primes ≤Y. Write B=ℓ−a log ℓ+v in this paragraph. By the finite-set theorem all limiting indicators are independent Bernoulli variables. Their failure probabilities are the one-base Gaussian upper tails Φ̄(z_p). For odd p the exact argument is

    z_p = √2 B / √log p · √((p−1)/(p+1)),

and for p=2 the final square-root factor is one. We claim

    lim_{X→∞} E S ∼ exp(−2v) ℓ^(2a−3/2) / (4√π)          (Y→∞).

Primes p≤ℓ² contribute negligibly by the elementary Gaussian tail inequality since z_p²≫ℓ²/log ℓ. For ℓ²<p≤Y their factor (p−1)/(p+1) can be replaced by one uniformly on log p≥ℓ/2 at relative error 1+o(1) in the normal tails. The range ℓ²<p<√Y contributes negligibly by the same tail bound, with exponent at least (2−o(1))ℓ in the exponential. On √Y≤p≤Y apply Mills' ratio uniformly. With h=log(Y/p) bounded,

    Φ̄(z_p) ∼ [exp(−2v)/(2√π)] Y^(−1) ℓ^(2a−1/2) exp(−h).

The prime number theorem on fixed multiplicative subintervals gives density Y exp(−h)dh/ℓ after normalization. The integral of exp(−2h) from zero to infinity is 1/2. To justify discarding large h, B²/(ℓ−h)≥B²/ℓ+(1−o(1))h and a unit-length h band contains O(Y exp(−h)/ℓ) primes on h≤ℓ/2. This gives a summable exponential tail uniform in Y after the displayed normalization. The claimed constant follows.

The maximum of the marginal failure probabilities tends to zero and their sum has the asymptotic just proved. At finite nonzero λ the probability generating function ∏_{p≤Y}(1+Φ̄(z_p)(z−1)) tends to exp(λ(z−1)), giving Poisson(λ) and its zero-event probability exp(−λ). A vanishing mean gives success tending to one. At divergent mean the zero-event probability is at most exp(−ΣΦ̄(z_p)) and tends to zero.

The same calculation localizes the obstructing prime. At a=3/4 the count of failures with u₁Y<p≤u₂Y tends to Poisson(λ(u₂²−u₁²)) for 0≤u₁<u₂≤1. Counts in disjoint ratio intervals are independent in the iterated limit. Indeed h=−log(p/Y) and the normalized mass is 2 exp(−2h)dh. Thus, conditional on exactly one failing prime, its ratio p/Y has distribution function u² on [0,1]. Counts at different radius parameters can also be matched by monotonicity: at v₁<v₂ the failure probabilities differ by their upper Gaussian tails at the two levels. For any finite collection of disjoint rectangles in (p/Y,v) these independent rare, per-prime categories give a Poisson point process with measure (u₂²−u₁²)(λ(v₁)−λ(v₂)) on (u₁,u₂]×(v₁,v₂], where λ(v)=exp(−2v)/(4√π). Here the mark for an individual prime is the critical v at which its maximal passing radius first reaches the prescribed test, with the harmless integer rounding absorbed in the inner limit.

## A simultaneous quantitative sufficient bound

There is also a direct bound when X,Y grow together. Fix d,w,b and a positive-leading integer polynomial F of degree d. Let T,H,A,X have the meanings in the finite-set theorem, now with A≤T^ε for sufficiently small fixed ε and log(T/H)=o(log T). Suppose Y→∞ and log Y=o(√log X). A constant C depending only on F,w,b suffices for a proportion tending to one to pass **all** p≤Y whenever

    log R ≤ γ log X − C [ √log X · log(2Y) + log(T/H) ].

This bound does not use the sharp iterated constant. On a full dyadic sample it makes the earlier diagonal existence quantitative: if M(X)→∞ with M(X)=o(√log X), one may take Y=exp(c M(X)) for a sufficiently small fixed c in the radius X^γ exp(−M(X)√log X).

Here is the discrepancy estimate including its dependence on the top digits. Write L=log X, V₀=T/A, V≍H/A. For X^(γ/2)≤p^J≤X exp(−D), where D=log(X/p^J) is at least a sufficiently large multiple of 1+log(T/H), the discrepancy of {F(t)/p^J} on the parameter sample is O(exp(−cD)) for a fixed c>0. For integer frequency h≤exp(cD), put U=hX/p^J; this lies between exp(D) and X^(1−γ/2+c). In the linear polynomial case the geometric sum gives the result at once, since the increment is ≪X^(−γ/2+c)A and the product of its absolute size with V is ≫U H/T. In larger degrees the k-th derivative in the AP index, on t∈[T,2T], is comparable in absolute value to U/V₀^k for 1≤k≤d. Its sign is fixed for large T. When U≤V₀^(1/2) use the first-derivative test: the positive derivative is monotone up to sign, stays below 1/2, and the normalized bound is O(T/(H U)). For larger U up to V₀^(d−1/2), choose k≥2 with V₀^(k−3/2)≤U≤V₀^(k−1/2). Then the derivative size lies between constants times V₀^(−3/2) and V₀^(−1/2). The classical van der Corput k-th derivative estimate (1) gives a fixed power saving on V=V₀ exp(−o(L)) for every one of these k. In the remaining last range use k=d: its derivative is still at most a fixed negative power of V₀ by the upper bound on U and the choices of c,ε, and at least a constant times V₀^(−1/2). Thus it too gives a power saving. Erdős–Turán with frequency cutoff exp(cD) and a smaller final c proves the estimate. [Heath-Brown, Introduction, equation (1)](https://arxiv.org/abs/1601.04493)

Put y=log(2Y), g=√L·y+log(T/H), and take D₀ a sufficiently large fixed multiple of g. It suffices by monotonicity to use log R=γL−Cg for a large fixed C. For each p≤Y choose J₀=⌈(log R+4y)/log p⌉. Except on a probability O(Y^(−3)+exp(−cL)), the radius together with the w rows stays strictly inside one block of length p^J₀; apply the preceding discrepancy at that modulus to the two endpoint arcs. The demand throughout is then at most b(J₀+v_p((w−1)!)).

The common high word is ⌊m/p^J₀⌋. Estimate its carries using consecutive groups of digit positions up to natural log height L−D₀. To specify the groups, subdivide the distance from the top in successive fixed-ratio intervals [D,(1+κ)D] for a sufficiently small constant κ<c/4, starting from D₀ and stopping at the bottom J₀ log p. Round cuts to integer levels and truncate the final block to the actual bottom. Every group of n digits has p^n≤exp(2κD) for large T; here y=o(D₀) absorbs level rounding. A bad event on its entire digit word is a union of at most p^n grid intervals at its top modulus. The single-modulus discrepancy therefore compares it to the uniform-word model with error O(exp(−c'D)). This remains true in the truncated group. A group is used with zero incoming carry, which gives a lower bound on its contribution whatever the incoming digit state.

For n uniform independent digits, the number of carries C_n has mean ≥n/2−1 and lower tail Pr(C_n≤n/2−1−s)≤exp(−s²/(8n)) by the bounded-difference martingale inequality. Indeed changing the next transition state affects the conditional expectation of all remaining states by at most 1+1/p+1/p²+…≤2; at 2 the carry is an independent digit. This bound concerns conditional expectations as digits are exposed, allowing dependence between neighboring carries.

Index the groups backward from the bottom by i=0,1,…. Outside probability O(Y^(−3)(i+2)^(−2)) in the uniform model, the group loses at most 1+O(√(n(y+log(i+2)))) from n/2. The group sizes decay geometrically in this ordering, up to level rounding and one truncated largest group, and there are O(log L) groups. Consequently the total loss in digit units is

    O(√((L/log p)y) + (log L)√(y+log log L)).

The second term is harmless after multiplication by log p: uniformly for log p≤y=o(√L) it is o(√L·y). The level-count loss O(log L) is harmless as well. The comparison errors across the groups are bounded by O(log L exp(−c'D₀)) per prime. Summing all errors over p≤Y is o(1).

In natural logarithm units the simultaneous lower supply is therefore at least (L−D₀−J₀ log p)/2−O(√L·y) for each base. Since (2b+1)γ=1, the choice of large C makes this larger than the demand, uniformly in p. The small positive fraction lost by an existing five-row lower bound can thus also be made o(1) when imposing this entire additional neighborhood on those parameters.
