# A common divisor throughout a power-length interval of binomials

In the [uniform extension theorem](README.md), prescribe in addition any 0<γ<1. One may choose the constants so that, for the same lower input fraction 1−δ on **every** moving seed n,

    W(n)^b | B(m+a)          for every integer |a|≤m^γ,

and, simultaneously, v_p(B(m+a))≥b v_p(W(m)) at every prime p≤Z log Z/log log Z throughout this interval. This last demand is the fixed central window W(m). At a translated endpoint its own window W(m+a) generally introduces other primes. The primary cap still holds for all prime powers in W(m).

For example, each multiple a of W(n)² in the interval also retains every n−i with its old valuations in the reversed row at m+a. Indeed the additional summand a/(n−i) is divisible by every prime of W(n), so the new row cofactor is still −1 at those primes, and the usual row-difference argument gives pairwise coprime new cofactors. Taking C large and Z of order n^C gives a positive power of m distinct choices of a. Every one pays the same whole W(n)^b in its own central binomial. No individual prime factorization of the moving input is used to choose the polynomial coefficients.

## Stable upper-half cuts

Put ρ=(1+γ)/2 and λ=ρL. Choose the compatible indices so that L is large, as specified below. After D=∑e_i is fixed, take C large enough that γ(L+D/C)<λ. Since H(n)=O(n^D) and Z≤z<2Z, eventually m^γ<Z^λ uniformly in n≤Z^(1/C).

A cut at p^j≥Z^(λ+ε₀) whose fractional part at the center lies in [1/2+η,1−η] remains an upper-half cut for every integer shift of absolute value ≤m^γ, for any fixed η>0. On trimmed compact prime bands one may instead simply require jβ>λ with a strict margin and then shrink the trimming. At non-old roots the extra-coordinate argument in the main proof therefore gives at least

    h(β)=⌊L/β⌋−max(L,⌊λ/β⌋)

jointly uniform stable cuts on those bands. Use success probability 1/2−2η per cut, then let η decrease to zero after fixing a small lower exponent. For β≥ρ the original failure integral is bounded by 2b/L. For β<ρ the number of stable cuts is at least ⌊(L−λ)/β⌋. Consequently the extra integral is at most

    ∑_{r≥⌊L(1−ρ)/ρ⌋} log(1+1/r) Pr(Bin(r,1/2)<b)
       ≪_{b,ρ} (1+L)^b 2^(−L(1−ρ)/ρ).

The first shell may be partial, which can only lower its integral. Multiply the two estimates by wτ(L) using the uniform harmonic root bound. Enlarging L by one new prime of arbitrarily large size doubles τ(L), so the sum of the two error bounds can be made <δ/4.

## Uniform control at small bases

The stable cuts must now lie above Z^λ even for fixed p. Complete periods near the units digit alone do not provide them. Here is a high-digit discrepancy estimate sufficient for these primes and for the moving old input.

Fix L and 0<λ<L. There exist ε,c₁,c₂,c₃>0 depending only on L,λ with the following property. Let p≤Z^ε. At an old prime write s=v_p(H(n)) and sample z on its full dyadic interval. At a non-old prime put s=0, fix a unit root z=r mod p of an output row, and sample z on that progression. Except on a relative fraction

    O(exp(−c₁ log_p Z)+Z^(−c₂)),

there are ≥c₃ log_p Z cuts of m above Z^(λ+ε) whose fractional parts lie in [5/8,7/8]. The constants are uniform in n, p, the chosen root and s. The lower bound assumes log_p Z is larger than a sufficiently large constant, which is ensured by decreasing ε. The old-prime estimate uses no conditional root count.

