# Two leaves in ternary layers with many index primes 2 modulo 3

Let M be squarefree and odd, with at least two prime factors 2 modulo 3 and no prime factor 1 modulo 3. The factor 3 itself is optional. For t≥1 put Y=Φ_(2M)(3^t) and H=1+ν₂(t)+Σ_(p|M)ν₂(p−1). If j=ν₃(t) and H meets the threshold below, Y has at least two ordinary terminal leaves with stopping primes 2 and 3.

| j | auxiliary prime ℓ | 3^(2·3^j) modulo ℓ | two possible halving indices | sufficient H |
|---:|---:|---:|---:|---:|
| 0 | 13 | 9 | 9, 7 | 10 |
| 1 | 19 | 7 | 5, 8 | 9 |
| 2 | 19441 | 241 | 720, 1530 | 1531 |
| 3 | 163 | 58 | 145, 118 | 146 |
| 4 | 59779 | 56471 | 5330, 2009 | 5331 |
| 5 | 58321 | 30624 | 8650, 13510 | 13511 |

For instance, suppose every odd prime dividing e is either 3 or 2 modulo 3, with ν₃(e)≤2. Write A=oddpart(e) and let r be the number of its distinct primes 2 modulo 3. Then

    L(3^e+1) ≥ τ(A) [2 − 2^(−r) Σ_(i=0)^8 binomial(r,i)] − 1.

As r→∞ this gives two leaves per divisor in the limit, without restrictions on the sizes or multiplicities of the other prime factors. For ν₃(e)≤6 the same limiting claim holds with 13509 in place of 8.

## The forced halving interval

The [exact Jordan valuation](ExactCyclotomicJordanValuation.md) gives H=ν₂(Y−1). Also 3|Y−1 since the constant term is one. Under a single-path assumption, for every 0≤i<H the integer

    1 + (Y−1)/2^i

must be 1 or an ordinary prime. This follows by ordinary successor descent because each intervening shift strips just one two and no three. Whenever 2^i≡1−Y modulo ℓ in this interval, the corresponding integer is divisible by ℓ. It exceeds ℓ: H gives 2^H≤2tφ(M), whereas the complex-root product gives Y>(3^t−1)^φ(M)≥2^(tφ(M)). Here φ(M)≥40 since the two smallest primes 2 modulo 3 greater than three are 5 and 11. Thus (Y−1)/2^H>59779, covering the entire table.

## The two cube roots

Write v=3^t modulo ℓ. For the chosen auxiliary prime, w=3^(2·3^j) has order three. Thus v is of order three or six, and v² is w or w². Every index prime p besides 3 is 5 modulo 6 and acts as inversion on v and v⁻¹. Begin with X+1 and adjoin these primes using f(X^p)/f(X). On the pair of arguments, the map is (b,c)↦(c/b,b/c). The first pair is (v⁻¹,v), the second is (v²,v⁻²) and each later pair is unchanged since v⁶=1. All denominators are units.

If the index 3 is present, adjoin it last. Writing N=M/3, the numerator Φ_(2N)(v³) is one: v³ is ±1 and N has at least two distinct odd primes. Thus this adjunction inverts the output. Therefore Y is one of w,w² in both cases. The two listed halving indices i satisfy 2^i≡1−w or 1−w² modulo ℓ, respectively.

The [Lean packet](ternary-cubic-order-layers.zip) verifies the arbitrary-field inversion formula, the forced-prefix obstruction at every i, and the six primality and modular-power rows. The cyclotomic specialization, exact-valuation input and divisor count are written. The modular-power checker computes by squaring and does not factor a ternary seed.

## Counting the divisor indices

Every d|A, d>1, contributes the ordinary forest of Φ_(2M)(3^t) with M=rad(d) and t=2^ν₂(e) d/M. This factor exceeds one and is coprime to six, hence it gives at least one leaf. The d=1 factor can lack a leaf only when the full baseline is lowered by one. If ν₃(e)≤2 then ν₃(t)≤1. Selecting at least nine distinct primes 2 modulo 3 ensures H≥10, so the second leaf follows for every such d. For a uniformly selected divisor, inclusion of the different index primes is independent, each with probability at least one half. Hence the probability of selecting fewer than nine is at most the displayed binomial tail. For ν₃(e)≤6 one has ν₃(t)≤5; selection of at least 13510 primes ensures H≥13511. These bounds concern the ordinary forest of one donor and permit arbitrary exterior components.
