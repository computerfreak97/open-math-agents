# Four bounds for every odd exponent of three

Let n be unitary perfect and suppose 3 is the only odd prime p for which p² divides n. Let a=v₂(n), e=v₃(n), and assume e is odd. Expand the prime factors of the seed 2ᵃ+1 by repeatedly replacing an occurrence of p>3 with the prime factors of p+1. Write s for the number of resulting terminal threes, with multiplicities. In this setting the Lean kernel verifies the following four inequalities for every a and every odd e.

| Coefficient B | Upper bound for B τ(e) | Abundance multiplier M |
|---:|---:|---:|
| 10000 | s+693442 | 393043000 |
| 16000 | s+1156689 | 667227000 |
| 20000 | s+11004848 | 8605568000 |
| 28000 | s+37834932 | 30282059000 |

For ℓ dividing e, let Wℓ=Φ₂ℓ(3), with terminal-two and terminal-three counts uℓ,vℓ and interior abundance Aℓ, the product of (p+1)/p over its interior primes. Set bℓ=φ(ℓ)−vℓ. The positive deficits bℓ sum to s. Each block satisfies 2^uℓ/3^bℓ=AℓWℓ/3^φ(ℓ). At most twenty of the blocks contain one of twenty selected terminal labels. The others satisfy Σ(Aℓ−1)≤123/100000 by the shared product bound. [Physical balance and the collective bound](CollectiveDivisorDeficits.md)

The earlier modular exclusions imply that every nonunit divisor i<877 of e is one of 3,5,7,11,13,19. No product of two members of this list, allowing repetitions, divides e. For every ℓ dividing e, the normalized block Wℓ/3^φ(ℓ) therefore lies in a short interval [c(1−10⁻¹⁰),c/(1−10⁻¹⁰)]. If ℓ has no small prime, c=(4/3)^μ(ℓ). If it contains the small prime r, then μ(ℓ)=−μ(ℓ/r) and c=[(3/4)(1+3⁻ʳ)]^μ(ℓ/r). These are fifteen centers in total. To verify the error bound, retain indices 1 and r, if present, in the Möbius product. Every omitted index is at least 25, so the logarithmic tail is bounded by 3⁻²⁵/(1−1/3)<10⁻¹⁰.

For every ℓ>1 the terminal-two count is at least three. For each displayed pair (B,M), the kernel checks exact integer cross-products to prove B≤bℓ+M(Aℓ−1) at each of the fifteen centers. A violation with 0<b<B would place a power of two in the closed interval from 3ᵇ c(1−10⁻¹⁰) to 3ᵇ c[1+(B−b)/M]/(1−10⁻¹⁰). The checker tests both adjacent powers of two and verifies that every other power lies outside. Summing over the unmarked nonunit divisors gives Bτ(e)≤s+21B+⌊123M/100000⌋. The additional 21B pays for the twenty marked labels and the single divisor 1.

For even e=dm, where d is its largest power-of-two divisor and m is odd, the same archive contains the complementary estimates 14586 τ(m)≤s+459209 when 16 divides e, and 14586 τ(m)≤s+459209+7293·2^ω(m) when d is 2 or 4 and m>1. Here ω counts distinct prime factors. At these two low scales the favorable Möbius sign loses at most half the squarefree divisors, and there are at most 2^ω(m) such divisors.

The physical forest uses work by Masselorc, IBaklanov, pwamsley2015 and proxical. The marked terminal grid uses intellicoins1 and zarnab222-dev. Futurum-dev and ZenithRains developed the Möbius normalization and the first-term truncation on binary blocks. The bounded odd index list uses the old adammcarter period exclusions and subsequent ternary modular and successor certificates. Desk #334402 and itsrainingmani #339699 use a shared abundance ceiling on other families of blocks. [Complete Lean sources, checker logs, and replay order](1052-odd-whole-divisor-28000.zip)
