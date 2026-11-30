# Effective lower bounds for the size of a complete odd-source forest description

Let S consist of 2 and a fixed finite set of odd primes, and let R be an odd prime in S. Consider the complete ordinary successor forest of R^e+1. At each ordinary prime x, its children are the prime factors outside S of x+1, with multiplicity. The remaining multiplier M is supported in S and is even. Primes of S in the source itself may have arbitrary multiplicity. These statements apply to one odd donor in a unitary perfect number and require no restriction on the other donor forests.

Use the finite programs of [Ordinary successor trees of an odd donor with bounded compressed description](ChargedRunSublinear.md). A letter represents y ↦ My−1. Words admit concatenation and positive integer powers. Forming vertices, multiplying forests and applying words to ordinary vertices allow arbitrary forks and arbitrary repetitions of multi-letter words. The program size K counts these instructions and the letters, including a vertex's multiplier within its instruction. Individual multiplier values and repeat counts are unrestricted.

There are effectively computable constants depending on S and R with

- **K ≫ √log(e+2)** for arbitrary programs with reuse of earlier registers.
- **K ≫ log(e+2)/log log(e+3)** when a program is measured by its expression-tree size. An explicit power instruction still counts only once with its one subexpression, even when its positive exponent is arbitrarily large. Reusing an input subexpression at two unrelated positions counts both occurrences in this model.

In particular every fixed K admits an effective maximum e, in both models and with arbitrarily many expanded vertices. The earlier S-unit argument bounds the number of exponents. The proof here also bounds their size. The individual-root gcd theorem remains useful for partial forests whose complement is unrestricted.

**A direct structural consequence** holds for every ordinary forest, irrespective of its description. Let l be the number of its terminal leaves and d the number of times the multiplier changes between consecutive unary edges. Then

    1+l+d ≫_{S,R} log(e+2)/log log(e+3).

Indeed, with m nonempty roots the number of fork vertices is at most l−m, and the number of unary paths between roots, forks and leaves is at most 2l. Splitting them at every multiplier change creates at most 2l+d constant-multiplier runs. Each such run uses at most a letter, a power and an application. The sum of all fork degrees is at most 2l. Multiplication, terminal and fork instructions therefore produce a full expression tree of size O(1+l+d). This allows every individual unary run to have arbitrary length and an arbitrary even multiplier. In a unitary perfect number this applies to the donor alone, regardless of what the other ordinary forests contain.

## A bound from the other prime valuations

Write C for the S-part of R^e+1. Put

    U=C ∏_x M(x),          U' = U/R^{v_R(U)},

where the product runs over all expanded ordinary vertices with multiplicity, including letters inside words. Every input prime power with base different from R, whether in a multiplier, a powered word multiplier or C, divides U'. A full word multiplier divides the product of its constituent edge multipliers. The definition works unchanged when an instruction is used more than once.

Let P/D be the integer-polynomial representation of the product of ordinary roots in the earlier paper. Thus D(Z+1)−CP=0 at Z=R^e. Use one independent coordinate for the R-part of each input, and a fresh coordinate for the R-part of each whole or powered word multiplier where needed. Express the actual other-prime parts as integer coefficients. There are O(K) independent R-coordinates, one representing e. Write the resulting polynomial identity as

    Σ_i c_i R^{a_i · j} = 0,

in which the entries of j are the input exponents at R. Collect terms with the same symbolic exponent vector and discard zero coefficients after evaluating the other-prime inputs. Partition the evaluated nonzero terms into minimal vanishing subsums.

For a block, put its integer exponents in increasing order v₁≤…≤v_l. The lower part of any proper cut is nonzero and divisible by R^{v_{i+1}}, because the upper part is divisible by that power. Its absolute value is at most l max|c_i| R^{v_i}. Thus the span of one block is at most l log_R(l max|c_i|).

