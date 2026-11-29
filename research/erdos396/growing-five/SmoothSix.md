# Six upper prime ranges below the quartic threshold on the original progression

Take t≡59 modulo 18816, x=(t²−1157)/28, m=(x²+71)/24 and J={3,4,5,10,15,18}. Each source input n>18 and power b≥5 selects one further progression in t. Each line gives a relative lower proportion in **every** sufficiently long power-short parameter interval on that progression, at polynomial scale in the input. The nineteen-row product pays every prime through the stated lower cutoff, and the product of the six rows in J pays every prime above the stated upper cutoff. On every line every prime-primary part of t²−1185 is ≤C T, with T<t≤2T and any fixed prescribed C>0. The incoming valuations are exactly b v_p(W(n)) at row 18 except for the 7-part at row 10.

| All 19 through | Six rows above | Other factors tested at all their primes | Lower proportion |
|---:|---:|---|---:|
| m^.075 | m^.24525 | | >0.079% |
| m^.10 | m^.24625 | | >0.193% |
| m^.11 | m^.2475 | | >0.397% |
| m^.1175 | m^.24875 | | >0.294% |
| m^.12 | m^.2495 | | >0.58% |
| m^.11 | m^.24875 | t+25, t+31, t+39 | >1.172% |
| m^.09 | m^.2495 | t+25, t+31, t+39, t−31 | >0.563% |
| m^.0925 | m^.24975 | t+25, t+31, t+39, t−39 | >0.159% |

Testing a factor here means that at every prime dividing it the entire nineteen-row demand is paid. In the penultimate line the two signed factors of t²−961 at row 5 are both tested, and in the last line both factors of t²−1521 at row 10 are tested. The remaining primes in the middle interval can still fail. The [single possible prime](Sixth.md) on the earlier five-complete population and the upper tests here use different positive-proportion subsets of the same original quartic parameter space. A positive intersection sufficient for six complete rows has yet to be proved.

## Upper and lower tests

The [balanced-divisor estimate](Balanced.md) gives a uniform lower proportion arbitrarily close to c₀=(56/99)log(10/7)−5/33 with no p>C T on G₊=t²−1185. For the other eight nonsquare branches and all six affine factors at J the [outer signed proof](Sixth.md) pays all p>C' T for sufficiently large fixed C'. Choose C' at least as large as the selected C. Thus all six rows are paid above C'T on the smooth subset. This uses the loss estimate on the full quartic sample and never assumes independence of smoothness from the carry tests.

Write s=4 times the desired upper exponent and B=4 times the lower exponent. On the compact band T^s<p<T^(1−δ) each of the nine selected quadratic factors has root-weighted failure at most one quarter by the two nonconstant divided derivatives. At all six affine factors the aggregate still-bad fraction after the three stable signed cuts is 2/7. For p on T^(1−δ)<p<C'T use the uniform transition estimates on the nine fixed quadratics and on the six fixed affine factors, then send δ down as required for the prescribed error. Multiple hits at the moving primes below T^(1−δ) are covered by the usual square-incidence bound. Uniformity of the compact estimates on the growing source and power-short interval is the [original transfer](README.md). Summing in dβ/β for β=log p/log T costs at most (9/4+2/7)log(1/s) up to arbitrary error. Fixed multiplicative changes to T are allowed by the strict numerical margins.

All nineteen rows have 29 distinct irreducible labels, and on β<1/2 each one costs at most

    S(B)=Σ_{h≥1} 2^(−h) max(0,log(min(B,4/(h+1))/(4/(h+2)))).

This is the earlier quartic Weyl and tiny-prime bound, with floor(4/β−1) free levels on nonboundary compact bands. Its extension through the old primes uses their source congruences as before. Hence a lower proportion for the first five lines is c₀−(71/28)log(1/s)−29 S(B), with arbitrary fixed tolerance. At the reflected source the derivative valuations are unchanged. The usual p-adic source bound can accommodate the fixed denominator's valuation when paying the raw affine factors themselves as well as their row valuations.

For an affine factor t−r let a₁,a₂,a₃ be the fractions of reduced classes still bad after the successive signed Taylor tests. At r=−25,−31,−39 these three fractions vanish. At r=31 they are 1,1/2,0; at r=39 they are 1/3,1/6,2/21. The whole-factor loss is at most

    S(1/2) + a₁[log(8/7)/32+log(7/6)/16]
            + a₂ log(9/8)/4 + a₃[log(16/15)/2+log(5/4)].

This uses the existing exact signed classes mod 1176. At these primes above the central lower cutoff each hit is confined to the single simple factor outside finitely many excluded constants, or the earlier square-incidence estimates apply. At fixed primes the full product demand is already included in the lower bound. Subtracting these affine losses even where a test was already counted gives the last three lines. The calculations in [check_balanced.py](check_balanced.py) use rational intervals for each logarithm and geometric tail and verify all eight margins. [Signed class counts and digit table](../nested-five/README.md)

## Placing the input in the paid affine factor

For all old p∤14 use the rational source t=−25, x=−19 at row 18. In the integral parameter z=(t−59)/18816 this point is z*=−1/224, in ℤ_p even at p=3. The derivative dm/dz there is 53200. With E=b v_p(W(n)) and s_p=v_p(53200) one still has E>2s_p. Impose z≡z*+p^(E−s_p) mod p^(E−s_p+1). This gives v_p(m−18)=E and

    v_p(t+25)=E+v_p(18816)−v_p(53200).

The adjustment is +1 at 3, −2 at 5, −1 at 19 and zero at all p≥23. For p=2,7 keep the previous Hensel source at rows 18 and 10 respectively. Here the fixed t class forces v₂(t+25)=2 and v₇(t+25)=1. The combined stride is at most a fixed factor times W(n)^(b+1). With the enlarged width-18 witness as a sample input at b=5, the replay tests all 88 source-demand and affine-factor valuations on the actual 9713-bit CRT class. Thus in each of the last three populations every incoming prime ≥23 occurs to its full prescribed exponent in t+25, and every prime divisor of that signed affine factor pays the new joint demand. The degree-twelve [cubic families](../cubic-source/README.md) put the entire old window power in a completely paid single row by a separate composition.

For any σ>10/11 the [three-factor theorem](Balanced.md) also gives a positive uniform proportion on this quartic with **all prime-primary parts** of G₊ below T^σ. On that population simultaneously impose full small-prime payment at every row through some m^α with α>0 and full payment at the six selected rows above some m^(1/4−η) with η>0. Indeed the lower loss decreases to zero with α, and the six-row near-height loss decreases to zero with η. The constants may depend on σ. This assertion uses the true short-progression density of the smooth quadratic values. It does not transfer the older five-complete conclusion to those values.

The [spectral progression estimate](Spectral.md) improves the explicit smooth proportion to more than 9.1911% and the positive-proportion exponent to every σ>114/139. The [full exceptional factor calculation](SpectralSix.md) pays the nineteen-row demand at every prime dividing t²−1185 on the original quartic classes.