To prove this choose a fixed τ>0 with λ+4τ<L, and J=⌊(λ+3τ)log_p Z⌋. For the old prime study U={m/p^(s+J)} on the full parameter interval. Its degree-L coefficient has exact denominator p^J. For a non-old root, parametrizing z=r+p v, study U={m/p^J}; its degree-L coefficient has exact denominator p^(J−L). For ε small and integer frequencies 1≤h≤Z^a with a sufficiently small fixed a>0, the reduced denominator at frequency h is at least Z^(λ+2τ−Lε−a) and at most Z^(λ+3τ). The latter is smaller than (Z/p)^L by a fixed power of Z. Classical Weyl's inequality, applied to the exact rational leading coefficient, and Erdős–Turán therefore give discrepancy O(Z^(−c)) for some fixed c>0 uniformly throughout both cases. Decrease ε if necessary. The estimates depend on the sizes of the reduced denominators, so the unknown residue of the arbitrarily varying multiplier is harmless. [Weyl's inequality, classical form recorded in Heath-Brown §1](https://arxiv.org/abs/1601.04493)

Choose 0<κ<min(τ,c/3) and take K=⌊κ log_p Z⌋. On uniform U in [0,1), use disjoint blocks of four base-p digits among the first K. For each block, an interval of p⁴-adic cells wholly inside [5/8,7/8] occupies proportion at least 1/4−2/p⁴≥1/8. When the block succeeds the corresponding fraction {p^j U} lies in that interval; each such fraction is a different Kummer cut modulus among p^(s+J),…,p^(s+J−K+1). The smallest of these exceeds Z^(λ+τ) if ε<τ, and hence also exceeds Z^(λ+ε). Independent blocks and a binomial lower-tail bound show that fewer than c₃ log_p Z robust carries occupy O(exp(−c₁ log_p Z)) Lebesgue measure, for suitable positive constants. The bad event is a union of at most p^K≤Z^κ intervals. Thus the discrepancy estimate transfers this with an additional O(Z^(−c+κ)) error. For the non-old progression its natural number of representatives is ≍Z/p, uniformly in the residue. This proves the claim.

Take C so large that 1/C<ε and bw/C<c₃. Every old p≤n is covered, and bv_p(W(n))≤(bw/C)log_p Z. Sum over the actual old divisors by the log_p n bands in the main proof. For new p≤Z^ε outside a fixed initial list, repeated valuations cost the same Hensel upper bound as before. There are ≤wL simple roots modulo each p. On primes with β in (0,ε') the resulting upper failure sum is O_{w,L}(∑_{j≥0} exp(−c₁2^j/ε'))+o(1), by bounded prime harmonic mass on each dyadic exponent shell; this vanishes as ε' decreases. The power discrepancy errors are uniform and summable after multiplication by the root weights O(wL/p). Use compact Weyl bands on the interval from ε' to 1.

For a fixed non-old p, even p|L, valuation demand exceeding c₃ log_p Z/b has probability tending to zero uniformly in n. This follows by the unit-power ball calculation of the main proof, or by counting solutions to the row equation modulo p^h with h a sufficiently small positive multiple of log_p Z. The upper-digit discrepancy estimate works on each unit residue independently of whether that residue was simple. Fixed old primes have already been treated. Combining these estimates and using a strict margin in choosing L,C proves the simultaneous interval statement.

## Low primes on the translated windows themselves

There is also a positive fixed exponent θ for the actual changing windows on most of the translations a divisible by M=W(n)². Fix any additional loss tolerance ξ>0. For every good center above, take 0≤j≤K=⌊m^γ/M⌋ and m_j=m+Mj. With sufficiently large C one has K≥m^(γ/2) uniformly in n and Z. At all old primes the exact row valuations persist and are paid throughout. At every p∤M the translate is an invertible linear progression in j modulo p^h. Thus, uniformly in the center and stride, at least a fraction 1−ξ of these j satisfy

    v_p(B(m_j)) ≥ b v_p(W(m_j))       for every p≤m^θ.

For completeness take p≤K^u, with u sufficiently small. For fixed primes the finite-digit probability of any failure tends to zero uniformly since m_j is uniform modulo every fixed p^h up to rounding. More explicitly the demand beyond depth h has probability O_w(p^(−h/w)) and the next independent digits give the required carries. At p>A>w, discard moving square hits with total O(w∑_{p>A}p^(−2)+wπ(K^u)/K). Conditional on one row hit the residues through p^h, h=⌊(1/2)log_p K⌋, are uniform; the total unconditional period-rounding error is O(K^(−1/2)π(K^u)). The chance of fewer than b carries among the h−1 free digits is O_b(exp(−c log_p K)), giving total O_{b,w}(∑_{j≥0} exp(−c2^j/u)) on harmonic exponent shells. First choose A large, then u small, then K large. Taking θ=uγ/2 works up to a harmless strict decrease. This estimates each translated window's own primes; primary-power cap <m^α is established for the original central window.
