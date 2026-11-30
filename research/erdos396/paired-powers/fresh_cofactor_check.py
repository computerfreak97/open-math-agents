"""Check the old-prime loss constants and the short-lift primitive row classes."""
from fractions import Fraction as F
from math import gcd, lcm
from seed_interval_check import factor, prior, tail

def main():
    for m in (6,12,21,42):
        base=F(m**m,2**m*(m-1)**(m-1))
        for e in range(2,10):
            assert F(m*e+1,m*e)*tail(m*e,e)<F(m+1,m*2**m)
        assert F(10*m+1,10*m)*base**10<F(m+1,m*2**m)
    old_true=36*F(13,12*2**12)
    old_generic=19*(F(1,64)+F(43,42*2**42))
    for name,old,cut,claim in (
        ('true',old_true,F(1,4),F(8,100)),
        ('true',old_true,F(127,500),F(55,10000)),
        ('arbitrary',old_generic,F(229,1000),F(19,10000)),
    ):
        loss=19*prior.intensity(cut)[1]
        reserve=1-old-loss-19*F(1,999999)
        assert reserve>claim,(reserve,claim)
        print(name,'seed cutoff',6*cut,'squarefree reserve',float(reserve))
    checks=0
    for w in (18,19):
        for n in range(21,145):
            L=lcm(*range(n-w+1,n+1))
            primes=set(factor(L))
            A=L
            for p in primes:
                if p<=37:A*=p
            forms=[]
            for i in range(19):
                g=(n-i) if i<w else gcd(n-i,A)
                forms.append((A//g,(n-i)//g))
            assert all(gcd(a,b)==1 for a,b in forms)
            for p in (2,3,5,7,11,13,17,19,23,29,31,37):
                def good(t):
                    vals=[(a*t+b)%(p*p) for a,b in forms]
                    if p!=19 or p in primes:
                        return all(x%p for x in vals)
                    return vals[-1]%p==0 and vals[-1]!=0 and all(x%p for x in vals[:-1])
                # Roots modulo p omit all but at most one target 19-adic lift.
                assert any(good(t) for t in range(p*p)),(w,n,p)
                checks+=1
    print('primitive linear families and small prime refinements',checks)

if __name__=='__main__':
    main()
