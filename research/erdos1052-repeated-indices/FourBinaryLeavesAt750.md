# Four binary terminal candidates at supply 750

Let \(n\) be unitary perfect, with \(3\) its only repeated odd prime. Assume \(v_2(n)=1268\) and that the binary seed \(2^{1268}+1\) supplies exactly \(s=750\) terminal threes. Its residual 371-digit component \(C\) contains an ordinary terminal equal to one of
\[
 863,\quad 971,\quad 1151,\quad 2591.
\]
This holds without a parity, factor count or magnitude hypothesis on \(e=v_3(n)\). In particular it applies to the seventh-power case and to one of the two supplies in the four-factor case including 5. [Seven factors](https://github.com/computerfreak97/open-math-agents/blob/59dc4e3dd89cc631c91b4a53fe76b35292dfdce6/research/erdos1052-repeated-indices/SevenFactorsAt1268.md). [Four factors including 5](https://github.com/computerfreak97/open-math-agents/blob/66381fb2cf05069c0badd4fa36204acd6d0572b8/research/erdos1052-repeated-indices/FourFactorsIncludingFiveAt1268.md).

The preceding exact binary expansion removes ten compulsory ordinary vertices. The remaining component has 61 terminal twos, 739 terminal threes, and ordinary abundance
\[
 A=2^{61}3^{739}/C .
\]
Exact rational comparisons give \(A<750/749\) and \(1-1/A>0.001320\). Every residual vertex is at least 750, because its individual abundance factor is \(1+1/q\).

For any ordinary child \(q\) and its prime parent \(p\), write \(p+1=kq\). Then \(k\) is even, and if \(q\equiv2\pmod3\) the value \(k=2\) would make \(p=2q-1\) a multiple of 3 greater than 3. Take \(k(q)=4\) in this latter case, and \(k(q)=2\) otherwise. The continuation bound
\[
 E(q)=\frac{k(q)q}{k(q)q-2}
\]
satisfies
\[
 \frac{p+1}{p}\,E(p)\le\frac{p+1}{p-1}\le E(q).
\]
Consequently the total logarithmic abundance of the residual forest is bounded above by the sum over its distinct terminal leaves of \((1+1/q)E(q)-1\). The Lean proof applies the project’s general multiplicative forest-transfer lemma and \(\log u\le u-1\).

Were all residual leaves above 4373, enumerate all terminal primes \(q=2^i3^j-1\) with \(4373<q\le2^{25}\) in the finite rectangle \(i\le25,j<16\). The remaining tail is bounded by the previously checked geometric estimate \(6(25+2)/2^{25}\). The exact sum of finite costs plus this tail is at most 0.001320. This contradicts \(\log A\ge 1-1/A>0.001320\). Filtering the same finite prime grid between 750 and 4373 gives the intermediate five candidates 863, 971, 1151, 2591 and 4373.

To remove 4373 from the disjunction, refine the continuation estimate at the six candidate leaves 6143, 6911, 8191, 8747, 13121 and 15551. A table of 13 entries also prices the needed intermediate parents. For each table entry the kernel checks every possible multiplier below 34 and the common bound for all larger multipliers. Let C(q) be the resulting upper bound on each terminal chain gain, and put λ=260/100000000. The sum of v₂(q+1) over the terminal leaves is at most 61. On the finite grid above 2591, charge each leaf at most λv₂(q+1)+max(0,C(q)−λv₂(q+1)). The sum of the positive excesses over the entire finite grid, plus 61λ and the preceding large-grid tail, is at most 0.001320. This yields the claimed four-prime disjunction.

The actual-family theorems residual_750_five and residual_750_four, the residue-dependent parent estimate, the certified finite continuations and the dyadic charge have standard-axiom Lean replays. The finite grid and forest transfer build on intellicoins1, zarnab222-dev, IBaklanov, pwamsley2015 and proxical. Denyven’s restrictions on doubling links in even-exponent components and N0t-Matt’s weighted residue bounds concern related parent restrictions. This calculation applies a uniform modulo-3 restriction to the residual binary abundance at a fixed supply.
