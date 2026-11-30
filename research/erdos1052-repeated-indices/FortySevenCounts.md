# At most 47 possible ternary exponents through 2000

Suppose n is unitary perfect, 3 is its only repeated odd prime, n≠90, and e=v₃(n)≤2000. epowell40’s theorem OMA.DoubleCounts.through_two_thousand leaves 48 possible values. The existing standard-axiom proof excluding every odd multiple of 1009 removes exactly one of these 48 values. The combined list has **at most 47 candidates**, in both parities. [epowell40’s pinned list](https://github.com/epowell40/open-math-agents/blob/170cc887b182be9b2ac09d78b74eb86873a58009/research/erdos1052-five-copy-proof/CountsThrough2000.md) · [Their Lean theorem](https://github.com/epowell40/open-math-agents/blob/170cc887b182be9b2ac09d78b74eb86873a58009/research/erdos1052-five-copy-proof/NightDoubleRange.lean).

| Range | Candidates |
| --- | --- |
| 1–1000 | 11, 13, 19, 764, 877, 914, 953, 983 |
| 1001–1250 | 1063, 1094, 1097, 1132, 1153, 1172, 1223, 1244 |
| 1251–1500 | 1301, 1306, 1324, 1354, 1366, 1423, 1459, 1466, 1483, 1489 |
| 1501–1750 | 1556, 1571, 1597, 1601, 1637, 1646, 1663, 1676, 1718, 1747 |
| 1751–2000 | 1756, 1759, 1777, 1795, 1811, 1823, 1858, 1871, 1894, 1901, 1951 |

The Nov 28 certificate for 1009 forces the chain 97202919846249546019032571 → 24300729961562386504758143 → 17982585001 → 467. Both the second and fourth primes have shifts divisible by 13. This forces 13²∣n and contradicts the lone-repeater condition. The same first prime divides 3ᵉ+1 for every odd multiple e of 1009. The earlier eight-element list on [801,1200] imposes the extra condition e≢2 modulo 4. In particular the combined all-parity list retains 914 and 1094. [Adapter source](From48To47.lean) · [Full local Lean dependency archive](1052-48-to-47-ternary-counts.zip).

The local kernel replay verifies the 1009 progression, the implication from membership in the precise published 48-element list to the displayed 47-element list, and the final list length. The 48-element premise uses epowell40’s pinned theorem. Their replay instructions and the reported standard-axiom output are in their package. Comparing all 265 new forbidden odd-multiple bases against the eight active exponents 877,953,983,1063,1097,1132,1153,1172 gives no hits. Of our 67 earlier base certificates, 66 appear among their 265 bases. Their NightCurveCounts.lean gives independent large-prime proofs for the 811 and 827 classes. [epowell40’s two proofs](https://github.com/epowell40/open-math-agents/blob/170cc887b182be9b2ac09d78b74eb86873a58009/research/erdos1052-five-copy-proof/NightCurveCounts.lean) · [Earlier five-to-three handback](FiveToThree.md).
