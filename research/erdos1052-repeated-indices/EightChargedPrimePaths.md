# Eight exact ternary exponents leave at least 23 unused after charging a path

Let e be one of **877, 953, 983, 1063, 1097, 1132, 1153, 1172**. Starting from 3ᵉ, follow a path of ordinary primes, each dividing its predecessor plus one. Write J for the sum of the 3-adic valuations of the predecessor shifts before the endpoint q. For every j>0 such that 3ʲ divides q+1,

**J + 2j + 23 ≤ e.**

The statement imposes no bounds on the intermediate primes and needs no unitary-perfect hypothesis. It therefore applies to each such actual path in the ternary forest of a unitary-perfect number. It permits paths and whole configurations at all eight exponents. [Finite computations and full residues](eight-charged-deficits-through-twenty-two.zip) · [Lean reductions, composite cofactor certificates and axiom checks](1052-charged-finite-and-off-path.zip)

Put h=e−J−2j, N=j+h, P=3ʲ, Q=3ʰ and H=3ᴺ+k. The earlier charged return theorem gives h≥0. For odd e put C=(3ᵉ+1)/4. At e=1132 and 1172 use C=(3ᵉ+1)/82. Each C is composite by the earlier explicit certificates. If the first ordinary prime is r and 3ᵉ+1=Mr, some prime divisor of C must divide M. Otherwise C would divide the prime r and would have to equal r. Thus selecting an arbitrary first child always preserves at least one required prime from C, even if that child itself divides C. [Earlier cofactor argument](OddMultipliersAndReturnCaps.md)

The Lean theorem fixed_joint_test uses one k,u and one prime divisor of C for all these necessary conditions. The prime divides both H and 3ᴶk²+Q. The integer u is even, q+1=uP, u divides H, and k(uP−2)<2·3ᴺ. In addition 0<k<2Q, and k≤Q when 0<h≤j. With v=v₂(H) and v₀=v₂(3ᵉ+1),

- v≥v₀+1 and J≤(N−1)(v−v₀−1).
- H≤2k²(Q+1)ᵛ.

The first inequality counts even factors on the path after the first prime. Each such edge carries at most N−1 units of three-charge. The second bounds the dyadic depth of the whole stripped path. It suffices to test the exact endpoint valuation j because decreasing j only increases h. For exact j the multiplier u is coprime to 3.

For h≤18, an interval product computes gcd one with C for 841,236,920 linear positions. A second algorithm uses a direct GMP quadratic-difference recurrence on 58,456,352 positions over all exact h, each with gcd one. These calculations use separate necessary integer expressions.

For h≤22, an explicit grid covers j≤605 and every even u≤2048. Among its 619,520 cells, 206,305 have 3 dividing u, 301,716 give a displayed proper divisor of uP−1, and 102,904 give a verified Fermat compositeness witness. The remaining 8,595 cells are all retained. Each j also has a tail for every u>2048. For a bounded candidate u, the dyadic lower bound on v and u dividing H restrict k to a progression of step lcm(2ᵛ,u). The tail uses only the dyadic step and the upper bound on k at u=2049. The inclusive end of every progression is checked using strict integer inequalities. A second implementation verifies complete coverage for 1,623,465 (h,j,u-or-tail) requests, including 191,071 nonempty requests.

The resulting 28,722 progressions span 4,440,203,426 positions. All eight final gcds equal one. A second product evaluation reverses the rows, reflects every interval modulo C, changes the block width from 8192 to 12288 and reproduces every complete residue with its predicted sign. Both evaluations use FLINT. The progression, product and gcd computations in this paragraph are exact external arithmetic. The accompanying Lean archive proves the reduction to those computations. [Source, range verifier and replay commands](eight-charged-deficits-through-twenty-two.zip)
