# A spectral sieve for quadratic values on moving residue classes

For fixed positive nonsquare d, write θ=7/64 and k(β)=(1−(1/2+θ)β)/(1−2θ). Fix a compact exponent band in [1,6/5], a positive multiplier C, and a tolerance. If I⊂[T,2T] has length H≥T^(1−ε), A≤T^ε and b is any residue modulo A, the relative incidence of primes p|t²−d for t∈I, t≡b mod A, has the limiting upper majorant

    2 dβ/k(β),      β=log p/log T.

Here and below ε can be chosen sufficiently small for each fixed tolerance. Fixed multipliers at endpoints, including the lower threshold CT, are allowed. Two consequences on every such class are:

* For each σ>114/139 a positive relative proportion have every prime-primary part of t²−d below T^σ.
* For each C>0 the lower proportion with every primary part below CT exceeds 0.09191.

The base spectral estimate and the quadratic-form parametrization come from de la Bretèche and Drappeau. Their Lemma 8.2 imposes a residue which is a square root of the fixed discriminant modulo a divisor of the sieve level. An arbitrary residue for t need not be such a root. We describe the transformation which inserts that residue, and track the dependence on the moving modulus. The contribution from one singular cusp is the pointwise argument in their §§8.1.7–8.1.10. This proof does not use their average over sieve levels or frequencies. [De la Bretèche–Drappeau, §§8.1, 8.5](https://drappeau.perso.math.cnrs.fr/documents/friable-consec-jems-prefinal-fix1.pdf) · [Topaçoğulları, Theorem 2.6 and Lemmas 2.7, 2.9](https://www.impan.pl/shop/publication/transaction/download/product/111262) · [Earlier individual-Weil estimate and comparison with Harman](Balanced.md)

## The arithmetic subgroup

Use the proper primitive forms Q=[u,2v,w] of discriminant 4d as in the [root-counting argument](../growing-seven/Transition.md). Exclude fixed primes dividing 2d and the finitely many last coefficients w of the sector representatives. For the moment take m coprime to A and those primes, P<m≤2P. Take a smooth partition of unity on the positive norm rays modulo the fundamental unit, with finitely many pieces on |c| comparable to √P, |f|≪√P and fixed sign of c. Such a partition is obtained by periodizing a compact smooth bump in the logarithm of the ratio of the two embeddings and dividing by its positive periodization. A fixed determinant-one change of coordinates on a piece allows c to be used as denominator throughout. Sum over both signs and divide by two. The smooth partition counts each root exactly. Radial cutoffs can also be smooth.

For γ=[a b'; c f] in SL₂(ℤ) one has m=Q(c,f) and middle half-coefficient y=uac+v(af+b'c)+wb'f. Left translation by the integral upper shear j adds jm to y. Since (A,m)=1, exactly one residue of j modulo A makes y≡b mod A. Thus roots with this condition are parametrized on the left by translations of period A; in a cell of angular length H/(Am), their zero-frequency count is exactly Hρ(m)/(Am). Moreover

    y/m − a/c = −(vc+wf)/(cm) = O_d(1/P).

For a squarefree sieve index e coprime to A and the fixed exceptions, the admissible matrices comprise O_d(A³·2^ω(e)) left-group cosets, before quotienting by the translations. One uses Γ₀(e)∩(±Γ(A)): its left action preserves the residue of both quadratic expressions modulo A, and multiplies m by a unit square modulo e. At any prime dividing e, the bottom row modulo that prime is primitive, c is a unit by the exclusion of w, and there are at most two allowed projective slopes f/c. The bound follows from the projective-line description of Γ₀(e) cosets and reduction modulo A. Fixed excluded Euler primes can be put into the auxiliary congruence modulus by multiplying A by their fixed product and treating the finitely many lifts of b; this costs only a fixed constant.

Set S=diag(√A,1/√A). Conjugation by S turns the left group into

    S⁻¹(Γ₀(e)∩(±Γ(A)))S = {g∈Γ₀(eA²) : g₂₂≡±1 mod A}.

Translations now have period one and the additive phase for S⁻¹γ is e(h a/(Ac)), where e(x)=exp(2πix). Expand the displayed restriction by even Dirichlet characters modulo A. The norm of this character expansion is one. Write L=eA². If σ is a coset representative with first column (a,c), put g=(a,A); the first column of S⁻¹σ is (g/√A)(a/g,Ac/g). The denominator v₀ of the equivalent canonical cusp divides A², since (c,e)=1. Its numerator can be chosen O(A²). Its width w₀=L/(L,v₀²) lies between e and eA². For every prime-power divisor of A, its exponent in v₀w₀ is at least the exponent in A. Thus the cusp is singular for every character occurring here.

Choose an integral primitive first-column matrix σ₀ at this actual cusp, writing S⁻¹σ=σ₀[ξ s;0 1/ξ], ξ=g/√A. Right integral translation of σ₀ permits |s|≤1/ξ. Switching between this integral cusp and the canonical scaling alters Fourier coefficients by unit phases; keep such a phase on the coefficients, without differentiating it. In the transformed coordinates the sector weight depends only on the bottom row: the original row is obtained from the new one by dividing by √A and applying this triangular matrix on the right. The weight is compact in bottom-row variables rescaled by √P. Its support bounds and each fixed derivative differ from the fixed-sector ones by powers of A. These statements also follow immediately by multiplying the two displayed matrices. This retains the level e in the cusp width, even when A contains large prime powers.

## The pointwise spectral bound

We give the size calculation to specify the uniformity required of the spectral results. Write factors A^O(1)P^η as U. The power of A may depend on η and on a fixed finite number of derivatives of the sector and radial weights. A subdivision at relative scale 1/J may insert a further J^O(1) in U. All the estimates below allow these losses. For a fixed nonzero h, at one permitted coset write the phase as e(h a/(Ac)); the preceding approximation costs O_d(|h|A^O(1)) in the total root sum, using the O_d((P/e+√P)2^ω(e)) permitted bottom rows before the congruence on top. We only use e≤√P.

After completing the right translations at the cusp the generalized Kloosterman moduli are of size √(eP) up to powers of A. The dual integer n may be restricted to |n|≤eU by integration by parts. The completed weight is O(U/e). To see these sizes explicitly in (8.25)–(8.28) of de la Bretèche–Drappeau, the first bottom coordinate in the original sector is γξ/(√A√w₀). Thus γ≍√(APw₀)/ξ. The second-to-first coordinate varies on a scale O(A^O(1)/w₀) under right translation. Integrate this smooth weight against e(−nz). The same computation after applying γ∂γ and (n∂n) on a dyadic n-block gives their derivative bounds with the above losses. The n=0 term is O(U√P/e). Indeed their explicit cusp formula in §8.5 bounds S∞a(h,0;√w₀v₀m₀) by A^O(1)τ(m₀)^O(1)(h,m₀). At primes outside the cusp numerator, denominator and character modulus this is a Ramanujan sum. In (8.56) the omitted prime-power factors are bounded by a fixed power of the cusp numerator times the cusp denominator times the character modulus: when μ≤max(λ,ν) use their trivial bound on the two local variable counts; otherwise the displayed Ramanujan or Gauss bound applies. Since m₀≪A^O(1)√P, summing the gcd by divisors of h gives the stated zero-mode estimate. The high-|n| tail costs O(P⁻²) by taking sufficiently many fixed integrations by parts, with ε chosen afterwards.

For a block |n|≍N, formulae (8.28)–(8.34) give a Kuznetsov sum with outside factor ≤U√(P/e), coefficients of modulus ≤1 and Bessel support at X_B=√(|h|N/(eP)) up to powers of A. These prefactors follow also by multiplying the weight 1/e by the Kloosterman modulus √(eP). Separating n by their Fourier integral gives an integrable normalized measure, and absorbs right translations into coefficients of modulus one. The regular Bessel transform decays as (1+|r|)^−3, with a factor U. The exceptional transform at r=iν has size at most U·max(1,X_B^(−2ν)), 0≤ν≤θ. We take |h|≤K=T^(β−1+δ) on P≍T^β, so X_B≪P^η A^O(1) and the regular bound of their §8.1.9 applies.

Here are the two Cauchy–Schwarz factors from the spectral sum. At the moving cusp, the ordinary spectral large sieve gives squared norm ≤UN(1+N/e) for the n coefficients, on both the regular and exceptional spectra. Its cusp factor (v₀,L/v₀) and character-conductor factor are powers of A, and its denominator is L. At infinity the ordinary single-frequency bound gives squared norm ≤U(1+√((e,h)|h|)/e), including regular, holomorphic and continuous terms. Apply Topaçoğulları Lemma 2.9 to the exceptional part of the latter with Y=max(1,X_B⁻¹,Y₀), where Y₀=L/((L,h)^(1/2)q₀^(1/2)|h|^(1/2)) and q₀|A is the conductor. Replacing X_B⁻¹ by Y only increases the positive majorant. The extra factor in the **squared** norm is bounded by

    U·(1+((e,h)P/(eN))^(2θ)).

Indeed the additional spectral multiplier is (Y/Y₀)^(4θ) in Lemma 2.9 when Y₀≥1. For Y₀<1 the same formula at Y≥1 holds, and replacing 1/Y₀ by X_B⁻¹/Y₀ is valid up to U here. This follows from X_B≪U; all powers of the conductor and the ratio L/e are absorbed in the stated U. The formula for the ordinary n norm is precisely the large sieve in Theorem 2.6 at the singular cusp. Arbitrary scaling translations only change the coefficients by phases. These bounds require no upper bound |h|≤e.

Maximizing the product over N≤eU (the powers N^(1/2−θ) are increasing) gives the following total nonzero spectral error. The finite coset bound and dyadic sums are included in U:

    U P^(1/2+θ)e^(−2θ)(e,h)^θ(1+(e,h)^(1/4)|h|^(1/4)/√e).

Here e≤√P permits the regular term to be absorbed. The Kim–Sarnak spectral parameter used by both cited papers is θ=7/64. This argument uses the original positive-discriminant parametrization; it does not invoke an estimate for negative discriminants.

## From moduli to primes

Use weighted Erdős–Turán on the normalized horizontal interval. Split m on smooth radial cells of relative width O(1/J), taking J=T^δ; the endpoints T₀/(Am) vary by O(T/(PJ)) per cell, so they can be sandwiched by fixed intervals. The sum of the lengths in this sandwich against the origin root counts over all cells costs O((T/J)e^(−1+o(1))) per index. The frequency truncation costs O((P/K)e^(−1+o(1))). Both bounds use the root count O((P/e+√P)2^ω(e)) for e≤√P; a nonnegative smooth partition keeps the total mass unchanged. Radial bands and partial dyadics can be sandwiched by smoothly adding or discarding end cells. For these end cells the zero-frequency part is evaluated by partial summation in ρ, and the same nonzero-frequency bound applies. All angular derivatives from these subdivisions have finite-order polynomial cost in J.

After harmonic weighting up to K, summing the preceding spectral error over squarefree e≤D gives at most

    U P^(1/2+θ) (D^(1−2θ)+K^(1/4)D^(1/2−2θ)).

One can use Σ_{h≤K}(e,h)^a/h≪(eK)^η for a≤1, by splitting into divisors of e. The errors O(|h|A^O(1)) from the middle-coefficient approximation cost at most UDK. Choose D=T^κ, with κ arbitrarily close to k(β) from below (and κ≤β/2). On 1≤β≤6/5 one has β−1<2k(β) and β−1+k(β)<1. Thus the second spectral summand is absorbed and DK saves a power. The first saves a power by definition of k(β). Choose δ,η and then the exponent ε of the progression sufficiently small for these strict gaps. To keep radial derivative losses distinct from the frequency truncation in this argument one may use J=T^δ₁ and K=T^(β−1+δ₂) with either δᵢ positive and sufficiently small; truncation and variation are charged without the spectral derivative loss. Choose ε also smaller than a fixed fraction of both δᵢ. This proves power savings relative to H/A for the nonzero-frequency and interval errors. The main term is exactly (H/A)Σρ(m)/m for the allowed moduli with e|m. For the normalized Mertens product, removal of primes of A and the level remainders of this main term, apply the [earlier arithmetic calculation](../growing-seven/Transition.md). The linear upper sieve at s=2 yields the stated 2/k(β) incidence majorant. τ(e)^O(1) weights are harmless throughout.

For the three-factor lower sieve in [Balanced.md](Balanced.md), the only change is the larger level κ. The inequality 2(1−σ)<k(2−σ) is equivalent to σ>114/139. Its relevant modulus exponent lies below 6/5. Thus the marked-divisor lower sieve, bounded multiplicity argument and separate repeated-power estimate there give the asserted uniform primary smoothness. For the explicit smoothness constant let B=119/100. The first-moment logarithmic budget above CT is at most 1 plus an arbitrarily small tolerance. The upper sieve on [1,B] gives lower smooth proportion arbitrarily close to

    cₛ=1−1/B−∫₁ᴮ(1−β/B)·2(1−2θ)/(1−(1/2+θ)β) dβ
       =0.0919110730… .

The repeated-power removal in the same earlier proof permits any fixed positive C. The companion [six-row calculation](SpectralSix.md) uses the lower bound on the uncomposed quartic.

Averaging the exceptional spectrum over sieve levels improves the primary exponent to every σ>82/107 on these moving progressions and the CT fraction to more than 9.9307%. The same population now pays all primes of t²−1185 on more than 1.215%. [Level average and applications](SpectralAverage.md)
