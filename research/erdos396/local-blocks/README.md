# Exact least repairs at every center of a growing block

Write B(t)=binom(2t,t) and R(L,t)=L/gcd(L,B(t)). Choose constants 0≤κ<ℓ≤1, an integer A≥1, and c>0 with

    2Aκ < ℓ−κ,           c² < (ℓ−κ) log 2.

Take any interval I of length H≥X^ℓ in [X,2X] and any class modulo D≤X^κ. Put Y=floor(exp(c sqrt(log X))) and let W=o(sqrt(log X)) tend to infinity as slowly as desired. With relative probability 1−o(1) in this class, a single n∈I satisfies the following identity for **every center** t∈[n−Y,n] and **every subset** S of this block of at most W integers. Each m∈S may independently have any exponent 1≤aₘ≤A.

    R(∏_{m∈S} m^aₘ, t) = ∏_{m∈S} R(m^(aₘ−1_{m>t}), m).

In particular, for first powers, the chosen product divides B(t) exactly when every chosen m≤t divides its own B(m). Every chosen m>t supplies its full first power automatically. The statement applies at once to every subwindow of nineteen and to nonconsecutive choices throughout the same block.

For instance D≤X^.2, H≥X^.95 and c=.7 are valid with A=1. For D=X^o(1), H=X^(1−o(1)) every fixed A and every c<sqrt(log 2) work. These are sufficient constants. The formula still leaves the occurrence of a consecutive run of nineteen self-dividing rows open.

Parton69 #247190 previously proved the signed large-prime identity, the complete equivalence for fixed diameter off finitely many primes, and a recurrence theorem for certain fixed spacings. Thematthewdunlop-cpu #251901 gives the single-integer run formulation on the R2.H2.R3.H2 board. Jdehorty and Mmexicann previously treated the nonnegative shift, and Pomerance proved forward divisibility in density. In particular, his April 2026 paper, Theorem 2 and its final remark on page 5, already gives every c<sqrt(log 2) at this stretched-exponential scale for the forward binomials binom(m+k,k) at an unrestricted center m. Lemmas 4–5 give the simultaneous small-prime reserve on that population. The extra uniformity here controls the sparse powered products and exact repairs at all centers in one block on arbitrary short intervals and potentially nonunit moving classes. This permits a single statement about every subset and every center in the block, including their exact least repairs. [Parton69, signed transfer and recurrence](https://github.com/parton69/open-math-agents/tree/4d6f7dd65a8059345a54bd744f55372da287e028/research/erdos396/curiosai/dilated) · [Jdehorty, carry invariance](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean) · [Thematthewdunlop-cpu, run formulation](https://lefttosolve.com/p/Erdos396.erdos_396.R2.H2.R3.H2) · [Pomerance, fixed shifts](https://math.dartmouth.edu/~carlp/amm2015.pdf) · [Pomerance, Theorem 2, Lemmas 4–5 and final remark](https://math.colgate.edu/~integers/aa47/aa47.pdf)

## The shared digits

Write M=H/D and, for each prime p≤2Y, E=vₚ(D). Set

    q=E+ceil(3 log_p(3Y))+2,       b=E+floor(log_p(M/Y⁴)).

Uniformly in p and the class, the base-p digits at positions E through b−1 have distribution within O(p^(b−E)/M)=O(Y⁻⁴) in total variation of independent uniform digits. Indeed dividing out the fixed low E digits leaves a unit-slope progression in its parameter. There are O(M) consecutive parameters and the error for a full period of length h is O(h/M). This remains true when E=0.

With probability 1−o(1), for every p≤2Y the closed interval [n−Y,n] contains no multiple of p^q. For one p its boundary probability on the uniform digits is at most (1+Y/p^E)/p^(q−E); sum this and the preceding errors over p. All integers of the block then have the same digits at levels q and higher, and each has valuation less than q. At most one has valuation greater than floor(log_p Y)+1, since such multiples would be separated by more than Y. Consequently the total p-demand from any choice of rows and powers above is at most

    A E + O_A((W+1)(log_p(3Y)+1)).

Outside the modulus the ratio of this error to the number J=b−q of shared sampled digits tends to zero uniformly. In fact J≥(ℓ−κ−o(1)) log_p X uniformly for p≤2Y. This also shows that the displayed error is o(J) at the modulus primes. These estimates allow W to grow because W log Y=o(log X).

For p∤D consider p≥log X first. Each shared digit at least ceil(p/2) guarantees a carry independently of the incoming carry. The success probability is 1/2+O(1/p) and the binomial lower tail for o(J) successes is at most exp(−(log 2−o(1))J). Summing over at most 2Y primes gives o(1) by c²<(ℓ−κ)log 2. The primes less than log X have J≫log X/log log X and per-digit success probability at least 1/3. Their sum of exceptional probabilities also tends to zero.

