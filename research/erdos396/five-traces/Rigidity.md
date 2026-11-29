# Five is sharp for complete factorization into torsion fibers

A Laurent polynomial over the rationals in finitely many variables has a completely torsion fiber at j if F−j is a nonzero scalar times a monomial times a product of binomials zᵘ−ζ over the complex numbers, with nonzero integer exponent vectors u and roots of unity ζ. Multiplicities are allowed. A nonconstant rational Laurent polynomial has at most **five consecutive integer values** with this property. If the five are j−2,…,j+2, then

    F = j ± (zᵘ+z⁻ᵘ)

for a nonzero exponent vector u. This attains all five values. If F was written as a polynomial in the individual traces zₛ+zₛ⁻¹, the vector u has just one nonzero component. The assertion concerns complete torsion fibers, which allow ranks to divide a fixed multiple of a single index. Dolcruz’s seven consecutive Fibonacci trace levels also use translated indices t−1 and t+1. [Dolcruz, classification for the direct trace orbit](https://github.com/Dolcruz/open-math-agents/blob/4859f362401e6c650e97eff0817bd435236dbc1c/research/erdos396/power-families/Erdos396FibonacciWindow.md)

## A single Laurent variable

First let f(z)=∑ₘⁿ aᵣzʳ. If all exponents have one sign, invert z if necessary. For a polynomial f of positive degree, every nonzero root of f(z)−k in a torsion fiber has modulus one. Unless k=f(0), the product of its roots gives |f(0)−k|=|aₙ|. This allows at most three real k including the exception.

Suppose m<0<n. Then Hₖ(z)=z⁻ᵐ(f(z)−k) has nonzero endpoints and all roots on the unit circle. Since Hₖ is real, its reciprocal polynomial satisfies zⁿ⁻ᵐHₖ(1/z)=(aₘ/aₙ)Hₖ(z). Subtract the equations for any two distinct torsion fibers. The difference gives zⁿ=(aₘ/aₙ)z⁻ᵐ, so n=−m, aₘ=aₙ, and f(z)=f(1/z). Consequently f(z)=P(z+z⁻¹) for a rational polynomial P, using zᵈ+z⁻ᵈ=C_d(z+z⁻¹) where C₁(X)=X, C₀(X)=2 and C_{d+1}=XC_d−C_{d−1}.

Every root of P(X)−k at a complete torsion fiber is a number ζ+ζ⁻¹. It lies in [−2,2] and is an algebraic integer. If b is the leading coefficient of P, (P−k)/b is therefore monic with integer coefficients. Two consecutive such levels give 1/b∈ℤ and hence |b|≤1.

## Alternation controls the span

Let G be monic of degree d, and suppose all d roots, counted with multiplicity, of G−A and G−B lie in [−2,2] for distinct reals A<B. Then B−A≤4. At equality G=(A+B)/2+C_d.

Indeed the roots of G′ interlace either list by Rolle’s theorem with multiplicities. A multiple critical point would be a common root of both G−A and G−B: interlacing forces a root between two identical derivative roots. Thus the derivative roots are distinct. On each of the resulting d monotone branches both boundary values are attained within [−2,2], using the two interlacings and their left and right endpoints. Select d+1 successive points x₀<⋯<x_d carrying alternating values A,B, ending with B because G is monic. If some critical point is itself a boundary root, the consecutive selected values are distinct and the choices remain strict. For d=1 take the two preimages directly.

The leading-coefficient interpolation formula then yields

    1 = ((B−A)/2) ∑ᵢ 1/|∏_{j≠i}(xᵢ−xⱼ)|.

The same formula for the monic C_d, with |C_d|≤2 on [−2,2], gives 1≤2∑ᵢ1/|∏_{j≠i}(xᵢ−xⱼ)|. This proves the span bound. Equality forces |C_d(xᵢ)|=2 with the corresponding alternating signs at every xᵢ. Interpolating the identical d+1 values of C_d and G−(A+B)/2 gives the asserted equality classification.

Apply this to G=(P−j)/b at the two outer levels of a consecutive run. Its span is (run length−1)/|b|, at most four. Five levels imply |b|=1, and equality gives exactly P=j±C_d at their midpoint j.

## Several variables and rational changes of coordinate

Substitute zₛ=z^{eₛ} for generic integers eₛ. Choose them outside the finitely many hyperplanes which collapse two support exponents of F, send a binomial direction to zero, or send a nonzero individual exponent or sum of two support exponents to zero. Every specialized torsion binomial has only nonzero roots of unity. The single-variable bound applies. At five values the specialized Laurent polynomial has only the two exponents ±d and the possible constant term. The separation conditions show that the corresponding original exponents are opposites and that all coefficients lift unchanged. Independent invariance under zₛ↦1/zₛ forces the stated single-coordinate conclusion for polynomials in separate traces.

For one real quadratic unit α>1 with conjugate α⁻¹, a rational function R(z) over ℚ taking rational values at infinitely many αᵗ satisfies R(z)=R(1/z) identically, by conjugation. It is a rational function S(z+z⁻¹). If its values are integral infinitely often, polynomial division writes S(X)=P(X)+E(X) with P rational polynomial and E proper. At the unbounded integer traces, P takes values in a fixed denominator lattice and E tends to zero. Infinitely many integral values force infinitely many zeros of E, hence E=0. The use of one-variable rational changes consequently preserves the bound.

At the actual Salofe trace a=c−j there is also no sixth window position available by allowing a fixed index shift. A non-torsion level with absolute value b=|k−j|>2 has eigenvalue (b+√(b²−4))/2. Multiplicative dependence with α forces their real quadratic fields to coincide, since any nonzero power of either positive norm-one unit remains irrational and generates its field. Thus (a²−4)(b²−4) would be a square. Exact integer square roots exclude this for all 210 pairs 2≤j≤16, 0≤k≤18, |k−j|>2. Run `python3 check_extra_levels.py`. This applies to the 15 actual seed-adapted traces and complements Dolcruz’s general seven-level bound for the shifted-index setting.
