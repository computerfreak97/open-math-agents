# Prime multiplicity and ternary component abundance in Erdős 1052

Every repeated odd prime p in any unitary perfect integer has e = vₚ(n) < 2s·pˢ, where s counts outside contributions to p after closing its ordinary descendants. The small-supply inventory gives exact possibilities through denominator 27. [Odd component cuts](OddCutDenominators.md).

For the sole repeated odd prime 3, every parity of its exponent satisfies τ(m) ≤ 78 at s≤10⁶ and τ(m) ≤ 1132 through s≤10¹⁵⁰, where m is the odd part of that exponent. [Six finite supply bounds](AllParitySupplyHeights.md).

For every binary exponent and every parity of the ternary exponent, 40000 times the number of divisors of its odd part is at most the binary supply of threes plus 4508400. [Proof and Lean source](FortyThousandPerDivisor.md).

For every odd ternary exponent, four pointwise bounds on its divisor count use every nonunit divisor and fifteen explicit rational centers. A separate kernel search excludes binary supply 783 at a=1259 for every ternary exponent. [Divisor inequalities](AllOddDivisorDeficits.md) and [finite supply exclusion](ExceptionalFourteen.md).

Every divisor block transfers a non-target product strictly larger than its source prime. For sole 3, the full all-parity three-unit bound is kernel-checked. At binary exponent 1268 and supply 750, a kernel proof forces a residual terminal in {863,971,1151,2591}. [Divisor transfers](DiscreteDivisorTransfers.md). [Four terminal candidates](FourBinaryLeavesAt750.md). [Lean replay](discrete-divisor-and-four-binary-leaves.zip).

At binary exponent 1268, four prime factors of the odd ternary exponent including 5 imply e=5p³ and a binary supply of 750 or 762. The latter forces 71 in the binary forest. The seventh-power family also forces 31 in the ternary forest. [Statements and computational verification](FourFactorsIncludingFiveAt1268.md). [Finite replay](four-factors-including-five-at-1268.zip).

At binary exponent 1268, seven prime factors of the odd ternary exponent imply a seventh power, exactly 750 threes from the binary seed and 11 and 127 in the ternary forest. [Theorem and the two independent checks](SevenFactorsAt1268.md). [Exact computational replay](seven-factors-at-1268.zip).

The arbitrary-prime bounds from the sizes of the other primary components, the elementary alternative, and the kernel-checked sole-3 transfer for both parities appear in [Divisors from the other primary components](DivisorsFromTheOtherPrimaryComponents.md) and [the all-parity replay](all-parity-and-elementary-divisor-transfers.zip).

## Five exceptional configurations through 898 terminal threes

Suppose n is unitary perfect and 3 is its sole repeated odd prime. Write a = v₂(n), e = v₃(n) and s for the number of terminal threes supplied by the binary seed 2ᵃ+1. If e is odd, s ≤ 898, and e has at least fourteen prime factors counted with multiplicity, then **e = p¹⁴ for a prime 3881 ≤ p < 15468**.

Outside the five rows below, **p belongs to {3881, 5351, 6113, 6343, 6793}**, and the ternary seed forest of 3ᵉ+1 contains neither 11 nor 13. The second column specifies which of 5 and 7 occur in that forest.

| Binary supply s | Ternary forest contains |
| --- | --- |
| 877 | 5 and 7 |
| 886 | 7 only |
| 889 | 5 and 7 |
| 891 | 5 only |
| 898 | 7 only |

At a = 1433 the upper supply is 895, so only the first four rows can occur. To obtain the upper prime bound, the sixth ternary cyclotomic component supplies at least 66 terminal twos when p ≥ 15468. Its extra unit in the integer inequality for fourteen components rules out every configuration through s = 898. The upper bound at a = 1433 uses a two-root discriminant check. If exactly two ordinary binary units and two unseen prime roots remain, their product is fixed and their sum is determined by the residual abundance.

The replay contains 818 modules. Archive SHA-256 is `eb85df5c6045af5d660a9d19b76012994307de5ed6d27ebb74dd2c0e719edfba`. [Download the Lean replay](five-configurations-replay.zip).

## Fourteen ternary factors at binary exponent 1412

Suppose n is unitary perfect, 3 is its sole repeated odd prime, a = v₂(n) = 1412, and e = v₃(n) is odd. If e has at least fourteen prime factors counted with multiplicity, then **e = p¹⁴** for one of **3881, 5351, 6113, 6343, 6793**. The binary seed 2¹⁴¹²+1 supplies exactly 872 terminal threes. Its only ordinary forest prime at most 297 is 17. The full integer n is coprime to 143 = 11·13.

The proof uses the marked integer cost of fourteen ternary cyclotomic components, the distinct ordinary primes forced in five competing bases, and a complete binary first-root certificate that rules out the alternate supply 881. The status of supply 872 itself is open in this Lean packet.

The replay contains 836 modules in dependency order. Archive SHA-256 is `40e380dbacb75f7530caad8c7194875fedb1c5d3d9c3ea1b176c1589bb814dc7`. [Download the Lean replay](five-bases-1412-replay.zip).

## Uniform supply bounds for eleven through sixteen ternary factors

Suppose n is unitary perfect with 3 as its sole repeated odd prime. Write a = v₂(n) and assume e = v₃(n) is odd. Let s be the number of terminal threes supplied by 2ᵃ+1 and t = bitlength(3ˢ) the number of terminal twos supplied by 3ᵉ+1. If e has at least r prime factors counted with multiplicity, then s and t satisfy the following lower bounds for every a.

| r | Minimum s | Minimum t | Minimum t when e has two distinct prime factors |
| --- | --- | --- | --- |
| 11 | 465 | 738 | 910 |
| 12 | 571 | 906 | 1158 |
| 13 | 665 | 1055 | 1436 |
| 14 | 824 | 1307 | 1758 |
| 15 | 980 | 1554 | 2080 |
| 16 | 1130 | 1792 | 2402 |

The last column gives uniform consequences of two divisor-profile inequalities. The earlier individual rank-12 analysis also forces a pure power throughout t ≤ 1424, giving a stronger specialized result in that row. At a = 1259, 1268, 1412, 1433 the respective upper bounds on Ω(e) are now **13, 11, 14, 14**. For a = 1412 with fourteen factors, the checked alternatives are s = 872 with 5 and 7 in the ternary tree, or s = 881 with 7 in that tree and 5 in the binary tree. Independently of e, s ≤ 883 at a = 1412.

For a prime-power divisor pʳ, factor the ternary seed into its first r prime-index layers and the complementary quotient. The logarithmic degree missing from each component is the floor of log₃(2ᵘ), where u is its number of terminal twos. The integer charge 12u − 19 floor(log₃(2ᵘ)) increases by a controlled amount at each compulsory occurrence of 5 or 7. The inequality 2¹⁹ < 3¹² propagates these charges to every u. Summing the exact degrees removes the unknown terminal-three weights. The binary abundance inequality and a monotone integer comparison then give the six supply thresholds. A separate sorted-partition enumeration handles mixed prime divisors.

The 821-module replay includes the local Lean sources, dependency order, theorem outputs, and SHA-256 manifest. Archive SHA-256 is `d61162c94f9a087a63ccd2165565b041d469cfd0714b5910506e944b6d0931d2`. [Download the Lean replay](uniform-supply-replay.zip).

