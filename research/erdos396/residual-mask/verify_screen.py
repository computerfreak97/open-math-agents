from math import isqrt
from pathlib import Path
import json
folder=Path(__file__).resolve().parent

def add(P,Q,p):
    if P is None:return Q
    if Q is None:return P
    a,b=P;c,d=Q
    if a==c:
        if (b+d)%p==0:return None
        m=(3*a*a+422*a+(91*78+91*42+78*42))*pow(2*b,-1,p)%p
    else:m=(d-b)*pow(c-a,-1,p)%p
    x=(m*m-211-a-c)%p
    return x,(m*(a-x)-b)%p

def multiple(G,n,p):
    P=None
    while n:
        if n%2:P=add(P,G,p)
        G=add(G,G,p);n//=2
    return P


def local(p,r,indices):
    T=(0,546%p);G=((-90)%p,24%p)
    assert p>3 and all(p%k for k in range(2,isqrt(p)+1)) and (2184*19)%p
    assert multiple(G,r,p) is None
    trans={};lookup=set(n%r for n in indices)
    if r<=2*max(8,len(lookup))*r.bit_length():
        Q=T
        for n in range(r):
            if n in lookup:trans[n]=Q
            Q=add(Q,G,p)
        assert Q==T
    else:
        copies=[G]
        while 1<<len(copies)<=r:
            copies.append(add(copies[-1],copies[-1],p))
        for n in lookup:
            Q=T
            for i in range(n.bit_length()):
                if n>>i&1:Q=add(Q,copies[i],p)
            trans[n]=Q
    good=set()
    for n,Q in trans.items():
        # At O modulo p, X is a pole with square leading unit in a formal parameter.
        a=19*546 if Q is None else (546+19*Q[0])*546
        if pow(a%p,(p-1)//2,p)!=p-1:good.add(n)
    return [n for n in indices if n%r in good]

def main():
    M=2;allowed=[0]
    steps=json.loads((folder/'certificate.json').read_text())
    for q,tests in steps:
        allowed=[n+j*M for j in range(q) for n in allowed]
        M*=q
        for p,r in tests:
            assert M%r==0
            allowed=local(p,r,allowed)
        assert {0,2%M}<=set(allowed)
    smallest=min(min(n if n>2 else n+M,M-n) for n in allowed)
    assert smallest>10**90
    print('steps',len(steps),'local constraints',sum(len(a)for _,a in steps),
          'modulus',M,'remaining classes',len(allowed),'first possible absolute index',smallest)
if __name__=='__main__':main()
