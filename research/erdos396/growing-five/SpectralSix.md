# Full payment on the exceptional quadratic at the original quartic parameters

Let t≡59 modulo 18816, x=(t²−1157)/28 and m=(x²+71)/24. On the original quartic, every prime dividing the exceptional factor **t²−1185** pays the full nineteen-row demand on a positive relative proportion in every growing input class and power-short parameter interval of the [source construction](README.md). On the same parameters, each of the six rows at 3,4,5,10,15,18 pays every prime above a fixed multiple of the parameter height (and below that height as quantified below). The other quadratic t²−1129 in row 3 can still fail in the middle range. This is a written analytic result with exact finite arithmetic checks.

The following joint lower proportions hold for each n>18 and prescribed exponent b≥5, at polynomial output scale in n. In every row of the table the nineteen-row product pays all primes at or below the first cutoff. Every prime dividing any listed factor pays the demand of that product regardless of its size. In the third column the product of the six selected positions is tested for all primes above that cutoff. Multipliers at an endpoint exponent equal to 1/4 matter, and the first and last lines retain the fixed multiplier.

| All nineteen through | Factors tested at all their primes | Six through their upper range, starting at | Lower proportion |
|---|---|---|---:|
| m^.09 | t²−1185 | C′m^(1/4) | >0.060% |
| m^.075 | t²−1185 | m^.24975 | >0.169% |
| m^.08 | t²−1185 | m^.249875 | >0.212% |
| m^.08 | t²−1185, t+25 | m^.24995 | >0.118% |
| m^.075 | t²−1185, t+25, t+31 | m^.249975 | >0.045% |
| m^.075 | t²−1185, t+25, t+31 | C′m^(1/4) | >0.068% |

Here C′ is a sufficiently large fixed constant. One may substitute t+39 for either indicated affine factor when its special incoming-valuation role is unnecessary. For every line one can require each primary part of t²−1185 to be at most CT for any preassigned C>0, on T<t≤2T. The incoming exponent b·v_p(W(n)) is placed at row 18 except for 7 at row 10. At each old p≥23 the entire incoming exponent can be placed in t+25. Thus on each of the last three lines every prime of that affine factor also pays the full new demand. This conclusion uses an ordinary relative proportion in the original t population, in contrast with the separately constructed degree-twelve outputs obtained by restricting t to a cubic image. [Reflected local source](SmoothSix.md) · [Cubic split construction](../cubic-source/README.md)

## The subtractions on the smooth parameters

Write S(B) for the [quartic small-base loss](SmoothSix.md). The loss through C′T for the single quadratic t²−1185 on the full population is at most

    Q=S(1/2)+log(8/7)/64+log(7/6)/32+log(9/8)/8+log(16/15)/8+log(5/4)/4
      <0.087156.

This is the [positive-discriminant quadratic's two nonconstant divided derivatives](../nested-five/README.md), with its original signed-free upper bound. The [spectral estimate](Spectral.md) gives cₛ>0.091911 of the very same classes on which the quadratic has no prime exceeding CT. Subtract Q for full payment at this factor; the argument uses no statistical independence. The other eight nonsquare factors at the six positions pay all primes above C′T by the outer signed second cut. For B=4 times the all-row endpoint exponent, s=4 times the upper endpoint exponent and a chosen number a of the three negative-root affine factors, the resulting lower proportion is arbitrarily close from below to

    cₛ−Q−(28−a)S(B)−(16/7)log(1/s)−a S(1/2).

Indeed those a affine factors have zero signed loss above T^(1/2+δ); the narrow transition has arbitrarily small loss. They are charged through the entire lower range separately. The remaining narrow upper interval costs 8/4+2/7=16/7 per unit dβ/β, by the earlier six-position ledger after removing the already tested quadratic. All remaining labels have their usual low cost; bounded or old primes at the denominator and overlaps are covered by the full-window low transfer in the cited source. The transition from CT to C′T for any other required upper test is included in the normalized estimate on an arbitrarily thin power shell. Rational lower bounds for these subtractions appear in [the replay](check_spectral.py).

For comparison, if the exceptional factor is tested only above the upper cutoff along with the other eight nonsquare branches, the lower proportion is cₛ−29 S(B)−(71/28)log(1/s). Examples give **>3.07%** for all nineteen through m^.10 and the six above m^.245; **>3.21%** for all nineteen through m^.12 and the six above m^.248; and **>4.71%** for all nineteen through m^.1175 and the six above m^.249. These statements hold with all primary parts of t²−1185 below CT. The spectral balanced-divisor argument also lowers the primary cap to T^σ for any σ>114/139 on a positive fraction, together with all nineteen through some positive power and all six above m^(1/4−η) for some η>0. Quantifying the full-factor test uses the explicit larger-cutoff proportion. The [five-complete-positions theorem](Sixth.md) is on another positive proportion of the original quartic; joint completion of the six positions remains open.
