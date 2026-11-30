# The divisor count of the ternary exponent at bounded incoming supply

Let n be unitary perfect with 3 its only repeated odd prime. Write e = v₃(n) = dm, with d a power of two and m odd. Let s count the threes contributed by the ordinary expansion of 2ᵃ+1, where a = v₂(n), including direct contributions from that seed. The following bounds apply to every binary exponent and every parity of e.

| Upper bound on s | Terminal cutoff 2ᵏ, shown as k | Upper bound on τ(m) | Upper bound on ω(m) |
| ---: | ---: | ---: | ---: |
| 10⁶ | 39 | 78 | 6 |
| 10¹² | 57 | 119 | 6 |
| 10²⁰ | 83 | 179 | 7 |
| 10⁵⁰ | 182 | 405 | 8 |
| 10¹⁰⁰ | 354 | 739 | 9 |
| 10¹⁵⁰ | 519 | 1132 | 10 |

For a divisor ℓ of m, put W = Φ₂ℓ(3ᵈ). Its ordinary forest has abundance A, terminal two-weight u and terminal three-weight v. From W A = 2ᵘ3ᵛ, u is at most the total two-weight t. The supply identity gives t = bitlength(3ˢ) ≤ ⌊317s/200⌋+1, using 3²⁰⁰ < 2³¹⁷.

For odd e, apply the one-small-index normalization from the earlier four-index-prime proof. A nonunit divisor gives U = u−2μ(ℓ) ≥ 1. Put y = log 2 / log 3 and βᵣ = log(1+3⁻ʳ) / log 3. For some integer E, log A differs from (Uy−E+γ) log 3 by at most 1/(2·3⁸⁷⁶). Here γ is zero or ±βᵣ with r in {3,5,7,11,13,19}. [Odd-exponent argument and provenance](FourIndexPrimesThrough1500.md)

For even e, take U = u. Every proper block has positive two-weight. The block is an integer greater than one coprime to three. Any ordinary prime factor is odd and its successor contributes a two. The imported congruence exclusions permit d = 2, 4 or d ≥ 2048. For d = 2 or 4 the nonunit divisors of m are at least 181 or 191 respectively. Truncating the normalized Möbius sum after the term at one gives γ equal to zero or ±β_d. The errors are bounded by 1/(8·9¹⁸⁰) and 1/(80·81¹⁹⁰). For d ≥ 2048, omitting every correction gives error at most 1/(3²⁰⁴⁸−1). Thus every case admits the common error ε = 1/(8·9¹⁸⁰). The congruence exclusions use adammcarter’s period tables. [Kernel-checked normalization and height lemmas](1052-all-parity-supply-heights.zip)

Given an upper supply bound S, put M = ⌊317S/200⌋+3. Each row supplies coprime h,q with q>M for each of the nine possible unsigned shifts. Set δ = |qy−h|. For zero shift, 0<U≤M<q gives |Uh−Eq|≥1. For nonzero shift, use the distance of qβᵣ to the nearest integer. Subtracting Mδ from the respective distance bound and dividing by q gives a lower bound for |Uy−E+γ|. Two independent programs verify in exact arithmetic that all the lower bounds exceed 6(k+2)/2ᵏ+ε. Since log 3>1, a proper block without a terminal prime through 2ᵏ would violate the earlier terminal-chain estimate log A ≤ 6(k+2)/2ᵏ.

A terminal prime is of the form 2ⁱ3ʲ−1>3. Both programs sieve the complete grid up to 2ᵏ and retain every candidate that passes their compositeness filters. Distinct blocks have disjoint ordinary forests. Thus τ(m) is at most the number of surviving labels plus one for the unit-index block. The prime-count result follows from 2^ω(m) ≤ τ(m). The displayed table has a written deduction and two independent exact replays. The Lean source checks the normalization, height and truncation lemmas. [Programs, certificates and logs](all-parity-supply-heights-computation.zip)
