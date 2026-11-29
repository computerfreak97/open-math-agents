# Size of the least repair on the prescribed four-row families

For a set of positions J write W_J=∏_{j∈J}(N−j), B=binom(2N,N) and R_J=W_J/gcd(W_J,B). Thus R_J is the least positive integer by which one may multiply B to pay the selected product. Write R₁₉ for the analogous full-window quantity.

For **every one of the 3,876 prescribed four-position sets** inside {0,…,18}, a positive lower parameter proportion has all the following properties together. Three designated rows pay completely, R_J is squarefree with at most two primes on the remaining row, R_J<N^0.99976, R₁₉<N^15.492, and all primes through N^0.1 pay the full nineteen-row demand. The quadratic families apply to 3,865 choices and furnish ≫√X distinct endpoints up to X. Eleven translates of {0,5,6,8} use a cubic and furnish ≫X^(1/3). Each relative lower proportion exceeds **0.054%**, including after restriction to a fixed parameter subprogression. These estimates use the earlier [quadratic atlas](../consecutive-four-repair/Atlas.md) and [eleven cubic families](../cubic-prescribed-repair/README.md).

| Particular family | All nineteen through | Four-row repair | Full nineteen-row repair | Lower parameter proportion |
|---|---:|---|---:|---:|
| Eleven cubic translates | N^0.1 | At most two simple primes on row i, with **product** <N^0.98667 | <N^15.334 | >0.184% |
| Land's first four consecutive positions | N^(1/12) | At most one prime, on row 3; if present, N^0.500039<p<N^0.999926 | <N^15.688 | >0.007% |

The count of possible primes and the original parameter lower bounds precede this note. The additional estimates bound the size of the repair throughout the same population. The four-consecutive construction still allows a single large prime.

The exact least-repair interpretations and their periodically corrected forms were developed on the desk in #410110, #411877, #432910 and #433169. The last two bound the frequency of large repairs on a fixed factorial-aligned width-18 progression. Parton69 #315349 bounds the number of deficient primes on an ordinary endpoint population. Ritikx01 #457605 gives three complete Land rows and a two-prime bound on CurioSAI's different norm-73 quartic. The latter family also generated parton69's octic #222618 and the estimates #229900/#229944. Here the exponents concern upper bounds on the selected quadratic and cubic populations. [Erdős 396 board](https://lefttosolve.com/p/Erdos396.erdos_396) · [CurioSAI's degree-eight construction](https://github.com/parton69/open-math-agents/tree/dd2af2c96a6557a7f00e945a624ab53683def2f0/research/erdos396/curiosai)

## A rough quotient in Martin's upper sieve

Take L consecutive parameters on a fixed progression, at scale Y comparable to L. Suppose f is a fixed irreducible factor of a row. For 0<δ<1/2 choose z=L^0.49, with δ<0.49 and 1≤(1−δ)/0.49≤3. The upper proportion for which the entire z-smooth part of |f| is less than L^δ is at most 2δ/(1−δ).

This is already the rough-quotient sieve in Greg Martin's proof. In his equation (41) take h to be the entire z-smooth part. Its quotient has no prime ≤z, so it contributes to S(z) even when that quotient is composite. For each p^a exactly dividing h the actual argument realizes valuation a, implying σ*(p^a)>0, as required in the sum. Apply his Lemma 11, equation (49), with sieve level D=L^(1−δ)/(log L)². The dimension-one factor sF(s)/(2 exp(γ)) equals one for 1≤s≤3, by his differential equations (48). The total modulus error in (57) is O(D L^δ log(D L^δ))=o(L). This gives the stated bound. Fixed multiplicative constants at the cutoffs can be absorbed by strict exponents. [Martin, *Lower bounds for the number of smooth values of a polynomial*, Lemma 11 and equations (41), (49), (57)–(59)](https://arxiv.org/pdf/math/9807102)

To handle a denominator or fixed divisor, first compose with the parameter progression and clear the fixed denominator. Away from finitely many primes the numerator gives the same valuations. At the finitely many fixed primes refine the progression into classes on which the valuations of f are fixed, discarding an arbitrarily small proportion where some valuation is too large. Increase the prime-power steps so that division by the resulting fixed content gives an integral polynomial on each class. Other primes that could divide every value of a primitive polynomial have size at most its degree; include them in the initial finite set. This produces the same upper proportion on each retained class. The removed fixed part changes the comparisons by fixed factors only. Returning to the full population lets the discarded proportion decrease to zero.

