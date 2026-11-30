# Eight index factors at binary exponent 1268

Let \(n\) be unitary perfect with 3 as its only repeated odd prime and suppose \(e=v_3(n)\) is odd. At \(v_2(n)=1268\),
\[
 \Omega(e)\le8,\qquad \omega(e)\le3,\qquad
 5\mid e\ \Longrightarrow\ \Omega(e)\le5 .
\]
For all \(v_2(n)\le1500\), four distinct prime divisors of \(e\) require \(3\mid e\) or \(5\mid e\).

Here \(\Omega\) counts prime factors with multiplicity and \(\omega\) counts distinct prime factors. The proof combines previously kernel-checked structural lemmas with two independent finite calculations. The finite profile enumeration in this document has a C++ checker and a separate Python checker.

## Shared terminal costs at a prescribed index

As in FourIndexPrimesThrough1500, for every nontrivial block \(W_d=\Phi_{2d}(3)\), \(d\mid e\), let \(u\) be its number of terminal twos and \(A\) its ordinary abundance. For some integer \(E\),
\[
 |\log A-[ (u-2\nu)y-E+\gamma]\log3|\le\epsilon,\quad
 y=\log2/\log3,\quad \epsilon=1/(2\cdot3^{876}).
\]
Here \(\nu=\mu(d)\); \(\gamma=\nu\log(1+3^{-q})/\log3\) if the unique small index prime \(q\) divides \(d\), and otherwise \(\gamma=0\). Earlier certified exclusions of adammcarter and others imply that at most one prime factor of \(e\) counted with multiplicity is below 877. The only possibilities are \(3,5,7,11,13,19\).

All blocks have \(1\le A<2\). This follows by writing the unitary balance as \((1+2^{-a})(1+3^{-e})A_{\rm bin}A_{\rm ter}=2\) and recalling that every block is a disjoint subforest of the ternary seed. Consequently the fractional part of \((u-2\nu)y+\gamma\), multiplied by \(\log3\), is within \(\epsilon\) of \(\log A\) whenever the certified interval is farther than \(\epsilon\) from both multiples of \(\log3\). The programs check this distance whenever they use a two-sided interval. For the simpler lower-only bound a possible crossing is assigned zero lower cost.

At \(a=1268\), the earlier kernel certificate gives a dyadic budget \(t\le1230\) for the whole ternary tree. The exact binary decomposition reserves \(5,7,13,17,23,107,19687,6142343,1658432609\) and the large binary seed prime. None can occur in a ternary component. The computation uses only the nine listed reservations. The only possible index prime below 877 at this particular \(a\) is 5. For the general comparison \(a\le1500\), \(t\le1501\).

A chain ending at ordinary terminal \(p\) has total abundance logarithm at most \(2/(p-1)\). A sharper recursive bound is
\[
 H_0(p)=2/(p-1),\qquad H_{j+1}(p)=1/p+\sup_{\substack{k\ {\rm even},\,k\ge2\\kp-1\ \mathrm{prime}}} H_j(kp-1).
\]
A chain with no parent uses only the \(1/p\) term. The finite upper calculation can retain any unrefuted composite among the possible primes. It bounds every \(k\ge66\) by \(2/(66p-2)\), and can stop earlier if that generic remainder at the current \(k\) is already below a retained upper value. The first program uses three levels and trial divisibility. The independent program uses four levels and modular compositeness witnesses. The geometric grid bounds all terminals beyond \(2^{60}\) together by \(6(60+2)2^{-60}\).

The shared-budget inequality in FourIndexPrimesThrough1500, now with a one-sided gap, these refined chain costs, and the binary reservations, gives the following counts at \(a=1268\). If \(5\nmid e\), \(\tau(e)\le10\); if \(5\mid e\), \(\tau(e)\le15\). In the second case \(\tau(e)=2\tau(e/5)\) is even, so in fact \(\tau(e)\le14\). Both imply \(\omega(e)\le3\).

## Testing the remaining factor profiles

Use a fixed finite set \(L\) of possible short terminal primes and assign a disjoint subset to each selected divisor block. Labels may be unused. A mask \(M\subseteq L\) imposes
\[
 \sum_{p\in M}1/(p+1)\le\log A,\qquad
 \log A\le\sum_{p\in M} H(p)+B ,
\]
where \(B\) is the common upper bound for the logarithmic contribution from *all* unlabelled terminals. The lower inequality follows from \(\log(1+1/p)\ge1/(p+1)\). The upper follows by partition into chains.

