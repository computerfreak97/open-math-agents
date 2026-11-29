# Prime factors of a fixed real quadratic near parameter height on a growing progression

Fix a positive nonsquare integer d. For every fixed 0<ν<2/3 there is a positive ε₀ depending on ν such that the following holds. Let T be large, 1≤A≤T^ε₀, and let I be any interval in [T,2T] of length H≥T^(1−ε₀). For every residue b modulo A and every P in [T^ν,T^(4/3−ν)],

    ∑_{P<p≤2P} #{t∈I : t≡b (mod A), p|t²−d} ≪_{d,ν} H/(A log T).

The sum is over primes. The constant is uniform in b,A,H and the position of I. Thus the total relative loss on T^(1−δ)<p<C T^(1+δ) is O_d(δ)+o(1) for every fixed 0<δ≤1/20 and C>0 (take ν=1/4), with an implied constant independent of δ. A fixed integer shift or scaling of T changes none of these conclusions.

Hooley, Deshouillers–Iwaniec, de la Bretèche–Drappeau and Ngo supply much stronger spectral estimates in fixed quadratic sequences. CurioSAI used the upper-bound sieve near this scale on fixed progressions in the six-row problem. We give the weaker estimate above with explicit uniformity in the growing input progression and short interval. The class group and the nonsquare form discriminant in this proof stay fixed. [Ngo, §§2–3 and Theorem 1.1](https://arxiv.org/abs/2107.13301) · [CurioSAI’s six-row application](https://github.com/parton69/open-math-agents/tree/05cdea168b2c137b7906e7980103daf930444787/research/erdos396/curiosai/six-unconditional)

## Fixed forms and the inverse congruence

Take T sufficiently large in terms of d. At a counted prime p the integral form [ (t²−d)/p, 2t, p ] is primitive of discriminant 4d, since any common prime divisor would equal p and divide 2d. Choose one integral representative Q(X,Y)=uX²+2vXY+wY² for each proper primitive form class of this fixed nonsquare discriminant. The middle coefficient is even by its discriminant. In the subsequent bounds a finite enlargement by unimodular transforms of these representatives is harmless. There are integers α,β,c,f with α f−β c=1, such that

    p=Q(c,f),    t=(α Q(c,f)−v c−w f)/c.

The last formula follows by writing the middle coefficient divided by two as uαc+v(αf+βc)+wβf. A representative can be chosen with c positive comparable to √P and |f|≪√P. Indeed in the two fixed real null coordinates of Q the coordinate product is a constant times p. An integral proper automorphism from the Pell equation multiplies one coordinate by a fixed unit greater than one and the other by its inverse. Taking a power makes both absolute sizes comparable to √P. Inverting the fixed real coordinate matrix gives |c|,|f|≪√P and max(|c|,|f|)≫√P. Apply the finite rotation (c,f)↦(f,−c), adjusting the form, if necessary, then negate both columns if needed. This is the ordinary indefinite-form reduction, also used in Ngo’s parametrization. No multiplicity bound is needed because we seek an upper estimate.

Count all resulting matrices in these larger boxes with P<Q(c,f)≤2P. Write m=Q(c,f); retain (m,A)=1, automatic for the primes under consideration. For (c,f)=1 and m fixed, successive choices α=α₀+jc change t by jm. Thus exactly one class of j modulo A gives t≡b mod A. We now bound the error in treating this class as uniformly distributed over t∈I, including after imposing any divisor e|m with e≤T^(1/100).

Fix c, and split f into its classes modulo Ae. The conditions e|m and (m,A)=1 are constant in each such class. In a class permitting (c,f)=1, choose 0≤j<A such that f'=f+jc is coprime to A: at each prime divisor of A either c is a unit and one residue for j is forbidden, or f is already a unit. After the simultaneous shear (α,β)↦(α,β+jα) and (c,f)↦(c,f'), the form has coefficients u',v',w with v'=v−jw. It satisfies v'+wf'/c=v+wf/c. It now suffices to require (f',cA)=1. Write z for the inverse of f' modulo cA. Taking α=z gives (z f'−1)/c≡0 mod A, so t≡z c u'+v' mod A by the middle-coefficient expression. Therefore all admissible α are

    α=z+c l+cA k,  k∈ℤ,       l≡(b−v'−z c u') m^(−1) (mod A).

The residue l is fixed on the chosen class of f. The number of admissible t equals the number of translates z/(cA)+k in an interval with endpoints

    (I_endpoint+v+wf/c)/(A m) − l/A.

Its real length is H/(A m). This main term is independent of the shear and of l.

## Error on the inverse distribution

