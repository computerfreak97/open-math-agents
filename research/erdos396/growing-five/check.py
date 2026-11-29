"""Exact local absorption on each family and the new width-19 signed budget."""

from fractions import Fraction as F
from math import gcd, isqrt
from pathlib import Path
from runpy import run_path
from sympy import Poly, factor_list, rem, symbols

here = Path(__file__).resolve().parent
sample = run_path(str(here.parent / 'prescribed-pair' / 'check_pair.py'))
logs = run_path(str(here.parent / 'fixed-shift' / 'check.py'))['log_bounds']
t = symbols('t')
CASES = [(20,221,11,8,-1), (28,1157,59,24,71), (12,229,23,24,71)]


def vp(n, p):
    assert n
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def source_data(case):
    K,C,v,M,h = case
    D = M*K*K
    def P(z):
        y = v+D*z
        numerator = (y*y-C)**2+h*K*K
        assert numerator % D == 0
        return numerator//D
    def deriv(z):
        y = v+D*z
        return 4*y*(y*y-C)
    return D,P,deriv


def check_seed(case):
    K,C,v,M,h = case
    D,P,deriv = source_data(case)
    modulus, parameter = 1,0
    prescribed = {}
    for p in sample['PRIMES']:
        i = 3 if K==20 else ((10 if p==7 else 18) if K==28 else
                             (13 if p==2 else (5 if p==3 else 18)))
        E = 5*sum(row.get(p,0) for row in sample['ROWS'])
        if D % p or K==20:
            root = {20:11,28:25,12:1}[K]
            s = vp(4*root*(root*root-C),p)
            q = p**(E-s+1)
            z = 0 if K==20 else ((root-v)*pow(D,-1,q))%q
        else:
            s = vp(deriv(0),p)
            norm = p**s
            assert (P(0)-i)%norm == 0
            assert all(a%(p*norm)==0 for a in
                       [D*(6*v*v-2*C),4*v*D*D,D**3])
            q = p**(E-s+1)
            z = 0
            height = 1
            while height < q:
                new = min(q,height*height if height>1 else p)
                assert (P(z)-i)%norm == 0 and deriv(z)%norm == 0
                z = (z-(P(z)-i)//norm * pow(deriv(z)//norm,-1,new)) % new
                assert (P(z)-i)%(norm*new)==0
                height = new
        assert E > 2*s
        z = (z+p**(E-s))%q
        assert vp(P(z)-i,p) == E
        prescribed[p] = (i,E)
        parameter += modulus * ((z-parameter)*pow(modulus,-1,q)%q)
        modulus *= q
    endpoint = P(parameter)
    assert all(vp(endpoint-i,p)==E for p,(i,E) in prescribed.items())
    return modulus.bit_length(), len(prescribed)


def triangular():
    K,C,v,M,h=CASES[0]
    D=K*K*M
    numerator=(t*t-C)**2+h*K*K
    selected={0,3,6,10,15}
    linear = []
    quadratic = []
    other = {}
    for i in range(19):
        for f,e in factor_list(numerator-D*i)[1]:
            poly=Poly(f,t)
            assert e==1
            deg=poly.degree()
            if i in selected:
                if deg==1:
                    linear.append(-int(poly.nth(0)))
                else:
                    assert deg==2 and poly.nth(1)==0
                    quadratic.append(-int(poly.nth(0)))
            else:
                other[deg]=other.get(deg,0)+1
            for l in range(1,5):
                remainder=rem(numerator.diff(t,l),f,t)
                assert remainder!=0
                if (deg==4 and l<=3) or (deg==2 and l in [1,3]):
                    assert t in remainder.free_symbols
    assert len(linear)==10 and len(quadratic)==5 and other=={2:2,4:13}
    units=[a for a in range(D) if gcd(a,D)==1]
    totals=[0,0,0]
    for r in linear:
        digits=0
        active=units
        for l,c in enumerate([4*r*(r*r-C),6*r*r-2*C,4*r],1):
            digits+=c*(v-r)**l
            active=[a for a in active
                    if not (2*(s:=(-digits*pow(a,l+1,D))%D)>D
                            or (2*s==D and c>0) or (s==0 and c<0))]
            totals[l-1]+=len(active)
    assert len(units)==1280 and totals==[3200,1600,960]
    U=lambda a,b: logs(F(a,b))[1]
    S=sum((U(r+2,r+1)/2**r for r in range(7,150)),F(1,2**149))
    quad=S+U(8,7)/64+U(7,6)/32+U(6,5)/8+U(5,4)/4
    fail=5*quad+10*S+F(5,2)*(U(8,7)/32+U(7,6)/16)+F(5,4)*U(9,8)/4+F(3,4)*(U(16,15)/2+U(5,4))
    h0=S+U(8,7)/64+U(7,6)/32
    for B, floor in [(F(3,4),F('.03073')), (F(19,25),F('.01666')), (F(77,100),F('.00277'))]:
        d=logs(3*B/2)[1]
        margin=1-fail-2*(h0+d/8)-13*(h0+d/16)
        assert margin>floor
        print('triangular all-row cutoff',B/4,'margin',float(margin))
    sixth=1-fail-2*quad-13*(S+U(8,7)/64+U(28,25)/32)
    assert sixth>F('.014')
    print('sixth through parameter prior to the additional strip',float(sixth))


def neighbors():
    totals_by_K={
        20:([F(5,2),F(5,4),F(3,4)],10,5,{0,3,6,10,15},range(-3,19),F(73,100),F('.01670')),
        28:([F(2),F(1),F(2,7)],6,7,{4,5,10,15,18},range(23),F(7,10),F('.00504')),
        12:([F(11,3),F(11,6),F(7,6)],10,5,{4,5,8,15,18},range(23),F(5,8),F('.00705')),
    }
    U=lambda a,b: logs(F(a,b))[1]
    S=sum((U(r+2,r+1)/2**r for r in range(7,150)),F(1,2**149))
    quad=S+U(8,7)/64+U(7,6)/32+U(6,5)/8+U(5,4)/4
    for K,C,v,M,h in CASES:
        sig,lin,nq,J,rows,B,lower=totals_by_K[K]
        D=M*K*K
        numerator=(t*t-C)**2+h*K*K
        remaining={2:0,4:0}
        for j in rows:
            if j in J:continue
            for polynomial,exp in factor_list(numerator-D*j)[1]:
                deg=Poly(polynomial,t).degree()
                assert exp==1
                remaining[deg]+=1
                for l in range(1,5):
                    r=rem(numerator.diff(t,l),polynomial,t)
                    assert r!=0
                    if l in [1,3] or (deg==4 and l==2):
                        assert t in r.free_symbols
        loss=S*lin+quad*nq+sig[0]*(U(8,7)/32+U(7,6)/16)+sig[1]*U(9,8)/4+sig[2]*(U(16,15)/2+U(5,4))
        h0=S+U(8,7)/64+logs(min(B,F(2,3))/F(4,7))[1]/32
        d=max(F(0),logs(3*B/2)[1])
        margin=1-loss-h0*sum(remaining.values())-d*(F(remaining[2],8)+F(remaining[4],16))
        assert margin>lower
        print('multi-center K',K,'cutoff',B/4,'margin',float(margin))


def sixth_row():
    U=lambda a,b: logs(F(a,b))[1]
    S=sum((U(r+2,r+1)/2**r for r in range(7,150)),F(1,2**149))
    quad=S+U(8,7)/64+U(7,6)/32+U(6,5)/8+U(5,4)/4
    linear=6*S+2*(U(8,7)/32+U(7,6)/16)+U(9,8)/4+F(2,7)*(U(16,15)/2+U(5,4))
    six=1-linear-9*quad
    assert six>F('.075508')
    for B,a,target in [(F(29,50),F('.003'),F('.0045')), (F(3,5),F('.00025'),F('.0004'))]:
        residual=14*(S+U(8,7)/64+logs(B/F(4,7))[1]/32)
        m=six-residual
        # exp(Euler gamma)<1.782; the remaining slack covers shrinking the strip.
        assert m-2*F('1.782')*a>target
        if B==F(29,50):assert m-F(1,240)-F(2,249)>F('.0041')
        print('sixth row all-window cutoff',B/4,'margin before extra restrictions',float(m))
    assert six-2*F('1.782')*F('.015')>F('.018')


if __name__=='__main__':
    triangular()
    neighbors()
    sixth_row()
    for case in CASES:
        print('K, stride bits, source primes',case[0],*check_seed(case))
