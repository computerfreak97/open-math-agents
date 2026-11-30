# The surface of ordered split cubic fibers

Fix $k\ge3$ distinct rational labels $i$. The surface of normalized cubics with ordered roots at these $k$ fibers has a smooth projective model $Y_k$ of general type. At four labels the model below has $c_1^2=828$ and $c_2=720$. Thus only **finitely many** complex elliptic curves can give varying completely split four-fiber templates for a given offset pattern. Together with [the genus bound](CriticalValues.md), this gives three further consequences.

* Every fixed algebraic curve in the shape plane outside those finitely many elliptic images has only finitely many rational completely split four-fiber templates.
* Four split fibers over meromorphic functions on the complex plane can vary only along the finitely many elliptic images. Five force a constant shape, even for meromorphic coefficients and roots.
* Assuming the Bombieri–Lang non-density conjecture for this surface over a number field, there are only finitely many normalized five-fiber cubic templates over that field. Four give at most finitely many exceptional points outside the finitely many elliptic images. The conjectural ingredient is the non-density of arithmetic points on a surface; the complex-curve conclusions above are unconditional.

These statements allow rational input substitutions into fixed cubics and isolated rational four-fiber configurations. The construction below starts from Pasten's compactification for square discriminants and adds the missing cube roots. [Pasten, Lemma 5.1 and Theorem 5.9](https://arxiv.org/pdf/1003.1969) · [Bogomolov, *Unstable vector bundles and curves on surfaces*](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM1978.2/ICM1978.2.ocr.pdf) · [McQuillan, *Diophantine approximations and foliations*](https://pmihes.centre-mersenne.org/articles/10.1007/BF02698862/)

## The square and cubic covers

Use the coordinates $(\tau,K)$ and the square roots $y_i^2=(\tau+i)^2-K$ from the [critical-value argument](CriticalValues.md). Over algebraically closed constants, the projective compactification $B_k$ of the ordered square roots in $[z_0:z_1:\dots:z_k]$ has $y_i=z_i/z_0$. The differences $y_i^2-y_j^2=(i-j)(2\tau+i+j)$ eliminate $\tau$ and give a smooth complete intersection of $k-2$ quadrics by Pasten's Lemma 5.1. Write $H$ for its hyperplane class and $d=2^{k-2}=H^2$. By adjunction $K_{B_k}=(k-5)H$.

The quadratic discriminant parameter $K$ vanishes on the $2^k$ lines $y_i=\epsilon_i(\tau+i)$, with independent signs. Their reduced union $D$ has class $4H$. To see the class directly, solve for $\tau$ using any two of the differences; its denominator is $z_0^2$. Hence $z_0^4K=z_0^4((\tau+i)^2-y_i^2)$ is a quartic polynomial in the homogeneous coordinates. At an ordinary point of any line $K$ has order one, since the cover of the $(\tau,K)$ plane by the $y_i$ is unramified there. The total degree of these lines is $2^k=4d$, so there is no other component.

At finite points only the two lines with opposite sign at a single label can coincide. At $\tau=-i$, the other square roots are units; local coordinates are $\tau+i,y_i$ and the two lines intersect transversely. There are $k2^{k-1}$ such nodes. At infinity the two opposite sign vectors define the same point; there are $2^{k-1}$ points. On a chart $z_1=1$, a local parameter transverse to $z_0$ is $z_2^2-z_1^2$ since all the other $z_i$ are units and the two independent coordinates determine the rest locally. The two lines through this point are transverse: in the affine chart their sign-adjusted coordinates differ by the nonzero constant $i_2-i_1$, hence in projective coordinates by its multiple of $z_0$. This also shows that the infinity hyperplane has order one at each node.

The normalized cubics are $X^3-3(K/4)X-(K/4)(\tau+i)$. For each label put
$$a_i=\frac K8(\tau+i+y_i).$$
Adjoin a cube root $u_i$ of $a_i$. The three roots are $\zeta^j u_i+(K/4)/(\zeta^j u_i)$ for $j=0,1,2$ and $\zeta$ a primitive cube root of unity. Conversely an ordered triple gives $u_i$ by the cubic Fourier resolvent, with the appropriate choice of sign for $y_i$. At the generic point of a line $\epsilon$ the valuation of $a_i$ is 1 for $\epsilon_i=1$ and 2 for $\epsilon_i=-1$, since $(\tau+i+y_i)(\tau+i-y_i)=K$. The exponent vectors modulo three are the sign vectors of the lines. They span $\mathbb F_3^k$ (subtract the vectors differing only at a single coordinate). Thus the Kummer cover has full degree $3^k$, with inertia three on each line. At a finite node the two vectors are independent for $k\ge2$ so the normalization is smooth there: after an unramified local change it is obtained by extracting the cube roots of both transverse parameters. Outside the lines there are no other finite branching divisors.

