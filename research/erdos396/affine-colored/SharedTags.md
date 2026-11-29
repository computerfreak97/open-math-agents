# Two prescribed complete rows and seventeen additional small-prime tests

Fix any nineteen distinct nonnegative offsets, any two of them, and any fixed residue class for the endpoint n. Write B(n)=binom(2n,n). In the ordinary relative lower density on that class, the two prescribed rows divide B(n) jointly and the entire nineteen-row product pays every prime p≤n^e on the following fractions. The constants apply uniformly as numerical lower bounds to each fixed choice, with the limiting scale taken separately for each choice.

| e | Lower density | e | Lower density |
|---:|---:|---:|---:|
| .08 | 3.3·10⁻²⁰ | .1074 | 2.25·10⁻⁴⁰ |
| .09 | 3.7·10⁻²¹ | .1075 | 1.3·10⁻⁴² |
| .10 | 1.96·10⁻²³ | .1076 | 1.8·10⁻⁴⁷ |
| .105 | 5.7·10⁻³⁰ | .10765 | 3.7·10⁻⁵³ |
| .106 | 3.1·10⁻³² | .10768 | 1.3·10⁻⁵⁸ |
| .107 | 3.3·10⁻³⁶ | .10769 | 3.5·10⁻⁶³ |
| | | .107695 | 5.1·10⁻⁷⁰ |

