# Five consecutive positions on a trace orbit through any seed

Let c be a witness to width w≥18, and let j−2,…,j+2 be **any five consecutive positions** in {0,…,w}. Choosing j=w−2 includes the incoming bottom. For any fixed ε>0 and integer b≥1 there are arbitrarily large N on an integral quadratic trace orbit through c with all of the following properties.

1. Every prime power dividing the product of the five chosen rows is at most N^ε.
2. Every prime up to a positive constant times (log N)(log log N) pays b times its demand on the five rows. Apart from a fixed finite set, none of these primes divides their product at all.
3. Every prime up to a positive constant times (log₂N)(log₃N)/(log₄N) pays b times its demand on the entire enlarged (w+1)-row window. All original row valuations, and all original Kummer cuts, survive at the original primes. Logarithms with subscripts are iterated natural logarithms.

The constants may depend on c,w,ε and b. The remaining moving primes on these five rows can lie between the high logarithmic cutoff and N^ε. Larger primes in the other positions are also uncontrolled. This is a paper proof. The accompanying Lean file checks the algebraic product identity, its specialization at the arbitrary integral starting trace, and the double- and triple-index norm identities.

Dolcruz’s seven-row Fibonacci construction supplied the five-factor trace identity, cyclotomic primary bound and rank method used here. Its remaining two rows use shifted indices; its exponent 1/7 for its original seven-row moving cutoff is part of that earlier work. We choose the quadratic unit from the original seed, keep only the five factors whose ranks all divide 6t or 4t, and take t=Qℓ with a prime ℓ chosen to eliminate the near multiples kℓ±1. The separate linked-Pell construction controls a quarter-power *upper* range on two chosen positions and provides the whole-window lifting argument used below. [Dolcruz’s identity and rank sieve, note 259417](https://github.com/Dolcruz/open-math-agents/blob/4859f362401e6c650e97eff0817bd435236dbc1c/research/erdos396/power-families/Erdos396FibonacciWindow.md) · [Pell lifting and whole-window sieve](../linked-pell/README.md) · [Erdős 396 propagation problem](https://lefttosolve.com/p/Erdos396.erdos_396.R1.H2.R1.H3)

## Fixing the trace at the given seed

Set a=c−j≥3, Δ=a²−4 and α=(a+√Δ)/2. The unit α is larger than one, with conjugate α⁻¹. Write

    V_s=αˢ+α⁻ˢ,     U_s=(αˢ−α⁻ˢ)/(α−α⁻¹),     N_s=j+V_s.

Then U_s,V_s are integers, N₁=c and log N_s=s log α+o(1). The product of the five chosen rows is exactly

    W_s=(V_s−2)(V_s−1)V_s(V_s+1)(V_s+2)=Δ U_{2s}U_{3s}.

Indeed V_s²−ΔU_s²=4, U_{2s}=V_s U_s and U_{3s}=(V_s²−1)U_s. This is the central five-factor identity from the cited Fibonacci construction specialized at a variable integral trace.

Choose an orbit period K such that s≡1 mod K retains all seed valuations and carries at the primes of D_{w+1}(c). This follows from the order of the invertible unit modulo finitely many prime powers in ℤ[α]. Choose a positive integer Q≡1 mod K with φ(Q)/Q<ε/6. For example multiply enough primes outside K to achieve the totient bound and then append a positive factor realizing the required unit residue modulo K. Set S to include all primes dividing D_{w+1}(N_Q), the primes dividing D_{w+1}(c), and the primes dividing 2ΔQ. All these sets and Q are fixed from now on.

For p outside S define r to be the order of α² in the norm-one group modulo p. This group has order p−1 or p+1, and p divides U_m exactly when r divides m. If t=Qℓ for a prime ℓ outside S and p divides W_t, then r divides 2Qℓ or 3Qℓ. If ℓ did not divide r, then r would divide 2Q or 3Q and p would divide W_Q, contrary to p outside S. Consequently

    p ≡ 1 or −1 modulo ℓ

for every fresh prime of the five rows.

## Controlling the primary powers

For p outside S with r|m, the usual binomial lifting in the unramified quadratic algebra gives vₚ(U_m)=vₚ(U_r)+vₚ(m/r): α^{2r} is 1 modulo p, the odd prime p is unramified, and α−α⁻¹ is a unit there. In the split case the two components have equal valuations since they are inverses. The homogeneous cyclotomic product for U_r puts all p factors at rank r in Φ_r(α,α⁻¹), since none occur at proper divisors. The latter is a rational algebraic integer for r>1 by symmetry. Its absolute value is at most C_α α^{φ(r)}: using Möbius inversion, the factors left after extracting the leading power are bounded by the convergent product ∏_{k≥1}(1−α⁻²ᵏ)⁻¹. Rank one outside S is impossible as p would divide Δ. Thus

    p^{vₚ(U_m)} ≤ C_α m α^{φ(m)}.

Here φ(r)≤φ(m) for r|m. It follows that each primary part of W_t away from S is at most a constant times t²α^{5φ(t)}, since φ(2t)≤2φ(t) and φ(3t)≤3φ(t). Also φ(t)/t≤φ(Q)/Q. The indices constructed below keep the valuations at every p∈S equal to their fixed values at N_Q. This proves the first assertion for large t.

## Controlling all rows below the moving cutoff

At every p∈S prescribe a deep congruence at the positive index Q. For any sufficiently divisible M and N_{Q(1+Mv)}, the local index map v↦N_{Q(1+Mv)} has differences of valuation eₚ+vₚ(v−v′), where eₚ may increase with M. To see this write α^{QM}=A+B√Δ with integral A,B close to 1,0 respectively at each p. An initial fixed period can ensure integrality even at 2, using α^{m}=(V_m+U_m√Δ)/2. For any positive increment r we have vₚ(Bᵣ)=vₚ(B)+vₚ(r), and vₚ(Aᵣ−1)=2vₚ(Bᵣ)+vₚ(Δ)−vₚ(2) from its norm. At an index s already close to Q the trace difference is (Aᵣ−1)V_s+ΔBᵣU_s. The second term has strictly lower valuation because U_Q is nonzero and M was chosen deep. The proof of both identities and the resulting digit bijection is the same integer binomial argument as in the linked-Pell proof. Hence a bounded number of extra index digits can pay b times the demands at p while retaining the old valuations and carries. Choose M₀ divisible by all p∈S as well as the required initial periods. [Valuation and digit-lifting details](../linked-pell/README.md#local-lifting-on-the-same-orbit)

Let Y grow and set H=⌊Y log log Y/log Y⌋. Multiply M₀ by lcm{q−1,q+1: 5≤q≤Y prime}. At every q outside S up to Y, α^{QM} is 1 modulo q, so no q in this range divides any row at N_{Q(1+Mv)}. At the fixed S the digit bijections and CRT choose v in one residue class modulo a fixed product of prime powers. Thus the conditions so far specify the prime index candidate ℓ=1+Mv in a unit residue class modulo a modulus A_Y of log-size O(H). It is a unit class because every prime in the extra digit moduli divides M₀. The lcm estimate follows by the prime-pair upper sieve on the large prime divisors of q±1, as in the preceding proof. [Proof of the shifted-prime lcm bound](../linked-pell/README.md#a-moving-lower-cutoff-on-every-position)

## Clearing the first multiples of the prime index

Extend the unit residue class to each prime up to H^{1/8} that is absent from A_Y, using any unit residue there. The additional logarithmic modulus is O(H^{1/8}). For each sign, these fixed residues already give a divisor q≤H^{1/8} of kℓ±1 for all but O(H/log H) of the integers 1≤k≤H. This upper sieve is uniform in the chosen residues. Indeed each q rules out one class of k, and a squarefree product d rules out one simultaneous class, with interval count H/d+O(1). The additive large sieve in its upper-bound form gives O((H+z²)/∑_{d≤z}μ²(d)/φ(d))=O(H/log H) for z=H^{1/8}. The denominator bound follows already from squarefree d and 1/φ(d)≥1/d. The same reasoning applies separately to both signs. [Arithmetic large sieve, Theorem 25.16](https://dms.umontreal.ca/~koukoulo/documents/publications/primes.pdf)

For each remaining pair (k,sign) use a different prime r∈(2Y,4Y) to impose kℓ±1≡0 mod r. These congruences are unit classes, r>k, and they are independent of the previous modulus for all large Y: every prime dividing it is either fixed or at most Y+1. The prime number theorem gives enough auxiliary primes since H/log H=o(Y/log Y). The logarithmic cost is O((H/log H)log Y)=O(H). Finally take one prime 4Y<r₀<8Y and require ℓ≡−1 mod r₀. The least positive integer in that class is r₀−1 and exceeds every auxiliary divisor used above when Y is large. It follows that all kℓ±1 for 1≤k≤H are composite for any positive prime ℓ in the final class.

Linnik’s theorem supplies such a prime ℓ with log ℓ=O(H), since the complete residue class is a unit class of modulus exp(O(H)). Also ℓ>4Y−1, so the indices grow. Every prime outside S in W_{Qℓ} is now larger than Hℓ−1, which is at least a positive constant times (log N)(log log N), with the constant taken smaller if needed. All rows are paid through Y, and log log N=log ℓ+O(1)=O(Y log log Y/log Y) gives the claimed lower bound for Y in terms of N. [Xylouris on Linnik’s least-prime theorem](https://arxiv.org/abs/0906.2749)

Five is the exact largest consecutive length available from *complete torsion fibers* of any rational Laurent polynomial in any finite number of variables. At equality it must be a translated signed trace of a single torus monomial. This limits a specific extension of the argument above. [Sharp classification and proof](Rigidity.md)

## Small-index attempts at width 19

For Salofe’s seed, all 15 choices 2≤j≤16 and all indices t=2,3,4 have an exact prime obstruction to D₁₉(N_t)|B(N_t). The 45-row table supplies the offending prime, its full demand, and its Kummer count. For example at t=4,j=5 the position N−3 is ((c−5)²−2)². The prime 42396082522602181271 divides its square root, while B(N) has only one base-p carry. These attempts use the enlarged window and the seed-adapted trace orbits. Run `python3 check_small_indices.py` with PARI/GP available for the primality checks. Run `lake env lean /absolute/path/to/TraceIdentity.lean` in the Lean project to check the displayed algebraic identities.

A signed Erdős–Rankin cover extends the five-row prime-index lower cutoff by a factor of order (log₃N)(log₅N)/(log₄N)² on a further population through the seed. The accompanying argument specifies its whole-window lower range. [Signed index cover](PrimeIndexCover.md)

[Trace edge carry estimates and 122 certified excluded endpoints](TraceEdges.md) gives a necessary complementary-divisor bound at +2 and four sufficient primary-part bounds at the other trace levels. Its independent replay checks the attached ECPP certificates and exact Kummer deficits.