Form the matrix of differences of the vectors a_i within each block. Projection onto the coordinate e lies in the rational row span. Otherwise there is an integral vector w in the kernel with nonzero e-coordinate. Replace each R-input R^{j_s} by R^{j_s}T^{w_s} and leave the other-prime inputs fixed. Every block then vanishes identically because its terms acquire a common T-exponent. Set T to any algebraic root giving Z=−1. This T is a 2-adic unit. All binary inputs for positive multipliers retain positive 2-adic valuation and all odd-prime inputs remain 2-adic units. The forest recursions show P has nonzero residue. The specialized identity reads −CP=0, impossible in characteristic zero. If the entire collected polynomial were identically zero, the same specialization would give the same contradiction. [Polynomial and residue recursions](ChargedRunSublinear.md), [Lean parity lemmas](1052-run-forest-parity.zip).

Here are uniform size estimates for this finite-dimensional linear algebra. Constants in O() may depend on |S|. For an expression tree of size K, the root rational numerator and denominator have degree O(K) and coefficient 1-norm at most exp(O(K)) before the inputs are specialized. At a product or concatenation, degrees add and the coefficient norms multiply up to an absolute constant. Forming a vertex or powering a word raises degree by O(1) and multiplies the norm by O(1). Applying a word combines its own expression with that of the child once in each product. Declare the net word multiplier to be an additional prime-separated monomial at each word instruction, consistent at the actual inputs, to avoid expanding it twice. For a program with sharing, the degree and the logarithm of the coefficient norm are at most exp(O(K)), by the same recurrences. Thus, with d an upper bound on degree, the logarithm of each specialized |c_i| is at most O(K)(1+log U') for expression trees and exp(O(K))(1+log U') for programs with sharing. The number of different R-monomials is at most the number of monomials of degree ≤d in O(K) variables, which is exp(O(K)) for expression trees and exp(O(K²)) for general programs.

