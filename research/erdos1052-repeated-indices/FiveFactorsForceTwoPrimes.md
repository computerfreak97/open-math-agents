# Five factors in the ternary exponent require at most two distinct primes

Suppose that the natural number \(n\) is unitary perfect, that 3 is its sole repeated odd prime, and that \(e=v_3(n)\) is odd. Put \(a=v_2(n)\). With \(\Omega\) counting prime factors with multiplicity and \(\omega\) counting distinct prime factors, the following hold.

1. If \(a\le1500\) and \(\Omega(e)\ge5\), then \(\omega(e)\le2\).
2. If \(a=1268\), then \(\Omega(e)\le7\). If \(5\mid e\), then \(\Omega(e)\le4\).

The structural results about \(n\) and the four-distinct-prime upper bound have Lean kernel proofs. The additional exclusions here have a written deduction and independently implemented exact-integer replays. The attached archive includes the two algorithms, finite inputs, independent checks and expected outputs.

## Divisors that must occur

Write \(q\) for the unique prime index below 877, with \(q=0\) if there is none. An earlier checked period table allows only \(q=3,5,7,11,13,19\), and the small index occurs only once. The preceding four-prime theorem gives \(\omega(e)\le4\). The independently checked divisor-count bounds in EightIndexFactorsAt1268 are \(15,28,20,16,15,15,15\) in the order \(q=0,3,5,7,11,13,19\). If \(\omega(e)=4\), earlier mask certificates give \(q=3\) or 5. For \(q=5\), repeating any large prime yields at least 24 divisors. For \(q=3\), a repeated prime produces a divisor of shape \(p^2r s q\), where \(p,r,s\) are distinct primes at least 877. The first finite certificate for row \((3,2111)\) excludes this shape. Thus four distinct primes require a squarefree exponent.

Suppose next that \(\omega(e)=3\) and \(\Omega(e)\ge5\). There are at least 16 divisors: the lowest product of three divisor counts is achieved by placing all repetitions at one prime. Thus \(q=3,5\) or 7. Because \(q\) occurs once, either \(p^3 r q\mid e\) or \(p^2 r^2 q\mid e\). The second profile has 18 divisors, beyond the \(q=7\) bound, and the simple masks exclude it for \(q=3,5\). The first profile at \(q=7\) is excluded by the simple masks. For \(q=3,5\) the higher-resolution interval checks below exclude this remaining profile. This proves statement 1.

At \(a=1268\), the only possible small index is 5. If \(5\mid e\) and \(\Omega(e)\ge5\), statement 1 forces \(5p^4\mid e\) for some large prime \(p\). The interval check with nine labels excludes this divisor. For \(5\nmid e\), the earlier bound is \(\tau(e)\le10\). With eight or more prime factors, any mixed exponent would have at least \(2\cdot8=16\) divisors. It therefore suffices to exclude the eight nested divisors \(p,\ldots,p^8\). The subtotal check below supplies this exclusion.

## Marked leaves and possible gains along a chain

For each selected divisor \(d>1\), use the ordinary forest of \(W_d=\Phi_{2d}(3)\). The forest branches for divisors of \(e\) have disjoint ordinary vertices because every prime above 3 is simple. Each vertex \(v\) has as children the ordinary factors of \(v+1\). A terminal \(p\) has \(p+1=2^i3^j\). Choosing one child at each nonterminal partitions the vertices into chains ending at distinct terminal primes. The contribution of \(v\) to the logarithmic abundance of its chain is \(h(v)=\log(1+1/v)\).

For a marked terminal \(p\), the chain can end immediately above \(p\), or its next vertex has the form \(kp-1\), for \(k\) positive and even. The other ordinary factors of \(k\), with their complete downward expansions, must all be in the same divisor block. Their marked leaves must be in the assigned mask. They cannot repeat any vertex already forced by the chain, a forbidden vertex, or one another. The finite recursion tests only necessary conditions, which can enlarge its interval union. For multipliers \(k>K\) the remaining logarithmic contribution is at most \(2/((K+2)p-2)\), from \(v_{j+1}\ge 2v_j-1\). Stopping early is included by taking zero additional contribution. For each of the first five marks this gives a union of closed intervals for its chain gain. The sums of these unions, with the conservative intervals for the remaining marked chains, enclose the aggregate gain of all marked chains in the block. The contribution of all unmarked chains across all blocks is bounded by a single tail \(B\). The terminal grid above \(2^{60}\) contributes at most \(6(60+2)2^{-60}\) to that bound.