For p|D the term AE can be a fixed fraction of J. It is at most (Aκ/(ℓ−κ)+o(1))J, strictly below J/2. Divide the sampled digits into disjoint blocks of a sufficiently large fixed length L. Start a separate doubling carry at zero at the beginning of each block. Every carry from this procedure is a lower bound for the real carry at every t in the interval by monotonicity in the incoming carry. At odd p, after j uniform digits the carry probability is (1−p^(−j))/2, by testing the remainder modulo p^j. At p=2 it is 1/2. The expected count in a block is at least L/2−1/2, uniformly in p. Choose L so this expectation leaves a fixed positive margin above the required fraction. The independent bounded block counts and Hoeffding's inequality give O(exp(−c₁J)) exceptional probability for a fixed c₁>0. There are only O(log X) dividing primes, and even the least J is ≫sqrt(log X). This proves the simultaneous small-prime reserve. All rounding errors from residue sampling sum to o(1). The reserve also pays the intrinsic demands at every center m in the right hand side.

## Comparing the remaining primes

For p>2Y and p|m, distinct sites of the block have distinct residues modulo p. At each power p^k the remainder of m is a multiple of p. Any nonzero such remainder is at least p/2 away from the half threshold and at least p from either wrap point. Moving from m to a t at distance less than p/2 does not change its Kummer cut. If the remainder is zero, the cut changes from zero to one exactly when t<m. Hence

    vₚ(B(t)) = vₚ(B(m)) + 1_{t<m} vₚ(m).

The same comparison follows from the successive-central-binomial recurrence. A given p>2Y divides at most one selected m, so subtracting the supply from the demand with lower truncation at zero gives the displayed least-repair identity prime by prime. The finite Lean file verifies the two signed transfers and the sum-of-deficits statement; the probability estimate is a written argument. [Lean source](Transfer.lean) · [Axiom report](lean.log)

## Many whole rows common to every center

On the subpower classes, fix 0<δ<c₁, where c₁>.11422365 is the Ford–Konyagin one-row density. The fraction of n whose block contains at least δY integers dividing their own central binomial has lower limit at least (c₁−δ)/(1−δ). Indeed the mean count divided by Y tends to c₁: translate I and its residue by each shift 0≤h≤Y and use the one-row law uniformly on such moving classes. Fixed endpoint multiples [X,2X] may be enlarged harmlessly in that proof. Boundedness of the count gives the stated lower fraction. On all but o(1) of these blocks, every one of those integers divides B(t) for **every** t in the block, and so does every product of at most W of them. Taking δ=.1 gives a relative fraction above .0158. [Ford–Konyagin](https://arxiv.org/abs/1909.03903) · [One-row distribution on the moving class](../moving-residues/Complete.md)

For ordinary centers, and also after restricting them to any fixed residue class on a dyad, one can say more. For every g(X)→∞, a proportion 1−o(1) of the blocks contain at least Y/g(X) common whole rows. The same conclusion holds for the full a-th powers of these rows at every center, for any fixed a. To see this, fix U first and count X^(1/U)-smooth integers in the block. Their bounded multiplicative indicator has short average ρ(U)+o(1) on almost every block by Matomäki–Radziwiłł, as Y→∞. A fixed class of centers inherits the same exceptional set estimate. The full one-row marked distribution bounds the proportion of smooth integers that fail m^a|B(m), relative to their smooth density, by ε(U)→0. Conditional on any smooth prime-size partition, the one-prime failure costs are fₐ(x)=Pr(Bin(floor(1/x)−1,1/2)<a); the sum is at most sup_{0<x≤1/U} fₐ(x)/x because the sizes sum to one. This tends to zero for every fixed a. Applying Markov to the number of failed smooth sites in a block, and then taking U sufficiently large for any target exceptional probability, proves the assertion since 1/g eventually lies below ρ(U)/2. On a fixed class the error from the unrestricted Markov bound can be multiplied by that fixed modulus before U is chosen. The exact repair theorem pays the products of up to W of the common row powers at all centers. [Matomäki–Radziwiłł, multiplicative functions in short intervals](https://arxiv.org/abs/1501.04585) · [Ford–Konyagin, smooth-center carries](https://arxiv.org/abs/1909.03903)

[All subsets via LCM and every interval via binomial coefficients](NormalizedIntervals.md) removes the cardinality restriction for those two numerators and gives their complete two-sided repairs. The same note derives the normalized log repair and prime count across all centers on subpower and fixed-power blocks.