For two prescribed complete rows alone, the relative lower bound is at least parton69's rational constant 11662837554483019/10^35. Parton69 proved this constant for adjacent rows on every fixed class, as well as its specialization to a prescribed separation on multiples of that separation. Their written shared-prime moment proof and checked weighted sieve are inputs here. The arbitrary fixed class and arbitrary separation together use the affine two-site bin transfer. The stronger cutoffs above additionally use three conditional factorial moments at **small** exponents and a mixed first moment with the remaining marked row. The comparison of the first two moments of unrestricted large-base deficits in PR #124398 has a different exponent budget. [Parton69's fixed-progression proof and exact certificate](https://github.com/parton69/open-math-agents/tree/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/registered-progress) · [Earlier arbitrary-pair and progression transfer](README.md) · [KaleidoKurt's preceding two-row and other-site estimates](https://github.com/kaleidoKurt/open-math-agents/blob/834ee473b3ee7536374a0d402c88d7d79d37996e/research/erdos396/consecutive-divisibility/Consecutive.md)

## Tagged sites and the overlap subtraction

Work in an ordinary dyad of physical scale X. Translate the first selected row to N and write the second as m=N+h, with fixed h≠0. Use S_U(N) for smoothness through X^(1/U), and C(y) for the number of deficient prime bases of y against B(y). Put f(x)=2^(1−floor(1/x)) off reciprocal breakpoints and T(z)=∫₀ᶻ f(x) dx/x. For some integer k≥2, choose a small positive δ and give m a weight W=binom(K,k), where K counts distinct prime divisors in log-exponent band (a,b], a=(1−δ)/(6k), b=1/(6k). Write ℓ=log(b/a), M=ℓ^k/k! and q=17T(e).

Let Z count deficient moving prime incidences through X^e at the seventeen other sites. Let D count deficient bases of the second selected row on 1/10<log_X p≤1/3−e. This band is disjoint from the k tags. On W>0, D≤8 for sufficiently large X because k a+9/10>1. With positive-exponent cutoffs restored by limits, the following are the needed weighted moments:

    E[S_U W binom(Z,v)] = ρ(U)M q^v/v!           (v=1,2,3),
    E[S_U W D Z] = ρ(U)M [T(1/3−e)−T(1/10)]q.

Every equality here denotes a limit as X→∞. For the first three, the total selected exponent away from N is at most 1/6+3e<1/2. For the last it is at most 1/6+(1/3−e)+e=1/2. Trim band endpoints and then restore them by the vanishing harmonic strip mass. In a distinct tagged tuple, a prime dividing two different rows divides their fixed difference, so moving primes cannot be shared across sites. Distinct primes on the same row enter exactly the same product simplex as the original tags. Thus the zero-frequency integrals give the displayed powers, including same-site pairs and triples. The nonconstant Fourier modes disappear by the affine marked-tuple estimate with the smooth profile at N. In its two-dilate argument choose distinct auxiliary primes larger than every absolute offset difference and absolute centered offset. The forms ru+hᵢ, su+hⱼ for nonzero offsets can only be proportional if r hⱼ=s hᵢ, which is then impossible. Restricting u to any fixed admissible progression preserves the nonzero determinants and the distinct moving primes. These are the several-offset extension used in parton69's prescribed-third-site proof and the [earlier fixed-class carry transfer](README.md). [Parton69, prescribed third site and marked simplex](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/near-windows/complete-adjacent/ThirdSite.md)

For rigor at tiny primes, do the mixed calculation first with Z restricted to p>X^η. The omitted simple-prime first moment tends to zero with η, and the repeated-base contribution does so by the one-site tail estimate. Charge that first moment separately in the upper bound for any failure; use only the restricted counts in the pair, triple and DZ corrections. On compact bands the counts are bounded and moving powers p² divide a site on o(1) of the parameters. Then send η down to zero. This argument does not require a uniform unrestricted third moment of tiny-prime failures.

The integer inequalities 1_{Z>0}≤Z−binom(Z,2)+binom(Z,3) and 1_{Z>0}≥(Z−binom(Z,3))/2 hold pointwise. When one of the other seventeen rows fails, the bad bases counted by D at m have already been charged. Thus in the weighted upper loss use C_{≤1/3}(m)+1_{Z>0}−D 1_{Z>0}. This still dominates the union of a failure on m up to X^(1/3) and any other-site failure. In the last subtraction use the second integer inequality and D≤8. Relative to ρ(U)M the cost from the seventeen sites net of that overlap is at most

    L_e=q−q²/2+q³/6−[T(1/3−e)−T(1/10)]q/2+8q³/12.

## The two selected rows

The limiting marked inequalities for S_U at N and S₃ at m are precisely parton69's two-site sieve with k tags. The unmarked leading term is at least ρ(U)Mρ(3(1−ka)). The second site's restricted deficit costs at most ρ(U)M[T(1/3)+k·2^(1−6k)]. Each of its k possible tag coincidences costs at most 2^(1−6k). The first site's complete deficit costs at most Mθ_U, where

    θ_U=∫₀^(1/U) f(x)ρ(U(1−x)) dx/x.

This last independence of the tag factor is consequential: charging the whole first-site loss without the factor M gave much smaller constants in the earlier fixed-separation calculation. For a mark p at the smooth site N write N=pu. Parton69's peeled argument applies Cauchy–Schwarz with the common p retained. In the off-diagonal the two other physical arguments are rv+h and sv+h, instead of rv−1 and sv−1. Their determinants are nonzero for distinct r,s; the shared frequency on the common p is still (r−s) times the original nonzero mode. The total budget is 2kb+1/U≤1. Fixed congruence indicators give the same fixed residue restrictions on v as in the direct adjacent argument. The zero modes use the two-site bin law on this specific fixed progression. This proves the same shared and mixed constants for the prescribed signed separation. For pair payment alone, use the original k=2 certificate with its tag band (13/160,1/12] and the same four limiting moments. [Parton69, peeled Kátai argument](https://github.com/parton69/open-math-agents/blob/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/near-windows/PeeledKatai.md) · [Verified moment and arithmetic sources](https://github.com/parton69/open-math-agents/tree/ee1ded43cd0cf875bfa2893e4a906870df75df18/research/erdos396/curiosai/near-windows/complete-adjacent/verification)

For any j>k the deterministic inequality

    binom(K,k) ≤ binom(j−1,k)+binom(j−1,k−1)binom(K,j)

holds for every nonnegative K. It is immediate through K=j and then follows by taking successive differences and using binom(K,k−1)≤binom(j−1,k−1)binom(K,j−1). The expected correction multiplied by S_U is ρ(U)binom(j−1,k−1)ℓ^j/j!, since jb≤1 for the entries used. These estimates give the following explicit lower density:

    M/binom(j−1,k) · [ρ(U)(ρ(3(1−ka))−T(1/3)−k·2^(1−6k)−L_e
                          −binom(j−1,k−1) k! ℓ^(j−k)/j!) − θ_U].

At the common endpoint, each sufficiently large p hits just one row. All Kummer carries at a hit agree with the intrinsic row calculation because the fixed nonnegative displacement is less than p/2. At finitely many other primes the total product valuation is tight and the common supply tends to infinity in probability on the fixed class. These facts justify full joint prime-power payment. A finite dyadic decomposition and trimming cutoff breakpoints restores the ordinary lower density and the powers of n. [Jdehorty's verified carry-transfer lemma](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean)

The [rational replay](check_shared_tags.py) uses the integral recurrence uρ(u)=∫_{u−1}^uρ and monotonicity for outward bounds on a 1/2000 grid. For arguments in [2,3] it uses the exact integral 1−log u+∫₂ᵘlog(t−1)dt/t and a midpoint error bound from a uniform second derivative bound of two. The tag pairs, higher factorial weight, medium-prime overlap and all thirteen displayed margins are independently reproducible. The analytic limits are written arguments.
