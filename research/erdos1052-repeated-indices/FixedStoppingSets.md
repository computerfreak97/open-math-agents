# Prime successor trees with any fixed set of stopping primes

Let S be a finite set of odd primes. For p prime outside {2}∪S, attach the prime factors outside {2}∪S of p+1 with multiplicity, and repeat. L_S(p) counts the leaves of the resulting finite tree. A prime with no children contributes one leaf.

**Theorem.** For every nonnegative integer k there are effective constants σ_k<1, 0<z_k<1 and C_k<∞ with the following properties for each fixed S with |S|≤k.

1. Summing over all primes p outside the stopping set gives Σ z_k^L_S(p) p^(−σ_k) ≤ C_k. In particular for some effective c_k,δ_k>0, all but O_k(X^(1−δ_k)) primes p≤X have at least c_k log X leaves.
2. Summing over all primes for which the terminal labels in the tree are distinct gives Σ p^(−σ_k) ≤ C_k, after increasing C_k. This bounds the same series over the union of all ordinary prime supports among all even unitary-perfect numbers having exactly the repeated odd bases in S. Hence the reciprocal tail over this entire union is O_k(X^(−(1−σ_k))).
3. One may take σ₁=7/8 and σ₂=31/32. The exponent 7/8 also works for the particular pairs {19,181} and {19,19423}. The companion Python file verifies the finite rational inequalities for these exponents. The previous three-only note gives σ=7/8 there.

The constants are uniform over the choice of S with bounded size. In the second assertion S is fixed inside each sum. In the first assertion trees may have arbitrary repeated labels.

## A contraction at exponent one

Fix S. Choose any odd prime ℓ outside S, put Q=ℓ∏_{r∈S}r and use the unit residue classes modulo Q. Let M range over all 2^b∏_{r∈S}r^j, with b≥1 and the odd exponents nonnegative. For s>0 let B_s[x,y] sum M^(−s) over multipliers with My−1≡x modulo Q. Every coordinate converges and is continuous in s>0, by comparison with a finite product of geometric series. A zero exponent has weight one.

At s=1 each row with x≡−1 modulo ℓ has zero mass. Every other row has mass exactly one. To see this, fix x and count the possible input residues y for each M. Modulo ℓ there is exactly one. Modulo r∈S with r∤x+1 the exponent at r must be zero and there is one choice for y. If r|x+1 the exponent must be positive and there are r−1 choices. Its total weight is (r−1)Σ_{j≥1}r^(−j)=1. The Chinese remainder theorem multiplies these choices, and Σ_{b≥1}2^(−b)=1.

From each surviving row there is a positive reverse transition to a column y≡x+1 modulo ℓ. Indeed take b to be a positive multiple of the order of 2 modulo ℓ. For each required positive exponent use a multiple of the order of its base modulo ℓ, and take all other odd exponents zero. This ensures M≡1 modulo ℓ. The local conditions just checked give valid unit choices for y at every prime of Q. Iterating increments the ℓ-coordinate until it first equals −1, without passing zero. Thus every row loses positive mass in at most ℓ applications. Finiteness of the residue space gives ||B₁^ℓ||∞<1.

Choose σ_S<1 sufficiently close to one that ||B_(σ_S)^ℓ||∞<1 still holds. A positive vector w with B_(σ_S)w<w is then w=Σ_{j=0}^{ℓ−1}B_(σ_S)^j 1. Every step is effective by finite enumeration of the residues of prime powers and geometric summation. One may use a rational σ_S and a rational positive upper bound matrix with the same strict inequalities.

## Uniformity at fixed k

At a node consisting of a fixed list S of distinct primes in increasing order, retain that node's modulus, exponent and vector. For additional primes exceeding Y, disregarding all congruences bounds the difference between a row applied to w for the enlarged multiplier set and the old row applied to w by

    (Σ w_y) (Σ_old M^(−σ_S)) · ((1−Y^(−σ_S))^(−k)−1).

Here the modulus Q and its classes continue to serve as sieve tests for large prime labels, including after a new stopping prime has been introduced. The bound tends to zero. Choose an effective Y exceeding Q so that the original strict gap survives with an explicit margin for any such additions. If the first additional prime is ≤Y, branch on its finitely many possible values and repeat. This decision tree has depth at most k and finite branching. It covers all S of size ≤k, starting at the empty set. Take σ_k to be the largest of its finitely many exponents. Raising the exponent only reduces each matrix entry. The finitely many moduli, cap vectors and positive margins yield uniform constants for the next step.

## Marking leaves and handling forks

