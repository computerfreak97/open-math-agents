# A height bound for the remaining five-square mask

For I={0,6,7,13,19}, write a rational affine function as F(i)=F(0)(1+si). The slopes 0 and 120/121 give squares at all five positions for nonzero square F(0). Every other rational slope producing five squares has **absolute logarithmic height h(s)>10^180**, where h(a/b)=log max(|a|,b) in lowest terms. Thus the unresolved negative-slope case in the [incoming-row classification](../incoming-masks/README.md) requires coefficients beyond this height. The estimate is finite.

Let J=546 and E be the curve

    Y²=(X+91)(X+78)(X+42).

For a five-square slope, take X=Js and Y=J times the product of three square roots of 1+6s, 1+7s, 1+13s. The case F(0)=0 is excluded for a nonconstant solution since F(6) and F(7) cannot both be square multiples of the same nonzero rational slope. The real condition s≥−1/19 avoids the three 2-torsion roots. The rational full-2-torsion Kummer map P↦(X+91,X+78,X+42) modulo squares has kernel 2E(Q). Thus P=(X,Y) lies in T+2E(Q), with T=(0,546). The rank-one group has saturated generator G=(−90,24), verified by Sage with proof enabled. Its torsion has order eight, T has order four, and twice the torsion is {O,2T}. Changing the sign of P if necessary, every admissible slope therefore occurs as X(nG+T)/546 for an even integer n. The known slopes use n=0 and n=2.

The attached finite certificate successively restricts n modulo 75 growing moduli. It uses 405 good primes. For each (p,r) the verifier checks rG=O modulo p and r divides the current modulus. When R=nG+T is finite modulo p, a necessary condition for the fifth square is that 546(546+19X(R)) be square or zero modulo p. When R=O modulo p, its rational x-coordinate is a pole of even order, with square leading unit in a formal parameter; the necessary unit square class is 19·546. All tested primes are coprime to 2184·19. These two tests discard an entire residue class at a time. The proof tests every lift of every class through each modulus enlargement, including both signs of n.

The final modulus is

    89485621833154644919735905735378486187377948487828119829289583258987293687673902935375641600000.

Exactly 19,200 residue classes survive this sieve. The smallest possible absolute index other than 0 or 2 is

    4555830456835080181230827091710543029598714412372880553369798557121845722822212755084800000.

To convert this to a height bound, use Silverman's explicit difference estimate between the logarithmic naive x-height and the canonical height in the doubling-limit normalization. For this integral curve Δ=8414025984, j=115562131792/32867289, b₂=844. In the formula implemented by Sage, μ=h(Δ)/12+log⁺|j|/12+log⁺|b₂/12|/2+log(2)/2. The two absolute bounds are 2(h(j)/24+μ+0.961) and 2(μ+1.07), both less than 16. Since the height numerator or denominator of X(16G) has exactly 628 binary digits, h(X(16G))>400. It follows that the canonical height of G is greater than (400−16)/256=1.5. Torsion translation preserves the canonical height, so h(s)≥1.5n²−16−log 546>10^180 at every remaining index. [Silverman, “The difference between the Weil height and the canonical height on elliptic curves”](https://doi.org/10.1090/S0025-5718-1990-1035944-5) · [Sage's explicit Silverman bound](https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html)

Run python3 verify_screen.py for the finite certificate using only Python's standard library. Run sage -python curve_facts.py for the group and height data. The scalar mask is the González-Jiménez–Xarles entry 532673; their main and extended data mark the calculation incomplete. [Authors' tables](https://verso.mat.uam.es/~enrique.gonzalez.jimenez/research/tables/rudin/rudin.html)
