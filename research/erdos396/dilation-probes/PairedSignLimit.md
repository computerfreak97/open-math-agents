# Why the two first-three-row signed certificates do not propagate together

The [paired-center argument](PairedQuarticCenters.md) can be attempted with an arbitrary nonzero rational displacement $a$. Write $u=(s^2-73)/(2a)$ and $x_\pm=u\pm s$. Consider integer $s,u,x_\pm$ along a fixed parameter class with $x_\pm^2\equiv1\pmod{24}$ and $24N_\pm=x_\pm^2-1$. Their common fourth-row quadratic differs from $u$ only by a fixed scalar. Complementarity of the two principal second-digit phases requires $2u^2/24$ integral, that is $6\mid u$.

Under this condition the elementary signed-square prescription cannot pay the first three rows at high primes on **both** centers. The prescription at an outer root $c\in\{-7,-5,-1,1,5,7\}$ uses the signed square $(x_\pm-c)^2\bmod24$ or else a rational linear splitting of the associated quadratic. The leading second-digit residue at $p\mid x_\pm-c$ is $(x_\pm-c)^2\bmod24$ since $p^2\equiv1\bmod24$. The correction $(2c x_\pm-c^2-1)/(24p^2)$ has the sign of $c$ for large positive endpoints $x_\pm$. Hence the sufficient test accepts residues $>12$, residue 12 for $c>0$, and 0 for $c<0$.

Because $x_++x_-=2u\equiv0\bmod12$, their possible unordered residue pairs modulo 12 are $\{1,11\}$ or $\{5,7\}$. Direct enumeration gives the following outer $c$ values for which rational splitting would be needed at one or both centers.

| Residues | Required split roots | Affinely normalized square indices |
|---|---|---|
| $1,11$ | $-7,-5,-1,1$ | $0,1,3,4$ |
| $5,7$ | $-7,-5,-1,5,7$ | $0,1,3,6,7$ |

Indeed the inner quadratic at either orientation splits over the rationals exactly when $a^2+73+2ac$ is a rational square. These square values would lie in one nonconstant arithmetic progression indexed by $c$. Clearing common square denominators turns them into integer squares. The first pattern is impossible by González-Jiménez and Xarles, Proposition 5. In the second pattern five squares occur in eight terms. Their Theorem 1 (SS) gives the sole normalized progression $1+24n$ at length eight, with index set $\{0,1,2,5,7\}$ or its reflection $\{0,2,5,6,7\}$. Both differ from the required set. This eliminates the proposed conjunction for every rational $a$, including negative steps after reversal. The argument concerns these particular high-prime signed certificates. The requirement that both actual binomials pay their earlier rows can still hold on individual parameters. [González-Jiménez–Xarles, Theorem 1 and Proposition 5](https://arxiv.org/pdf/1301.5122)
