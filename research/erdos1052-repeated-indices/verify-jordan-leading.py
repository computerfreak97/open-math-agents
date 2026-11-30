"""Reproduce leading Jordan digits by direct polynomial division and Horner evaluation."""
from math import prod

def exact_quotient(a,b):
    out=[0]*(len(a)-len(b)+1)
    rem=a.copy()
    for k in range(len(out)-1,-1,-1):
        out[k]=rem[k+len(b)-1]
        for j,c in enumerate(b):
            rem[k+j]-=out[k]*c
    assert not any(rem)
    return out

def valuation(x,p):
    assert x
    v=0
    while x%p==0:
        x//=p
        v+=1
    return v

def evaluate(poly,x):
    n=0
    for c in reversed(poly):
        n=n*x+c
    return n

def main():
    count=0
    polys={}
    for n in range(1,257):
        poly=[-1]+[0]*(n-1)+[1]
        for d,g in polys.items():
            if n%d==0:
                poly=exact_quotient(poly,g)
        polys[n]=poly
        if n<3:
            continue
        degree=len(poly)-1
        value1=sum(poly)
        primes=[p for p in range(2,n+1) if n%p==0 and all(p%q for q in range(2,int(p**.5)+1))]
        jordan=(n//prod(primes))**2*prod(p*p-1 for p in primes)
        for ell in [2,3,5,7,11,13]:
            for h in range(2 if ell==2 else 1,5):
                for t in [1,-1,ell+1]:
                    x=1+t*ell**h
                    if x in [-1,0,1]:
                        continue
                    delta=evaluate(poly,x)-value1*x**(degree//2)
                    vj=valuation(jordan,ell)
                    v24=valuation(24,ell)
                    v1=valuation(value1,ell)
                    expected=v1+2*h+vj-v24
                    assert valuation(delta,ell)==expected
                    leading=(value1//ell**v1)*(jordan//ell**vj)*pow(24//ell**v24,-1,ell)*t*t
                    assert (delta//ell**expected-leading)%ell==0,(n,ell,h,t)
                    count+=1
    print('verified',count,'exact valuation and leading-unit comparisons for every index from 3 through 256')

if __name__=='__main__':
    main()
