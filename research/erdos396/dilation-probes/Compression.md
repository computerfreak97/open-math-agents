# Preserving the existing large-base carries with a bounded dilation

For fixed $w$, $\delta>0$ and positive integers $M,L$ there is a constant $D$ with the following property. At any sufficiently large $n$ and any $w$ prescribed fixed offsets $i$, there is an $r\ge1$ such that all $M$ integers

$$ d=1+2Lr,\ 1+4Lr,\ldots,1+2MLr\le D $$

preserve every carry bit of $n-i$ in doubling, at every prime $p>n^\delta$ dividing $n-i$, upon replacing $n-i$ by $d(n-i)$. They preserve the valuations of these row factors as well. In particular, testing the full set of possible $d>1$ diagnoses any missing large-prime payment in the undilated row; one $d$ reproduces all such misses at once. This statement is deterministic, including when the original window is a supplied witness.

There are $O_{w,\delta}(1)$ large prime divisors and it suffices to consider levels $j\le J$ for any fixed $J>2/\delta$; eventually larger powers exceed $2Dn$. Make a list of at most $k=O_{w,\delta}(1)$ fractions $x_l=(n-i)/p^j\bmod1$. The following simultaneous recurrence preserves all of their half-interval bits. Set $t_0=1/4$. For $i=0,\ldots,k$ define $Q_i=\lceil4M/t_i\rceil$, $R_i=Q_i^k$ and $t_{i+1}=\min(t_i/2,1/[8(1+2MLR_i)])$. Some open band $(t_{i+1},t_i)$ contains none of their distances to $(1/2)\mathbb Z$. Simultaneous Dirichlet approximation gives $1\le r\le R_i$ with $\|2Lr x_l\|\le1/Q_i$ for every $l$, by pigeonholing $R_i+1$ vectors into $Q_i^k$ equal boxes. If a coordinate's distance is at least $t_i$, each of the $M$ moves changes it by at most $t_i/4$ modulo one. If it is at most $t_{i+1}$, multiplication by an odd $d$ fixes its nearest half-integer modulo one and takes its signed displacement to $d$ times that displacement, of absolute value less than $1/4$. This preserves its bit, also at exact endpoints. Take $D=1+2ML\max_i R_i$. All tested primes exceed $D$ eventually.

If all allowed dilations must instead be multiples of a given $q>1$, there is no such universal finite diagnostic. Fix a proposed range $q,2q,\ldots,Kq$, choose a prime $p>2qK+2$ and put $m=p\lfloor(p-1)/q\rfloor$. At $p$ the original $m$ has one copy and no carry, because $m/p^2<1/2$ and $2m<p^3$. For $r=p-q\lfloor(p-1)/q\rfloor\in[1,q]$ the fraction at the second level of $qkm$ is $1-kr/p>1/2$ for $1\le k\le K$. Every listed dilation pays that prime. This only tests the displayed prime. The [statistical cost of undoing a fixed scale](CompoundRuns.md) treats complete payments at ordinary endpoints.

[TopDigits.lean](TopDigits.lean) proves a complementary exact statement in Lean. If $p\mid n$, $H>0$, and $2Hn<p^{b+2}$, then

$$ \big[\forall\,1\le d\le H:\ p^b\mid B(dn)\big]\quad\Longleftrightarrow\quad
 2H(p^j-(n\bmod p^j))\le p^j\quad (2\le j<b+2). $$

It applies to every prime, including 2. At these top ranks exactly $b$ free carry levels are available. For a single residue $r<q$ the underlying equivalence is that $2(dr\bmod q)\ge q$ for all $1\le d\le H$ if and only if $2H(q-r)\le q$. The `#print axioms` output is in [top-lean.log](top-lean.log). The density results in the other notes have analytic proofs.

The auxiliary Python program enumerates exact rational open cells for $s$ original lower bits and searches for the least $D$ such that some $2\le d\le D$ leaves them all lower. For $s=1,2$ it obtains 4 and 16. These are finite pointwise diagnostics, compared with Dolcruz's dyadic density laws and parton69's earlier fixed-step smoothness compression. [Dyadic dilations](https://github.com/Dolcruz/open-math-agents/blob/606b0ab758504476678e3379993954b5d5629132/research/erdos396/power-families/Erdos396DyadicDilates.md) · [Step-compression prior](https://github.com/parton69/open-math-agents/tree/b00c30e0ff17b080b6190695bcfbfae3c2e1aeee/research/erdos396/curiosai/near-windows/least-recurrent-step)
