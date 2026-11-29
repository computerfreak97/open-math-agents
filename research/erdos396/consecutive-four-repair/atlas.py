"""Replay analytic lower bounds for all four-position subsets with rational intervals."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from itertools import combinations
from math import gcd, isqrt
from pathlib import Path
from runpy import run_path

here = Path(__file__).resolve().parent
cost = run_path(str(here/'check.py'))
prior = run_path(str(here.parent/'prescribed-three-full'/'check.py'))
scale = 10**12

def enclose(pair):
    lo,hi=pair
    return F(lo*scale//1,scale), F(-(-hi*scale//1),scale)

S0,S1=enclose(cost['shells'](F(1,2)))
s0,s1=enclose(cost['shells'](F(1,3)))
h0,h1=enclose(cost['log_bounds'](F(3,2)))
k0,k1=enclose(cost['log_bounds'](F(4,3)))

log2=h1+k1
rho = F(19,10**6)
assert prior['prior']['integer_dickman_lower'](6) > rho
triple = {}
for line in (here/'triple-templates.tsv').read_text().splitlines():
    d,e,m,a,b,c,x=map(int,line.split())
    assert a*a+m*d==b*b and a*a+m*e==c*c and 0<a<b<c
    triple[d,e]=(m,a,x)
four = {}
for line in (here/'four-templates.tsv').read_text().splitlines():
    d,e,f,m,a,x=map(int,line.split())
    four[d,e,f]=(m,a,x)

def square(D):
    return D>0 and isqrt(D)**2==D

@cache
def geometry(m,a,x,i):
    assert m>=1 and 0<=x<m and (x*x-a*a)%m==0
    D=[a*a+m*(j-i) for j in range(19)]
    return D

def signed_cost(m,x,r):
    return prior['signed_loss'](m,gcd(x-r,m),r>0)

@cache
def star(m,a,x,i,jset):
    D=geometry(m,a,x,i)
    assert all(square(D[j]) for j in jset)
    w={r:signed_cost(m,x,r) for j in jset for r in (isqrt(D[j]),-isqrt(D[j]))}
    return D,w

@cache
def candidates(q):
    items=[]
    for t in combinations(q,3):
        i,j,k=t
        m,a,x=triple[j-i,k-i]
        D,w=star(m,a,x,i,t)
        missing=next(j for j in q if j not in t)
        if 0 in D:
            continue
        top=max(w.values());total=sum(w.values());delta=top*h0+(S0-s1)/2
        base=1-6*S1-total*(h1+k1/2)+delta*(5*S0+(total-top)*h0)
        R=sum(1+square(D[j]) for j in range(19) if j not in q)
        if square(D[missing]):
            two=base-2*S1+delta*2*S0
            items.append((None,two,two,R,'three plus split'))
        else:
            base+=top*h0*s0
            three=base-S1
            two=three-k1/4
            one=two-h1/2
            items.append((one,two,three,R,'three plus irreducible'))
    i=q[0]
    key=tuple(j-i for j in q[1:])
    if key in four:
        m,a,x=four[key]
        D,w=star(m,a,x,i,q)
        if 0 not in D:
            R=sum(1+square(D[j])for j in range(19)if j not in q)
            vals=sorted(w.values(),reverse=True)
            total,top,next_top=sum(vals),vals[0],vals[1]
            rem=total-top
            delta=next_top*h0+(S0-s1)/2
            direct=1-8*S1-rem*(h1+k1/2)+delta*(7*S0+(rem-next_top)*h0)
            conditional=1-7*S1-(rem-next_top)*log2-F(13,4096)
            items.append((direct,direct,direct,R,'split reserve'))
            items.append((rho*conditional,rho*conditional,rho*conditional,rho*R,'split smooth'))
    return items

def summarize(beta):
    common_loss=enclose(cost['shells'](beta))[1] if beta else F(0)
    all_rows=tuple(combinations(range(19),4))
    counts=[0,0,0]
    worst=[F(1),F(1),F(1)]
    exceptions=[]
    for q in all_rows:
        records=candidates(q)
        for j in range(3):
            best=max((e[j]-e[3]*common_loss for e in records if e[j] is not None),default=F(-1))
            if best>0:
                counts[j]+=1
                worst[j]=min(worst[j],best)
            elif j==1:
                exceptions.append(tuple(v-q[0]for v in q))
    print('with all nineteen through endpoint power',beta/2,'counts',counts)
    print('lower bounds',*[float(v)for v in worst],'two-prime exceptions',Counter(exceptions))
    assert counts[2]==3876
    assert counts[1]>=3865 and set(exceptions)<={(0,5,6,8)}
    return counts,worst

if __name__=='__main__':
    assert len(triple)==153
    counts,worst=summarize(F(0))
    assert counts==[2240,3865,3876]
    assert worst[1]>F('.00946') and worst[2]>F('.01951')
    counts,worst=summarize(F(1,7))
    assert counts[0]==2240 and worst[0]>F('.00000149')
    counts,worst=summarize(F(1,5))
    assert worst[1]>F('.004304') and worst[2]>F('.014003')
    q0=(0,5,6,8)
    special=[]
    for i in range(11):
        q=tuple(i+j for j in q0)
        D,w=star(408,19,151,i,q[:3])
        assert [w[r] for r in (19,-19,49,-49,53,-53)]==[F(1,2),0,0,F(1,4),F(3,4),0]
        assert D[q[3]]==3625 and all(D)
        R=sum(1+square(D[j])for j in range(19)if j not in q)
        floor=(1-6*S1-F(3,4)*(h1+k1/2)-S1-k1/4-h1/2
               +(h0/2+(S0-s1)/2)*(5*S0+h0/4)+h0*s0/2
               -R*enclose(cost['shells'](F(1,5)))[1])
        special.append(floor)
    print('two allowed on separate rows for the eleven remaining sets',float(min(special)))
    assert min(special)>F('.05029')
