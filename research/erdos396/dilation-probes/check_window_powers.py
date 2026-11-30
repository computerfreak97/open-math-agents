"""Rational costs for several complete valuations in the octic low-prime range."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import comb,gcd,lcm
from pathlib import Path
from runpy import run_path

here=Path(__file__).resolve().parents[1]
o=run_path(str(here/'nested-seven'/'check_seven.py'))
bound=run_path(str(here/'fixed-shift'/'check.py'))['log_bounds']
M=o['M']
roots=(-13,-11,11,13)
assert sum(map(len,o['types']()))==37
for row in o['types']():
    for g,levels in row:
        if g.degree()==2:
            assert all(o['P'].diff().rem(g**h).degree()>=h for h in range(1,8))
        elif g.degree()>2:
            assert levels==tuple(range(1,8))

def binlo(n,k):
    return F(sum(comb(n,i) for i in range(min(n+1,max(0,k)))),2**n)

@lru_cache(None)
def signed_distribution(v,r,num):
    cuts=o['signed'](v,r)[:num]
    mod=lcm(*(M//gcd(c,M)for j,c,s in cuts))
    units=[u for u in range(mod) if gcd(u,mod)==1]
    ds=Counter(sum(o['passed'](c*pow(u,j,M)%M,M,s)for j,c,s in cuts)for u in units)
    return [(k,F(t,len(units))) for k,t in ds.items()]

@lru_cache(None)
def shell(v,b,ell):
    d=int(8/b)-1
    h=sum(b>F(i,i+1)for i in range(1,8))
    loss=33*binlo(d,ell)
    for r in roots:
        loss+=sum(fr*binlo(d-h,ell-sg) for sg,fr in signed_distribution(v,r,h))
    return loss

def cost(v,B,ell):
    cuts=sorted({F(1,16),B}|{F(i,i+1)for i in range(1,8) if F(i,i+1)<B}|
                {F(8,i)for i in range(8,129) if F(1,16)<F(8,i)<B})
    ans=F(1,2**83)
    # Before beta=1/16, use all n>=127 levels.
    assert ell<=7 and 37*sum((binlo(i,ell)*F(1,i) for i in range(127,350)),F(1,2**230))<ans
    for left,right in zip(cuts,cuts[1:]):
        ans+=shell(v,(left+right)/2,ell)*bound(right/left)[1]
    return ans

if __name__=='__main__':
    for ell in range(1,8):
        results=[]
        for beta in (F(1),F('.99'),F('.95'),F('.9'),F('.8'),F('.7'),F('.6'),F('.5')):
            margin=1-cost(69,beta,ell)
            if margin>0:
                results.append((beta,float(margin)))
        print(ell,results[:2])
    cases=[(1,F(1),F('.94425')),(2,F(1),F('.49472')),(2,F('.99'),F('.51561')),
           (3,F('.8'),F('.32283')),(4,F('.6'),F('.60109')),
           (5,F('.5'),F('.66616')),(6,F('.5'),F('.05669'))]
    for copies,beta,margin in cases:
        assert 1-cost(69,beta,copies)>margin
    # For the extra interval [beta,1], sum directly with both endpoints.
    def single_interval(beta):
        cuts=sorted({beta,F(1)}|{F(8,n)for n in range(8,250)if beta<F(8,n)<1})
        return sum(bound(hi/lo)[1]/2**(int(8/((hi+lo)/2))-1)for lo,hi in zip(cuts,cuts[1:]))
    gamma=F(1,128)
    sieve_level=(F(1,2)-F(7,64)*(1+gamma))/(1-F(14,64))
    available=1-F(str(o['far'](123,1+gamma)))-4*gamma/sieve_level
    assert available>F('.10360')
    for copies,beta,claimed in [(2,F('.75'),F('.00217')),(3,F('.55'),F('.04990')),
                                  (4,F('.5'),F('.00618'))]:
        margin=F('.10360')-cost(123,beta,copies)-4*single_interval(beta)
        assert margin>claimed
        print('complete 10 and',copies,'copies of every low demand through',str(beta/8),float(margin))