The weighted induction is the one proved in UniversalPrimeForestDensity.md. Here are the parameter choices needed for uniformity. For large unary children y>J, the rounding from My to My−1 enlarges the weight by at most (2J/(2J−1))^σ_k. Choose J larger than all primes in every sieve modulus and large enough to preserve each strict vector inequality after this factor. Put H₀=Σ_M M^(−σ_k); this is bounded in terms of k alone by the product with each odd stop replaced by 3. Put a small positive multiple εw as the cap vector. The cap slack is linear in ε. Mark every leaf by z. Terminals and small unary children cost at most 2H₀(1+J)z. All children below the preceding prime-size cutoff have total mass at most T=εΣw+Jz. Forks with at least two children cost at most 2H₀T²/(1−T), by summing the products over ordered tuples. First make ε small enough for the quadratic term at z=0, then take z small enough for both costs to fit. Strong induction over the prime-size cutoff bounds the marked series. Choosing c_k so that c_k log(1/z)<1−σ_k gives the claimed power saving for the exceptional primes.

For distinct leaves mark only those ≤Z. Every subtree rooted at y≤J still has at least one marked leaf if Z≥J. The extra cost from all larger terminal roots is ≤2 Z^(−σ_k/2) Σ_M M^(−σ_k/2), uniformly small for large Z. Each distinct-label tree contains at most Z marked leaves, so multiplying the resulting uniform bound by z^(−Z) suffices. The support application uses capacity one at every ordinary prime in σ*(n)=2n, as in the previous note.

## Explicit one- and two-repeater cases

Use J=1000. The one-repeater case with r≠3 uses modulus 3. The two-repeater cases with neither equal to 3 use the same modulus. In each choice of residue classes for the stops, take their coordinatewise smallest distinct representatives. This gives 5 or 7 for a singleton, and (5,7), (5,11), (7,13) for a pair. Larger primes in the same classes preserve the multiplier residues term-by-term and decrease their weights. For a pair (3,r), handle r=5 with modulus 105. Otherwise use modulus 15 with r one of 7,11,13,17,19,23,29,31, the smallest primes ≥7 in the eight respective unit classes. For no odd repeaters one may pass to the additive multiplier upper bound for any fixed single stopping prime with its same modulus. The proof still sieves all large primes by those units, and treats the small ones separately.

The rational upper bound matrices in verify-one-and-two-stop-pairs.py satisfy (2000/1999)Bw≤w−80 with Σw≤100000 and multiplier mass H₀<3. Scaling the caps by 10^(−10) and putting z=10^(−12) makes the endpoint, small-child and fork charges fit. As before one may mark only leaves up to Z=2^112. The tail addition is at most 54/2^49, since Σ_M M^(−7/16)≤27 for at most two odd stop primes. The elementary estimates are verified in the same file.

## Prior work

The residue operator and division into one large child versus multiple children have a direct methodological predecessor in Kevin Ford's proof for subsets closed under prime divisors of p−1 that omit at least one prime, particularly Section 3 and its quadratic remainder. Our linear term groups all one-ordinary-child multipliers, and the shift p+1 gives the explicit reverse increment modulo the missing sieve prime. [Ford, *Sieving by very thin sets of primes, and Pratt trees with missing primes*](https://arxiv.org/abs/1212.3498).

N0t-Matt #539914 and #542002, Baseball6438 #542741/#542760 and Nuxy1 #649308 give within-support estimates using terminal grids, distinct sources and shared-prime counts. Jeffreywong7 #265633 proves the stronger subpower count for the number of unitary-perfect integers themselves via Tang–Yang reconstruction. The present support series counts every eligible ordinary prime once over all solutions with the particular fixed S. [Project board](https://lefttosolve.com/p/Erdos1052.erdos_1052).

## Varying the repeated bases

For fixed k, at most O_k(Y X^σ_k) primes p≤X can occur as ordinary labels of even unitary-perfect numbers with at most k repeated odd bases whose product is at most Y. Each such stopping set is uniquely encoded by its squarefree product, so there are at most Y choices. Summing the fixed-set bound proves this claim. In particular, outside O(X^(15/16)) exceptions, an ordinary prime p occurring with at most one odd repeater forces the product of the repeated odd bases to exceed p^(1/16). With at most two repeaters, the analogous threshold is p^(1/64) outside O(X^(63/64)) exceptions. The empty product is one.

The abstract implication from positive finite escape paths in a substochastic matrix to a strictly contracting cap vector has also been checked in Lean as `contracting_cap` in SubstochasticEscape.lean. The eight explicit rational inequalities in the case S={3} are verified by `matrix_slack` in UnaryTransferFifteen.lean. The two accompanying text files report the axiom dependencies. The CRT construction, perturbation argument and Dirichlet estimates above remain written proofs.
