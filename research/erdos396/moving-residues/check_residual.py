"""Exact simplex integrals for three macroscopic prime factors at one row."""
from fractions import Fraction as F
from math import factorial, comb
from itertools import product
from pathlib import Path
from runpy import run_path

here=Path(__file__).resolve().parent
base=run_path(str(here/'check.py'))
third=F(1,3)
def box(m,cut,depth=12):
    # m specified coordinates exceed 1/3, all three exceed the base cutoff.
    starts=[third]*m+[cut]*(3-m)
    radius=1-sum(starts)
    if radius<=0:return F(),F()
    assert radius/min(starts)<1
    acc=F()
    for k in range(depth+1):
        weight=sum(F(factorial(i)*factorial(j)*factorial(k-i-j),
                     starts[0]**i*starts[1]**j*starts[2]**(k-i-j))
                   for i in range(k+1) for j in range(k-i+1))
        term=weight*radius**(k+3)/(factorial(k+3)*factorial(3)*starts[0]*starts[1]*starts[2])
        acc+=term*(-1)**k
    return acc-term,acc

def triple(cut,failures):
    lo=hi=F()
    for above in range(4):
        # Exactly this set of coordinates is above 1/3.
        l=u=F()
        for k in range(4-above):
            x,y=box(above+k,cut)
            m=comb(3-above,k)*(-1)**k
            l+=m*(x if m>=0 else y)
            u+=m*(y if m>=0 else x)
        probs=[F(1,2)]*above+[F(1,4)]*(3-above)
        pr=sum(__import__('math').prod(p if bit else 1-p for bit,p in zip(bits,probs))
               for bits in product((0,1),repeat=3) if sum(bits)>=failures)
        lo+=comb(3,above)*pr*l
        hi+=comb(3,above)*pr*u
    return lo,hi

def cutoff(c):
    d=base['cert']
    old=list(map(F,d['bands']))
    new=list(map(F,['.06','.159984','.19998','.239976','.279972',c]))
    assert all(x>=y for x,y in zip(new[:-1],old[:-1]))
    cost=max(sum(k*x for k,x in zip(degs,new[1:])) for degs,coef in d['co'] if coef)
    assert cost<=F('0.9999')
    d['bands']=list(map(str,new))
    try:return base['shortened'](F(1))
    finally:d['bands']=list(map(str,old))

if __name__=='__main__':
    s=F('.319')
    for f in range(4):
        lo,hi=triple(s,f)
        assert hi-lo<F(1,10**14)
        print('19 times triple mass',f,float(19*lo),float(19*hi))
    for c,fail,claim in [('.319',0,'.0000483'),('.3192',2,'.0002101'),
                         ('.3193',3,'.00009451'),('.31932',3,'.00002194')]:
        lower=cutoff(c)-19*triple(s,fail)[1]
        print(c,fail,float(lower),'unrestricted passing',float(cutoff(c)))
        assert lower>F(claim)
    q=18*base['lo_t'](F(1,4))
    upper=1-q+q*q/2
    assert 0<q<1
    for s in map(F,('.3155','.316','.317','.318','.319')):
        bound=cutoff('.319')-19*upper*triple(s,0)[1]
        print('fixed class',s,float(bound))
