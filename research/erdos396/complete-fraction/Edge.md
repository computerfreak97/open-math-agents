# Prescribing the endpoint itself among three completely paid rows

There is an ordinary lower density greater than 0.00182 of m for which the full row m and at least two further rows among m−1,…,m−18 divide B(m) jointly, and all nineteen rows pay through m^0.15. At exponent .1545 the lower density still exceeds .0000385. The same fractions apply with the last row m−18 specified in place of m. At .14 the bound is .00520 and at .10 it is .00968. The two additional successful positions may change with m.

A common three completely paid integers, including m, occur at both neighboring endpoints m and m+1 at lower density above .000990 when both nineteen-row windows are tested through the power .13. At .12 this bound exceeds .00218. The ordinary density is among endpoints; the polynomial source with five common full rows at multiple centers has a separate parameter population. [Five complete polynomial rows](../growing-five/README.md) · [Ranked one-site input](README.md)

To account for translation, take base center n and s=19−h candidate positions n−i for 0≤i<s, where h=0 or 1. Let Y count the fully paid candidates. Away from a density-zero exception the criterion for a full site is intrinsic divisibility of x by B(x). Indeed each large prime sees its same carry supply at every one of the finitely many nearby centers where x is a row. The finite smaller primes all pay their joint window demand in probability.

Choose a guard g∈[0,s−3]. Let C_g say that all sites n−j for −h≤j≤18+g pass the small-prime tests, relative to the individual row supplies. These intrinsic tests also recover the joint window tests at any requested center by the same finite-prime observation. Its width is w=19+h+g. The estimates from the ranked calculation give

    E[Y 1_{C_g}] ≥ s(c₁−(w−1) I(e)) + o(1),
    limsup Pr(C_g) ≤ P₄(wT(e)),       P₄(q)=1−q+q²/2−q³/6+q⁴/24.

The charged pair of sites may have any fixed separation, so the new guard sites use the identical I(e) from that calculation.

On C_g remove the last two active indices in increasing order. Each remaining index i then has two larger active indices, so the three integers n−i and those two lower sites lie in every output window at m=n−i through m+h: the first-to-last span is ≤s−1=18−h. Necessarily i≤s−3. Small-prime payment is already known at every newly needed position when i≤g. When i>g there are at most i−g extra positions, with indices 19+g,…,18+i. The probability that position i is full and any given extra position fails is at most I(e). Charge those pairs even if the base configuration has other failures. Subtracting two on C_g therefore leaves a lower bound for the *sum* of output incidences over the s−2 possible i. Each physical output is counted at most s−2 times. This gives the lower density

    [s c₁−{s(w−1)+(s−3−g)(s−2−g)/2} I(e)−2P₄(wT(e))]/(s−2).

The reverse order gives the assertion for the last site; its guarded intervals are reflected. At h=1 each of the two B values pays the same product separately. Cutoff boundaries changed by the bounded translations have vanishing harmonic width. [Directed calculations and finite incidence replay](edge.py)

The source n may instead be restricted to any fixed class r mod M. Then the lower ambient output density is at least the displayed fraction divided by M, with m lying in the union of r−i mod M for 0≤i≤s−3. The original source class is fixed; the output need not be in precisely that same class. This freedom still permits a prior window W, with all its exponents multiplied by b, to divide both a single new row and the available binomial at every output center. For each p∣W let E=bv_p(W), choose a power S of p greater than p^E+36, and impose

    n ≡ 16+p^E + S(p^(2E)−1)  mod S p^(2E).

Then n−16 has valuation exactly E, lies in every stated output window, and every m=n−i and m+1 considered has the same upper block of 2E digits p−1. All original prime powers are absorbed. The projected ordinary density applies for each fixed input and progression; the sixteen uncontrolled new full rows can still have deficient larger primes. The script checks 8,208 finite analogues of the guard inequality and 2,295 source-prefix translations. [Earlier reflected source profiles](../affine-colored/README.md)
