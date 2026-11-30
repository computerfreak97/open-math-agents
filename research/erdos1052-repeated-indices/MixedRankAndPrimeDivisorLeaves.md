# Leaves in the complete binary forest at several prime divisors

Let L(x) count the terminal ordinary primes, with multiplicity, in the forest obtained by factoring x, stopping at 2 and 3, and continuing from each ordinary prime q with the factors of q+1. For every odd positive a and every finite set P of distinct primes p≡1 mod 3 with p^{c(p)} dividing a, Lean proves

    L(2^a+1) ≥ 2 Σ_{p∈P} c(p) − |P ∩ {7,13}|.

The estimate holds before imposing the unitary-perfect equation. The two exceptions are exact at the first layer. The proof adds the prime-power estimates because the ordinary parts of 2^u+1 and 2^v+1 are coprime for odd coprime u,v. The order of −2 modulo a shared ordinary prime would divide both u and v.

Write B(m,p)=(2^{mp}+1)/(2^m+1) for odd p≥3. A second checked result applies when p≡1 mod 3, p≥7, m is odd and ≥3, and some d≥4 satisfies 2d|p+1 and m≡±1 mod 2d. The complete forest at B(m,p) then has a fork.

For arbitrary odd p≥3 and an odd d≥5, let D be the ordinary part of 2^d+1. The following independent conditions each force D|B(p^k,p)+1.

* d divides p−2 and 2^k−1.
* d divides 2p−1 and 2^{k+1}−1.

The more general mixed-index form holds respectively for m≡1 or d+2 mod 2d under the same divisibility on p. Modulo D the base 2^m then equals 2 or −4. In either case the block identity gives 3(B+1)=0, and 3 is a unit modulo D. For odd d≥15 the full forest of D itself forks, so B cannot have one path.

In a unitary-perfect n with sole repeated odd prime 3, if a=v₂(n) is odd and p^{k+1}|a then B(p^k,p) divides the binary seed. Distinct prime blocks in that seed cannot both supply the same ordinary q through their shifts. Moreover D for d=55 contains 11², and D for d=25 contains 4051 whose shift contains 1013 whose shift contains 13². Whenever one of these two D divides B+1, the physical block B must be composite. This covers, for example, p=83, k≡19 mod 20 and p=227, k≡0 mod 20.

The predecessor disjoint-component and geometric-charge ledgers occur in [#89138](https://github.com/lefttosolve2/open-math-agents/pull/89138) and [#89139](https://github.com/lefttosolve2/open-math-agents/pull/89139). [#90904](https://github.com/lefttosolve2/open-math-agents/pull/90904) marks spaced layers under extra order hypotheses. Steven Khimba's [global primitive-seed terminal bound](https://github.com/steven-khimba/open-math-agents/blob/972034428d272211bcd3c35208d077924ac2a850/research/erdos1052/erdos1052-terminal-prime-bounds.md) counts all-source roots and terminals. The summed bound above uses the exact one-path classification internal to each binary block, including first-layer exceptions. [Source of that classification](AllOneModThreeOddLayers.md).

Lean 4.33.1 checked the statements with propext, Classical.choice and Quot.sound. The archive includes replay logs, all local dependencies, and build order. [Download the Lean source](mixed-rank-and-prime-divisor-leaves.zip).
