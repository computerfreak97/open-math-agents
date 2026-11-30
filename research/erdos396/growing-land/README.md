# Three complete rows absorbing an arbitrary previous window

Let n>18 be any integer, W(n)=n(n−1)…(n−18), and b≥1. Choose 0≤c≤16. There is a progression of Land's quadratic parameter depending on n and b such that the output m=c+840t²+782t+182 has

    W(n)^b | m−c,      gcd((m−c)/W(n)^b, W(n))=1,

everywhere on the progression. Put B(m)=binom(2m,m). The sets in the following table have at least the displayed proportions, **uniformly for every input n**, in every sufficiently large parameter block t=t₀+Mz, Z≤z<2Z, Z≥n^C. The constant C depends on b and the chosen lower bound, not on the input. In particular taking Z of order n^C gives polynomially many outputs of polynomial size in that input.

| Complete positions at m | Further requirements on W(m) | Lower parameter proportion |
|---|---|---:|
| c,c+1,c+2 | — | 0.2550 |
| c,c+1,c+2 | all primes through m^(1/10) pay | 0.2491 |
| c,c+1,c+2 | all primes through m^(1/8) pay | 0.2265 |
| c,c+1,c+2 | all primes through m^(3/20) pay | 0.1651 |
| c,c+1,c+2 | all primes through m^(9/50) pay | 0.0274 |
| c,c+1,c+2 | primes through m^(1/8) pay everywhere; at the adjoining fourth position at most two missing prime factors, counted with multiplicity | 0.0172 |

Complete means the product of the three rows divides the single B(m), including shared small prime powers. The adjoining fourth position is c+3 if c≤15 and c−1 if c=16. In the last line the entire nineteen-row repair W(m)/gcd(W(m),B(m)) may also be required to be squarefree at the same displayed lower proportion. Thus both possible missing primes in the fourth position can be taken simple and distinct. In particular the incoming positions 16,17,18 can be complete for outputs carrying an arbitrary previous window in row 16.

Land and CurioSAI developed the three-row quadratic; ritikx01 #457605 independently gave its explicit 0.255039 bound, and separately bounded the four-row repair by two primes on a norm-73 quartic. Our earlier fixed-progression work on Land gives a stronger **one** possible prime in its fourth row; one part uses a two-factor Dickman law on a fixed progression. Here the modulus may grow by a fixed power of the running parameter length with arbitrary known factorization, so that one fixed polynomial-size exponent works for every input. The new statement at fourth position uses no such growing-progression Dickman assumption. [Land's paper](https://github.com/beetree/math_erdos_727/blob/2c0f2bbbbba46f82011a232233bd0c852c197439/erdos_727_partial_proof.tex) · [Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396) · [Fixed-progression four-row repair and exact signed residues](../consecutive-four-repair/README.md)

## Choosing the progression

Write f(t)=840t²+782t+182=2(15t+7)(28t+13). The two affine factors are coprime at every t by 28·7−15·13=1. For each p|W(n) set e=b v_p(W(n)). If p∤15 use 15t+7; otherwise use 28t+13. At odd p prescribe the chosen linear form congruent to p^e mod p^(e+1). At p=2 prescribe 15t+7≡2^(e−1) mod 2^e. These simultaneous classes give 0≤t₀<M, with M≤W(n)^(2b)≤n^(38b), supported exactly on the old primes. They imply the asserted exact valuation in f(t) for every z.