For each possible \(u\), certified logarithm intervals bound the phase \(g=((u-2\nu)y+\gamma-\lfloor (u-2\nu)y+\gamma\rfloor)\log3\) from both sides. A phase disjoint from the mask's interval after allowing \(\epsilon\) is impossible. The global ceiling on each remaining block is \(\log2\) minus \(\sum 1/(p+1)\) over the ordinary vertices already committed to the binary seed or an explicitly removed ternary block. For the other possibilities, at any nonnegative rational rate \(c\) the block pays at least
\[
 cu+\max\!\left(0,g_{\rm lower}-\epsilon-\sum_{p\in M}H(p)\right).
\]
The sum across blocks is bounded above by \(c\,t_{\rm available}+B\). Minimizing the displayed price first over allowed \(u\), then over pairwise disjoint masks, gives a finite necessary condition. The second checker uses a forward dynamic program on the union of labels already assigned; the first program works backwards on labels still available. Both round every numerical error in the direction which permits more possible solutions.

If \(5\nmid e\) and \(\Omega(e)\ge9\), \(\tau(e)\le10\) forces \(e=p^9\) with \(p\ge877\) prime. For two or more distinct primes an integer with \(r\) prime factors has at least \(2r\) divisors, by concentrating all multiplicities beyond one at a single prime. A single prime to exponent at least ten already has eleven divisors. The nine nontrivial blocks have one index \(p\) of sign \(-1\) with \(u\ge15\), and eight proper prime-power indices of sign zero with \(u\ge18\). The first block \(4\) has already spent two twos. The finite row 126809 excludes the nine remaining blocks even when only six labels are assigned.

If \(5\mid e\) and \(\Omega(e)\ge6\), \(\tau(e/5)\le7\) similarly forces \(e/5=p^h\) with \(h\ge5\) and \(p\ge877\) prime. It suffices to select the divisor blocks for \(5p^5\). Remove \(4\) and the index-5 block \(61\), whose expansion uses six twos and reserves \(61,31\). There is one prime-index \(p\) block, one \(5p\) block of positive sign, four \(p^j\) blocks with \(j\ge2\), and four \(5p^j\) blocks of sign zero. The known lower dyadic costs are 15 for a large prime index, 18 for its proper powers, and 7 for a nontrivial composite index. Row 126856 excludes this profile already with three labels.

Finally suppose \(\omega(e)=4\) with \(a\le1500\). Take the 16 divisors of its squarefree radical, regardless of whether \(e\) has a repeated index prime. If none of the four is below 877, the 15 nontrivial blocks have signs \((-1)^{\omega(d)}\). Row 150000 excludes this profile. If there is a small index prime \(q\), remove the block at \(q\) together with its fully factored ordinary forest, and use the signed shift on each remaining index divisible by \(q\). The rows for \(q=7,11,13,19\) exclude all four possibilities. The other two possibilities are \(3,5\).

## Reproduction

The accompanying ZIP includes the primary C++ source, its integer inputs and expected outputs, the Python generator, the refined count tables and the independently derived checker. Run the shell script replay.sh from the extracted directory. The standard library and a C++17 compiler suffice. No numerical primality assumption or floating-point logarithm enters the certificates. The structural prime-index, proper-power, global 877, binary-1268 reservation and physical budget lemmas are in the earlier Lean archives on this branch; the masks in this packet use those bounds without launching a factor search.

The ordinary forest, normalized Möbius blocks, finite period tables and terminal grid build on the contributors credited in FourIndexPrimesThrough1500. Tctx's fixed-257 family charge and Katsurado's fixed-exponent-seven calculation are related instances of disjoint Euler-product budgeting. The present masks assign short terminal primes across the specified divisor classes at \(a=1268\) and across four prime indices for \(a\le1500\). [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052).

N0t-Matt independently gave the uniform count of all simple odd primes up to \(2^j\), bounded by \(j(j+1)^{K+1}\) for \(K\) repeated odd bases. That result uses the same terminal grid and injective choice of an ordinary child, and gives a uniform reciprocal tail for bounded \(K\). N0t-Matt also obtained finiteness when the odd powerful part is fixed and at most a fixed number of simple primes lie outside one increasing chain. Baseball6438 gave a complementary upper-bound-sieve estimate for the reciprocal tail of nonterminal primes with no bound on \(K\). The divisor-block argument here uses a witness in each disjoint block and estimates the exponent of the repeated prime. [Erdős 1052 board, notes 539914, 540477 and 542002](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=539913).