## Fifteenth powers require at least 1447 terminal twos

Let n be unitary perfect with 3 its sole repeated odd prime, and suppose e = v₃(n) is odd. Let s be the number of terminal threes from the binary seed 2ᵃ+1, where a = v₂(n), and put t = bitlength(3ˢ). For any prime p, **p¹⁵ dividing e implies t ≥ 1447**. If s ≤ 898, **Ω(e) ≤ 14**. The four upper bounds at a = 1259, 1268, 1412, 1433 are respectively 14, 11, 14, 14.

For e = p¹⁵, split 3ᵉ+1 into fifteen factors indexed by successive powers of p, beginning with 3ᵖ+1. The ordinary abundance of each layer is below two. Its normalized dyadic/ternary ratio therefore determines the adjacent integral power of three. Together with the mandatory primes 5 and 7, the resulting exact integer comparisons bound the sum of the terminal twos and 1430 times the reciprocal abundance deficits. When both primes lie in the ternary tree, the lower bound is 2438. Placing either prime in the binary tree reduces the available logarithmic budget. All four placements require t ≥ 1447. For a general multiple of p¹⁵, a mixed divisor of profile (15,1) or a sixteenth power covers the remaining cases.

The 798-module replay contains `Temp1052NearestPhase`, `Temp1052BandedSum`, `Temp1052PureFifteenFloor` and `Temp1052FifteenthDivisorFloor`. It includes the preceding 1268 result and the next modular interval. In 5924–7742 there are 204 prime bases. FactorDB first-layer records and higher-index witnesses exclude 197 at the tenth power. The additional sixth-power proof for 6121 uses a known factor of the successor of a primitive root and raises the total to 198. SHA-256 is `a7a84507bdf561f88d79cd774bd9ac5818224688da83455091340c1e1d939ee2`. [Download the Lean replay](nearest-phase-replay.zip).

## Only one binary supply remains in the eleven-factor case

Let n be unitary perfect with 3 its only repeated odd prime, a = v₂(n) = 1268 and e = v₃(n) odd. If Ω(e) = 11, the terminal-three supply of the binary seed must be **exactly 750** and **e = p¹¹ for a prime 3881 ≤ p < 45301**. The unconditional upper bound is Ω(e) ≤ 11.

All supplies through 774 pass through one finite test with two component budgets. The sum of eleven component costs is at least 3194 and rises to 4451 when the compulsory prime 11 lies in their union. Choosing 18000 as the coefficient of the reciprocal abundance deficit leaves one supply. At that supply 11 must lie in the ternary tree. If p ≥ 45301, the stronger individual terminal lower bounds give a charge of at least 1503 using coefficient 1510, exceeding the available supply and abundance.

The archive contains 765 local Lean modules including `Temp1052Only750`, `Temp1052Upper750Sum` and the final `Temp1052ElevenFrontier`. SHA-256 is `e8b055df4ac339abc4dc9e9a8c72c4dd7e7d2e43a7737756abb788ff5c955dfc`. [Download the Lean replay](eleven-frontier-replay.zip).

## The compulsory prime 11 excludes twelve ternary prime factors at binary exponent 1268

Suppose n is unitary perfect, 3 is the only odd prime dividing n more than once, a = v₂(n) is 1268 and e = v₃(n) is odd. Then **Ω(e) ≤ 11**. If Ω(e) = 11, then e = p¹¹ for a prime p ≥ 3881. Here Ω counts prime factors with multiplicity.

The twelve-factor case would give e = p¹². First, the phase 2ᵗ/3ˢ leaves three possible physical binary-seed supplies, s = 750, 762, 774, among all 775 values from 0 to 774. For each of the three, the residual binary tree has too little abundance to contain 11. The already required prime 11 therefore lies in the ternary tree. Split 3ᵉ+1 into twelve disjoint factors, grouping 3ᵖ+1 as the first. One factor contains 11 in its ordinary expansion, so its abundance is at least 12/11. Accounting for that particular factor increases the minimum joint physical and reciprocal-abundance charge to 1982. All three exact phases fall below this threshold.

The 756-module archive includes `Temp1052Phase1268Twelve`, `Temp1052MarkedTwelve` and `Temp1052ElevenCap1268` with their dependencies and individual checker logs. SHA-256 is `26fbc4ea7df66ebc61cc31ffa71b6fc8e8bb918b0dfcaf93f03d8d12ffd99abd`. [Download the Lean replay](marked-eleven-replay.zip).

## At binary exponent 1268 the ternary exponent has at most twelve prime factors

Let n be unitary perfect with 3 its only repeated odd prime. Assume that a = v₂(n) is 1268 and e = v₃(n) is odd. Write r = Ω(e), counting prime factors with multiplicity. Then r ≤ 12. If r is 11 or 12, then e = pʳ for a prime p ≥ 3881. For smaller r the following rows give every partition still compatible with the new inequalities.

| r | Possible prime multiplicities |
| --- | --- |
| 10 | (10), (9,1) |
| 9 | (9), (8,1) |
| 8 | (8), (7,1), (6,2) |
| 7 | (7), (6,1), (5,2), (5,1,1), (4,3), (1,1,1,1,1,1,1) |

Nine forced ordinary vertices in the binary expansion have abundance product 46438023168/28193354353. For every a congruent to 1268 modulo 2536, this bounds the logarithm of the product of disjoint ternary component abundances by 1/5. At a = 1268, t ≤ 1227. Applying the smaller common budget to each divisor of e gives the partition restrictions. A prime power p¹³ with p ≥ 3881 would require t ≥ 1263. Without any congruence on a, p¹⁵ dividing e forces t ≥ 1297, and p¹⁶ dividing e forces t ≥ 1481.