At p|M the map z↦f(t₀+Mz)+c has p-adically uniform free digits after depth v_p(M)+v_p(f'(t₀)). Indeed the difference quotient before the outer M equals f'(t₀)+840M(z+z'); the derivative has valuation zero at odd p, from f'(t₀)²−3360f(t₀)=4, and exactly one at p=2. This dominates the quadratic correction at every such p. All fixed lower digits may depend on n. Sample modulo p^J with J=⌊(1/2)log_p Z⌋, costing at most Z^(−1/2) in total variation per p. Each of the nineteen row valuations is at most v_p(M)+1+u outside a set of proportion ≤19p^(−u), for integer u≤J, by the uniform output digits. Take u a sufficiently small positive fraction of log_p Z. Since v_p(M)≤38b log_p n and Z≥n^C, the full 19-row demand is below a small fraction of J if C is large. The J independent free digits each give a carry with probability ≥1/3. A binomial tail proves that the entire W(m) pays at this old p except with probability O(exp(−a log_p Z)+Z^(−1/2)) for some a>0. There are ≤19·2^(j+1) old primes with 2^j≤log_p n<2^(j+1), by W(n)≤n^19. Thus their total upper failure is arbitrarily small on increasing C, uniformly in n. This deals with the movement of the modulus primes, including every prime ≤19.

## Other primes within the parameter scale

Write x=840t+391, so m=c+(x²−1)/840. Set β=log p/log Z and μ=log M/log Z, with μ≤38b/C. At each p∤M the transformation z↦t₀+Mz is invertible mod every power of p. The root counts of all 19 rows and all six signed linear factors are therefore those of Land's fixed polynomial, independently of the growing progression. Square incidences for good p>A through p≤2Z cost O(∑_{p>A}p⁻²+π(2Z)/Z) by Hensel lifting, uniformly. Fixed exceptional primes outside M have vanishing failure cost uniformly, because the input is uniform modulo each fixed p^h and f is fixed. This includes any fixed discriminant or resultant primes. For tiny positive β the same uniform complete-period proof through p^h≤Z^(1/2) applies on simple roots, and its harmonic lower-tail cost tends to zero with the trimming exponent.

For β<1/2 the second through ⌊2/β⌋ cuts are jointly free on each allowed simple root. On z=r+p v, a Fourier vector with highest coordinate J≥3 has quadratic leading coefficient of exact reduced denominator p^(J−2) up to fixed multipliers, since p∤840M. Weyl's inequality saves a power uniformly in the progression coefficients. The second coordinate alone has linear coefficient M f'(t₀+Mr)/p mod one; its denominator is exactly p at all the remaining good roots, and Z/p≫p on compact shells below 1/2. Thus one irreducible or linear label costs at most

    S(B)=∫₀ᴮ 2^(1−⌊2/s⌋) ds/s

up to a cutoff B≤1/2. The harmonic root mean equals one on each rational irreducible factor, from the fixed root fields; deleting the primes of M only decreases the upper loss.

Above β=(1+μ)/2, on a split root x=s+p h for s=±1,±29,±41, one has m/p²=h²/840+2s h/(840p)+O(1/p²). Here x≍MZ, so the perturbation tends to zero with sign s on trimmed bands, uniformly when μ is replaced by its fixed upper bound 38b/C. The rational phase is determined only by x≡391 mod 840 and p mod 840. The six signed bad proportions are 1/3,0,1/3,0,0,1/6 respectively. In the middle band β<2/3 the third coordinate is also free by quadratic Weyl, since p≪(Z/p)². The uncertainty in [1/2,(1+38b/C)/2] costs O(b/C) by the fixed prime harmonic bound. Count the high band up to Z by the fixed-modulus prime number theorem. Thus the six within-scale losses are bounded, up to an arbitrarily small error, by

    6S(1/2) + (5/6)(log(3/2)+(1/2)log(4/3)).

The poles in the Fourier argument depend only on small fixed multipliers and the omitted M-primes. Moduli can vary from seed to seed while all Weyl cancellation and rounding bounds retain the same constants.

## Linear factors above Z

A split affine factor has the form Az+B with A=O(M), |B|=O(M). Here A is a fixed positive multiple of M and thus |B|=O(A). Divide both by their gcd; primes of that gcd divide either M or fixed coefficient primes and are already treated. Write az+b for the primitive form, with |b|=O(a). If a prime p>Z divides it then h=(az+b)/p≤C₀a, (h,a)=1 and p≡b h^(−1) mod a. Brun–Titchmarsh gives, for each h, O(aZ/[h φ(a)log Z]) such primes: its upper endpoint is O(aZ/h), and log(Z/h)≫log Z if M≤Z^ε with ε small. Each prime and h determine at most one z. Partial Möbius inversion at C₀a gives

    [a/φ(a)] ∑_{h≤C₀a,(h,a)=1} 1/h
       ≤ log(C₀a)+O(1)+∑_{q|a} log q/(q−1)+O(2^ω(a)/φ(a))
       ≪ 1+log a,

with q prime. This follows by expanding H_{⌊C₀a/d⌋}=log(C₀a/d)+γ+O(d/a) over d|a (increase C₀ to ≥1). As 2^ω(a)/φ(a)≤2, the estimate is uniform. Consequently the loss beyond Z for each signed branch is O((1+log M)/log Z), which tends to an arbitrarily small fixed bound on choosing C large. The a=1 case follows from the same count, or the ordinary prime upper bound. [Montgomery–Vaughan, The large sieve, Brun–Titchmarsh bound](https://doi.org/10.1112/S0025579300004708)

## The additional positions

Other sites have discriminants proportional to 1+840(j−c), all nonzero, and the only additional positive square in the allowed range is at j−c=6. Thus there are at most 17 labels on the other sixteen sites. For a fixed desired exponent θ, log m/log Z≤2+2μ+o(1). The sum of their truncated failures through m^θ costs at most 17S(2θ)+o_{C→∞}(1) for 2θ<1/2, by the extra small band and continuity. This gives the first five lines of the table.

For the fourth position let q(t)=f(t)−3, or f(t)+1 if c=16. Its quadratic discriminant Δ is respectively 4·2521 or −4·839, neither a square. The second coordinate is free in harmonic root average for all β<1, uniformly for the moving M. Indeed a nonzero Fourier mode there alone has linear increment hM f'(t₀+Mr)/p, whose numerator y mod p satisfies y²≡h²M²Δ mod p. In a dyadic prime block p≈P, near-integer increments with |y|≤P Z^(−a), using centered residues, require p to divide the nonzero integer y²−h²M²Δ. This is of polynomial size in Z uniformly in M, so each y accounts for O(1) primes on a compact power band. There are O(1+P Z^(−a)) such y. At all other p a geometric sum along v costs O(Z^a)=o(Z/p) for the trimmed β<1 when a is chosen small. Higher nonzero Fourier modes use the previous degree-two argument. This is the algebraic near-resonance test of ritikx01 #457605 with the multiplier retained in its norm. The ordinary harmonic root mean of q is one.

Charging S(4/5) controls the fourth row through Z^(4/5). Since m=O(M²Z²), three larger prime factors, even with multiplicity, cannot occur for sufficiently small μ. Thus its repair has at most two prime factors. On the remaining fifteen positions the cutoff m^(1/8) costs ≤16S(1/4)+o_{C→∞}(1). The lower bound exceeds 0.01727 before these arbitrarily small transfer losses.

Finally the whole repair can be made squarefree at arbitrarily small additional cost uniformly in n. Any p²|m−j with p>Z forces the complementary divisor to be ≤O(M²). Choose a small fixed u>0 and a fixed v>0 much smaller than one, with 2μ<u<v. A row with any prime divisor in (Z^u,Z^v) therefore has no such p². The exceptional proportion with no prime in this band can be made arbitrarily small for each of the nineteen rows, uniformly. One elementary proof uses even Bonferroni order 2h. Choose a desired large finite harmonic mean λ₀ first, then 2h so large that the order-2h Taylor upper bound for exp(−λ₀) is tiny. Choose v<1/(4h) and u=v exp(−λ₀). Every row has at least one fixed rational irreducible label whose prime-root harmonic mean on that band tends to λ₀. Since M<Z^u, none of these primes divides M. For each j≤2h, CRT over the prime tuples gives the factorial moment tending uniformly to λ₀^j, with total normalized rounding error O(Z^(2hv−1)) times fixed constants and negligible diagonal. Increase C to ensure 2μ<u with strict margin. Primes p≤Z with p² incidences were already discarded above arbitrarily large fixed thresholds; all lower fixed primes and the M-primes pay. This proves the squarefree assertion. The same reasoning may be appended to any table line within its strict margin.

The finite scripts recompute the margins and perform the exact CRT absorption on all 88 primes of Salofe's enlarged input. The asymptotic transfer and size bounds are written proofs.

## An infinite chain from every seed

Set c=0 and fix b≥2. Starting at **any** n₀>18, repeatedly choose one of the extensions in the m^(9/50) row of the table, including its squarefree-repair refinement. This gives infinitely many choices at each stage, and by using the prescribed polynomial-size block we may also insist n_j<n_(j+1)≤n_j^K for one fixed K (enlarge K to absorb the fixed initial threshold). At every stage the first three rows of n_(j+1) are completely paid, all nineteen pay through n_(j+1)^(9/50), and W(n_j)^b divides n_(j+1) exactly on all its prime factors. The W(n_j) form a divisibility chain. For an old p>18 its valuation in W(n_(j+1)) is exactly b times its old valuation. For p≤18 it is exactly b times its old valuation plus v_p(18!). Indeed b v_p(W(n_j))>max_{1≤i≤18}v_p(i), using 19!|W(n_j) and b≥2. Thus n_(j+1)−i has the same valuation as i at every small p.

Each stage introduces at least nineteen distinct new primes. One comes from the nontrivial quotient n_(j+1)/W(n_j)^b. For i=1,…,18 take a prime of n_(j+1)/i−1, an integer >1 since 19! divides the anchor. None of these primes divides W(n_j) by the exact small valuations above and the congruence n_(j+1)≡0 at every old prime. They are pairwise distinct across sites because a common prime must divide a difference no larger than 18 and so would be old. Likewise the quotient at the anchor cannot share one of them. At least three of these new primes occur at completely paid rows immediately, and all nineteen are absorbed and paid at the next stage. This is an infinite divisibility chain of larger endpoints, with three complete rows at each step.

The [dyadic linear source](../primorial-source/README.md) gives a different population, with one complete anchor and all new positions tested through the parameter height times a logarithmic factor. With a padded primorial multiplier, a single coefficient pays the full old stretched product on more than 99.9993% of a dyad at dilation exponent twenty.
