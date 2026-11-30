# Forks in odd binary prime-power layers

For an odd prime p and j≥1, let m=pʲ⁻¹ and B=(2ᵐᵖ+1)/(2ᵐ+1)=Φ_(2pʲ)(2). Use ordinary factors greater than three with their full multiplicities. A fork means that the forest has either more than one first root or a vertex with more than one ordinary child. Both conditions imply at least two terminal leaves.

* If p≡1 modulo 3 and j≥3, the forest of B always forks.
* If p≡1 modulo 3 and j≥2, a single path implies ℓ−1 divides p−1 for every prime ℓ≤p with 2 primitive modulo ℓ. As a finite application, the second-layer forest forks for every such p≤2^15775. SymPy and PARI independently verified all 1,304 primitive-base certificates and the final least common multiple. The general order implication has a Lean proof. The large finite table is being replayed in Lean.
* For any prime p≥17, at every rank with m≡1 modulo 2(p−2), the forest of B forks. The entire 3-free part of 2ᵖ⁻²+1 divides B+1. At any two such ranks whose blocks both occur in a solution with sole repeated odd prime three, the blocks cannot both be prime. Every such pair of prime roots would supply the same ordinary prime from that smaller seed. This last physical consequence uses uniqueness of ordinary suppliers.

## An ordinary divisor in the initial halving rows

For m odd and k odd the alternating quotient Bₘ(k) is k modulo 3. Write X=2ᵐ. If k≡1 modulo 3, then Bₘ(k)=1+XA, where A=XBₘ(k−2)−1 is divisible by 3. A single complete path forces every 1+2ⁱA with 1≤i≤m to be prime.

Take an odd d≥5 dividing k−2, coprime to m, with 2d≤m. The 3-free part of 2ᵈ+1 is greater than one. Choose an ordinary prime q in it. If q divided X+1, the order of −2 modulo q would divide both d and m, which would give q=3. Instead q divides Bₘ(k−2), by the odd extension of the index d. Now A≡−1 modulo q and 2²ᵈ≡1 modulo q. Thus q divides the candidate 1+2²ᵈA, which exceeds q. At k=p and j≥3, choose d=p−2. This also works at j=2 whenever p−2 is composite by taking a smaller ordinary-index divisor.

## The full-order wheel

If 2 generates the multiplicative group modulo ℓ, then ℓ−1 consecutive values of 2ⁱ cover every nonzero residue modulo ℓ. Whenever the whole row consists of primes larger than ℓ, this forces ℓ|A. Consequently XBₘ(p−2)≡1 modulo ℓ, and multiplying by the defining quotient identity gives Xᵖ⁻¹≡1. Hence ℓ−1 divides m(p−1). When ℓ≤p, the factor m=pʲ⁻¹ is coprime to ℓ−1, giving the claimed divisor of p−1.

Starting from 3|p−1, a current divisor s of p−1 implies p≥s+1. At each listed prime ℓ≤s+1, replace s by lcm(s,ℓ−1). The final integer has bit length 15,776. The complete list, exact integer and independent PARI verifier accompany the [integer certificate](odd-binary-wheel-100000.zip).

## Recurring shifts of any odd index

Take odd d≥5, k=d+2, and suppose m≡1 modulo 2d. Let D be the 3-free part of 2ᵈ+1. Then 2ᵐ≡2 modulo D and 2ᵏ≡−4 modulo D. Multiplication of the quotient identity yields 3(Bₘ(k)+1)≡0 modulo D, and 3 is invertible modulo D. If Bₘ(k) is a single ordinary prime followed by an unbranched path, every nontrivial divisor of its ordinary successor must be that single successor and have a single path itself. For d≥14 this contradicts the [global binary single-path classification](BinarySinglePath.md). Taking d=p−2 gives the periodic assertion. Since p is coprime to 2(p−2), the specified ranks recur with period equal to the multiplicative order of p modulo 2(p−2).

The older disjoint-component budgets in [mijuny’s merged descendants](https://github.com/lefttosolve2/open-math-agents/pull/89138) and the [spaced-layer argument](https://github.com/lefttosolve2/open-math-agents/pull/90904) concern receipt or terminal-size constraints. Here the ordinary prime in a specific halving row, the wheel order, and the inherited whole smaller binary forest force level-by-level forks. The [Lean source](odd-binary-layer-forks.zip) includes the three underlying branch and divisibility theorems.
