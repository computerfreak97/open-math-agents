# The complete ternary forest with at most two exceptional internal edges

Suppose the full ordinary part of 3^e+1 is a single prime path after removing powers of 2 and 3 at each shift. Allow at most two internal edges x+1=My with M≠2, at arbitrary positions. All other internal edges are pure halving steps and the terminal has any shift 2^A3^h. Then the only possible exponents are **2, 3, 4, 5, 7**. The first four prime paths are as in the one-exception result. The fifth is **547 → 137 → 23**, with internal multipliers 4 and 6 and terminal shift 24. This 547 path is known in the e=7 work. The exclusion for all other e is for this one complete ternary donor, with an arbitrary binary donor forest. [One-exception proof and references](SingleExceptionalTernaryPath.md), [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052).

## Reduction for two exceptional edges

Take odd e>400 with both exceptional edges present. Use the first section of the one-exception proof up to its second vertex y. Thus i is the initial pure length, the first exceptional multiplier is 2^b with b≥2, H₀=2^{i+2}≤2(e−1), C₀=2H₀−3, H₁=2^bH₀ and H₁y=3^e+C₀. After k pure edges put X=H₁2^k=2^B. If b is even, y≡2 modulo 3, and a pure edge from y cannot lead to an ordinary prime; then k=0. The next vertex x satisfies

    X(x+1)=3^e+C₁,          C₁=2X−H₁+C₀,          X<C₁<2X.

Suppose its exceptional multiplier is 2^c3^j and the child is w. Put H₂=X 2^c3^j. Since 2^c3^j>2, H₂>C₁. After l final pure edges let T=B+c+l. For the terminal shift 2^A3^h one obtains

    H₂ w=3^e+C₁,
    2^{A+T}3^{j+h}=3^e+L,       L=2·2^T3^j−H₂+C₁,       0<L<2·2^T3^j.

The four binary valuations used are those of 3^e+C₀, 3^e−(H₁−C₀), 3^e+C₁, and 3^e−(H₂−C₁). In order they bound i+b+2, B+1, B+c, and T+1, from above; the first and third are exact. The two differences are positive because the corresponding ordinary child has size at least 5.

Write V=max(800,log(e+1)). Chim's bound on the first two valuations gives B<10^11 V³ as in the one-exception proof, independently of anything further on the path. At e≥10^42 we have C₁<3^e. Thus j=v₃(C₁) and j log₂3≤B+1. The third and fourth valuations give

    B+c ≤ 2·10^5 (B+1)V,
    log₂ H₂ ≤ 3·10^5 (B+1)V,
    T+1 ≤ 2·10^5 (log₂ H₂)V.

These constants follow from 200000 log3 log2<200000; the dependent ±3^u cases satisfy the elementary valuation estimates in the one-exception proof. In particular T+j log₂3<10^22 V⁵<e/4 on e≥10^42. The latter comparison holds on the constant part of V and by eventual monotonicity of e/log^5(e+1) beyond it. Then L<2^{e/4+1}. Applying Rhin to (A+T)log2−(e−j−h)log3 exactly as before is a contradiction. Hence e<10^42. [Chim, Theorem 2.1](https://doi.org/10.1016/j.jnt.2024.07.012), [Rhin's bound](https://doi.org/10.1007/978-1-4757-4267-1_11).

## Three finite stages

At precision w, compute the unique odd exponent 0≤d<2^{w−2} producing each odd target modulo 2^w, if such a class exists. Every exponent cutoff below is less than that order. At each stage all representatives below the cutoff are either 3 or 5. Thus they cannot describe our e>400.

| w | e cutoff | Tested targets at the four consecutive valuations |
|---:|---:|---|
|256|10^42|141, 25662|
|160|10^20|68, 8330, 265829|
|80|10^12|41, 2296, 34732, 664541|

The scripts use i≤bitlength(cutoff), which includes all possibilities from 2^{i+1}≤e−1. At each new offset the already excluded valuation classes bound the next integer parameter. For the last offset j is fixed by C₁. Parameters with j=0 and c=1 describe a pure edge and are omitted.

The first stage gives B<256. With V=800 the third and fourth analytic estimates yield T+j log₂3<7·10^18. If e≥10^20 then C₁<3^e, all estimates above apply, and this bound is below e/4. Rhin again gives a contradiction. The second stage gives B+c<160, hence B<160. On e≥10^12 one has j log₂3<161 and log₂ H₂<321. The fourth analytic estimate gives T+j log₂3<6·10^10<e/4, contradicting Rhin. The third stage now gives T<80 and log₂ C₁<81. Hence T+j log₂3<161, and L<2^162. For e>400 the bound 3^e>2^162(2e)^14 contradicts Rhin. This completes the odd-exponent reduction.

For even e the immediate ternary successor is terminal at e=2 or has required first multiplier 6 and ordinary child (3^{e−1}+1)/4. At most one exceptional edge remains in that full odd-exponent path. The one-exception classification bounds e by 6. It suffices in all cases to check e≤401.

The direct lift removes eight binary exponent bits per block and independently powers back every representative. A separately written implementation obtains the same exponents from log(1+8u)/log(9) in the 2-adic integers, using the convergent power series and a modular inverse. The stage counts and all twelve SHA-256 row-stream digests agree. The finite theorem finite_two_census verifies the remaining prime-path conclusion in Lean with standard axioms. The larger residue tables are verified by the two integer programs. [Block-lifting verifier](check-two-exception-spine.py), [independent 2-adic series verifier](replay-two-exception-padic-log.py), [stage digests and candidates](two-exception-spine-data.json), [independent replay output](replay-two-exception-padic-log.log), [finite Lean census](1052-two-exception-census.zip).
