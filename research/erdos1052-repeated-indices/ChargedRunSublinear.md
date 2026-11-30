# Ordinary successor trees of an odd donor with bounded compressed description

Let B be a fixed finite set of odd primes, R a prime in B, and e a positive integer. Write S for the primes in B together with 2. Start at an ordinary prime r outside S dividing R^e+1. At a vertex x factor

    x+1 = M ∏ y,       M = 2^b ∏_{p∈B} p^{j_p},       b≥1,  j_p≥0.

The children are the ordinary prime factors y outside S, counted with multiplicity. The tree terminates since each child is smaller than x. In a unitary perfect number with odd repeated primes in B, this is the ordinary tree of the donor R^e. The results below only require the displayed factor rules.

A unary word consists of successive operations y ↦ My−1 along a path with one ordinary child at each step. A finite description may introduce a one-letter word, concatenate two described words, or repeat a nonempty described word t≥1 times. Each of these counts as one instruction whatever t is. A forest description can form the empty product, multiply two forests, form a vertex x=M∏y−1 from its children, or apply a nonempty described word to an ordinary vertex. A previously described value can be reused. Each multiplier at a vertex or at a letter can vary. The number of instructions counts the description of every multiplier as part of its vertex or letter. A cheap repeated word must repeat the *same* sequence of multiplier values at each occurrence.

**Individual root.** Fix K. Uniformly over descriptions using at most K instructions, log r=o(e) as e tends to infinity. In particular this allows charged terminal primes r=2^b∏p^{j_p}−1, arbitrary forks of bounded description, constant-multiplier runs of arbitrary length, and unbounded alternation along repeated finite words. At a direct terminal all b and j_p are o(e).

**Complete forest.** For fixed K and fixed B,R, only finitely many distinct e have the entire ordinary forest of R^e+1 representable with at most K instructions. The number of distinct e has an explicit upper bound depending only on K and |B|. This gives a count, with no effective upper bound for the greatest exponent. Finitely many possible e is compatible with unbounded binary exponents of the ambient number.

## Integer expressions for the tree

Represent a forest product by P/D. The empty forest gives (1,1), multiplication multiplies numerators and denominators, and forming a vertex replaces (P,D) by (MP−D,D). All input prime powers are kept in separate coordinates according to their base prime.

Represent a nonempty word by its affine map y ↦ H y − V/W. For one letter use (H,V,W)=(M,1,1). If word u is outside word v, concatenation gives

    H = H_u H_v,    V = V_u W_v + H_u V_v W_u,    W = W_u W_v.

Repeating a word t times gives

    H' = H^t,       V' = V (H^t−1),                W' = W (H−1).

Use a new input monomial for H^t, with one coordinate for each underlying prime power. It agrees with H^t at all actual tuples. This preserves a fixed polynomial expression as t varies. Applying the word to P/D gives (H P W − V D, D W). At actual tuples the denominators are positive integers.

All coordinates are at most O(R^e) in magnitude. For a nonempty word, H is the product of its edge multipliers, each at least two. Induction on the expanded word gives 0<V/W<H. Thus the outer vertex x at child y≥3 satisfies x>H(y−1). This bounds the product for every word or subword used in the expression. A branching multiplier is at most x+1. Coordinates introduced by powering are factors of the total multiplier. Programs may discard instructions that do not feed the output.

**Reduction at 2.** Freeze the binary coordinates at values from an actual forest and replace all odd-prime coordinates by arbitrary algebraic 2-adic units. Each basic M and each new H^t has positive 2-adic valuation. Every word still has H reducing to zero and V,W reducing to nonzero elements. All forest numerators P and denominators D reduce to nonzero elements. The displayed formulas prove this inductively. In particular, P cannot vanish at such a specialization.

## Proof of the individual-root bound

Suppose log r≥δe along a sequence e→∞. Choose one of the finitely many descriptions. Collect its input coordinates, including Z=R^e, in an algebraic torus. They are S-units of logarithmic height O(e). Among translates of connected subtori carrying infinitely many of these points choose one T of minimal dimension and restrict to that subsequence. Each character constant on the subsequence has constant p-adic valuations for every p in S. Since every coordinate is a power of its designated prime, the product involving the p-coordinates in this character is separately constant. All character relations defining T therefore separate into single-base relations on the subsequence. Intersect the corresponding subtori translates, passing to a connected component with infinitely many points. Minimality implies this component is T. Thus T is a product of translates T_p, one for each prime. Each can be translated from an actual point and parametrized by a basis of its character lattice. The new coordinates are monomials in the inputs times fixed constants, again of logarithmic height O(e).

On T_R the coordinate Z is cY^ν with c a power of R and ν a nonzero integer vector, since e is unbounded. Each irreducible component of Z+1=0 over the algebraic closure is given by Y^{ν/d}=λ, with d the gcd of the entries of ν and λ^d=−1/c. The character ν/d is primitive and can be extended to an integral basis. Setting its other parameters to 1 produces a point on this component with all T_R coordinates 2-adic units. Freeze the remaining odd-prime parameters at their actual values and all binary coordinates at an actual binary tuple. The reduction above proves P≠0 at this point. In particular P and Z+1 restricted to T have no common Laurent factor, even geometrically.

