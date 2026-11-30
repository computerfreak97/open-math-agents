"""Exact factor, Kummer class, and cofactor sieve budgets on Curio's octic."""
from fractions import Fraction as F
from functools import cache
from math import comb, gcd, lcm
from pathlib import Path
from runpy import run_path
import sympy as sp

s=sp.symbols("s")
t=(73*s*s-7093)/180
N=sp.Poly(sp.cancel(((t*t-109)**2-144)/3456),s,domain=sp.QQ)
families=[[g for g,e in sp.factor_list(N-j)[1]] for j in range(19)]
assert [len(fs) for fs in families[:4]] == [3,4,3,4]
assert sum(map(len,families)) == 33
for fs in families:
    for g in fs:
        if g.degree()==2:
            assert all(N.diff().rem(g**h).degree()>=h for h in range(1,8))
        else:
            assert all(N.diff((s,h)).rem(g).degree()>0 for h in range(1,8))
        assert all(not N.diff((s,h)).rem(g).is_zero for h in range(1,8))
log_hi=run_path(str(Path(__file__).resolve().parents[1]/"fixed-shift"/"check.py"))["log_bounds"]

@cache
def low(copies):
    ans=F(1,2**90)
    for m in range(8,145):
        n=m-1
        ans += F(sum(comb(n,j)for j in range(copies)),2**n)*log_hi(F(m+1,m))[1]
    assert sum((F(sum(comb(n,j) for j in range(copies)),2**n) for n in range(144,300)),F(1,2**160))<F(1,2**90)
    return ans

def signed(g):
    out=[]
    for j in (2,3,4):
        rem=N.rem(g**j)
        x=-rem.eval(3329)%1
        out.append((F(int(sp.numer(x)),int(sp.denom(x))),int(sp.sign(rem.LC()))))
    return out

def misses(row):
    m=lcm(*(a.denominator for a,sgn in row))
    counts=[0]*(len(row)+1)
    for u in range(m):
        if gcd(u,m)>1:continue
        counts[0]+=1
        for i,(a,sgn) in enumerate(row):
            d=a.denominator
            val=a.numerator*pow(u,i+2,d)%d
            if 2*val>d or 2*val==d and sgn>0 or val==0 and sgn<0:break
            counts[i+1]+=1
    return [F(x,counts[0])for x in counts]

def weighted_classes(g):
    row=signed(g)
    if row[0][0]==F(38902,820125):
        # The new 2^7 in the third digit contributes uniform odd cubic residues.
        # The next modulus adds a factor of three, with unit fourth-power slope.
        assert row[1][0].denominator==2**7*3**10*5**4
        assert row[2][0].denominator==3*row[1][0].denominator
        a=misses(row[:1])[1]
        return [F(1),a,a/2,a/3]
    assert lcm(*(a.denominator for a,sgn in row)) <=33750
    return misses(row)

def upper(g,initial):
    cs=weighted_classes(g)
    turning={j:F(N.rem(g**j).degree(),j) for j in range(2,9)}
    xs=sorted({1+initial,F(2)}|{x for x in turning.values() if 1+initial<x<2})
    theta=F(7,64)
    k=(F(1,2)-theta*(1+initial))/(1-2*theta)
    first=2*initial/k
    if turning[2]==1 and not cs[1]:first=0
    cost=first
    for a,b in zip(xs,xs[1:]):
        beta=(a+b)/2
        active=sum(beta<x for x in turning.values())
        frozen=sum(beta>turning[j] for j in (2,3,4))
        cost+=2*cs[frozen]*log_hi((b-1)/(a-1))[1]/2**active
    return cost

if __name__=="__main__":
    for m,four,nineteen in ((1,'.976537','.944694'),(2,'.792768','.511526'),(3,'.146660',None)):
        assert 1-14*low(m)>F(four)
        if nineteen is not None:
            assert 1-33*low(m)>F(nineteen)
        print(m,'copies; four-row lower',float(1-14*low(m)),'nineteen-row lower',
              float(1-33*low(m)) if nineteen is not None else 'no positive bound')
    # Optimize the initial spectral interval separately at the two centered signed proportions.
    u1=[upper(g,x)for g,x in zip(families[1],(F(1,96),F(1,192),F(1,128),F(1,128)))]
    u3=[upper(g,F(1,128))for g in families[3]]
    for j,us in ((1,u1),(3,u3)):
        for g,q in zip(families[j],us):
            print("row",j,g.as_expr(),"signed",weighted_classes(g),"upper incidence",float(q))
    all_low=1-33*low(1)
    chosen=u3[0]+u3[2]+u3[3]
    possibilities=[
        ("row 3, one prescribed possible exception",all_low-chosen,F(".11")),
        ("row 1 full; one complete fourth-row quadratic",all_low-sum(u1)-u3[0],F(".001")),
        ("row 1 at most one prescribed; row 3 at most one",all_low-min(u1[:2])-sum(u3)/2,F(".1")),
        ("row 1 full",all_low-sum(u1),F(".22")),
        ("row 3 at most one",all_low-sum(u3)/2,F(".3")),
    ]
    for name,margin,claim in possibilities:
        assert margin>claim,(name,float(margin),claim)
        print(name, float(margin))
