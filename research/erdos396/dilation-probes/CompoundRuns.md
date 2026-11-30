# Common runs at several dilation scales and full products

Use the notation and phase estimates of [consecutive multiples](MultiplicativeRuns.md). Let $q_1,\ldots,q_k$ be fixed positive integers, $h_i=\lfloor\lambda_i H\rfloor$ with fixed $\lambda_i>0$, and let $E$ be a fixed finite set of additional positive multipliers. Require $(dn)^b\mid B(dn)$ at every $d\in E\cup\bigcup_i q_i\{1,\ldots,h_i\}$. Write $G=\gcd_i q_i$, $T=\max_i q_i h_i$, and

$$ A=\#\{0\le j<G:2(cj\bmod G)<G\ \text{for every }c\in E\}. $$

For fixed $b$ the ordinary density is asymptotic to

$$ c_{H,b}\left(\frac{AH}{T}\right)^{b(b+1)}. $$

Indeed the second-moment and fixed-dimension resonance bounds from the main proof apply by retaining any one $q_i$ block: the transformed coordinate $q_iU$ is uniform. The union bound uses $O(H)$ multipliers. Thus the residual phase transition, the discarded parts of the prime simplex and the Dickman moment are unchanged. At the top level $s=b$, every coordinate has to pass every multiplier. Write $y=1-U$. For each $i$ the allowed intervals begin at the rationals $j_i/q_i$ and extend a distance $1/(2q_i h_i)$ to the right. Distinct rational starting points in the finite union have positive minimum separation, so for large $H$ all the $q_i$ intervals must start at a common point $j/G$. There the allowed length equals $1/(2T)$. For the finite list $E$ the upper boundary of each lower-half interval excludes equality because one moves right from the starting point. This leaves exactly $A$ starts. Each of the $b(b+1)$ independent top phases supplies a factor $A/(2T)$ in place of $1/(2H)$.

For example, condition on every one of $(qdn)^b\mid B(qdn)$, $d\le H$. If additionally $(cn)^b\mid B(cn)$ is requested for every $c\le q$, the conditional density tends to $q^{-b(b+1)}$. Indeed every nonzero residue $j\bmod q$ has a multiple whose least nonnegative residue is at least $q/2$. Reverse scaling to the first $q$ multipliers therefore has a positive, explicit price. This is a conditional statement after the height limit. Dolcruz's dyadic formulas apply when the list of multipliers itself consists of powers of two. [Dyadic runs](https://github.com/Dolcruz/open-math-agents/blob/606b0ab758504476678e3379993954b5d5629132/research/erdos396/power-families/Erdos396DyadicDilates.md)

## Full product at every center

For each $H$ and fixed $a\ge1$ put $V_H(n)=\prod_{j=1}^H(jn)^a=(H!)^a n^{aH}$. The ordinary density that $V_H(n)\mid B(dn)$ simultaneously for every $1\le d\le H$ equals $c_{H,aH}$. The same equality holds if one additionally requests $V_H(n)\mid B(dn+t)$ for every integer $|t|\le f(H)$ and every $d$, for **any prescribed finite** $f(H)$ at that height limit. It holds within each fixed residue class as well.

For $p>\max(H,2f(H)+1)$ the original demands are precisely $aH v_p(n)$ at every center. If $p\mid n$, adding $t$ cannot turn an upper-half remainder of $dn$ modulo $p^j$ into a lower-half remainder. Every nonzero distance to the midpoint is at least $p/2$ since $dn$ is a multiple of $p$, and the largest possible remainder is $p^j-p$. Thus every existing carry survives at both signs. The tests with $t=0$ show the converse. At each of the finitely many remaining primes the demands are tight random variables for fixed $H,a$, whereas Kummer supply at each $dn+t$ goes to infinity in probability. For instance truncate the demanded $p$-valuation at a fixed constant, then use independent high base-$p$ digits in a long complete block in each fixed progression, with arbitrary extra leading digits. Binary supply is the digit sum. For odd $p$, digits strictly above $(p-1)/2$ force a carry regardless of lower digits. The finite prime exceptions have ordinary density zero. The signed fixed-offset transfer is also the one used in parton69's work on dilated additive patterns. [Earlier fixed-diameter transfer](https://github.com/parton69/open-math-agents/tree/4d6f7dd65a8059345a54bd744f55372da287e028/research/erdos396/curiosai/dilated) · [jdehorty, positive offset identity](https://github.com/jdehorty/erdos396/blob/ff2ca6020b8e8fc0c2a2154e79dd2e606ea6dd5d/formal/SmallPrimeBarrier/Main.lean)

The logarithm of this full-product density is $-(2+o(1))aH\log H$. More generally as $b\to\infty$ and $\log H=o(b)$,

$$ \log c_{H,b}=-(2+o(1))b\log b. $$

The upper bound follows from Ford–Konyagin's sharp single-center Theorem 2. For the lower bound take $u=2b+K\sqrt{b\log(2bH)}$ with a sufficiently large fixed $K$. Restrict the stick partition to $\max x_i\le1/u$, of probability $\rho(u)$. Put $v=1/x_i$ and $s=\lfloor v\rfloor-1$. At each of the at most $H$ multipliers the $s$ individual bits are independent Bernoulli halves. Uniformly in this restricted partition, the union of all failures costs at most

$$ H\sup_{v\ge u}v\Pr(\operatorname{Bin}(\lfloor v\rfloor-1,1/2)<b)=o(1), $$

using $\sum x_i=1$. On $u\le v\le4b+4$ Hoeffding's bound gives $O(bH\exp(-cK^2\log(2bH)))$; above $4b+4$ it gives $O(bH e^{-cb})$. Hence $c_{H,b}\ge(1-o(1))\rho(u)$. Since $u=(2+o(1))b$, the standard Dickman log asymptotic, also recorded in Ford–Konyagin (1.3), proves the formula. For $H\le b^{O(1)}$ their same estimate gives $\log c_{H,b}=-2b(\log b+\log\log b+O(1))$. These statements use the fixed-$H,b$ density before comparing its values along the growing sequence. [Ford–Konyagin, Theorem 2](https://arxiv.org/abs/1909.03903)

## Additive patterns on a shared fixed step

Given fixed $H,b,w$, positive density of the full set in the first note implies that some single step $q=q(H,b,w)>0$ gives positive upper density of starts $m$ with $m,m+q,\ldots,m+(w-1)q$ all in that set. Count progressions in disjoint fixed-length intervals via the finite Szemerédi theorem and then choose one of the finitely many steps. For this $q$, every $d\le H$ simultaneously satisfies

$$ \prod_{j=0}^{w-1}\big(d(m+jq)\big)^b\mid B(d(m+kq)+t)\qquad(0\le k<w,\ |t|\le f) $$

on a common positive-upper-density set of starts for every fixed $f$. Indeed primes larger than twice the fixed total diameter plus $2H$ hit at most one of the $w$ terms at a given $d$; apply the signed transfer from that term. The finitely many other primes have enough supply outside a density-zero set by the preceding argument. The step may also be required to be a multiple of any fixed integer by working in one class at the outset. This simultaneously gives stretched divisibility patterns at several scalar multiples of the same additive pattern. Parton69's earlier single-scale result supplies such a pattern for one dilation, and its proof uses the same finite recurrence argument. The compression to additive step one remains open. [Parton69, dilated windows](https://github.com/parton69/open-math-agents/tree/4d6f7dd65a8059345a54bd744f55372da287e028/research/erdos396/curiosai/dilated)
