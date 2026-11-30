"""Exact reciprocal-polynomial reduction for arbitrary fixed Hensel depth."""
from fractions import Fraction as F
from math import comb, gcd, lcm
from sympy import isprime

def coefficients(j,d,k):
    g=[F(1)]
    for u in range(1,j):
        g.append(-g[-1]*(F(1,2)-u+1)/u)
    scale=lcm(*(x.denominator for x in g))*abs(d)**(j-1)
    G=[int(scale*x) for x in g]
    assert all(scale*x==y for x,y in zip(g,G))
    assert sum(g)==F(comb(2*j-2,j-1),4**(j-1))
    result=[-k**j*sum(G)]
    for ell in range(1,j):
        value=F(k**j,d**ell)*sum(G[j-h]*(-1)**h*comb(ell-1,ell-h)
                                  for h in range(1,ell+1))
        assert value.denominator==1
        result.append(int(value))
    return scale,G,result

cases=0
for d in (-7,-3,-1,2,5,13,21,41,1185):
    for a in range(3,42):
        for b in range(1,11):
            if gcd(a,b)!=1 or gcd(a,d)!=1:continue
            norm=a*a-d*b*b
            for k in (1,3,5,7,-1,-3):
                if gcd(k,2*d)>1 or norm%k or norm//k<11:continue
                p=norm//k
                if not isprime(p) or gcd(p,2*d*k*a*b)!=1:continue
                R=-a*pow(b,-1,p)%p
                for j in range(1,10):
                    scale,G,c=coefficients(j,d,k)
                    degree=2*j-1
                    inv=pow(b,-1,a**degree)
                    phase=F(sum(c[h]*a**(2*h)*inv**(2*h+1) for h in range(j)),a**degree)
                    if j==1:
                        error=-F(a,b*p)+F(k,a*b)
                    else:
                        polynomial=sum(G[m]*k**m*p**m*a**(2*j-2-2*m) for m in range(j))
                        error=-F(polynomial,a**(2*j-3)*b*p**j)+F(k**j*sum(G),a**degree*b)
                    assert (F(scale*R,p**j)-phase-error).denominator==1
                    z=-((R*R-d)//p**j)*pow(2*R,-1,p)%p
                    R+=p**j*z
                    assert (R*R-d)%p**(j+1)==0
                    cases+=1
print(cases,'exact inverse-polynomial identities, levels 1–9, both discriminant signs')
