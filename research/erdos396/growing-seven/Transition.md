# A normalized sieve for a growing progression at the quadratic parameter scale

Let d>0 be fixed and nonsquare, and let I⊂[T,2T] have length H≥T^(1−ε). Take 1≤A≤T^ε and any residue b mod A. For fixed γ>0, 0<κ<1−3(1+γ)/4 and any fixed C>0, one has

    Σ_{CT<p≤T^(1+γ)} #{t∈I : t≡b mod A, p|t²−d}
      ≤ (2γ/κ+o(1)) H/A.

Here ε must be sufficiently small in terms of the strict exponent gap and the desired error in the coefficient. More precisely, for each η>0 such a fixed ε gives 2γ/κ+η in the limsup, uniformly in I,A,b. Fixed affine translations of t, fixed positive endpoint multipliers and deletion of finitely many primes are harmless. The same normalized estimate applies across an arbitrary exponent band near 1, using its width in place of γ and its maximum exponent in the condition on κ.

The starting point is the [inverse-coordinate estimate on a growing progression](../growing-five/Transition.md). Its individual incomplete Kloosterman bound and shear modulo cA are used unchanged. Two additions are needed for the explicit sieve coefficient: retain a fundamental domain for the indefinite form automorphisms exactly, and count only the permitted residues of the sieve divisor e.

## Exact main term and error

For the sieve it suffices to take moduli m coprime to A and a fixed integer containing 2d and the finite exceptional form coefficients specified below. For each primitive proper form class of discriminant 4d choose one representative Q(c,f)=u c²+2v c f+w f². For every root t mod m of t²≡d, the form [ (t²−d)/m,2t,m ] is primitive as (m,2d)=1. Changing t by m gives an equivalent form. Conversely primitive rows (c,f) representing m by the chosen class give exactly its roots in that class, modulo the proper automorphism group. Indeed extend (c,f) to a determinant-one matrix. Its transformed form has last coefficient m. The first row may be changed by any integral multiple of (c,f); this changes the middle half-coefficient by a multiple of m. Two resulting middle half-coefficients congruent modulo m yield forms equal after this change since the discriminant and last coefficients agree. This gives the claimed bijection.

Take a half-open fundamental sector on the positive norm cone by choosing the sign of the first embedding and taking the ratio of the two positive embeddings between one fixed value and its image under a fundamental proper unit. This is a set between two fixed rays, with exactly one representative per orbit. For P<m≤2P both coordinates have size O(√P), and their maximum absolute value is comparable to √P. Subdivide the sector into finitely many pieces and permute the two coordinates by a fixed determinant-one transformation when needed so |c|≍√P, with the sign fixed on each piece. Each fixed c gives a bounded number of intervals of f; the dyadic inequality for Q adds only a bounded number of endpoints. The lower-right coefficient w of each resulting form is nonzero as d is nonsquare. Exclude its prime factors for all these finitely many forms. This exact subdivision preserves the root count.

For a squarefree sieve index e≤T^κ, coprime to the exclusions, restrict to e|m. At every prime l|e, a primitive permitted row must have l∤c: otherwise l∤f and Q(c,f)≡w f²≠0 mod l. For fixed c the f-coordinate therefore occupies at most two classes at each l|e. There are at most 2^ω(e) residue classes modulo e and at most A·2^ω(e) modulo Ae. In the fundamental sector there are O((P/e+√P)2^ω(e)) such pairs before imposing any inverse-coordinate restriction. Since e≤√P on the bands used here this is O((P/e)e^o(1)).

For each such residue apply the intervals and the incomplete Kloosterman estimate in the cited inverse proof. The horizontal endpoint variation is O(T/P) on a bounded number of monotonic pieces. Partition further into O(J) pieces of oscillation O(T/(P J)) and apply Erdős–Turán through frequency K. The sandwich and truncation errors are charged once to the allowed rows, while the exponential sums are charged separately to the at most A·2^ω(e) residue classes. The normalized congruence has real interval length H/(A m). Thus the exact main term on this dyadic band is

    (H/A) Σ_{P<m≤2P, e|m, (m,A·exceptions)=1} ρ(m)/m,

where ρ(m) is the number of roots of t²≡d mod m. The error is

    ≪ (P/K+T/J) e^(−1+o(1)) + P^(3/4+o(1)) A^(3/2+o(1)) J e^o(1).

This also holds for partial dyadic intervals. Take K=T and J=T^ξ, with ξ,ε small in terms of 1−κ−3(1+γ)/4. Summing absolutely against upper linear sieve weights of level T^κ gives a power saving relative to H/A. The bound allows the O(log T) dyadic intervals through T^(1+γ).

## Normalizing the sieve

At a good prime l put L_l(s)=Σ_{r≥0}ρ(l^r)l^(−rs) and g(l)=1−1/L_l(1). The Dirichlet series of ρ is ζ(s)L(s,χ_d) times an Euler product absolutely convergent for Re(s)>1/2 after fixed local factors. The elementary hyperbola argument uses the bounded partial sums of the fixed nonprincipal χ_d, giving an O_η(Y^(1/2+η)) error in a summatory main term. For m divisible by e the local replacement is exactly the shifted Euler factor in the [fixed-progression calculation](../nested-seven/transition-sieve.md). Removing each prime of A instead multiplies by 1/L_l(s). The product of the absolute coefficient norms of these removal factors at Re(s)=1/2+η is O_η(A^η), since at all sufficiently large primes an individual factor costs 1+O(l^(−1/2−η)). Thus, including the fixed exceptional exclusions, the main sum of ρ(m) under e|m through P is

    C_A P ∏_{l|e}g(l) + O_η((Ae)^η (P/e)^(1/2+η)),

for permitted squarefree e. Here C_A is the unrestricted constant with each excluded local factor L_l(1) removed. Partial summation for 1/m and summation over e give a power saving because T^κ is strictly smaller than P. The sieve dimension upper inequality is uniform in A: deleting primes reduces each interval product. At the sifting cutoff y=T^(κ/2) every prime dividing A is below y if ε is sufficiently small. Consequently the removals in C_A cancel exactly against the omitted (1−g(l))=1/L_l(1) in the Mertens product; the same is true at the fixed exclusions. The resulting product is (exp(−γ_E)+o(1))/log y. The one-dimensional upper linear sieve at s=2 contributes F(2)=exp(γ_E). On summing the dyadic integrals dm/m the normalized bound is (2+o(1))(γ log T+O_C(1))/(κ log T). This proves the stated estimate. The proof uses individual Weil bounds; Ngo’s stronger quadratic Weyl estimates give a larger level in the fixed-modulus case. [Ngo, §§2–3](https://arxiv.org/abs/2107.13301)