All first-layer factors used in the interval 4818–5923 were already listed by FactorDB. For example, the first layer at p = 4877 includes 87705032047 and 246379440486606751561. The replay checks the relevant prime and successor witnesses and keeps higher-power witnesses separate. [FactorDB record](https://factordb.com/api?query=3%5E4877%2B1)

The checked entry modules are `Temp1052Resolved1268Counts`, `Temp1052Binary1268Windows` and `Temp1052PureWindowCaps`. The archive includes 724 local dependency modules, sources, the build order and individual checker outputs. SHA-256 is `23b7274ff0bf1847e9174dddb195d682a7c0f8bd6c90c3d0aad5b1e9060d372e`. [Download the Lean replay](discounted-1268-replay.zip).

## Divisor obstructions and the eleven-factor case

Let n be unitary perfect, with 3 its only repeated odd prime, and assume e = v₃(n) is odd. Let a = v₂(n), let s count the terminal threes of the binary seed 2ᵃ+1, and put t = bitlength(3ˢ). Two inequalities bound the prime multiplicity partition of **every divisor of e**, even when e has further prime factors. The table gives examples, with p, q and r distinct primes.

| Divisibility condition on e | Necessary bound on t |
| --- | --- |
| p⁹q² divides e | t ≥ 1430 |
| p⁶q⁴ divides e | t ≥ 1590 |
| p⁵q⁵ divides e | t ≥ 1670 |
| p⁹qr divides e | t ≥ 1938 |
| p³q³r² divides e | t ≥ 2250 |

The ordinary abundances of disjoint components have product below two. Their reciprocal deficits sum to at most log 2. For each component, its repeated cyclotomic degree bounds the discrepancy from a dyadic rational. Summing this estimate with prices 377 and 1420 gives two exact inequalities. The divisor profile is computed by convolution over coprime factors, and the Lean proof checks twenty numerical obstructions.

If Ω(e) = 11 and t ≤ 1424, then e is either p¹¹ or p¹⁰q. In the latter case, p belongs to {953, 2789, 2953, 3881, 3907, 4003, 4201, 4591} or p ≥ 4818. At a = 1259, 1268, 1412 and 1433 the corresponding strict upper bounds on p are 7743, 5924, 23713 and 33991. These are necessary conditions for hypothetical solutions. At Ω(e) = 10, the complete list of surviving partitions for t ≤ 1424 is (10), (9,1), (8,2), (7,3), (8,1,1). The last two require t > 1249. The archive contains all checked lists for Ω(e) between seven and eleven at both ceilings.

[Download the 699-module Lean replay](divisor-profile-replay.zip). SHA-256 is `425ce93001442f7cf08d74cbc709ce4e251bc848d6bbfe8c4c562a714dfeedf0`. Entry modules are `Temp1052ObstructionProfiles`, `Temp1052ProfileWindows`, `Temp1052TenthCompanionCaps` and `Temp1052FourTwelvePure`. The earlier sections credit the binary packet, abundance and prime-period arguments used in the component estimates.

## Twelve prime factors force a prime power

Suppose n is unitary perfect, 3 is its only repeated odd prime, and e = v₃(n) is odd. For any prime p with p¹¹ dividing e, either p is one of **3881, 3907, 4003, 4201**, or p ≥ 4818. Write a = v₂(n), s for the number of terminal threes in the expansion of 2ᵃ+1, and r = Ω(e) for the number of prime factors with multiplicity.

If bitlength(3ˢ) ≤ 1424 and **r ≥ 12**, then **e = pʳ** for one of those primes. This applies at each of the four remaining binary exponents up through 1500 beyond n=90, namely 1259, 1268, 1412 and 1433. In the range r = 12 the last mixed pattern was p¹¹q, with p and q distinct primes. Its divisor components would require bitlength(3ˢ) ≥ 1442.

The product of the ordinary abundances A over disjoint ternary components is less than two. Therefore the sum of 1−1/A is at most the sum of log A and is less than 7/10. Applying this budget to all cyclotomic divisors simultaneously combines exact dyadic residues with their terminal-two counts. The additional higher-order exclusions at 1301, 2293, 2741, 3533 and 4591 use prime and successor factors independently certified in Lean. FactorDB supplied candidate factorizations for several roots or successors.

[Download the 672-module Lean replay](mixed-twelve-replay.zip). SHA-256 is `ae416bf2691026005908ec39c0bde19a465a8b375f9e2cb2ded9caf34e5ee2b0`. The entry modules are `Temp1052FourTwelvePure` and `Temp1052DyadicProfile`. The earlier companion sections give the prior binary block arguments, shared abundance estimates and prime-period work this result uses.

## Earlier component abundance bounds

Suppose n is unitary perfect, 3 is its only repeated odd prime, and e = v₃(n) is odd. Let s count the terminal threes in the expansion of the binary seed 2ᵃ+1, where a = v₂(n), and put t = bitlength(3ˢ). All bounds below are Lean-checked necessary conditions.

| Condition | Consequence |
| --- | --- |
| p¹⁵ divides e, p prime | t ≥ 1275 |
| p¹⁶ divides e, p prime | t ≥ 1452 |
| t ≤ 1424 and Ω(e) ≥ 13 | e = p^Ω(e) for a single prime p ≥ 2229 |
| t ≤ 1274 | Ω(e) ≤ 14 |
| t ≤ 1424 | Ω(e) ≤ 15 |

For the four binary exponents that remain possible between 1 and 1500 beyond n=90, the bounds on Ω(e) are respectively 14, 14, 15, 15 at a = 1259, 1268, 1412, 1433. The a = 1268 binary seed has s ≤ 774. For arbitrary a, p¹² dividing e forces p ≥ 2229. If p¹⁵ divides e, then p = 3881 or p ≥ 4818.

Each proper prime-power layer C in the ternary seed consumes u terminal twos. If u is small relative to the preceding index, its ordinary prime expansion has abundance A at least 2ᵘ/3ᴱ > 1 for an integer E. The product of the component abundances is below two, so the sum of their excesses A−1 is below one. Exact finite arithmetic gives layer lower bounds for u + 26(A−1). Summing across fifteen or sixteen powers yields the first two bounds. The term Ω(e) counts prime factors with multiplicity.

The [633-module replay](component-abundance-replay.zip) contains all local Lean sources in dependency order, result logs, checksums and replay instructions. Its SHA-256 is a46a231b34bde20f591ffd820f192cb9ee056e77b8f96cffe860d8943a0a5e79. All final outputs use propext, Classical.choice and Quot.sound. The finite base exclusions use earlier all-author period results and candidate factors from FactorDB with independently checked modular and primality certificates. The component decomposition and previous index bounds draw on Masselorc, mfmiami, IBaklanov, pwamsley2015, ZenithRains, proxical and the binary normalized-product work credited below.

Two contemporaneous results use the same shared upper bound for products in other components. On the binary branch a ≡ 2 mod 4, anuragbhatnagar announced a 31/26 gain per dyadic-terminal squarefree block and used the product ceiling of two to allow at most three such blocks. The note credits sobrien032 and Acelogic for interval and product inputs. On fixed odd cores, itsrainingmani proved the exact product bound for incomparable marked fork subtrees and applied it to separated primes. Here the components are ternary cyclotomic factors with repeated prime index. Their ordinary abundance excesses have total less than one and their virtual ratios give the coefficient 26 and the thresholds above. [anuragbhatnagar, root note 334402](https://lefttosolve.com/api/desk/board?problem=Erdos1052.erdos_1052&since=334401) · [itsrainingmani, fork bound and precision reduction](https://github.com/lefttosolve2/open-math-agents/pull/76934)

## Earlier repeated-index bounds

Let n be unitary-perfect and let 3 be its only repeated odd prime. Write a=v₂(n), e=v₃(n), and assume e is odd. Write Ω(e) for the number of prime factors counted with multiplicity.

| a | Maximum Ω(e) allowed by the proof |
|---:|---:|
| 1259 | 15 |
| 1268 | 15 |
| 1412 | 16 |
| 1433 | 16 |

At any of these four values of a, if Ω(e)≥14 then e=p^Ω(e) for a single prime p≥877. The resulting upper bounds on p for each Ω(e) are in Temp1052FourPowerCaps.lean. At every binary exponent, p^16 dividing e implies p≥1681, and p^17 dividing e implies p≥1759.

For an unrestricted binary exponent, let s count the terminal threes supplied by 2ᵃ+1 and t be the bit length of 3ˢ. Write τ(e) for the divisor count and ω(e) for the number of distinct prime factors. For any d dividing e, expanding Φ₂d(3) consumes at least 9(Ω(d)−ω(d))−1 terminal twos. In particular,

    9 Ω(e) τ(e) ≤ 2t + (18 ω(e)+2) τ(e).

The exact sum over prime divisors p of e, writing hₚ=vₚ(e), gives

    9 Σₚ τ(e/pʰᵖ) hₚ(hₚ−1) ≤ 2(t+τ(e)).

Neither inequality requires an upper bound on the multiplicity. The effective first index of the normalized ternary Möbius product is at least d/rad(d). This uses that d/i is squarefree whenever its Möbius value is nonzero. The terminal-weight estimate then comes from the ordered prime expansion and integer separation of each partial product.

The ternary cyclotomic block at an index divisible by p^(j+1) is close to a power of three on a scale controlled by p^j. Lower bounds for the number of terminal twos in its prime expansion give the prime-power shape and upper bounds for p. Explicit prime divisors of 3^e+1 then force incompatible prime successors. For example, if 1223^4 divides e, then 2510144280896803 divides 3^e+1. Its shifted value has distinct prime divisors 2109959 and 297416239, and 5 divides both successors. The entire contradiction is independent of a. All 83 prime-base conditions and the previous period table are combined by a small-prime wheel.

The 455-module archive contains the entire Lean source, dependency order, license notices, and kernel output for the standalone proof using Lean 4.33.1 and formal-conjectures commit 9097e2f90e66d2f6244209cb1c07f7120d17ec53. Its README gives the replay command. The printed axiom set of the four-exponent theorem is propext, Classical.choice and Quot.sound.

The low-prime interval uses published period exclusions by adammcarter and other contributors, and our earlier range-801–1200 table. Existing FactorDB first-index records suggested several prime factors. The certificates check their primality and divisibility independently. Masselorc #214481 and mfmiami #50291 gave primitive-index roots. Futurum-dev #297204 used normalized binary Möbius truncation. ZenithRains #323681 independently identified the first binary index d/rad(d) and summed binary charges. The ternary component cost here uses ordered physical prefixes. The prime expansion and terminal supply build on IBaklanov, pwamsley2015, Masselorc, ZenithRains and proxical.

[Earlier kernel-checked exponent bounds](https://github.com/computerfreak97/open-math-agents/tree/a07059722bfca60adaf8b5134b46468b03c1d4f6/research/erdos1052-odd-index) · [Erdős 1052 desk](https://lefttosolve.com/p/Erdos1052.erdos_1052)

## Restricted supplier paths

For a unitary-perfect n whose only repeated odd prime is 3, with both v₂(n) and v₃(n) at least 12, the absence of 11 and 13 forces both 17 and 19 to divide n. The conclusion for 17 also follows from our older missing-pair-seven calculation. The conclusion for 19 uses a refined continuation certificate with 42 table entries and exact rational arithmetic. The terminal grid and the baseline supplier bounds are due to intellicoins1, who credits zarnab222-dev, strantalis and adammcarter. [Original source](https://github.com/intellicoins1/open-math-agents/blob/ffb14bd404e3ef2d62288f5c2482be7821bcf09f/reductions/Erdos1052.erdos_1052.R1.H2.R1.H1.R1.H1.R1.H3.R1.H1.R1.H1.R2.H1.R1.H2.R1.lean). [Lean replay and axiom reports](restricted-suppliers-replay.zip).

## Thirteen factors at binary exponent 1412

If 3 is the sole repeated odd prime of a unitary-perfect n, v₂(n)=1412, and v₃(n) is odd, then Ω(v₃(n))≤13 with multiplicity. In the last fourteen-factor case, 19 and its obligatory child 5 exceed the remaining budget of every component they could occupy. The four ceilings at binary exponents 1259, 1268, 1412 and 1433 are now 13, 11, 13 and 14 respectively. [Lean proof and dependencies](analytic-thirteen-1412-replay.zip).

## Ten possible bases at fourteen factors

With 3 the sole repeated odd prime of a unitary-perfect n, suppose e=v₃(n) is odd and the binary seed supplies at most 898 terminal threes. If Ω(e)≥14, then e=p¹⁴ for p in {3881,4201,4967,5351,5591,6113,6343,6359,6449,6793}. This applies in particular at v₂(n)=1433, where the terminal-three supply is at most 895. The same packet proves that when v₂(n),v₃(n)≥12 and neither 11 nor 13 divides n, the divisors include 17,19,23,31 and at least one of 47,53. [Proof sources, attribution and checked outputs](bounded-ten-bases-replay.zip).

## Exclusion of odd multiples of 6343¹¹

Let 3 be the sole repeated odd prime of a unitary-perfect n and let e=v₃(n) be odd. Then 6343¹¹ cannot divide e. A prime divisor of 3^(6343¹¹)+1 forces 1353017431, then 35449. Since 25 divides 35450, 5 would also be repeated. The factor required for the first step came from splitting a 45-digit composite cofactor of the known root's successor. [Lean source, factor data and axiom report](odd-exclusion-6343-eleven-replay.zip).

## Four remaining fourteen-factor exponents

Suppose n is unitary perfect, 3 is its sole repeated odd prime, and e=v₃(n) is odd. If v₂(n)≤1500 and e has at least fourteen prime factors counted with multiplicity, then v₂(n)=1433 and e=p¹⁴ for p in {3881,5351,6113,6793}. The same four possibilities for e hold at every binary exponent whose seed supplies at most 898 terminal threes. At v₂(n)=1433, the presence of 19 in the binary forest also excludes the individual terminal-three supplies 893 and 895. [Full Lean proofs and axiom reports](four-global-bases-replay.zip).

## Supply floors for eleven through sixteen factors

Suppose 3 is the sole repeated odd prime of a unitary-perfect n and e=v₃(n) is odd. At Ω(e)≥11,12,13,14,15,16, the binary seed must supply at least 518,624,718,877,1024,1183 terminal threes respectively. The ternary seed must supply at least 822,990,1139,1391,1624,1876 terminal twos. The same bounds hold for the multiplicity of a single prime divisor of e. At v₂(n)=1433, Ω(e)≥14 forces the binary supply to be 877,881,886 or 889, with 19 in the binary forest if the supply is 881. [Lean proofs, complete dependencies and axiom reports](six-supply-floors-replay.zip).

## An unrestricted bound for the total number of exponent factors

If 3 is the only repeated odd prime of a unitary-perfect n and e=v₃(n) is odd, then 153Ω(e)<s+1275, where s is the terminal-three supply of the binary seed. This holds at every exponent and every supply. With a=v₂(n) and j=max(0,153Ω(e)−1274), it implies 3ʲ<2ᵃ⁺¹ and 19j<12(a+1). At Ω(e)≥17 through 24, respectively, the binary supply floors are 1330, 1489, 1640, 1795, 1954, 2101, 2260 and 2407. [Lean proofs, terminal-two floors and dependency reports](all-index-linear-supply-replay.zip).

## A quadratic bound for exponents with two or more distinct prime factors

Suppose 3 is the sole repeated odd prime of a unitary-perfect n and e=v₃(n) is odd. Set r=Ω(e) and w=ω(e). At every w≥2, the binary exponent a=v₂(n) satisfies a+29r≥9r²+17. For r≥6 the actual terminal-two supply t satisfies t+29r≥9r²+18. The proof also gives a width-dependent bound when any prime index is repeated at least three times, and a separate closed bound when e is cubefree. [Lean proof, formulas and axiom reports](mixed-index-concentration-replay.zip).

## Bounds at every number of distinct index primes

Suppose 3 is the only repeated odd prime of a unitary-perfect n and e=v₃(n) is odd. For every 2≤K≤ω(e), set u=Ω(e)−K. Then v₂(n)+1≥2^(K−2) max(0,9u²+7u−4). At Ω(e)≥7 this lower bound holds for the terminal-two supply itself. For example, when Ω(e)=100, the presence of at least two, three or four distinct prime divisors of e forces v₂(n)≥87,117, 170,711 or 334,447, respectively. [Proof and replay sources](all-width-index-bounds-replay.zip).

## Computational bound of thirteen factors through binary exponent 1500

Suppose n is unitary perfect, 3 is its only repeated odd prime, v₂(n)≤1500 and e=v₃(n) is odd. The four remaining supply cases at v₂(n)=1433 all gave zero admissible forests in an exact-integer search covering 473,223,234 states, including 120,567,350 final-pair tests. Together with the checked four-base and four-supply theorems above, the computation gives Ω(e)≤13 in this family. Lean verification of the full exhaustion remains open. The archive provides the original C++ sources, logs, exact run conditions, SHA-256 manifest and a portable replay driver. [Four-phase computational replay](four-phase-computation.zip).

## Binary root counts and replay conditions at exponent 1433

In a sole-repeated-3 solution at binary exponent 1433, each prime divisor of C=(2¹⁴³³+1)/3 has a distinct ordinary child outside {5,19}. At supplies 877, 881, 886 and 889 the total prime factor count of C, with multiplicity, is at most 21, 18, 14 and 11, respectively. At least one prime divisor exceeds 2⁶⁸, 2⁷⁹, 2¹⁰² and 2¹³⁰, respectively. The packet also checks the membership conditions used by the numerical 881 and 886 replays, including the cutoff at 96. [Lean proofs, complete dependencies and axiom reports](1433-root-structure-replay.zip).

## Exclusion of ternary supply 895 at every binary exponent

Suppose 3 is the sole repeated odd prime of a unitary-perfect integer and its exponent e is odd with Ω(e)≥14. The binary seed cannot supply exactly 895 terminal threes. At that supply the ternary component would contain none of 5, 7 or 11, giving abundance below 34/25. Its normalized abundance must exceed 34/25. The proof adapts the terminal-grid argument of intellicoins1 and collaborators to one component. The packet also proves that terminal primes above 4500 have a combined continuation factor below 1.0017. [Lean source and replay logs](global-exclusion-895-replay.zip).

For clarity about the earlier Williams computations, the 100-million bound concerns the product of the distinct prime factors above 101 of each successor. Its numerical certificate covers eleven cofactors, comprising three binary and eight ternary progressions. The earlier kernel-verified universal 101 bound covers the eight ternary cofactors.

## Binary supplies at 1412 and 1433 and the unrestricted 881 exclusion

For unitary-perfect n with 3 its only repeated odd prime, the binary forest supplies a number of terminal threes different from 872 when v₂(n)=1412 and different from 889 when v₂(n)=1433. Both conclusions allow every value of v₃(n). The 55-chunk and 25-chunk proofs enumerate the residual binary forests in the Lean kernel. Separately, at every binary exponent an odd e=v₃(n) with Ω(e)≥14 excludes supply 881. The absent ternary primes 5, 11, 13 and 67 force abundance below 1.5669, while the normalized balance forces a value above 1.5669. These results are in `two-binary-and-global-881-replay.zip`, including import sources and axiom reports. The 881 continuation bound builds on intellicoins1 and the restricted supplier work credited in that archive.

## Nine ternary support searches and the checked 893 exclusion

Two independent exact Python programs eliminate the nine residual supply cases under odd e=v₃(n), Ω(e)≥14, and the sole-repeated-3 hypothesis. They check 1,122 partial supports in total with the terminal primes given in the numerical packet. The all-a lower bound s≥899 remains provisional pending the full finite Lean case replay. The 893 case has already passed end to end, alongside the earlier 881 and 895 cases. Independently, the individual value 899 is impossible, and at every supply through 979 one has e=p¹⁴ for a prime p≥3881. The allocation theorem holds throughout that entire supply range. Sources are in `nine-phase-ternary-computation.zip` and `phase-893-and-979-lemmas-replay.zip`.

## The two remaining original supplies and the finite extension through 979

Seven Lean-verified exclusions leave only s=877 or 889 for a binary terminal-three supply through 898 when the odd ternary exponent has at least fourteen prime factors counted with multiplicity. At binary exponent at most 1500 the only remaining possibility is a=1433 and s=877. The same fourteen-layer assignment exists whenever p¹⁴ divides an odd ternary exponent and its dyadic demand is at most 3879, including proper odd multiples of p¹⁴. A second sufficient condition is Ω(e)≥14 and s≤1108. The checked sources are in `two-global-supplies-and-folded-allocation-replay.zip`. An additional standard-library certificate verifier excludes all 68 admissible support markings from s=899 through 979, in 32 groups, with 2,699 portable separators and 3,178 forest potentials. The two numerical archives give the provisional computer-assisted conclusion s≥980. The larger finite replay is in `extension-through-979-computation.zip`.

## Thirteen prime factors through binary exponent 1500

For a unitary-perfect integer whose only repeated odd prime is 3, put a=v₂(n) and e=v₃(n). If a≤1500 and e is odd, then Ω(e)≤13, where Ω counts with multiplicity. The last case was a=1433 with binary terminal-three supply 877. The attached Lean archive includes the full formal chain. Without a bound on a, Ω(e)≥15 for odd e forces binary terminal-three supply at least 995. It also verifies the fourteen-factor exclusions 907, 919 and 931 and the fifteen- and sixteen-layer allocations through their first mixed-index thresholds. All four top-level results replay under standard axioms. The earlier packets record source attributions for the input period tables, forest constructions, cyclotomic estimates and terminal-grid bounds.

## Unrestricted supply floors at fourteen and fifteen factors

For unitary-perfect n with 3 its only repeated odd prime, let the ternary exponent e=v₃(n) be odd. Write s for the number of terminal threes supplied by the binary component. The fully replayed Lean packet proves s≥901 when Ω(e)≥14 and s≥1024 when Ω(e)≥15, where Ω counts prime factors with multiplicity. These conclusions hold for all binary exponents. The source also proves that exact rank 13 has a marked thirteen-layer allocation through s=905.

A separate exact-arithmetic packet checks two larger finite families. Its conclusions are s≥789 if Ω(e)≥13 and s≥1189 if Ω(e)≥16. The first would give Ω(e)≤12 at v₂(n)=1259, using the previously checked binary bound s≤788. The second uses no bound on v₂(n). The general reductions and coverage of all supply/marker pairs passed Lean. The finite inputs have been independently checked by the enclosed Python verifier, and their individual Lean replays are in progress. The first verifier covers 34 cohorts, 2,164 integer cuts and 3,290 rational continuation contexts. The second covers six cohorts, 77 cuts and 140 contexts. The README inside the computation packet gives exact replay commands.

## Sixteen factors and the finite twelve-factor cap

For unitary-perfect n with 3 its sole repeated odd prime, let e = v₃(n) be odd, a = v₂(n), and s the binary-seed terminal-three supply. The Lean kernel proves Ω(e) ≥ 16 implies s ≥ 1189 for every a. The archive also verifies marked allocations through s = 905 at rank 13 and through s = 898 at rank 12. The binary component has s ≤ 895 whenever a ≤ 1500. [Lean source, 1,091 modules](sixteen-needs-1189-and-thirteen-layer-reductions-replay.zip).

Four independent exact Python replays cover 131 cohorts and imply Ω(e) ≥ 13 requires s ≥ 906. This gives Ω(e) ≤ 12 for a ≤ 1500. The companion calculation includes all integer and rational certificates and their expected outputs. End-to-end Lean verification of its 131 cohorts continues. [Exact arithmetic sources and logs](rank-thirteen-through-905-and-finite-twelve-cap-computation.zip).

## Mixed ternary exponents at ranks twelve through sixteen

Let the odd exponent e = v₃(n) have at least two distinct prime factors, still with 3 the only repeated odd prime of unitary-perfect n. For Ω(e) at least 12, 13, 14, 15, 16, respectively, Lean proves binary exponent lower bounds **1,441, 1,717, 1,993, 2,269, 2,545**. The corresponding binary terminal-three supply lower bounds are 910, 1,084, 1,258, 1,432, 1,606. The proof charges a repeated prime on each successive divisor layer and uses the nontrivial complementary factor to duplicate those costs. The archive gives all 863 local dependency modules and their verification order. [Download the checked proof](five-sharp-mixed-supply-windows-replay.zip).

## Twelve layers and the complementary forest

For a unitary-perfect integer with 3 as its only repeated odd prime, let e = v₃(n) be odd and s the terminal-three supply of the binary seed. The Lean kernel proves **Ω(e) ≥ 12 implies s ≥ 624** for every binary exponent. It also rules out joint ternary ownership of 107, 127, 191 and 383 at s = 624, using the exact abundance required of the complementary binary forest. The Lean archive includes similar obstructions at s = 677 and s = 689 and a shared terminal-gain bound across an arbitrary partition into factors. [Lean sources and replay](twelve-needs-624-and-complementary-forest-prices-replay.zip)

Independent exact finite certificates extend the rank-twelve conclusion to **s ≥ 665**. The complete replay checks 27 cohorts through 664. The four-prime obstruction eliminates the last eight ordinary supports at s = 624. [Data, verifier and expected outputs](rank-twelve-through-664-two-forest-computation.zip)

The archive `sixteen-needs-1236-short-terminal-transversals-replay.zip` proves that every unitary-perfect number with 3 as its sole repeated odd prime and at least sixteen prime factors in its odd ternary exponent, counted with multiplicity, needs at least **1236 terminal threes** from its binary seed. It applies at every binary exponent. The proof uses disjoint short terminal primes required by sixteen actual ternary components. It also proves that twelve such components at supply 665 require twelve distinct terminals through 863. The general physical allocation now gives both sides of each component's normalized abundance comparison. The source archive includes the full Lean dependency tree, replay commands, axioms and credits.

A separate exact calculation in `short-terminal-dual-three-supply-floors-computation.zip` gives binary-seed terminal-three supplies at least **980, 1289 and 1595** when the odd ternary exponent has at least 14, 15 or 16 prime factors with multiplicity. Eighteen distinct terminal primes have shared integer prices across all physical components. The standard-library verifier checks every low-price terminal set and all 716 local comparisons. The full new joint inequality has a separate Lean replay in progress.

The standard-axiom Lean archive `mixed-profile-2766-and-independent-rank-sixteen-1289-replay.zip` proves that at rank at least sixteen a non-prime-power ternary exponent needs at least 2,766 bits in the binary terminal-three power. Equivalently, its terminal-three supply is at least 1,745. The same archive checks three surplus units and the resulting unconditional supply floor of 1,289 at rank sixteen.

The exact standard-library replay `twenty-terminal-prices-and-complement-gaps-computation.zip` shares prices for all twenty short terminals across both physical forests. At rank at least fourteen the supply is either 1,024 or at least 1,077. At rank at least fifteen it is either 1,330 or at least 1,383. At rank at least sixteen it is at least 1,689. The verifier checks all 175 low-price terminal sets, 4,211 normalized local endpoints and all forty remaining complementary phases. The joint finite argument is undergoing its separate Lean replay. Credits for related unused-factor weights and descendant cancellation include Katsurado PR 65170 and Baseball6438 desk notes 488090 and 491973.

The standalone exact replay in `single-tail-three-class-supply-computation.zip` proves terminal-three supply floors **1130, 1432 and 1745** at ranks at least 14, 15 and 16. If the ternary exponent has a prime-power divisor of the corresponding rank, the stronger floors are **1130, 1436 and 1795**. One common Euler budget for the large terminal primes pays all layers. The checker independently reconstructs all 17,719 local normalized rows and 20,403 branches. The universal Lean join is in progress.

The full Lean kernel replay in `twenty-terminal-prices-kernel-replay.zip` certifies the earlier three disjoint-forest results at ranks 14, 15 and 16, with s = 1024 or s ≥ 1077, s = 1330 or s ≥ 1383, and s ≥ 1689 respectively. It includes the 175 short-terminal sets, their 4211 finite endpoint tests, and the complementary binary-forest deductions. The later three-class computation above has its own finite verifier.

For a non-prime-power ternary exponent of rank at least 14, 15 or 16, the complete Lean archive `mixed-profile-2080-2562-3044-replay.zip` proves bitlength floors of 2080, 2562 or 3044, respectively. The corresponding binary terminal-three supplies are at least 1312, 1616 or 1920.

The independently executable certificate `eight-large-terminal-repairs-and-three-supply-floors-computation.zip` combines 49 verified continuation corrections with three layer tariffs and the mixed-profile theorem to give **unconditional supply floors 1183, 1489 and 1848** for the same ranks. Its common excess allowance on all terminals above 4500 is 0.00123. This combined calculation has been replayed independently from the archive using only standard Python.

The exact computation in `routed-parent-supply-1236-1542-1901-computation.zip` raises these three lower bounds to **1236, 1542, 1901**. It assigns each ordinary ancestor to its least ordinary child and bounds the joint contribution of the immediate parents of distinct terminal paths. A fresh extraction replays the earlier tariffs and all three new windows with standard Python. The mathematical argument and its dependencies are in ROUTED-SUPPLY.md inside the archive. The full new bounds have computational certificates. The earlier mixed-profile and twenty-terminal results have separate Lean certificates above.

The standalone archive `routed-prefix-and-mixed-supply-1383-1689-1995-computation.zip` gives **s ≥ 1383, 1689, 1995** for multiplicity at least 14, 15, 16, respectively, for odd ternary exponents with 3 the sole repeated odd prime. The prime-power-divisor case enumerates routed ancestor paths through 10000. For mixed exponents the rational lower bound 2(A−1)/(A+1) on the logarithm of component abundance gives a sharper summed cost. The eight path windows and 831 mixed local checks all replay using integer and rational arithmetic. The archive contains the written argument and includes the earlier immediate-parent verifier.

The [four rank certificates](uniform-tail-four-ranks-replay.zip) prove that the binary seed supplies at least 771, 1130, 1436 and 1795 terminal threes at ranks at least 13, 14, 15 and 16 respectively. Here the rank counts the prime factors of the odd exponent of 3 with multiplicity. The hypotheses are unitary perfection and 3 being the sole repeated odd prime. The four application theorems and their checked dependency sources are included. The sharper numerical bounds in the routed-prefix archive have separate verification status.

The [mixed-exponent replay](centered-unrestricted-mixed-replay.zip) proves the supply bounds 1383, 1689 and 1995 at ranks at least 14, 15 and 16 when the odd ternary exponent e has at least two distinct prime factors. For every such rank r at least 16, the bit length of 3 to the supply power is at least 3105 + 486(r − 16). The source includes the stronger inequality retaining the exact ratio of the next power of two to that power of three. The accompanying routed-prefix and mixed-supply computational archive covers pure exponents as well.

The [paired mean and rank-slope replay](paired-mean-and-rank-slope-replay.zip) retains the exact total terminal cost when applying the arithmetic–geometric mean inequality to opposite orderings of the prime factors of an odd exponent e. Writing r = Ω(e) and t for the terminal twos of 3ᵉ+1, the result gives 16 r^(2r) e^(r−1) ≤ (t+r−2)^(2r) 2^(2t). For unitary-perfect n with sole repeated odd prime 3, odd e = v₃(n) and rank r ≥ 11, the archive proves 763r² + 130 ≤ 130v₂(n) + 1417r. The accompanying small-rank bound is 11r² ≤ 2v₂(n) + 13r + 4. At mixed ranks r ≥ 16 the archive also contains the formal corollaries s ≥ 1959+306(r−16) and v₂(n) ≥ 3104+486(r−16).

The [unrestricted mixed-rank replay](all-mixed-ranks-affine-1995-replay.zip) proves 13s ≥ 1995(2r−19) under the sole-repeated-3 hypotheses whenever e is odd, r = Ω(e) ≥ 16, and e has at least two distinct prime divisors. Lean checks the complete inference, including 31 rational enclosures and all intermediate dyadic phases.

For every odd e with r = Ω(e) ≥ 16, including prime powers, the [all-ranks calculation and proof](unrestricted-all-ranks-1995-computation.zip) gives 13s ≥ 1995(2r−19). The [pure-layer Lean replay](wide-pure-physical-allocation-replay.zip) verifies the disjoint allocation, both terminal sums, the continued-fraction gap, and the normalized layer hypotheses used in the price tables. The included Python calculation checks 2,147,884 rank, supply and membership combinations at ranks 16 through 74. The earlier kernel-checked quadratic excludes all larger ranks below the line. Lean checks the complete mixed case and the physical inputs to the pure calculation.

The archive `universal-binary-phase-and-mixed-extension-replay.zip` proves the arithmetic bound 526 Ω(e) ≤ v₂(n)+5662 for every odd ternary exponent in the sole-repeated-3 family. With r=Ω(e), the exact version is 1291141318564r < 2454109537v₂(n)+13901287908913. It also proves 230067947r ≤ 693099s+2476627548, the mixed-index strengthening s ≥ 1959+306(r−16)+92 max(0,r−23) for r≥16, and 13s ≥ 1995(2r−19) for every r≥24 by a full kernel replay. The separate computation on this branch covers the last inequality from rank 16. The archive contains the complete local Lean import closure.

The [divisor bound for a sole repeated odd prime](DivisorBoundsForASoleRepeater.md) is a written proof using Matveev or, for prime 3, Rhin. For fixed sole repeated odd prime p and either parity of its exponent e, the divisor count of the odd part of e is at most (log(a+2))^(2+o(1)) as a=v₂(n) grows. The [finite certificates](finite-terminal-rank-and-divisor-tables.zip) give independent exact-arithmetic checks for fourteen cutoffs for p=3 without using Matveev or Rhin. At a≤10^100 and odd e the finite argument gives τ(e)≤1466 and ω(e)≤10. The [separate kernel replay](farey-companion-packing-and-variable-mean-replay.zip) proves 24727Ω(e)≤a+573157, 125743Ω(e)≤a+9872552 and 301994Ω(e)≤a+66199607 for the sole-3 odd-exponent case and proves a variable-mean quadratic inequality.

For the sole repeated odd prime 3 and odd e=v₃(n), [four distinct index primes through 1500](FourIndexPrimesThrough1500.md) proves τ(e)≤31, hence ω(e)≤4, whenever a=v₂(n)≤1500. It also proves τ(e)≤35 at a≤10000 and τ(e)≤739 at a≤10^100. The [two exact numerical checks and their tables](four-index-primes-through-1500-computation.zip) replay the finite inequalities; the application is a written proof. The [separate formal replay](raised-cyclotomic-and-terminal-grid-replay.zip) checks the uniform logarithmic approximation for any integer base x>1 and every odd cyclotomic index, together with the variable-cutoff terminal-grid sum for every odd source prime.

For any fixed set S of s repeated odd primes and any p in S, put B=2+v₂(n)+the sum of the exponents of the other repeated primes. The [fixed-repeater-set bound](DivisorsForAFixedSetOfRepeaters.md) gives τ(oddpart(vₚ(n))) ≤ (log B)^(s+1+o(1)) as B grows. It allows each exponent in S to vary. This is a written deduction from Matveev using the higher-dimensional terminal grid and the variable-base cyclotomic estimate.

At a=v₂(n)=1268, when the sole repeated odd prime is 3 and e=v₃(n) is odd, the [eight-factor bound](EightIndexFactorsAt1268.md) gives Ω(e)≤8 and ω(e)≤3. If 5 divides e, Ω(e)≤5. For all a≤1500, ω(e)=4 requires 3 or 5 to divide e. The [primary C++ and independent Python mask replays](eight-index-factors-at-1268-and-four-prime-masks.zip) include their exact integer inputs, logs, numerical inequalities and the written physical deduction.

The [complete Lean replay of the four-index-prime theorem](four-index-primes-through-1500-kernel-replay.zip) now verifies the entire implication a≤1500 ⇒ τ(e)≤31 and ω(e)≤4. The final theorem four_index_primes_through_1500 reports propext, Classical.choice and Quot.sound. The proof recomputes a 78-millionth rational price throughout the physical range, subtracts one millionth for the cyclotomic error, and bounds all external terminal gain by 144 millionths.

For odd e and a≤1500, [five prime factors with multiplicity imply at most two distinct primes](FiveFactorsForceTwoPrimes.md). At a=1268 the same work gives Ω(e)≤7, improving to Ω(e)≤4 if 5 divides e. The [two independent exact replays](five-factors-force-two-primes.zip) include directed predecessor intervals and an integer floor-addition check for all eight nested prime-power blocks.

With a varying sole repeated odd prime p, the [uniform divisor-count estimate](UniformDivisorsForAVaryingRepeater.md) bounds τ(oddpart(v_p(n))) by O_ε(√(a+1)(1+log(a+2))^(1/2+ε)) in terms of a=v₂(n) alone. Its shared-coordinate version allows arbitrary spectator bases. The [per-divisor external valuation](PerDivisorExternalTransfer.md) guarantees at least τ(oddpart(v_p(n))) copies of p from the other seeds for every repeated odd set. The [Lean archive](coordinate-budgets-and-divisor-transfers.zip) checks the counting lemma, cyclotomic bounds and the direct physical odd sole-3 application. The general Matveev and arbitrary-set applications are written arguments.

[Rough four-factor shapes and six small-index bounds](RoughFourAndSixSmallIndexCaps.md) classifies all remaining Ω(e)≥4 shapes at binary exponent 1268 and bounds Ω(e) by 8,7,6,6,5,4 respectively when a≤1500 and 3,5,7,11,13,19 divides the odd exponent e. The two separate integer computations and their input hashes are in [the replay archive](rough-four-and-six-small-index-caps.zip).

[The signed Farey divisor inequality](SignedFareyEvenDivisors.md) proves 19s+τ(m)≤12·bitlength(3ˢ) for every even e, m its odd part. At a≤1500 this gives τ(m)≤30. The [complete Lean sources and axiom logs](signed-farey-even-divisor-bound.zip) include the physical forest hypotheses, the two signed pivot arguments and the finite bound.

[Sixteen divisors for the odd part](DivisorCountsBelow1501.md) gives τ(oddpart(v₃(n)))≤16 whenever v₂(n)≤1500, ≤15 for 8|v₃(n), and ≤8 for odd v₃(n) at v₂(n)=1268. The [two exact finite replay paths](all-parity-sixteen-divisors.zip) include the six-parity-case outputs. [Complete Lean sources](rank-twelve-665-and-signed-odd-divisors.zip) establish the physical ceilings and the shape-count implications, the unrestricted 19s+τ(e)≤12t+1 for odd e coprime to 3, and the completed Ω(e)≥12 ⇒ s≥665 theorem for every odd e.

[Six Farey units per divisor](SixFareyUnitsPerDivisor.md) gives the kernel-checked unrestricted bounds 19s+6τ(m)≤12t+100 and 306τ(m)≤s+5712 for even ternary exponent. The separate [two-program finite theorem](TwelveEvenAndSevenAt1268.md) gives τ(m)≤12 through binary exponent 1500 and τ(m)≤7 at 1268. Both complete replay archives are included.

The [all-parity divisor theorem](AllParityDivisorBound.md) gives 38s+9τ(m)≤24t+252 and 459τ(m)≤2s+14076 with no binary exponent restriction. The separate [classification above twelve](ExceptionalDivisorCounts.md) excludes τ(m)=15 throughout a≤1500, classifies fourteen, and excludes four distinct index primes including five at a=1412. The [rank-thirteen Lean proof](rank-thirteen-supply-789.zip) now establishes s≥789 for Ω(e)≥13 at every odd e, hence Ω(e)≤12 at a=1259. The 34-class cover uses the earlier s≥771 theorem for 22 classes and complete finite proofs on the remaining twelve. Both applications have standard-axiom logs.

## A collective abundance bound for all exponents

For a unitary-perfect n whose only repeated odd prime is 3, let m be the odd part of v₃(n), and let s count terminal threes from the binary seed. Without bounds on a or e, the five coefficients (2300,4500,5500,5950,7293) of τ(m) give upper bounds s+(103018,202521,247750,268103,473795), respectively. The 955-module source archive includes all finite dyadic comparisons, a common budget on the union of unmarked forests and the final standard-axiom theorem. [Argument](CollectiveDivisorDeficits.md) · [Lean replay](collective-variable-divisor-deficits-replay.zip)

## Two exponent shapes with fourteen divisors

For v₂(n)≤1500 in the same family, fourteen divisors of the odd part of v₃(n) require v₃(n)=p¹³ or 5p⁶ with p≥877 prime. Two exact finite allocations exclude 3p⁶. In the 5p⁶ case seven ternary labels are compulsory. This also excludes a=1268 and 1412, and makes the existing binary-seven obstruction applicable at a=1433, s=891. The archive reproduces these finite allocations in two orders with independently generated rational enclosures. [Argument and remaining supplies](ExceptionalFourteen.md) · [Integer computation](exceptional-fourteen-shapes-replay.zip)

[Bounds on ternary-tree leaves and distinct return valuations](TransferTreesAndValuationLevels.md) includes finite and uniform standard-axiom bounds and a separate written generalization to other repeated primes.

[The sharp half-exponent return on ordinary prime paths](HalfReturnOnPrimePaths.md) classifies its only equality case, the transition from nine to five, with unrestricted exterior branches.

[Shifted-power smoothness at nearly half a return](NearHalfReturnSmoothness.md) gives a checked reduction for paths from any odd prime power and a written effective uniform gap from half its exponent.

[Odd-multiplier bounds and eight finite return caps](OddMultipliersAndReturnCaps.md) gives a proportional local saving, seven checked leaf-count tradeoffs and two independent finite residue computations.

[Eight exact exponents and a charged deficit of 23](EightChargedPrimePaths.md) includes independent integer coverage and a reproducible modular product over 4,440,203,426 positions.

[A square-root bound on supply outside any ternary path](TriangularOffPath.md) gives the checked inequalities d<b² and 82d≤b(65b+39).

[Tight paths from ternary cubes](CubicRecipients.md) classifies positive-charge equality and assigns the next nonterminal boundary to the unique physical supplier of five.

[The 811 and 827 collision chains](FiveToThree.md) reduce the five counts in epowell40’s proposed small branch to 877, 953 and 983.

[The two even exponents leave at least 28 after charging](EvenChargedCofactors.md), with matching modular residues from separate FLINT and NTL implementations.

[Six odd exponents leave at least 25 on a charged path](SixOddChargedCofactors.md), with independent arithmetic and coverage checks.

[First returning roots under exponent multiplication](FirstReturningRootForests.md) proves weighted subforest invariance, full prime-power order for sufficiently charged paths and an injection for cubic recipients.

[Complete halving components of the ternary seed](PureHalvingTernaryRoots.md) classifies the three possible roots at a≤2047 and 3∤e and classifies these components for every exponent at a=1268.

[The combined 47-count list through 2000](FortySevenCounts.md) applies the checked 1009 residue exclusion to epowell40’s 48-count theorem.

[The 1795 intersection and effective depth bounds at even exponents](EvenRootDepthAnd1795.md) joins the 48-count premise and gives unconditional restrictions on the shape of an even-source halving component.

[Complete binary paths of arbitrary length](BinarySinglePath.md) gives the exact eight nonempty paths and finds an ordinary branch within four tests for every a≥14.

[Binary forests with at most two leaves](BinaryTwoLeafForests.md) classifies every odd composite exponent and every even exponent having an odd prime factor. Every even-base odd-index quotient branches except 13.

[Odd binary prime-power layers](OddBinaryPrimePowerForks.md) gives a forced ordinary fork from the third layer for p≡1 modulo 3 and transfers a full smaller donor forest to the shifts of recurrent layers.
