"""Rational lower bounds for the four-row repair and all-window cutoffs."""
from fractions import Fraction as F
from functools import cache
from math import factorial, gcd, isqrt
from pathlib import Path
from runpy import run_path

here=Path(__file__).resolve().parent
bounds=run_path(str(here.parent/'fixed-shift'/'check.py'))
log_bounds=cache(bounds['log_bounds'])

@cache
def shells(beta):
    lo,hi=F(),F(1,2**149)
    for h in range(3,150):
        left,right=F(2,h+2),min(beta,F(2,h+1))
        if right>left:
            l,u=log_bounds(right/left)
            lo+=l/2**h
            hi+=u/2**h
    return lo,hi


def bad(r):
    units=[u for u in range(840)if gcd(u,840)==1]
    def test(p):
        a=((391-r)*p)**2%840
        return not (2*a>840 or 2*a==840 and r>0 or a==0 and r<0)
    return F(sum(test(u)for u in units),len(units))


def prove():
    assert [bad(r)for r in [1,-1,29,-29,41,-41]]==[F(1,3),0,F(1,3),0,0,F(1,6)]
    assert 2521==1+840*3 and isqrt(2521)**2!=2521
    lo,hi=shells(F(1,2));l3,u3=shells(F(1,3))
    h0,h1=log_bounds(F(3,2));m0,m1=log_bounds(F(4,3))
    cost3=6*hi+F(5,6)*(h1+m1/2)
    cost4=hi+m1/4+h1/2
    high=h0/3
    pivot=(lo-u3)/2
    corrections=(high+pivot)*(5*lo+h0/2)+high*l3
    base=1-cost3-cost4+corrections
    print('four-row lower density',float(base),'second pivot saving',float(pivot*(5*lo+h0/2)))
    assert base>F('.0021103')
    roots=0
    for row in range(4,19):
        d=1+840*row
        roots+=1+(isqrt(d)**2==d)
    assert roots==16
    for frac,claim in [(F(1,7),'.00185'),(F(1,6),'.00094')]:
        loss=roots*shells(frac)[1]
        print('endpoint cutoff',frac/2,'fraction',float(base-loss))
        assert base-loss>F(claim)

    # An irreducible row has a prime in (Y^(1/100000),Y^(1/40))
    # except on the order-38 Bonferroni upper bound. The Taylor
    # remainder above exp(-log(2500)) is at most log(2500)^39/39!.
    # No new large-ratio logarithm enclosure is needed: log(2500)<8.
    assert sum(F(8)**k/factorial(k) for k in range(21))>2500
    no_mark=F(1,2500)+F(8)**39/factorial(39)
    transition=2*F(1,10000)/F(49,100)
    narrowed=base-roots*shells(F(1,6))[1]-no_mark-transition
    print('narrowed possible-prime band',float(narrowed))
    assert narrowed>F('.000133')

if __name__=='__main__':
    prove()
