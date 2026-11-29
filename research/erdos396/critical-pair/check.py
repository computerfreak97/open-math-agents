"""Rational logarithmic enclosures for all three displayed probability estimates."""
from fractions import Fraction as F
from math import ceil,comb
unit=10**18
def logbounds(x):
    u=(x-1)/(x+1)
    lo=2*sum(u**(2*k+1)/(2*k+1) for k in range(10))
    return lo,lo+2*u**21/(21*(1-u*u))
def fixed_margin(c):
    B=F(249,10000);v=F(21,10);minimum=F(1,1000)
    cuts={minimum,c}
    for x,shift in [(F(1),F(0)),(1-B,v),(B/v,F(0))]:
        for j in range(1,1100):
            if j<=shift:continue
            t=x/(j-shift)
            if minimum<t<c:cuts.add(t)
    ends=sorted(cuts)
    # m>=B/beta-v-1, 2^(v+1)<16, log(2)>1/2 and B/minimum>24.
    cost=ceil(unit*F(19*16*2,24*2**24))
    for lo,hi in zip(ends,ends[1:]):
        beta=(lo+hi)/2
        high=int(1/beta)-int((1-B)/beta+v)
        low=int(B/(v*beta))-1
        cuts=max(0,high,low)
        cost+=ceil(unit*19*logbounds(hi/lo)[1]/2**cuts)
    return 1-F(cost,unit)
def low_fraction(x):
    loss=0
    for h in range(1,100):
        v=min(x,F(1,h+1))*(h+2)
        if v>1:loss+=ceil(unit*19*logbounds(v)[1]/2**h)
    return 1-F(loss,unit)-F(19,2**98)
for x,lower in [(F(1,200),F(3755,10000)),(F(11,2000),F(699,10000))]:
    result=fixed_margin(x)
    assert result>lower
    print("Critical-pair exponent",x,"ordinary conditional fraction >",float(result))
shrunk=low_fraction(F(1,4))
assert shrunk>F(905,10000)
print("Shrinking-pair conditional fraction >",float(shrunk))
lo,hi=logbounds(F(40,39))
bad=19*lo-comb(19,2)*hi**2
assert bad>F(3714,10000)
print("Two-moment localized ordinary bad fraction >",float(bad))
