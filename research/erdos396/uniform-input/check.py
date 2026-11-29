"""Finite replays of the exponent, coprimality and exact input-profile identities."""
from fractions import Fraction
from math import gcd,prod

indices=[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67]
L=prod(indices)
e=[L//d*pow(L//d,-1,d) for d in indices]
for i,d in enumerate(indices):
    assert e[i]>=2
    assert all((e[j]-(i==j))%d==0 and (e[j]-(i==j))//d>=1 for j in range(19))
assert max(Fraction(d-1,d)for d in indices)==Fraction(66,67)
assert Fraction(2*19*2**19,L)<Fraction(1,10**17)
print("19-row supplied degrees",L,sum(e),"base-prime error bound",float(Fraction(2*19*2**19,L)))

def valuation(x,p):
    v=0
    while x%p==0:
        x//=p
        v+=1
    return v

def carries(n,p):
    cut=p
    out=0
    while cut<=2*n:
        out+=2*(n%cut)>=cut
        cut*=p
    return out

# Width two permits actual integer expansion. These finite counts test the
# formulas on finite data and do not estimate the asymptotic proportions.
count=0
old_paid=0
for n in range(2,45):
    W=n*(n-1)
    primes=[p for p in range(2,n+1) if W%p==0 and all(p%q for q in range(2,int(p**.5)+1))]
    H=n**3*(n-1)**4
    for z in range(2,81):
        m=1-n+H*z**6
        q0=((n*(n-1)**2)*z**3)**2-1
        q1=((n*(n-1))*z**2)**3-1
        assert m-1==n*q0 and m==(n-1)*q1
        assert gcd(q0,W)==gcd(q1,W)==gcd(q0,q1)==1
        assert all(valuation(m*(m-1),p)==valuation(W,p) for p in primes)
        for j in [-1,1,5]:
            m2=m+j*W**2
            assert gcd((m2-1)//n,W)==gcd(m2//(n-1),W)==1
        old_paid+=all(carries(m,p)>=valuation(W,p) for p in primes)
        count+=1
print("finite width-two rows",count,"old product paid",old_paid)
