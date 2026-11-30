# Repeated occurrences of one specified ordinary prime

Fix a finite set S of odd stopping primes. For an odd prime ℓ outside S, let N_ℓ(p) be the number of occurrences of the label ℓ in the complete descending p+1 tree of p with stops {2}∪S. Count occurrences with multiplicity. Assume 2 is a primitive root modulo ℓ.

**Theorem.** There exist σ<1 and 0<z<1, depending on S and ℓ, such that Σ_p z^N_ℓ(p) p^(−σ) converges, where p ranges over ordinary primes. Consequently all but O(X^(1−δ)) primes p≤X have at least c log X copies of ℓ, for some c,δ>0. For each fixed K, the primes with at most K copies of this particular label have convergent Dirichlet series at σ. For instance, take ℓ=5 and S={3}; all ordinary support primes of a unitary-perfect number with lone repeated odd base 3 have at most one copy of 5. The theorem grants arbitrary repetitions of all other ordinary labels.

## The primes avoiding ℓ have convergent reciprocal sum

Write P₀ for ordinary primes whose tree omits ℓ. It is hereditary under ordinary children. For every prime q≡−1 modulo ℓ apart from the finite stops, q is excluded because ℓ divides q+1. Thus a large prime p∈P₀ omits the class −1 modulo every such q, as well as the class zero modulo every potential sieving prime. The upper-bound sieve gives

    # {p≤X : p∈P₀} ≪ X/(log X)^(1+1/(ℓ−1)).

Indeed at each sieving prime remove zero and, for q≡−1 mod ℓ, also −1. The excluded coincidence p=q is handled by counting p below the sieve limit separately. The product bound at a fixed small power of X has the indicated exponent by Mertens' theorem in progressions. This is the argument of Ford's Proposition 1 with the second removed class changed from 1 to −1. Partial summation gives Σ_{p∈P₀}1/p<∞. In particular the Euler product for all multipliers supported on {2}∪S∪P₀ converges at exponent one.

## A uniformly contracting modulus before choosing the small free labels

Choose a finite set T₀ containing S with T₀∖S⊂P₀. Set Q=ℓ∏_{r∈T₀}r and take its unit residues. For any finite T with T₀⊂T⊂S∪P₀ use B(T,s) for the unary matrix of 2^b∏_{r∈T}r^j, b≥1, as in FixedStoppingSets.md. At s=1 the rows of B(T₀,1) at x≡−1 mod ℓ vanish, while each other row sums to one. Moreover every surviving row gives weight at least d=2^(−(ℓ−1)) to input columns y≡−1 mod ℓ. To see this, fix all odd exponents meeting the local input conditions. One choice of b among 1,…,ℓ−1 ensures M≡−(x+1) mod ℓ because 2 is primitive there. At the other primes in Q the number of choices for y is independent of b. Sum the geometric weights as in the row count.

Let w equal 1 on rows vanishing at −1 modulo ℓ and 2 on all other rows. Then B(T₀,1)w≤w−d. Additional multipliers supported by T∖T₀ are units modulo Q and simply permute the input columns for each fixed multiplier. Since w≤2 and the old row sums are ≤1, their effect is at most

    2 [∏_{r∈P₀∖T₀}(1−1/r)⁻¹−1]

in each coordinate, uniformly for finite T. Now choose T₀ sufficiently large, using the convergent reciprocal sum, to make this <d/2. Freeze Q and w at that point. They stay fixed while T is enlarged as far as required. This separation of the two cutoffs allows the eventual small-fork error to depend on the number of residues of Q.

## The size induction with ℓ as a marked source

Here are parameter details to justify the successive cutoffs. Let U be twice the finite sum of all multipliers for S∪P₀ at exponent one. Pick ε>0 small enough that, with D=Σw and Tmass=(D+2)ε<1, the fork bound 2U Tmass²/(1−Tmass) is below εd/16. Enlarge T⊃T₀, keeping it finite, until the reciprocal sum over P₀∖T drops below εd/(100U). All labels in T∖S have zero copies of ℓ, so their entire subtrees can be removed as unmarked factors. Conversely the occurrence count of any other prime p≠ℓ is precisely the sum of the counts of its children outside T, with multiplicity. At ℓ itself the count is 1, since every child is smaller.

Choose J>max(T∪{ℓ}∪{prime divisors of Q}) so large that two conditions hold. First, the unary rounding factor 2J/(2J−1) preserves at least d/4 of the strict cap gap at s=1. Second,

    2 Σ_{M>J, supported on {2}∪T} M^(−3/4) < εd/16.

The last sum tends to zero because T is now finite. By continuity choose 3/4≤σ<1 so near one that (2J/(2J−1))B(T,σ)w≤w−d/8 in every coordinate and Σ_M M^(−σ)≤U. Require also that Σ_{p≤J,p∈P₀∖T}p^(−σ) < εd/(50U), which is possible by the choice of T and finiteness of the interval. Choose z small enough that Jz<εd/(100U). The total weighted mass of ordinary children ≤J outside T is at most 3εd/(100U). This includes ℓ. We may, and do, further shrink any of the three numerical error budgets above before the corresponding cutoff is fixed, so their displayed bounds sum to less than the cap margin. Concretely use εd/64 in place of εd/16 at both the fork and large-terminal choices.

For labels J<p≤N group the sums of z^N_ℓ(p)p^(−σ) by unit residue. Induct on N with coordinate caps εw. A vertex without children outside T has p=M−1 and the total contribution at p>J is bounded by the chosen large-terminal tail. A unary vertex with child ≤J costs at most 2U·(3εd/(100U))=3εd/50 in total. A unary vertex with larger child contributes at most ε(w−d/8) by the matrix estimate. Forks are bounded by 2U Tmass²/(1−Tmass), as the leaf weights multiply over every ordered tuple of children outside T. All children used here are smaller than the parent. The three error terms together cost at most εd(1/64+3/50+1/64)<εd/8. This closes the induction. Adding the finitely many p≤J proves the asserted convergence.

## Relation to prior results

Ford's Proposition 1 gives the sieve input for the opposite shift. His Section 3 isolates the quadratic cost of multiple large factors, and Lemma 4.2 uses a missing prime at which 2 is primitive to contract the residue matrix. The present statement is multiplicity weighted for p+1, including trees which do contain the specified prime. Earlier prime-chain work also shows occurrence of many small primes in Pratt trees for most primes p under the shift p−1; the count here is the number of copies of one label in the stopping tree. [Ford, *Sieving by very thin sets of primes, and Pratt trees with missing primes*](https://arxiv.org/abs/1212.3498) and [Ford, Konyagin and Luca, *Prime chains and Pratt trees*](https://arxiv.org/abs/0904.0473).

The theorem and limiting arguments here are written proofs. The preceding finite-cap and explicitly bounded terminal-set certificates are in FixedStoppingSets.md.
