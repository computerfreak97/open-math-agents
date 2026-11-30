"""Reproduce uniform leaf bounds with any one or two fixed odd stopping primes.

Floating point proposes a cap vector. Every claimed inequality is then checked
using Fraction and integer powers, including the fractional-power enclosures.
"""
from fractions import Fraction as F
from math import gcd, isqrt

def verify(qmod, odd_stops, exponent):
    s_num, s_den = exponent
    R=[i for i in range(qmod) if gcd(i,qmod)==1]
    index={r:i for i,r in enumerate(R)}
    W={1:F(1)}
    for p in (2, *odd_stops):
        den=10**6
        low,high=0,den
        while high-low>1:
            mid=(low+high)//2
            if mid**s_den * p**s_num >= den**s_den:
                high=mid
            else:
                low=mid
        u=F(high,den)
        assert u**s_den * p**s_num >= 1
        mod=qmod//gcd(p,qmod)
        period=1
        while pow(p,period,mod)!=1%mod: period+=1
        T={}
        for j in range(int(p==2),period+1):
            v=F(1) if j==0 else u**j/(1-u**period)
            power=pow(p,j,qmod)
            for a,x in W.items():
                key=power*a%qmod
                T[key]=T.get(key,0)+v*x
        W=T
    B=[[F(0) for _ in R] for _ in R]
    for j,y in enumerate(R):
        for m,t in W.items():
            x=(m*y-1)%qmod
            if x in index:
                B[index[x]][j]+=t
    float_B=[[float(r) for r in row] for row in B]
    w=[1.]*len(R)
    for _ in range(250):
        w=[1+sum(v*a for v,a in zip(w,row)) for row in float_B]
    cap=[round(100*i) for i in w]
    dist=F(2000,1999)
    slack=min(a-dist*sum(b*c for b,c in zip(row,cap)) for a,row in zip(cap,B))
    assert slack>=80 and sum(W.values())<3
    assert sum(cap)<100000
    print(qmod,odd_stops,exponent,'weight sum',sum(cap),'min gap >=',int(slack))
    return cap

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

# One repeater. Actual primes in a given class have at most the representative's weights.
for r in (5,7):
    verify(3,[r],(7,8))

# Two repeaters, neither equal to three.
for pair in ((5,7),(5,11),(7,13)):
    verify(3,pair,(31,32))

# One repeater equal to three. Handle five separately, then the first
# representable prime per unit class modulo fifteen.
verify(105,(3,5),(31,32))
representatives={}
for n in range(7,1000):
    if prime(n) and gcd(n,15)==1: representatives.setdefault(n%15,n)
assert len(representatives)==8
for r in representatives.values():
    verify(15,(3,r),(31,32))

# Two explicit examples at the stronger exponent; both are fixed sets.
for pair in ((19,181),(19,19423)):
    verify(3,pair,(7,8))

z=F(1,10**12)
scale=10**10
total=F(100000,scale)+1000*z
assert 6*1001*z+6*total**2/(1-total)+F(54,2**49)<F(80,scale)
print('uniform endpoint, small-unary and fork budget passes')
