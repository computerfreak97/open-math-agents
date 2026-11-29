"""Exact cubic identities, residue counts, finite-field obstructions and density bounds."""
from fractions import Fraction as F
from functools import cache
from math import gcd
from pathlib import Path
from runpy import run_path

here=Path(__file__).resolve().parent
old=run_path(str(here.parent/'consecutive-four-repair'/'check.py'))
logs=cache(old['log_bounds'])
M,S,x0=9240,1729,6113
roots={5:(15,32,-47),6:(8,37,-45),8:(-3,-40,43)}

def bad(z,sign):
    return not(2*z>M or 2*z==M and sign>0 or z==0 and sign<0)

def verify():
    assert (x0**3-S*x0+68760)%M==0
    assigned=set()
    for j,rs in roots.items():
        for r in rs:
            assert r**3-S*r+68760-M*j==0 and r!=0 and 3*r*r!=S and r not in assigned
            assigned.add(r)
    moduli={}
    for j in range(-10,19):
        if j not in roots:
            p=next(p for p in [13,17,19] if all((u**3-S*u+68760-M*j)%p for u in range(p)))
            moduli[j]=p
    us=[u for u in range(M)if gcd(u,M)==1]
    counts=[]
    for rs in roots.values():
        for r in rs:
            c,d=(x0+2*r)*(x0-r)**2,(x0-r)**3
            fail2=[u for u in us if bad(c*u*u%M,3*r*r-S)]
            fail23=[u for u in fail2 if bad(d*u**3%M,r)]
            counts.append((len(fail2),len(fail23)))
    assert counts==[(1024,512),(832,416),(0,0),(0,0),(768,384),(1024,512),(640,320),(768,384),(1152,576)]
    assert len(us)==1920
    T2=F(sum(a for a,_ in counts),len(us));T23=F(sum(b for _,b in counts),len(us))
    assert T2==F(97,30) and T23==F(97,60)
    # S_d(beta) for d=3 is S_2(2 beta / 3) when the latter is <=1/2.
    slow=old['shells'](F(1,3))[1]
    middle=logs(F(6,5))[1]/8+logs(F(10,9))[1]/4
    high=logs(F(9,8))[1]/2+logs(F(4,3))[1]
    cubic=slow+sum(logs(F(b+1,b))[1]/2**(b-1)for b in [3,4,5])
    base=1-9*slow-T2*middle-T23*high-cubic
    # The certain high indicators of the nine distinct affine factors have
    # their exact two-site product law, so the largest discounts the others.
    pivot=F(576,1920)*(T23-F(576,1920))*logs(F(4,3))[0]**2
    base+=pivot
    print('three plus one cubic margin',float(base),'high overlap',float(pivot))
    assert base>F('.1165')
    for beta,lower in [(F(3,10),'.1113'),(F(9,20),'.0372'),(F(47,100),'.0168')]:
        lower_bound=base-15*old['shells'](2*beta/3)[1]
        print('all-window endpoint exponent',beta/3,'margin',float(lower_bound))
        assert lower_bound>F(lower)
    print('irreducibility moduli',moduli)
if __name__=='__main__':
    verify()
