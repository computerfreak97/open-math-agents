from fractions import Fraction as F
from math import isqrt

def log_bounds(x):
    u=(x-1)/(x+1)
    n=20
    low=2*sum((u**(2*k+1)/(2*k+1) for k in range(n)),F(0))
    return low,low+2*u**(2*n+1)/((2*n+1)*(1-u*u))

def shell(r,b=F(1)):
    pts=sorted({b,F(1,24)}|{a/i for a in (F(4),r) for i in range(1,100) if F(1,24)<a/i<b})
    total=F(1,10**12)
    for l,h in zip(pts,pts[1:]):
        mid=(l+h)/2
        cuts=4//mid-max(1,r//mid)
        total+=log_bounds(h/l)[1]/2**cuts
    return total

# For beta<1/24 the dyadic count uses floor((4-r)/beta)-1;
# at r<=1 each unit interval in (4-r)/beta has harmonic length <1.
c=F(9930772,10**8)
for r,b in [(F(0),F(0)),(F(0),F(3,10)),(F(4,5),F(0)),(F(9,10),F(0)),(F(19,20),F(0)),(F(49,50),F(0)),(F(9,10),F(1,5))]:
    low=c-2*shell(r)-(72*shell(r,b) if b else 0)
    print('radius',r,'cutoff',b,'lower proportion',float(low))
    assert low>0
edges=0
for j in range(19):
    d=8*j+1
    if isqrt(d)**2==d:continue
    for a in range(1,7):
        for s in range(1,100,2):
            D=32*a*a
            f=s*s-d
            if f%(4*a):continue
            for sign in (-1,1):
                z=s+sign*a
                x=(z*z-d-a*a)//(2*a)
                assert x%2==1 and (x*x-1)%8==0
                n=(x*x-1)//8
                assert D*(n-j)==f*((s+sign*2*a)**2-d)
                assert ((s+sign*2*a)**2-d)%(4*a)==0
                assert 2*f*f%D==0
                edges+=1
print('integer incidence identities',edges)
