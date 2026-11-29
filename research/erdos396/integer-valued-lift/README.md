# A degree-nine integer-valued lift at width nineteen

The degree-nine polynomial f of Doyle and Hyde, Table 2 (shifted to start both intervals at zero), maps the 19 input offsets onto nine output offsets. Write W(n)=n(n−1)…(n−18), B(m)=binom(2m,m), and

    f(n)=∑_{j=0}^9 a_j binom(n,j),
    (a₀,…,a₉)=(0,16,−32,51,−63,61,−46,26,−10,2).

For every n on an explicit progression the product W(n) divides the product of just nine positive integers f(n)−j, j∈S={0,3,4,5,8,11,12,13,16}, and the quotient is coprime to W(n). At a lower proportion >0.96789662 of that progression, **all three** m=f(n),f(n)+1,f(n)+2 simultaneously satisfy

    W(n) | B(m),             v_p(W(m)) ≤ v_p(B(m)) for p≤n log n/log log n.

At m=f(n) alone the lower proportion on this progression is >0.96940809. A separate progression containing −1 modulo the denominator has W(n)|W(f(n)) and lower proportion >0.97296963 for the single endpoint. These estimates are on input progressions; no full width-19 witness follows because newly introduced larger prime factors remain.

The shape and its interval behavior are due to Doyle–Hyde. Their paper exhibited the largest interval they found at each low degree. Here an exact small finite classification proves that **nine is the minimum degree of any nonlinear rational polynomial** F positive and unbounded at infinity such that W(n)|W(F(n)) on infinitely many positive integer inputs with integer outputs. At degree nine the only possibilities are f, f+1, f+2. In particular the list is exhaustive, while the positive Kummer and divisibility bounds are additional arithmetic properties. [Doyle–Hyde, Table 2, p. 18](https://pages.vassar.edu/thyde/files/2023/08/Doyle-Hyde-Polynomials-with-many-rational-preperiodic-points.pdf) · [Integer-coefficient case and carry proofs](../polynomial-reflection/Rigidity.md)

## Classification

Clear the coefficient denominator of W(F) and divide by the monic W over ℤ. The remainder has degree ≤18 and is divisible by W(n) at the given infinitely many n. Thus it vanishes, and F maps {0,…,18} into itself. For d≤9, the values on the first d+1 integers give integer forward differences a_j in the binomial basis. This deduction also applies to rational maps with infinitely many growing integral values: polynomial division of the rational map leaves a proper rational remainder tending to zero, whereas the polynomial quotient has a fixed denominator, so the proper remainder must vanish identically.

For a current residual polynomial of degree r, write H(i)=∑_{j>r}a_j binom(i,j), already fixed. Choose the r+1 nodes T_r listed in classify.py and put b_i=r!/∏_{j∈T_r,j≠i}(i−j). By interpolation a_r=∑ b_i(F(i)−H(i)). The weights sum to zero for r≥1. Thus a_r lies in the integer interval centered at −∑b_i H(i) with radius 18∑max(0,b_i). Branch through this interval, ending with the exact condition 0≤H(i)+a₀≤18. Positivity at infinity requires a_d>0. Degrees 2 through 7 have no initial branch, degree 8 has four terminal constant tests all failing, and degree 9 ends with six constant tests giving exactly the three shifts above. The recursion uses rational arithmetic throughout.

## Finite valuations

Here D=181440 and P=Df is the monic integer polynomial in factors.py. Equivalently f(n)=g(n+1)−1 for the degree-nine polynomial g in Doyle–Hyde's table. Let W_S(T)=∏_{j∈S}(T−j). By construction G(X)=W_S(f(X))/W(X) lies in ℚ[X] with denominators supported on D. At input i its value is

    G(i)=W_S'(f(i)) f'(i)/W'(i).

For p∤D a common prime of W(n) and G(n) occurs precisely on the residues n≡i mod p with p|numerator G(i). The full exceptional list is 11,13,19,71,89,139,317,643,863; each admits a residue outside those forbidden. At p=2,3,5,7 respectively, the local inputs n=512,5669,24,20 give v_p(W(n))=v_p(W_S(f(n))). Freeze these valuations by taking a sufficiently deep neighborhood: changing n modulo p^h changes f(n) modulo at least p^(h−v_p(D)). Combining the classes gives

    n ≡ 3369661729419577921686039284417024
        mod 46805803907736094543520943833088000.

The residue modulo D is 76544. On this class G(n) is positive, integral, and coprime to W(n) for all sufficiently large n. The nine literal integers f(n)−j appear in the width-19 window at each of f(n),f(n)+1,f(n)+2. The separate single-endpoint class takes n≡−1 to a precision greater than max_i v_p(1+i) at all p|D, and at least modulo D. The input W(n) then has the minimum possible valuation v_p(19!) at those primes, which divides the valuation of every consecutive output product. At p∤D the rational divisibility already suffices.

## The signed rational coefficients

Sample n∈(Y,2Y] in one of these classes and put m=f(n). For each output index j from −2 through 18, removing the integral linear roots from P−jD leaves one monic irreducible factor of degree 5,7,8 or 9. Each irreducibility has a single explicit modular witness p≤127. At each such cofactor, all derivatives of P of orders 1,…,8 reduce to nonconstant polynomials modulo that factor. Thus the second through ninth cuts are jointly uniform in harmonic root average, along with the extra upper cuts to 9/β, β=log p/log Y. Apply the algebraic small-denominator estimate from the companion proof after substituting the fixed input progression; multiplication by a fixed nonzero rational scalar in a derivative preserves its irrationality. Each of the nonlinear labels costs at most 2^(−8)M₉(1), where M_d(b)=∫₀ᵇ2^(d−⌊d/t⌋)dt/t. There are nineteen such labels at a single endpoint, twenty-one in the union of the three windows. [Algebraic root estimate and limit passages](../polynomial-reflection/README.md)

At a rational root i∈{0,…,18} write P(i+v)=∑A_h v^h and n=i+p u. In the jth cut, 2≤j≤9, the higher integral powers contribute a fixed rational residue s/D given by

    s ≡ p^(−j) ∑_{h≥j} A_h (c−i)^h mod D,     0≤s<D,

where c is the fixed input residue mod D. The remaining real perturbation is ∑_{h<j}A_h(n−i)^h/(Dp^j). Its largest nonzero degree h is at least one. If β>h/j, this tends to zero with sign A_h. The cut then pays for 2s>D, for 2s=D and A_h>0, or for s=0 and A_h<0. If β<h/j the cut is free and shares joint uniformity with the other free cuts. Indeed on the fixed progression and the root class the last nonzero Fourier coordinate J has effective degree h(J). Its leading coefficient has denominator comparable to p^(J−h(J)), with a fixed factor at most D that is harmless; the higher terms contribute the fixed rational phases above. Weyl's bound applies on every trimmed shell. For j>9 the extra-degree proof is the usual one. The Φ(D)=41,472 reduced prime classes all have the same harmonic weight.

For each i integrate 2^(−number of free cuts) times the fraction of unit prime classes on which every frozen cut misses. The code sums the resulting rational-bound logarithms, with the omitted small-exponent tail bounded by the upper-digit geometric sum. It adds the nonlinear label costs. For simultaneous windows one may count supplies at f(n)+2 across all twenty-one positions. At every large prime dividing one of the actual translated rows, all involved central binomials have the same carries as at the divisible row: for p|v and 0≤q≤(p−1)/2, adding q to v changes no half cut, since a multiple-of-p residue lies at least (p−1)/2 from the next crossing. Here q≤20 suffices. Thus the same charged failing prime covers all the relevant output windows. The added constant 2 also leaves all moving-root Taylor phases unchanged, because the dominant perturbation has degree at least one. Fixed primes are handled by ordinary p-adic noncritical lifting even when dividing the progression. [Dehorty's checked carry-invariance lemma](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean)

The supplied Python replays check the complete rational classification, all modular factor witnesses and derivative residues, the exact-input CRT class, and the three stated rational lower bounds. The distributional arguments are written proofs.

TrevorLoucks #483913 proves a negative-remainder lower bound for the binomial aX^g+b with b≥0. The Doyle–Hyde degree-nine shape is a general rational-coefficient polynomial; its degree classification uses finite divided differences on nineteen input sites. [Checked degree barrier](https://github.com/TrevorLoucks/open-math-agents/blob/1ce2ae4d66808f10fd97e29c53f9f9388eade042/research/trevorloucks/erdos396-extended-20261129/lemmas/Constructive396CyclotomicDegreeBarrier.lean)
