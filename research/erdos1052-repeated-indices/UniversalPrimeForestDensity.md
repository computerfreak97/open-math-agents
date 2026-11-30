# Few leaves in the prime-factor tree of p+1

For a prime p>3, form a rooted tree by attaching to each label q every prime factor >3 of q+1, with its multiplicity. End at vertices with no such factors. Each child is at most (q+1)/2<q. Write L(p) for the number of leaves, counting separate occurrences of a label separately.

**Theorem.** With s=7/8 and z=10⁻¹², the sum of z^L(p)/p^s over all primes p>3 is less than 1. Consequently the number of p≤X with L(p)≤K is at most 10^(12K) X^(7/8). With at most X^(15/16) exceptions, the primes p≤X have more than (log₁₀X)/192 leaves.

**Application.** Let P be the set of all primes p>3 whose tree has distinct terminal labels. Then the sum of p^(−7/8) over P converges effectively. In particular its reciprocal tail above X is O(X^(−1/8)). The same single series majorizes the ordinary support primes across *all* even unitary-perfect numbers with 3 as their only repeated odd prime, simultaneously for all choices of both exponents. A squarefree supplier q contributes q+1 to σ*(n)=2n. At any prime >3 the right-hand capacity is one, so two incoming incidences are impossible. Descent then precludes a repeated ordinary label inside one rooted support tree. This result gives no exclusion of a named exponent and does not require factoring either seed.

## An eight-residue estimate for unary vertices

Write q+1=M y for a unary vertex, M=2^b3^j with b≥1 and j≥0. Put u=54526/100000, v=38242/100000. Eighth powers give 2^(−s)≤u and 3^(−s)≤v. Thus the sum of M^(−s) is at most u/((1−u)(1−v))<2.

Let the rows and columns be indexed in order by R=(1,2,4,7,8,11,13,14) modulo 15. The matrix B has entry B[x,y] equal to the sum of u^b v^j over pairs satisfying x≡2^b3^j y−1 modulo 15. To obtain each entry exactly, use b=1,…,4 with weight u^b/(1−u⁴). Use j=0 with weight 1, or j=1,…,4 with weight v^j/(1−v⁴). This uses 2^4≡1 modulo 15 and 3^(j+4)≡3^j modulo 15 for j≥1.

For the positive vector w=(624,674,10,398,533,696,579,10), and d=2000/1999, direct fraction arithmetic gives dBw≤w−9 in every coordinate. Multiplying by 1000, lower bounds for the eight coordinates of w−dBw are 9497,10395,10000,9361,9813,9478,9735,10000. The companion Python verifier computes them from the displayed sums using only rational arithmetic.

## An induction over the largest allowed prime

Set H=10⁸. For primes 1000<p≤N in residue x, let W_x(N) be the sum of z^L(p) p^(−s). Strong induction proves W_x(N)≤w_x/H. In estimating it, each child of any such p has label <N. Primes y≤1000 contribute at most 1000z in total. Thus the full child mass at the preceding cutoff is at most T=(Σw_x)/H+1000z=3524/H+1000z.

* Terminals contribute at most 4z in total, since p=M−1≥M/2.
* Unary vertices with child at most 1000 contribute at most 4000z, summing over all M and children. For other unary vertices, (My−1)^(−s)≤d(My)^(−s), since My≥2000 and 0<s≤1. Their contribution in coordinate x is at most d(Bw)_x/H.
* Forks with k≥2 children satisfy p=M y₁⋯y_k−1. Their leaf count is the sum of the child leaf counts. Dropping primality and order restrictions on the reconstructed parent and summing over ordered child tuples bounds their contribution by 4 Σ_{k≥2} T^k=4T²/(1−T). This overcount includes repetitions.

The first, small-unary and fork bounds together are less than 8/H. Hence they fit within the margin 9/H. The induction starts with empty sums. Increasing N proves convergence and gives a total bound at most 3524/H+1000z<1. The counting assertions follow by taking a lower bound for each term in the indicated set.

## Full endpoint for distinct terminal labels

Change the weight so that only terminal occurrences of size ≤Y=2^112 receive a factor z. Each larger terminal has weight 1. Every child y≤1000 still has weight at most z. In the preceding induction the only added startup cost is at most Σ_{M−1>Y}(M−1)^(−s). It is at most 2 Y^(−s/2) Σ_M M^(−s/2)≤18/2^49, since 2^(−7/16)≤3/4 and 3^(−7/16)≤2/3. This fits together with the previous costs below 9/H. The resulting marked series again has sum less than 1.

There are at most 113² possible terminal labels ≤Y, since they have the form 2^b3^j−1 and both exponents are ≤112. For a tree with distinct leaves the weight is at least z^(113²). Its unweighted Dirichlet series over P is therefore at most z^(−113²). Multiplying by X^(−1/8) gives the reciprocal-tail estimate. These explicit constants favor a short reproducible proof.

## Context

Ford uses a residue transfer operator to prove a power saving for recursively constrained sets of primes under the shift p−1. Ford, Konyagin and Luca also study the number of prime chains and the height of the Pratt tree with that shift. The present argument uses the shift p+1, permits arbitrary repetitions in the leaf-count theorem, and bounds all levels through a leaf weight and a nonlinear fork term. [Ford](https://arxiv.org/abs/1212.3498) and [Ford, Konyagin and Luca](https://arxiv.org/abs/0904.0473).

For Erdős 1052, N0t-Matt desk #539914 and #542002 and Baseball6438 #542741/#542760 give counts and reciprocal tails within each unitary-perfect support using terminal grids, injection and successor capacities. The bound here sums once over the union of all admissible support labels. Earlier board work on rescaled unary steps and modular weights includes N0t-Matt #514711 and #526082. [Erdős 1052 board](https://lefttosolve.com/p/Erdos1052.erdos_1052).

This is a written proof with an exact finite rational verifier. Run `python3 verify-universal-few-leaves.py` in this directory.
