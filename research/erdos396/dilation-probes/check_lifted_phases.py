"""Verify the two inverse-root identities over rational numbers."""
from fractions import Fraction as F
from math import gcd
from sympy import isprime

cases = 0
for d in (5, 13, 21, 41, 1185):
    for a in range(11,130):
        for b in range(1, min(a,19)):
            if gcd(a,b)>1 or gcd(a,d)>1:
                continue
            norm = a*a-d*b*b
            for k in (1,3,5,7,11,13):
                if gcd(k,2*d)>1 or norm%k or norm//k<7:
                    continue
                p = norm//k
                if not isprime(p) or gcd(p,2*d*k*a*b)>1:
                    continue
                A = a*a+d*b*b
                B = 2*a*b
                assert gcd(A,B)==1
                r = -a*pow(b,-1,p)%p
                R = -A*pow(B,-1,p*p)%(p*p)
                assert (R*R-d)%(p*p)==0 and R%p==r
                assert ((R-r)//p + ((r*r-d)//p)*pow(2*r,-1,p))%p==0
                invb = pow(b,-1,a**3)
                for h1,h2 in ((0,1),(1,-1),(-3,2),(12,5)):
                    original = 2*d*(F(h1*r,p)+F(h2*R,p*p))
                    phase = F((-d*k*k*h2-2*d*k*h1*a*a)*invb
                              +k*k*h2*a*a*invb**3,a**3)
                    error = (-F(2*d*d*h1*b,a*p)
                             +F(d*d*h2*b*(d*b*b-3*a*a),a**3*p*p))
                    assert (original-phase-error).denominator==1
                    cases+=1
print(cases,"exact level-one/level-two phase reductions")