## Infinity and the canonical divisor

Blow up $B_k$ at the $r=2^{k-1}=2d$ nodes at infinity. Let $E$ be the sum of the exceptional curves and $D'=4H-2E$ the proper transform of the branch arrangement, with $H$ now denoting the pullback. On a generic point of the old infinity divisor the orders of $K$, $\tau+i$ and $y_i$ are $-4,-2,-1$. Hence each $a_i$ has order $-6$. At a generic point of each exceptional curve the orders are $-2,-1,-1$. Here the leading parts of $\tau+i$ and $y_i$ do not cancel identically: their sum vanishes to additional order only in the direction of one of the two branch lines. Thus each $a_i$ has order $-3$ at the exceptional curve. Both orders are divisible by three and contribute no generic inertia. Equivalently the two line vectors at infinity cancel. Now the only crossings of branch components are the finite nodes with independent vectors. After extracting cube roots of local units étale locally, normalization gives independent cube-root coordinates at their crossings and a single such coordinate along smooth branch. This produces a smooth projective Kummer cover $Y_k\to B_k'$.

The canonical divisor is the pullback of
$$K_{B'_k}+\tfrac23D'=(k-\tfrac73)H-\tfrac13 E
=(k-\tfrac83)H+\tfrac13(H-E).$$
Here $H-E$ is effective, being the proper transform of infinity. The first term is big for every $k\ge3$. This proves general type.

## Chern numbers and the four-label exceptional curves

The Chern class $(1+H)^{k+1}/(1+2H)^{k-2}$ gives $e(B_k)=d(k^2-7k+16)/2$. Blowing up adds $r=2d$. Write $L=2^k=4d$ for the number of branch lines and $M=k2^{k-1}$ for their remaining transverse intersections. The union of their smooth open parts has Euler number $2L-2M$. Over it the fiber has $3^{k-1}$ points, over the $M$ nodes it has $3^{k-2}$, and elsewhere it has $3^k$. Consequently
$$
\begin{aligned}
\frac{c_1^2(Y_k)}{3^k d}&=(k-7/3)^2-2/9,\\
\frac{c_2(Y_k)}{3^k d}&=\frac{e(B_k)+2d-(2/3)(2L-2M)-(8/9)M}{d}
=\tfrac12 k^2-\tfrac{47}{18}k+\tfrac{14}{3}.
\end{aligned}$$
Their difference, in the same normalization, is $(9k^2-37k+10)/18>0$ for $k\ge4$. At four labels the difference is 108. Bogomolov's theorem for surfaces of general type with positive second Segre number gives only finitely many rational or elliptic curves on the surface. The preceding differential excludes any rational curve with varying nondegenerate four-fiber shapes. McQuillan's theorem places the image of any nonconstant entire curve in an algebraic curve, whose normalization has genus at most one. A meromorphic split template gives an entire map to the smooth projective model after resolving its maps across isolated points by meromorphicity on its one-dimensional source. On a curve image its ordered roots are the restrictions of the universal root coordinates. The exceptional boundary does not represent a varying nondegenerate cubic. The genus argument then treats five labels as stated.

For a number field one may extend constants to contain $\sqrt{-3}$ and $\zeta$ to use the displayed model. Rational roots supply the ordered points via their Vandermonde and Fourier resolvents. Non-density leaves only finitely many proper algebraic curves and exceptional points; Faltings disposes of the curves of geometric genus above one. This deduction uses the number-field conjecture explicitly. [Chern and arrangement arithmetic replay](surface_checks.py)

## An explicit bound at four labels

Let $C$ be one of the varying irreducible genus-one curves on $Y_4$, possibly singular. Its canonical degree $a=K_{Y_4}\cdot C$ is positive: on its non-boundary image $H-E$ is effective and $H$ has positive degree. Miyaoka's orbibundle inequality, Theorem 1.3(ii), needs only nonnegative Kodaira dimension here. Substituting genus one gives
$$2a^2\le(3c_2-K^2)(C^2+3a)\le1332(a^2/828+3a).$$
The last inequality is Hodge index for the positive-square canonical class. It yields **$a\le10212$**. Since $K_{Y_4}$ is the pullback of $(4/3)H+(H-E)/3$, the pulled-back hyperplane degree on $C$ is at most **7659**. Thus every possible varying four-split elliptic family maps onto one of the finitely many exceptional curves, whose primitive image on the square-root surface has projective degree at most 7659. This bounds the geometric curves, independently of a parameterization or isogeny. [Miyaoka, Theorem 1.3(ii)](https://ems.press/content/serial-article-files/41034)