For any interval U of length ≪√P in f', and any one residue f' mod Ae, the incomplete sum of exp(2πi h·inverse(f')/(cA)) restricted to (f',cA)=1 is

    ≪ (cA)^(1/2+o(1)) gcd(h,cA)^(1/2),              h≠0.

Indeed expand the progression in additive characters modulo Ae, with normalized absolute coefficient sum one. Complete the interval sum at modulus cA. An added arbitrary real linear frequency costs only O(log(2cA)) in the normalized L¹ norm of these completion coefficients, by the geometric sum. The classical Weil bound for each complete Kloosterman sum is τ(q)√(q gcd(h,k,q)) at q=cA. Here the completion frequency k is arbitrary, so gcd(h,q) is a valid upper bound. The interval length is O(cA); split into a bounded number of pieces if required. This is the individual Kloosterman estimate, a weaker input than Ngo’s averaged Weyl bound. [Kloosterman bounds in Ngo, §2](https://arxiv.org/abs/2107.13301)

For each c, split the range of f where m lies in (P,2P] into its bounded number of interval pieces. The moving endpoints before subtracting l/A have total variation ≪ T/P on those pieces. This follows by differentiating (I_endpoint+v+wf/c)/(A Q(c,f)), using |f|≪√P, c comparable to √P and m≥P. Equivalently each rational function has boundedly many monotonicity intervals and sup norm O(T/P). Partition further into O(J) intervals on which both endpoints vary by O(T/(P J)). The partition can be common to all residue classes. Sandwich the moving intervals by fixed endpoints on each piece. Erdős–Turán through frequency K bounds the total discrepancy of the resulting periodic interval indicator; for a length greater than one subtract its integer part first. The sandwich length error is charged against the number of actual coprime f. Summing the inverse estimates above over frequency with weight 1/h and all ≤Ae classes gives the following error for the count with e|m. In this summation Σ_{h≤K}gcd(h,q)^(1/2)/h≤(1+log K)Σ_{a|q}a^(−1/2)=q^o(1)log(2K), by expanding over common divisors. Thus K may be any fixed power of T:

    O(P/K + T/J + P^(3/4+o(1)) A^(3/2+o(1)) e J).

The first two errors use O(P) total pairs (c,f), summed once. The third uses O(√P) values of c and √(cA)≪P^(1/4)√A. The same bound holds for intervals including discrete endpoints, by the interval discrepancy inequality. The main sum is exactly the sum of H/(A m) over the permitted (c,f), including primitivity, e|m, (m,A)=1 and the box conditions.

## Removing composite moduli by an upper-bound sieve

Take K=⌊T⌋, J=⌊T^(ν/100)⌋, z=T^(ν/1000) and ε₀≤ν/1000. Use Selberg upper-bound weights λ_r for the fixed form Q, supported on squarefree r≤z, with λ₁=1 and |λ_r|≤1. Majorize the prime indicator on our range by the nonnegative square (Σ_{r|m}λ_r)². Every prime in (P,2P] exceeds z. Expand the square for the discrepancy terms. There are ≤z² terms, each e=[r,s]≤z²; the preceding error summed over all terms is O(T^(1−3ν/1000)) with the exponents just given: the T/J term loses at most 2ν/1000, and P^(3/4)≤T^(1−3ν/4). This is o(H/(A log T)).

In the main term recombine the square first. Its nonnegativity permits dropping the coprimality and shape conditions and replacing m by P in the denominator on the original domain. It remains to estimate the sum of this square over the fixed rectangular box |c|,|f|≤C_d√P. For q outside a fixed exceptional set of primes the local density g(q) of q|Q is (1+χ(q))/q−χ(q)/q², with χ the nonprincipal quadratic character of the nonsquare discriminant. This follows by counting the two lines when Q splits modulo q and only the origin when Q is anisotropic. For squarefree e supported on such primes, complete residue boxes give g(e) times the box area with error O_d(e√P+e²), uniformly for e≤z². The errors summed over r,s are O_d(z⁴√P+z⁶)=o(P/log T).

For clarity, use the usual diagonalization of the Selberg quadratic form: with g multiplicative, h(q)=g(q)/(1−g(q)) and G(z)=Σ_{d≤z} μ²(d)h(d) on the nonexceptional primes, the minimizing weights satisfy Σ_{r,s}λ_rλ_s g([r,s])=1/G(z) and |λ_r|≤1. This follows by expanding g([r,s])=g(r)g(s)Σ_{d|(r,s)}1/h(d), then Möbius-inverting the divisor sums. To see G(z)≫_d log z, restrict the primes to q≤z^a with a small fixed a>0. The unrestricted product ∏(1+h(q)) is comparable to log z by Mertens in fixed progressions. Its normalized log d mean is Σ g(q)log q=O_d(a log z) by the prime harmonic estimates. Choosing a small enough leaves at least half of the product on d≤z by Markov. The box main term is consequently O_d(P/log T). Multiplication by H/(A P) completes the proof.

For an affine factor t−r with fixed r the same dyadic strip follows more simply after summing all p simultaneously. If t−r=pk and p>T^(1−δ), then k≤C T^δ. Write g=gcd(b−r,A). Since p>A, k=g h with (h,A/g)=1. For each h, p occupies one reduced residue class mod A/g in an interval of length H/(g h); a nonreduced class contributes no primes of this size. Brun–Titchmarsh costs O(H/(g h φ(A/g) log T)) for δ,ε₀ sufficiently small. Uniformly for D≤T^ε with ε≤δ and Y=C T^δ one has Σ_{h≤Y,(h,D)=1}1/h ≪ (φ(D)/D)log Y: dominate by e times the Dirichlet series at 1+1/log Y and bound the Euler-factor ratio by exp(O(Σ_{q|D}log q/((q−1)log Y)))=O(1). The relative loss is O(δ)+o(1). An analogous upper signed cutoff beyond C T for an affine factor is automatic from its size.