The designated fourth row in every quadratic two-prime family pays at least through Y^(1/2) by the construction. In the cubic it pays through Y. Apply the estimate to one irreducible factor of this row. Outside the exceptional proportion the row has a paid divisor of size ≫Y^δ supported on primes ≤z. Any fixed denominator costs a bounded factor. Distinct rows share only primes ≤18, at which the entire demand pays. Consequently R_J≪N/Y^δ, also when the fourth row itself splits.

## Weighing the small primes already paid across the sixteen remaining rows

Take k distinct primitive irreducible polynomial factors from the sixteen rows outside the three completed ones. For p outside a finite set let I_p(t) indicate that p divides their product at the parameter t. Set

    Z = Σ_{p≤Y^b} (log p)/(b log Y) I_p(t).

For every fixed integer d with db≤1 its moments through order d converge to the formal moments μ₀,…,μ_d with cumulants κ_j=k/j. Equivalently,

    μ₀=1,      μ_h=Σ_{j=1}^h binom(h−1,j−1) (k/j) μ_{h−j}.

For distinct primes the CRT gives the product of their root proportions plus an error O(1/Y) times the product of their bounded root counts. Summing a degree-d moment costs o(1) even if db=1: the number of distinct-prime d-tuples is O(Y/(log Y)^d) at the boundary. Smaller numbers of primes give a power saving there. The finitely many resultants and bad primes do not affect the limiting log weights. Thus these moments agree asymptotically with those of independent Bernoulli variables of means ρ(p)/p times the displayed weights. The prime ideal theorem gives harmonic root mean k: degree-one prime ideals supply the roots at unramified primes and higher residue degrees contribute lower order. Partial summation of (log p)^j gives the limiting jth cumulant k/j. The terms using (ρ(p)/p)² or higher powers tend to zero by convergence of the corresponding prime sum after normalization. This calculation requires independence only up to the available moment order.

Fix m with 2mb≤1. Form the (m+1)-square matrix H_{ij}=μ_{i+j}, i,j=0,…,m. For v=(1,s,…,s^m) use the polynomial q with coefficient column H⁻¹v/(vᵀH⁻¹v). Then q(s)=1 and the limiting mean square is 1/(vᵀH⁻¹v). The replay checks the inverse and shows that every coefficient of q(s−u) is nonnegative in each application. Consequently q(x)²≥1 throughout x≤s. The limiting upper proportion for Z≤s is bounded by this mean square. This is a finite-moment estimate and makes no claim about the distribution after conditioning on the carry tests.

At every successful endpoint with Z>s, the product of the distinct selected primes exceeds Y^(bs) and divides the sixteen remaining rows up to a fixed factor. The entire nineteen-row demand is paid at each such prime. Therefore R₁₉ ≪ N¹⁶/Y^(bs). For the atlas use one irreducible label per remaining site, so k=16 in every case. In the cubic all sixteen are irreducible. On Land there are seventeen available labels across the sixteen rows, since row 6 gives a second affine factor. Every b in the table is below the respective all-window cutoff in parameter scale.

| Family | k | m | b | s | δ | Upper loss from the moment polynomial |
|---|---:|---:|---:|---:|---:|---:|
| Quadratic atlas | 16 | 3 | 1/6 | 61/10 | 1/2000 | 0.00276122 |
| Eleven cubic translates | 16 | 2 | 1/4 | 8 | 1/25 | 0.02611840 |
| Land's consecutive four | 17 | 4 | 1/8 | 5 | 0.00015 | 0.00024135 |

Subtract this loss and Martin's 2δ/(1−δ) from the established lower parameter proportions 0.004304, 0.1113 and 0.00094, respectively. For Land also use the existing [positive-discriminant transition bound](../nested-seven/transition-sieve.md) with γ=0.00008 and κ=0.49: eliminating Y<p≤Y^(1+γ) costs at most 2γ/κ. Its two level-of-distribution inequalities remain strict. The independent starting result already pays every prime through Y in its fourth row. Since N≍Y² or Y³ as appropriate, the stated exponents absorb all fixed constants. The exact rational calculations in `check.py` verify the three margins and each one-sided polynomial majorant. The CRT calculation, sieve, and density arguments are written proofs.
