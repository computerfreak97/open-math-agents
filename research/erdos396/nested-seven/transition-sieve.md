# Prime divisors close to the parameter height

Let f be any fixed irreducible integral quadratic of positive nonsquare discriminant. For 0<γ<1/13 and 0<κ<(1−13γ)/2, the number of pairs

    T<n≤2T,   C T<p≤T^(1+γ),   p prime,   p divides f(n)

is at most (2γ/κ+o(1))T, for any fixed C>0. The same proportional bound holds conditional on any fixed progression of n. Compose f with that progression, discard its fixed content, and absorb its fixed step in T and the multiplicative endpoint constants. This proof uses Hieu T. Ngo's Theorem 1.1 for positive discriminants. [On roots of quadratic congruences](https://arxiv.org/pdf/2107.13301)

Here are the normalization and error estimates. Use smooth positive majorants for the parameter interval, of integral (1+δ)T, compactly supported in a fixed proportional interval. On a smooth dyadic band m comparable to P, with C T≪P≪T^(1+γ), count pairs (n,m) with m|f(n). Use upper linear sieve weights on d|m, of level D=T^κ. Up to negligible tails, Poisson summation in the root classes gives nonzero frequencies |h|≤H=(P/T)T^ε. The coefficient is T/m times a smooth Fourier weight of hT/m. Its variation, with smooth dyadic cutoffs and after rescaling by T/P, is O(T^ε) uniformly. Ngo bounds the sum of exp(2πih r/m) over roots r mod m and multiples m of d in a full dyadic interval by

    (P^(12/13) d^(−11/13) |h|^(1/13) + |h|) P^ε.

This holds for prefixes by decomposing the cumulative sum through each endpoint into dyadic intervals and then taking a difference. The harmless factor in the second term is O(log P), absorbed into ε. Sum the bound over d≤D and 1≤|h|≤H, with the T/P coefficient. The error on each band is

    O(T^O(ε) (P T^(−1/13) D^(2/13) + D P/T)).

Both terms save a fixed power of T. The first uses 13γ+2κ<1. The second uses γ+κ<1. Rapid decay of the Fourier transform bounds the tail using the trivial root bound ρ(m)≪ε m^ε. The choice of ε can be made after κ and γ are fixed.

For completeness, the zero frequency has the sieve dimension and normalizing constant required for the stated coefficient. Put ρ(m)=#{r mod m:f(r)=0 mod m}, L_q(s)=Σ ρ(q^a) q^(−as), C_f=∏_q(1−1/q)L_q(1), and g(q)=1−1/L_q(1). The natural Euler product converges to a positive number, using the quadratic character of the discriminant. For each squarefree d,

    Σ_(m≤P, d|m) ρ(m) = C_f P ∏_(q|d)g(q)
                            + O_ε(d^ε (P/d)^(1/2+ε)).

Indeed for unramified primes ρ(q)=1+χ(q); the full Dirichlet series equals ζ(s)L(s,χ) times an Euler product absolutely convergent for Re s>1/2. The convolution 1*χ has summatory main term L(1,χ)Y with error O(√Y), by the Dirichlet hyperbola formula and bounded partial sums of χ. For m=dk the local multiplier at each good split q|d is 2/(1+q^(−s)), with absolutely summed coefficients at 1/2+ε costing O_ε(d^ε) over all such q. An inert q|d gives zero. The finitely many bad primes can be factored separately before this convolution, replacing each bad Euler factor by its shifted series when q|d; their root counts on prime powers are bounded because the discriminant is nonzero. These operations give the displayed uniform error and main term.

Partial summation with the positive dyadic weight w(m/P)/m bounds the total zero-mode error, relative to T, by O_ε(P^(−1/2+ε)D^(1/2+ε)). The one-dimensional upper linear sieve, with sifting range y=√D, has s=2 and F(2)=exp(γ_E). Its product satisfies

    C_f ∏_(q<y)(1−g(q)) ~ exp(−γ_E)/log y.

Consequently each dyadic band contributes at most

    (1+δ) T (2+o(1))/log D · ∫ w(u)du/u + O(T^(1−c)).

A smooth dyadic partition of unity covers the prime range, enlarging the two end bands by a fixed factor. The sum of the integrals is γ log T+O(1). First let T grow and then send δ to zero. With γ=1/160 and κ=9/20 the two required inequalities are strict. Each of the two noncentered factors at row 10 costs at most 1/36 of the sample in this transition, giving 1/18 together.