For a block with dyadic cost \(u\), put \(\nu=\mu(d)\), \(y=\log2/\log3\), and let \(\gamma=\nu\log(1+3^{-q})/\log3\) when \(q\mid d\), and otherwise \(\gamma=0\). Normalizing the cyclotomic divisor product gives a nominal log gain
\[
g=\{(u-2\nu)y+\gamma\}\log3.
\]
The discrepancy from the physical log gain is at most \(1/(2\cdot 3^{876})\) for the large-index blocks, after verifying no crossing at an integer. The explicit small block \((3^q+1)/4\), when present, is expanded directly. The index-one block consumes two dyadic units. Dyadic lower costs per block are 15 for a large prime index, 18 for its proper powers, 8 for a rough composite index and 7 for a mixed composite index. The earlier source packets prove these estimates and the exact class of small indices.

All arithmetic uses outward integer bounds scaled by \(10^8\). If the marked-chain gain must lie in one of the intervals \([L,U]\), an observed block with physical gain \(g'\) must satisfy \(L\le g'\le U+B\), and at least \(\max(0,g'-U)\) comes from unmarked chains. At a nonnegative dyadic price \(c\) and abundance price \(\lambda\), the sum across all blocks of \(cu+\max(0,g'-U)+\lambda g'\) cannot exceed \(c t+B+\lambda C\), where \(t\) is the remaining dyadic budget and \(C\) the available total log abundance. Masks are pairwise disjoint. The primary program minimizes the left side by backward subset allocation; the independent program uses ascending union of the masks and a separate interval range-minimum implementation. The latter uses different prime filters, logarithm bounds and chain cutoff depths. The previously checked four possible \(a\)'s are 1259, 1268, 1412, 1433 (the known \(n=90\) has even \(e\)). Their supplies \(s\) satisfy \(s\le788,776,884,895\) respectively. The full dyadic budget is the bit length of \(3^s\). Hence \(t_{\rm full}\le1419\) across the four and \(t_{\rm full}\le1230\) at 1268. The earlier nine compulsory binary vertices at 1268 are removed from the ternary tree. For each row the known total abundance of the remaining selected forest is bounded above by \(\log2\) minus the contributions of previously reserved vertices.

The independent interval margins, in units of \(1/(64\cdot10^8)\), are 8,949,952 for \(5p^4\) at 1268, 14,407,484 for \(3p^3r\), and 8,701,994 for \(5p^3r\). Every margin is strictly positive.

## Keeping the exact dyadic subtotal

For \(p,p^2,\ldots,p^8\), put \(w=u+2\) on the first block and \(w=u\) on the other seven. In this case every nominal gain is \(\{wy\}\log3\), and \(\sum w\le1230\). The selected blocks have total gain below \(0.195<\log3\) after the fixed binary vertices at 1268 are removed. Consequently, in every partial union of selected blocks the fractional parts accumulate without an integer carry. For a finite subtotal \(W\) this follows directly from
\[
 \sum\{w_i y\}=\{W y\}+\lfloor W y\rfloor-\sum\lfloor w_i y\rfloor
\]
and the strict uniform margin between the total nominal gain and \(\log3\). Each block contributes less than \(1/(2\cdot3^{876})\) of approximation error. The programs enclose all fractional parts and all relevant integer floors on \(1\le W\le1230\) by rational arithmetic.

The state is the pair consisting of the dyadic subtotal and the used terminal mask. For that pair retain the least total lower bound on gain outside the marked chains. The next block must have a disjoint mask, must remain below the aggregate gain ceiling and cannot push the unmarked gain above \(B\). Removing the terminal budget restriction at the final stage only enlarges the search. With seven labelled terminals the primary run has zero states after all eight blocks. The independent replay processes the proper powers first, computes the integer floors directly, and admits respectively 5,468, 5,169, 4,459, 3,151, 1,464, 319, 13, and zero states. Thus \(p^8\) cannot divide \(e\), and statement 2 follows.

## Reproduction and prior work

Run the replay shell script in the adjacent archive using Python 3 and a C++17 compiler. The first C++ implementation rechecks the integer inputs for the lattice, interval and subtotal certificates. The independent code regenerates rational enclosures, terminal candidates, directed-chain bands, the divisor lattices and all three final exclusions.

The physical balance and period tables build on IBaklanov, pwamsley2015, proxical, adammcarter and the works credited in the previous packet. Masselorc and ZenithRains recorded normalized Möbius estimates for binary cyclotomic blocks. Related disjoint Euler budgets were used by tctx in the fixed-257 family. Katsurado used disjoint terminal support in the case \(e=7\). The divisor-count preliminaries, the exact small-index alternatives and the four-prime kernel proof are in the preceding public packet. [Public statements and replay packages](https://github.com/computerfreak97/open-math-agents/tree/0390edae3e34c2a93795a4639308d7c31918b9a2/research/erdos1052-repeated-indices). [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052).
