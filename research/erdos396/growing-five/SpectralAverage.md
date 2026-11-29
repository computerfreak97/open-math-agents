# Averaging the positive-discriminant progression sieve over levels

Keep the fixed d>0 nonsquare and the arbitrary b mod A, A≤T^ε, H₀≥T^(1−ε) of [the pointwise estimate](Spectral.md). For any fixed tolerance one can take ε sufficiently small so that on compact bands of 1≤β≤5/4 the normalized prime-incidence upper measure has majorant

    2 dβ/kₐ(β),      kₐ(β)=(1/2−θβ)/(1−2θ),      θ=7/64.

At every fixed CT the lower proportion with all prime-primary parts of t²−d below the cutoff exceeds **9.9307%**. For every σ>82/107 there is a positive uniform relative proportion with all primary parts below T^σ. The exponent 82/107 already arises by feeding the de la Bretèche–Drappeau level into Harman's earlier smooth-value argument on n²+1; Harman's improved 2024 argument gives 0.567 on that unrestricted sequence. The new parameter assertions here concern fixed positive discriminant, a moving arbitrarily prescribed residue and power-short intervals. They transfer quantitative carry estimates on the original quartic. [Harman (2024)](https://doi.org/10.4064/aa230710-18-12) · [de la Bretèche–Drappeau, Lemma 8.3(8.7) and §8.1.12](https://drappeau.perso.math.cnrs.fr/documents/friable-consec-jems-prefinal-fix1.pdf) · [Drappeau, Lemmas 4.9–4.10](https://arxiv.org/abs/1504.05549)

## Keeping the short interval in the Fourier sum

Fix a radial cell and a dyadic range E<e≤2E of sieve indices. All support and derivative factors polynomial in A,J and T^η are denoted by U as in the pointwise argument. The circle interval for the roots has length ℓ≪T/P, P≍T^β. Its two endpoints, after the smooth radial subdivision, can be taken independent of e and of its permitted cosets. For upper or lower bounds enlarge or shrink the circle interval by Δ=(T/P)T^(−δ) and convolve with a nonnegative integral-one smooth kernel supported in [−Δ,Δ]. The main-term error is O(ΔP/e) up to divisor factors. If the minorizing interval is empty its missing main mass is at most this same amount. Taking K=(P/T)T^(2δ), the tail beyond K is negligible by the rapid Fourier decay of the kernel, taking enough fixed derivatives. The fixed number of wraps when P is a fixed multiple of T is harmless.

In each dyadic h-block R<|h|≤2R the factor from the interval, after normalizing the h sum by 1/R, is O(min(RT/P,1)). For R≤P/T express the interval coefficient as its length times the integral of e(−h(α+sℓ)), 0≤s≤1. Otherwise express it as the difference of its two endpoint phases divided by 2πih. The mollifier Fourier factor is smooth in h/R with bounded derivatives of every fixed order, uniformly even for RΔ≥1 by rapid decay. The endpoint phases can be absorbed into a common scaling translation at infinity for all levels. In obtaining this common phase it is important to use the actual signed Fourier coefficients of the interval before taking absolute values over sieve indices. Erdős–Turán with independently chosen signs for each index would not give this average.

For E≤K we may keep [the pointwise spectral estimate](Spectral.md). Its total spectral error is ≪U P^(1/2+θ)(K^(1−2θ)+K^(3/4−2θ)). At β≤5/4 its limiting exponent is at most (1/2+θ)·5/4+(1−2θ)/4=245/256<1. The interval and shear errors are treated as before. Hence suppose E>K and in particular R≤E up to fixed dyadic factors. This is the part where averaging improves the sieve level.

## Common scaling in the exceptional large sieve

Use the same group Γ₀(eA²), even characters modulo A, and singular cusps of denominator dividing A² as in the pointwise proof. In the dyadic dual block |n|≍N, N≤EU, the outside factor is ≪U√(P/E). The squared n-side spectral norm is bounded by UN(1+N/E) at every permitted cusp. The h coefficients now form a common interval with a fixed additive phase; we record why this remains true after separating the test functions.

In de la Bretèche–Drappeau (8.28)–(8.33), the pre-Kuznetsov weight G(γ,n) is independent of h. In the Fourier separation in n one has exactly F_h(x,z)=F_R(x√(R/h),z) and X_h=X_R√(h/R). Thus the normalized test at h has the form φ_R(x√(R/h)) for fixed auxiliary Fourier variable z. Add a smooth cutoff in h/R supported in (1/2,3), equal to one on the dyadic block, and Fourier-expand this smooth function of h/R. Its transformed x derivatives have the usual fixed-order bounds at X_R, multiplied by (1+|τ|)^−j for any prescribed fixed j, by integrating by parts. Include smooth interval and mollifier coefficients in this same step. The remaining phase is e(τh/R). It is independent of e for each fixed τ. The Fourier integrals can be majorized with common integrable weights, retaining this phase inside the positive spectral norm; the n-side translation coming from z is a coefficient of modulus one on that side. No test-function Fourier phase depending on the cusp is needed on the h side.

The regular h-side squared norm for the h average is ≪U/R by the ordinary large sieve, since R≤E. At exceptional eigenvalue r=iν its squared Bessel bound supplies a weight Y^(2ν), with Y≪U EP/(RN); this follows from X_R²≍RN/(EP) up to the already allowed powers of A. Use Drappeau Lemma 4.10 with the same character modulo A at all levels, the characteristic sequence of an interval in [R,2R] and the common translated scaling at infinity. That lemma explicitly allows scaling matrices chosen independently of the level, and the translation used to absorb e(th) is the one in de la Bretèche–Drappeau §8.1.12. More explicitly, write

    E_q(Y)=Σ_{f exceptional at level q} Y^(2ν_f) |Σ_{h in the interval} √h ρ_{f,∞}(h)|².

All summands are positive. Bound the sum over the levels eA² and each fixed character by the unrestricted sum over multiples of A through 2EA². At Y₀=E²/R≥1 the lemma gives Σ_e E_{eA²}(Y₀)≪U ER because Q/A, R and √(RY₀) are all O(A^O(1)E). Above Y₀ use ν_f≤θ, so the average per e of the **normalized squared h norm** is at most

    (U/R)·(1+(P/(EN))^(2θ)).

The same upper bound covers the regular norm. There are ≤A^O(1)τ(e)^O(1) cosets and characters, and the n norm has the stated uniform estimate for all of them. For the h norm, bound each cusp-dependent Bessel transform by its positive ν-dependent envelope above, keeping the common h Fourier phases before using the lemma. The extra multiplicity fits in U. This step only averages the positive norm at infinity; it need not compare Fourier coefficients at inequivalent moving cusps.

Cauchy–Schwarz over e and these spectral factors now bounds the summed dyadic normalized h-block by

    U E √(P/R)·(1+(P/E²)^θ).

Indeed the surviving power of N before maximizing is at least 1/2−θ, and N≤EU. The factor min(RT/P,1) from the interval is largest after multiplication by R^(−1/2) at R=P/T. Thus the nonzero spectral contribution, summed over all h-blocks and over levels E≤D, is

    ≪ U √T · P^θ D^(1−2θ),     D≤√P.

The zero-mode and high-|n| tails of the completed Kloosterman expression admit the same pointwise bounds as before. The Hooley replacement costs ≪UDK, and β−1+kₐ(β)<1 throughout the range in use. Taking the sieve level D=T^κ with κ immediately below kₐ(β), and choosing the radial, harmonic, derivative and progression losses successively sufficiently small for that strict gap, gives the required absolute sum of remainders. All the omitted congruence-prime factors in the zero harmonic still cancel from the normalized sieve product as before. Lower sieve weights with a marked factor, the primary-part exception and the logarithmic first moment use the same arithmetic arguments as [the balanced calculation](Balanced.md).

## Numerical deductions

The divisor-box inequality 2(1−σ)<kₐ(2−σ) gives σ>82/107 and needs only β<5/4. The optimized incidence calculation has the same endpoint equation as de la Bretèche–Drappeau Theorem 1.2. It suffices to take the rational B=609/500. Then

    cₐ=1−1/B−∫₁ᴮ(1−β/B)·2(1−2θ)/(1/2−θβ) dβ
       =0.0993077286… .

With the upper estimate Q from the [exceptional-factor calculation](SpectralSix.md), cₐ−Q>0.012152. Thus **over 1.215%** of the original quartic source parameters pay the nineteen-row demand at every prime of t²−1185, before charging further conditions. The following deductions use exactly its joint bound with cₐ in place of cₛ. At all entries the six positions are 3,4,5,10,15,18, the input placement is unchanged, and all prime-primary parts of t²−1185 may be required below CT for any fixed C>0.

| Full factors in addition to t²−1185 | All nineteen through | Six above | Relative lower proportion |
|---|---:|---:|---:|
| t+25, t+31, t+39 | m^.09 | m^.24975 | >0.113% |
| t+25, t+31, t+39 | m^.09375 | m^.249875 | >0.052% |
| t+25, t+31 | m^.0925 | m^.24975 | >0.152% |
| t+25 | m^.10 | m^.249975 | >0.095% |
| | m^.10 | m^.249875 | >0.137% |

The third line permits either two negative-root affine factors and the fourth permits any one. The t+25 choice includes the full input exponent at every old p≥23. These simultaneous guarantees still leave the other quadratic of row 3 uncontrolled at some middle primes. [Exact arithmetic replay](check_spectral_average.py)
