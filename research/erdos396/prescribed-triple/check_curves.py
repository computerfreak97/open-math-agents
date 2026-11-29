"""Finite-reduction non-torsion checks and exact rational triple examples."""
from fractions import Fraction
from itertools import combinations
from math import isqrt
from collections import Counter
C=70020105129170771310930252
PRIMES=(5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97)


def add(P,Q,A,B,p=None):
    if P is None:return Q
    if Q is None:return P
    x,y=P
    z,v=Q
    if x==z and ((y+v)%p==0 if p else y+v==0):return None
    num,den=(3*x*x+2*A*x+B,2*y) if P==Q else (v-y,z-x)
    slope=num*pow(den,-1,p)%p if p else Fraction(num,den)
    xx=slope*slope-A-x-z
    yy=slope*(x-xx)-y
    return (xx%p,yy%p) if p else (xx,yy)


def mul(k,P,A,B,p=None):
    R=None
    while k:
        if k%2:R=add(R,P,A,B,p)
        P=add(P,P,A,B,p)
        k//=2
    return R


def curve(i,j,k):
    n=(j-i,k-i,C-i)
    roots=(n[0]*n[1],n[0]*n[2],n[1]*n[2])
    A=sum(roots)
    B=sum(roots[i]*roots[j] for i,j in combinations(range(3),2))
    z=n[0]*n[1]*n[2]
    return n,roots,A,B,z


def certificate(positions):
    n,roots,A,B,z=curve(*positions)
    for p in PRIMES:
        if len(set(v%p for v in roots))<3:continue
        if mul(24,(0,z%p),A%p,B%p,p) is not None:return p
    raise ArithmeticError(positions)


def rational_example(positions):
    n,roots,A,B,z=curve(*positions)
    P=(Fraction(0),Fraction(z))
    for m in range(3,51,2):
        Q=mul(m,P,A,B)
        if not Q or Q[0]<=0:continue
        t=Q[0]/z
        squares=[1+t*v for v in (0,*n)]
        yy=[Fraction(isqrt(a.numerator),isqrt(a.denominator)) for a in squares]
        assert all(v*v==a for v,a in zip(yy,squares))
        return m,t,yy
    raise ArithmeticError(positions)


if __name__=='__main__':
    sites=list(combinations(range(19),3))
    witnesses=Counter(certificate(slots) for slots in sites)
    assert sum(witnesses.values())==969
    print('non-torsion certificates for all 969 triples',sorted(witnesses.items()))
    for slots in [(0,1,18),(1,8,18),(16,17,18)]:
        m,t,yy=rational_example(slots)
        print(slots,'multiple',m,'positive slope numerator/denominator bits',
              t.numerator.bit_length(),t.denominator.bit_length(),'four squares verified')
