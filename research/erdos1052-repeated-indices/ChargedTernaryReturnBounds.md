# Returning to a prime after earlier visits have consumed part of its exponent

Start from an odd prime power pᵉ and follow a path of odd prime successors, each dividing the preceding vertex plus one. Let q be its endpoint, let pʲ divide q+1 with j positive, and let J be the sum of vₚ(x+1) over the vertices preceding q, including the seed. The charged deficit h=e−J−2j is nonnegative. Write N=j+h, Q=pʰ and P=pʲ. The Lean kernel gives a single odd k with 0<k<2Q such that, for H=pᴺ+k,

**H ≤ 2k²(Q+1)^v₂(H) and e ≤ N(1+v₂(H)).**

For p=3, a purely elementary consequence is **e≤2N(N+1)**. The kernel also excludes h=1 on every ternary path. The bounds apply to the ordinary reachable part of any unitary-perfect configuration. [Lean sources and axiom logs](1052-charged-return-depth-and-size.zip)

For fixed p, applying Chim's two-logarithm theorem to this same H gives

- h ≫ₚ √((e−J)/log(e−J+2)) as e−J grows.
- h ≫ₚ e^(1/3)/log(e+2)^(2/3) as the original source exponent e grows, even when J also grows.

The integer inequalities have standard-axiom Lean proofs. The analytic estimates use the published theorem. Put L=max(800,log(N+1)). The earlier application gives v₂(H) ≪ₚ (1+h)L and N ≪ₚ (1+h)²L. Since e−J≤2N and e≤N(1+v₂(H)), these give the two estimates with effective constants. The multiplicatively dependent case, where k is a power of p, uses the elementary dyadic valuation of 1+pᵇ. [Full application of Chim, including constants](TernaryReturnDeficitsAndDyadicDepth.md). [Chim, Theorem 2.1](https://doi.org/10.1016/j.jnt.2024.07.012)

## Charging all earlier vertices

Write the affine path equation pᵉ+L=Cq, L<C. For an edge x+1=M y, C is multiplied by M and L increases by the previous C. The exact prior charges give C=pᴶB with p∤B. The equality shows that pᴶ divides L. Dividing the whole equation by pᴶ gives QP²+l=Bq, with l<B. In particular q+1=uP, H=uB and Ql+k²=A B for a positive integer A and even u between 2 and 2Q. Also uk>Q and k uP<2H.

In the original word, the affine initial mass is pᴶk². At an edge the next mass Aᵢ₊₁ satisfies M Aᵢ₊₁=Aᵢ+Q. Every M is even, and each multiplication of the coefficient-weighted mass grows it by a factor at most Q+1. At the final vertex cancel pᴶ from both sides. Since v₂(C)=v₂(B), the remaining depth cost is precisely the first displayed bound.

At any prefix write Cᵢ=p^Jᵢ Bᵢ and let aᵢ=vₚ(x+1). The positive integer Lᵢ+Cᵢ is divisible by p^(Jᵢ+aᵢ) and less than 2Cᵢ. Thus p^aᵢ<2Bᵢ≤2B≤p^(N+1), so aᵢ≤N. Each preceding edge consumes at least one two from B. Summing gives J≤N v₂(B). The extra two in u gives the stated bound on e. For p=3, H<3^(N+1)<4^(N+1) gives the quadratic corollary. These results use the affine path method of desk #292202 and the earlier charged-path inequality. Related binary work by F23ForestTwoPaths follows a path originating in 2ᵃ+1 and charges its impure links. [Earlier local path results and credits](HalfReturnOnPrimePaths.md)

## All charged ternary endpoints through deficit eight

For exact j=v₃(q+1), these are all possibilities with 0≤h≤8. Each entry lists (e,J,j,q). Two different paths have the tuple (6,0,1,5), and two have (9,0,1,5).

| h | Possible tuples |
| ---: | --- |
| 0 | (2,0,1,5) |
| 1 | none |
| 2 | (4,0,1,41) |
| 3 | none |
| 4 | (6,0,1,5), (7,1,1,23), (8,0,2,17) |
| 5 | (7,0,1,137), (10,1,2,197), (10,3,1,11) |
| 6 | none |
| 7 | (9,0,1,5), (11,0,2,17) |
| 8 | (10,0,1,5), (10,0,1,1181) |

Consequently **J+2j+9≤e whenever e≥12 or j≥3**, also for a positive lower bound j on the endpoint valuation. To pass to the exact valuation one increases j and decreases h by twice the increase. The archived paths include 3⁷→547→137→23 (J=1) and 3¹⁰→1181→197→11 (J=3). The earlier two-logarithm bound and the independently verified dyadic lifts imply N<1000 for every h≤12. They apply unchanged to the charged inequality, since its Q, k and N satisfy the same conditions. For the uncharged h=3 case this packet also provides a full Lean finite trace whenever j+3≤10¹². [Analytic cutoff and 64-bit lift](TernaryDeficitsThroughTwelve.md). [Forward and reverse tables, primality checks and replay](charged-ternary-deficits-through-eight.zip)

To reproduce the charged table, the reverse program starts with B=H/u and l=Bq−QP². For an edge stripped of its exact charge, x+1=b·3ᵃy. Reversal requires b even dividing the current B and B/b≤3ᵃl<2B/b. For each b this interval contains at most one admissible a. Set the preceding l to 3ᵃl−B/b and the preceding vertex to b3ᵃy−1. Stop at B=1, l=0 and verify the original seed. The independent forward program instead fixes J≤N v₂(B), starts from 3^(2j+h+J), and at each step enumerates the even divisors of the gcd between the remaining multiplier and the shift with all its threes removed. Both use compositeness screens that can only retain extra paths. Exhaustive trial division verifies the primality and exact valuations of all final witnesses.