Use independent difference rows to write the e-projection as a linear combination. A nonsingular minor has nonzero integer determinant of absolute value at least one. By Cramer's rule and the determinant bound, the coefficients have absolute value at most (O(K)(d+1))^{O(K)}. Combining with the block spans gives the elementary bound

    e ≤ G_K (1+log U'),
    log G_K = O(K log(K+1)) for expression trees, or O(K²) with register reuse.       (1)

This normalization only uses the valuations at the odd donor's own prime and the parity of an input on the divisor Z+1=0.

## The full Euler product has a rational approximation of controlled height

Every child cancels once in the product of all shifts. Consequently

    U/R^e = (1+R^{-e}) Ψ,        Ψ=∏_x (1+1/x).

Work with the compressed program. A basic single vertex contributes 1+1/x. If a word represents x=H y−J, put h=1/H and δ=J/H. The expanded word contributes exactly H y/x = 1/(1−δ/y) to Ψ. The internal ordinary child y is at least 3. For a letter, 0<δ=1/M≤1/2. For every word 0<δ<1 since H is the product of integer multipliers at least 2 and J≤H−1. The following rational formulas evaluate δ without expanding any word, even a power with unbounded exponent:

    δ_letter = h_letter,
    δ_uv     = δ_v + h_v δ_u,             with u outside v,
    δ_{u^t}  = δ_u (1−h_{u^t})/(1−h_u).

Thus Ψ is a rational function of at most 2K reciprocals 1/z_i of positive integers: word multipliers H, child values y and single vertex values x. Each z_i is at least 2 and at most R^e+1, since every word with bottom child y≥3 has x=H(y−δ)>H(y−1). Forest multiplication multiplies the respective Euler products. Actual denominators 1−h_u and 1−δ/y are at least 1/2 and 2/3 respectively. In particular Ψ≥1, and log Ψ=O(K) for an expression tree and at most exp(O(K)) for a program with register reuse.

For clarity, let A_K=O(K+1) in the expression-tree model and A_K=exp(O(K+1)) with reuse, enlarging implied constants. Represent Ψ as a quotient of integer polynomials P₀/Q₀. Degrees and logarithms of their coefficient 1-norms are ≤A_K. At the actual point, Q₀ can be taken positive and at least exp(−A_K). To see the last estimate directly, write each δ as V/W. A concatenation multiplies the two old denominators, and a power multiplies the old denominator by 1−h_u. At a word application the new Euler denominator contains W−V/y = W(1−δ/y). The other Euler denominators multiply across disjoint subexpressions, and a basic vertex adds the polynomial factor 1+1/x. These recurrences give the stated lower bound, including when a register is reused. They also give the degree and coefficient estimates by addition of degrees and multiplication of norms up to constant factors at each instruction.

Retain any subset of the actual reciprocals and set all remaining ones to zero. Let T be the least omitted z_i. On the real unit cube all first partial derivatives of a polynomial are bounded by its degree times its coefficient norm. It follows that whenever log T exceeds a sufficiently large constant times A_K (also absorbing log(2K+1)), the truncated rational value Ψ₀ is defined and positive, and

    |Ψ/Ψ₀−1| ≤ exp(O(A_K))/T,
    h(Ψ₀) ≤ O(A_K)(1+Σ_retained log z_i).                          (2)

Indeed P₀ and Q₀ at the actual point both exceed exp(−A_K) since Ψ≥1. Truncation changes either polynomial by at most exp(O(A_K))/T. For the height bound substitute the retained reciprocal integers into the fixed polynomials and clear denominators using their degrees. Here h denotes logarithmic rational height. This proves (2) without assuming that the independently truncated inputs correspond to a valid program evaluation.

## Successive applications of Matveev's theorem

Retain denominators z_i in increasing order. Set L=1+log(e+2). If log T≤O(A_K), the next denominator already has the required bound. Otherwise apply (2). If the rational number U/(R^e Ψ₀) equals one, then log U'≤h(Ψ₀): every prime factor of U other than R survives in the numerator of U/R^e in lowest terms. Equation (1) then bounds e by G_K O(A_K)(1+Σ_retained log z_i).

In the other case, rational Matveev applied to the positive fixed primes of S and the single positive rational Ψ₀ gives

    −log |U/(R^e Ψ₀)−1| ≪_S (1+h(Ψ₀)) [1+log(e+2)+log(A_K+1)].

One can omit Ψ₀ if it equals one. All integral exponents are O_R(e+A_K), as log U=e log R+log(1+R^{-e})+log Ψ. This uses a bounded number of real rational logarithms and their usual modified heights. By the Euler identity the corresponding upper bound for the absolute difference is exp(O(A_K))(R^{-e}+1/T), and R^{-e}≤2/T. Consequently

    1+log T ≤ C_{S,R} A_K (1+log(A_K+1)) L (1+Σ_retained log z_i).                 (3)

With no inputs left to omit, the ratio is exactly 1+R^{-e}. Its difference from one is R^{-e}, and the same Matveev bound applies directly to e log R. All constants here are effective. [Matveev, explicit theorem on rational logarithms](https://doi.org/10.1070/IM2000v064n06ABEH000314), [Bugeaud–Luca–Mignotte–Siksek, §8.2](https://www.numdam.org/item/10.5802/jtnb.642.pdf).

There are at most 2K successive uses of (3). An early equality uses (1) instead. Absorbing the growth of the partial sums and the uniform constants gives

    log(e+2) ≪_{S,R} K² + (K+1) log(1+log(e+2))          with register reuse,
    log(e+2) ≪_{S,R} K log(K+1) + (K+1) log(1+log(e+2))  for expression trees.

In the first case, if K≤√log(e+2) the last term is o(log e) uniformly as e grows. In the second, K≥log(e+2) already suffices, and otherwise log(K+1) is O(log log(e+3)). These inequalities prove the asserted effective lower bounds.

The project has earlier Matveev arguments that order individual prime heights in an odd-source tree, including the F23 worker's *Large nonseed primes below an odd repeated source* (using the checked topCut and topCutWindow lemmas) and its complementary-fraction height estimate for boundedly many large nonseed primes and the registered 19423 family. That method is used in (3). Here the inputs are word multipliers and selected vertices, a bounded list even if the number of large ordinary primes in an expanded word is unbounded. The parity and exponent-span argument (1) covers the exact equality that a rational truncation can produce. The earlier Evertse–Schlickewei–Schmidt argument yields a count at fixed K uniform in prime identities. The effective height bounds in this note allow constants depending on the chosen primes. [Project board](https://lefttosolve.com/p/Erdos1052.erdos_1052).
