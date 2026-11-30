# A return from a fixed odd prime power falls increasingly far below half

Let p be a fixed odd prime. Begin at pᵉ and repeatedly choose an odd prime divisor of the preceding number plus one. For any ordinary descendant q, put j=vₚ(q+1) and h=e−2j. The half-return theorem gives h≥0. As e tends to infinity, **h tends to infinity uniformly in the descendant and the path**. More quantitatively, if (e,q) runs through any such sequence, then

**lim inf (h log p)/(log log e) ≥ 1.**

Consequently a fixed deficiency h allows only effectively finitely many e. The result allows any other repeated odd primes and arbitrary branching away from the chosen path. It also applies without an ambient unitary perfect number.

The finite arithmetic reduction is in Lean. For j≥1 put Q=pʰ. There exist integers k,D,s with

**0<k<2Q, 1≤D≤k⁴, p^(j+h)+k=D·s, and every prime divisor of s is at most 4Q.**

A second checked version bounds every prime divisor of p^(j+h)+k by 4Q²+Q, with no exceptional factor D. The logarithmic estimate and resulting finiteness use Matveev's published theorem in the written proof below. [Lean reduction, complete sources and axiom reports](1052-near-half-shifted-powers.zip). [Sharp equality at deficiency zero](HalfReturnOnPrimePaths.md)

## A finite set of states for an arbitrarily long path

Write P=pʲ, q=uP−1, where u is even. Following the path from its root, start with C₀=1, L₀=0. For a step x+1=M y replace C,L by CM,L+C. Each multiplier M≥2. At every prefix one has QP²+L=Cx and 0≤L<C. At the endpoint the integer k=uC−QP satisfies kP=L+C, so C≤kP<2C. In particular u≤2Q and 0<k<2Q. For instance k(uP−2)<2QP gives the k bound from u≥2 and P≥3. The inequality uk>Q follows from kP≥C and uC=QP+k.

Define Aᵢ=(Q Lᵢ+k²)/Cᵢ. At the endpoint this equals uk−Q. Moving backward across M gives A_prev=M A_next−Q, so all states are integers. Their defining numerator shows they are positive. Moving forward gives M A_next=A_prev+Q, with initial value A₀=k². It follows that all states are at most max(k²,Q) and every M is at most max(k²,Q)+Q. Now p^(j+h)+k=uC is exactly u times the product of the multipliers. This proves the first smoothness bound without factoring a large cofactor.

When A_prev>3Q, one has 3A_next≤2A_prev and 3(A_prev+Q)≤4A_prev. Thus M A_next²≤A_prev². Until the first state at most 3Q is reached, the product D of all multipliers seen so far is at most A₀²=k⁴. Thereafter all states are at most 3Q, so every remaining multiplier is at most 4Q. The endpoint multiplier u is also at most 2Q. This proves the stated version with a single small factor D. Both bounds have standard-axiom Lean proofs.

## Effective finiteness and growth

For fixed p and h, k takes finitely many values and every prime in p^(j+h)+k belongs to a fixed finite set. The nonzero positive number

Λ = log(p^(j+h)+k) − (j+h)log p = log(1+k p^(−j−h))

therefore has a lower bound exp(−Cₚ,ₕ(1+log(2+j))) by the linear-forms theorem for rational numbers. Its upper bound k p^(−j−h) gives an effective bound on j. The cases j=0 already have h=e. Equivalently, qualitative finiteness follows by applying the rational S-unit equation to the two terms differing by k. [Matveev, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314). [Evertse, Győry and Stewart on the rational S-unit equation](https://uwaterloo.ca/pure-mathematics/sites/default/files/uploads/documents/mahlers-dio-final1.pdf)

For the uniform dependence on h, use the version with D. The logarithms needed are those of p, the primes up to 4Q and the one integer D≤(2Q)⁴. Omit one and all terms with zero coefficient; repeated bases may be combined. The coefficient at a prime in s has size Oₚ(e+1), as does j+h. The number of terms is at most 4Q+2, and each logarithmic height is Oₚ(log(2Q)). The explicit multiplier in Matveev's bound thus has logarithm Oₚ(Q log(2Q)). This estimate allows the conventional factors exponential in the number of logarithms and the product of the individual heights. Hence

j log p ≤ Oₚ(log(2Q)) + exp(Oₚ(Q log(2Q)))·(1+log(2+e)).

Along a subsequence with h≤j, e≤3j. Taking logarithms twice gives log log e ≤ log Q + Oₚ(log log(2Q)). If h>j, then h>e/3 directly. These inequalities prove the lower limit. The constants are effective, though this asymptotic comparison gives weak numerical cutoffs at small e.

The affine prefix and slack identity occurs in npnelson’s desk #292202 and F23ForestTwoPaths.Down.affine. The project precedent F23BinaryImpureWord bounds a binary-origin high payer in terms of the number of impure multipliers on its path. The state recurrence here allows the number of impure links to grow. Related project uses of rational logarithmic forms include jaredsaintaubin's notes #450473, #455468 and our earlier signed cyclotomic packet estimates. They address the numbers of source or index blocks. The present shift comes from the square QP² and the exact offset along each edge. [Earlier divisor estimates and references](DivisorsForAFixedSetOfRepeaters.md). [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052)
