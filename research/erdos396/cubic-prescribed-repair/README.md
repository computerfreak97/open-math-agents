# Concentrating the two missing primes on one row for all four-position patterns

For any four-element subset of {0,…,18}, there are infinitely many endpoints N at which **three designated rows divide the common central binomial coefficient together, while the entire missing divisor of the four rows is squarefree with at most two primes, both on the fourth row**. At the same endpoints all nineteen rows jointly pay their full valuations at every prime through N^(1/10).

The [quadratic atlas](../consecutive-four-repair/Atlas.md) gives ≫X^(1/2) such endpoints up to X on 3,865 of the 3,876 choices. For each of the eleven translates of {0,5,6,8} the cubic below gives ≫X^(1/3) endpoints. Its lower ordinary parameter proportion, also within every fixed subprogression, exceeds **11.13%** with that all-nineteen cutoff. On these eleven choices the cutoff can be increased to N^(3/20) at proportion greater than **3.72%**, or N^(47/300) at proportion greater than **1.68%**. A separate quadratic construction in the atlas gives the larger quadratic endpoint count on these eleven when one missing prime at each of two rows is allowed. The existence of four fully paid consecutive rows at infinitely many endpoints remains open.

## The cubic family

For each 0≤i≤10, put x=9240t+6113 and

    N = i+(x³−1729x+68760)/9240.

The three fully paid rows have offsets i+5, i+6, i+8. In that order their cubic numerators have roots (15,32,−47), (8,37,−45), (−3,−40,43). The permitted deficient primes both belong to row i, whose numerator x³−1729x+68760 is irreducible modulo 13. On Y<x≤2Y we test this row through Y. Its value is less than Y³ for large Y, so no three primes above Y can divide it. Hooley's large-square tail for irreducible cubics excludes repeated moving primes with zero limiting parameter density, including primes beyond Y. A fixed arithmetic progression is handled by the corresponding fixed affine substitution; fixed contents affect only fixed primes. The smaller primes on every other tested row use elementary simple-root lifting. [Hooley, *On the square-free values of cubic polynomials*](https://doi.org/10.1515/crll.1968.229.147)

The polynomial arose by looking for three fibers of x³−Sx whose values have the prescribed gaps. The three triples here have common coefficient S=1729. Ritikx01 #457605 previously gave the algebraic-coefficient near-resonance argument on the two quadratic norm-73 factors in the four-consecutive quartic. We use that argument at **one irreducible cubic** through the full parameter height. The affine signed tests are those of the earlier cubic family with four completely split fibers at offsets 0,2,11,13. [Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396) · [Related signed Taylor estimates](../nested-five/README.md)

## Nine affine factors

Write β=log p/log Y and F(x)=N. At a simple signed integer root r of a selected row, let u represent p⁻¹ modulo 9240. For β>1/2, the second cut has numerator

    z₂=(6113+2r)(6113−r)²u² mod 9240.

Its perturbation tends to zero with sign 3r²−1729. For β>2/3 the third cut has numerator z₃=(6113−r)³u³ mod 9240 and perturbation of sign r. These follow by substituting x=r+p v into the cubic and retaining the integral polynomial parts after division by p² or p³. A residue z carries if 2z>9240, if 2z=9240 with positive perturbation, or if z=0 with negative perturbation. None of the nine derivatives or signed roots vanishes.

In the following table the middle column counts bad second cuts, and the last column counts classes bad at both cuts. Each row has 1,920 reduced classes.

| Signed root | Second cut | Both cuts |
|---:|---:|---:|
| 15 | 1,024 | 512 |
| 32 | 832 | 416 |
| −47 | 0 | 0 |
| 8 | 0 | 0 |
| 37 | 768 | 384 |
| −45 | 1,024 | 512 |
| −3 | 640 | 320 |
| −40 | 768 | 384 |
| 43 | 1,152 | 576 |

Outside trimmed reciprocal boundaries the remaining cuts up to floor(3/β) are jointly uniform on a simple root progression. For the second or third level on an affine root the nonconstant term of degree j−1 in the free progression variable has fixed nonzero numerator over p. The rational Weyl bound applies for β<(j−1)/j. At higher levels the cubic leading coefficient of a mixed mode with largest active index J has exact denominator p^(J−3) away from finitely many primes, and that denominator is smaller by a power than (Y/p)³. The signed levels beyond their uniform regions use the class table. Summing over the prime classes gives the nine-factor cost

    9 S₃(1/2) + (97/30)[log(6/5)/8+log(10/9)/4]
                + (97/60)[log(9/8)/2+log(4/3)],

