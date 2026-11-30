# All four-site split cubic templates over the first sixteen primes

Let $D$ be a nonzero 53-smooth integer and $F$ a monic integer cubic. Among the nineteen fibers $F(X)=a+jD$, $0\le j\le18$, **at most four split into rational linear factors**. If four split, their sites, up to translation and reversal, are exactly one of
$$\{0,4,7,11\},\qquad \{0,2,11,13\}.$$
Each site pattern comes from **one** normalized cubic template. Both are realized, with integer roots throughout the four listed fibers:

| Sites | Polynomial and levels |
| --- | --- |
| $0,4,7,11$ | $X^3-91X=-330+60j$ |
| $0,2,11,13$ | $X^3-589X=-5460+840j$ |

The two positive examples were already found by bounded cubic searches. The classification covers every coefficient and root height for this prime support. The same statement holds over the ring of rationals integral outside the first sixteen primes when the leading coefficient and step are units there. It applies in particular to the sign and centering choices in searches for a fourth consecutive cubic fiber. [Earlier cubic construction and scope](../cubic-prescribed-repair/README.md) · [Complete two-fiber normalization and primary table](README.md)

## Exhaustion of the patterns

Translate the first chosen label to zero, divide the three remaining offsets by their gcd, and reflect if necessary. The gcd and the difference between the first two sites are integers between one and 18 and hence are units at all primes outside our support. Therefore the unit-step normalization still applies to the first two chosen fibers. There are 381 resulting patterns $(0,a,b,d)$ with $d\le18$. Test the additional labels $b/a,d/a$ in the [two binary parameters](README.md#normal-form-for-two-completely-split-fibers).

The first implementation tested each pattern at the 32 primes from 59 to 223 using the complete von Känel–Matschke table. All but the two displayed patterns have zero survivors. Each of those two gives six labelings. An independent direct polynomial evaluation at all elements of the 32 fields, counting repeated roots using the first and second derivatives, gives the same twelve rational pairs. For its second-stage check it also uses the following symmetry. Interchanging $s_2,s_3$ sends $x=-d_{22}$ to $-d_{23}=t$ and sends $t=d_{12}/(1-x)$ to $d_{13}/(1-t)=x$. Thus an admissible $t$ must have its *canonical* unit-solution representative among the admissible first representatives for that pattern. This removes most of the second-coordinate enumeration.

Finally compare the rational invariants $(\tau,K)$ of each surviving pair with the displayed integral examples, using the first two chosen sites as 0 and 1. They agree for every survivor, hence give the same normalized cubic by the rational input scaling in the [critical-value argument](../cubic-prescribed-repair/CriticalValues.md). Both surviving primitive diameters exceed nine, so no nontrivial integral dilation can fit inside nineteen sites. Checking the four-subsets of every five-site mask then excludes five. This uses the completeness of the authors' $S$-unit table; the two independent screens and the final invariant comparisons are exact finite calculations. [von Känel–Matschke data and paper](https://bmatschke.github.io/solving-classical-diophantine-equations/) · [Complete sieve output](atlas.log) · [Independent output](atlas-independent.log)

Use the unchanged pinned input from the [download instructions](README.md#screening-and-independent-replay). The C++ invocation for this atlas is `./sieve units53.txt 53 --atlas`. The independent replay is `python3 atlas_verify.py units53.txt`, and `python3 finish_atlas.py` checks the surviving rational identities and all five-site masks against the saved text log.