At each actual point r divides both Z+1 and P since r=P/D. Their logarithmic gcd outside S is at least log r. The theorem of Corvaja–Zannier and Levin for coprime polynomials on an algebraic torus bounds this gcd by ε times the maximum coordinate height off finitely many translates of proper subtori. Clearing Laurent powers preserves the outside-S gcd and one can remove coordinate factors. Take ε small with respect to δ and the fixed parametrization. A proper subtorus translate must then carry infinitely many points, contradicting minimality. For a formulation with proper Zariski-closed exceptional set, intersect with the finitely generated S-unit group and apply Laurent's toric Mordell–Lang theorem. [Levin–Wang, Theorem 1.13(a)](https://doi.org/10.1515/crelle-2019-0033) and [Levin's exposition](https://www.math.columbia.edu/~goldfeld/JNT-ALevin.pdf).

## Explicit bound for the number of complete-forest exponents

Put S₀=|S|. In an entire forest the evaluated integer identity is

    D(Z+1) − C P = 0,     C = ∏_{p∈S} p^{v_p(R^e+1)}.

The direct S-parts C are freely varying S-units. In particular no bound for their valuations is needed. Write the left side as a sum of signed S-unit monomials without canceling. Let L bound their number. Partition the evaluated terms into minimal zero sums. In each block divide by one fixed term. The resulting nondegenerate unit equation in at most L−1 variables belongs to a group of rank at most S₀(L−1). Its vectors of term ratios therefore have at most

    A = exp((6L)^{3L}(S₀ L+1))

possibilities, by Theorem 1.1 of Evertse–Schlickewei–Schmidt. Blocks of length two have a unique ratio. [Linear equations in variables which lie in a multiplicative group](https://annals.math.princeton.edu/2002/155-3/p04).

For a fixed template, partition and list of block-ratio vectors, at most one value of e can occur. Indeed, take two tuples with exponents e₀≠e₁. Freeze all prime coordinates other than those of R at the first tuple. In each R-coordinate replace R^{j₀} by R^{j₀} T^{j₁−j₀}, including Z and the direct factor in C. Equality of the term ratios implies equality of their R-adic valuations, so every term in a block has the same T-exponent. Each block vanishes at T=1 and hence identically as a Laurent polynomial. Choose an algebraic nonzero τ with τ^{e₁−e₀}=−R^{-e₀}. This is a 2-adic unit. At T=τ, Z=−1 and all the previously specified inputs satisfy the reduction-at-2 conditions. Then P≠0 and C≠0 in characteristic zero, contradicting the claimed identity. This argument does not require the specialized tuple to describe an integer tree.

For instance, the program has at most seven instruction types listed above, each taking at most two earlier registers. Up to padding or summing over all shorter programs, [8(K+1)²]^{K+1} bounds the number of templates including a choice of final register (equivalently take the output register last and omit unused instructions). Treating each prime-separated input monomial as one term, each of the displayed instructions requires at most twelve additions, subtractions and multiplications. Including the final identity costs at most four extra operations. The number of summands in each intermediate register after m operations is at most 2^{2^m}, since addition adds counts and multiplication multiplies them. Thus take L=2^{2^{12K+4}}. There are at most L^L partitions and at most L blocks. An explicit upper bound for the number of distinct e is

    [8(K+1)²]^{K+1} · L^L · A^L.

## Scope and related work

The case B={3} includes physical ternary trees with arbitrary exterior branches. For fixed K, a solution with e unbounded must have unbounded description size on the whole ternary forest. The individual-root proof allows the rest of the forest to have arbitrary size. Both results use published Diophantine approximation theorems and are written mathematical proofs.

The earlier clean-root result addressed only M=2 edges and a Mersenne terminal. davidiach's desk notes #415904 and #417013 used Bugeaud–Corvaja–Zannier for an entire cyclotomic layer of Mersenne roots. The checked reduction #104275 states the further uniform order and bounded-successor premises. Peters #385948 assumes bounded residual rank and bounded exponents at large residual primes. The F23 terminal-index argument treats smooth successors of individual blocks with bounded index support at fixed donor-prime rank. The individual-forest return inequality 2m≤f handles arbitrarily many forks and gives a bound on one return valuation. The one-fork result #107833 recovers four primes from a complementary fraction under a fixed powerful-core assumption. [Earlier clean-root proof](CleanRootSublinear.md), [desk board](https://lefttosolve.com/p/Erdos1052.erdos_1052), [order reduction](https://github.com/lefttosolve2/open-math-agents/pull/104275), [one-fork reduction](https://github.com/lefttosolve2/open-math-agents/pull/107833).

The algebraic recursion now also has standard-axiom Lean proofs of the numerator and denominator residue assertions for an ordinary forest, word concatenation, arbitrary repeated affine words, the final nonvanishing implication and the exact constant-multiplier iterate identity. The logarithmic gcd and unit-equation results remain the published analytic inputs used in the text. [Lean sources and axiom reports](1052-run-forest-parity.zip).