where S₃(b)=∫₀ᵇ 2^(1−floor(3/u)) du/u. Fixed primes pay in probability as the p-adic supply tends to infinity. Small shrinking exponent bands at simple roots have exponentially decaying loss by the initial complete prime-power blocks. Boundary strips have vanishing harmonic cost. [Small-prime and polynomial digit estimates](../marked-quartic/README.md)

Above Y^(3/4) the only possible free prime-base carries on these affine factors are exactly the two signed tests. The bad-class high events are bounded prime-color spectrum tests. At distinct signed roots their pair intersections have their product means, including after a fixed progression restriction. Take the event at r=43 as a pivot and discount the corresponding high charges at the other eight whenever it occurs. Its own charge is always retained. This saves

    (576/1920)(97/60−576/1920) log(4/3)² > 0.03269.

Only pair correlations are required. [Fixed-progression prime-color law](../affine-colored/README.md)

## The irreducible residual through parameter height

Consider one numerator G(z)=z³−1729z+c at one of the irreducible rows. A root α in characteristic zero has degree three. Both 3α²−1729 and 3α are irrational, as a quadratic or linear rational equation would contradict that degree. After composing with a fixed integral progression and clearing the fixed denominator, the corresponding first and second Taylor coefficients at a root remain nonrational. Multiplication by a fixed nonzero Fourier frequency preserves this property. Consequently a fixed irreducible integral polynomial Ψ, of degree three, vanishes on the coefficient at every unramified prime root modulo p, with fixed-denominator exceptions omitted. This follows by taking its rational minimal polynomial and clearing the polynomial remainder modulo G.

For p of scale P in a compact β interval below 1, the progression at a prime root has length U comparable to Y/P, growing by a power. In a Fourier mode with highest active coordinate J=2 or 3 the phase has degree d=J−1 modulo integers, with leading coefficient cₚ/p after clearing fixed denominators. Its residue cₚ satisfies the polynomial Ψ above. To see cancellation, take Q comparable to UᵈY^(−ε) and apply Dirichlet approximation to cₚ/p. Unless the approximating denominator q is at least Y^ε, we have |s|≪P/Q, where s is the least residue of q cₚ modulo p. Then

    p divides q³ Ψ(s/q),     q³ Ψ(s/q) ≠ 0.

Each nonzero integer on the right is of size Y^O(1) and has boundedly many prime factors of scale P. The number of exceptional primes is O(Y^ε(1+P/Q)), a power-saving fraction of the P integers on this scale for sufficiently small ε. The at most three roots per prime preserve the saving even in prime harmonic measure. At the other primes, q between Y^ε and Q gives cancellation by Weyl's inequality for degree d, including the geometric-sum bound in degree one. For J>3 the leading coefficient has denominator p^(J−3) and the same cubic Weyl estimate as on the affine factors applies independently of the root. This gives the full product-Haar digit box at a simple irreducible root through β<1. The upper boundary around Y contributes o(1) after shrinking an exponent trim by the bound O(Y/p+1) per root. Ritikx01's argument uses the same integer obstruction with a quadratic minimal polynomial on its norm-73 factors. [Desk source #457605](https://lefttosolve.com/p/Erdos396.erdos_396)

The harmonic mean number of roots of an irreducible cubic is one by the prime ideal theorem. Thus the full cost from the designated irreducible row up to Y is S₃(1). After the high-pivot saving, the remaining lower proportion exceeds 0.11653. For all eleven translates the fifteen additional rows are irreducible cubics too. Their shifts relative to the displayed polynomial are between −10 and 18 and the replay supplies a no-root reduction at one of 13, 17 or 19 for each. Their total loss through Y^b is at most 15S₃(b), producing the three all-window assertions. A fixed multiplicative constant between Y³ and N is absorbed in the vanishing endpoint strips.

Run `python3 verify.py` to reproduce the rational bounds, all 26 irreducibility certificates and the signed counts. `CubicRows.lean` checks the three polynomial factorizations, the nine separate class counts and the mod-13 residual obstruction in Lean's kernel. The distribution and density estimates are paper arguments.
