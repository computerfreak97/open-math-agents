"""Replay the sextic splitting and numerical integrals in README.md."""
from collections import Counter
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from functools import cache
from math import factorial, gcd, isqrt, lcm
from sympy import Poly,symbols
getcontext().prec=50
z=symbols('z')
M=4704
C=Poly(z**3-29*z**2+218*z-266,z)
P=C**2+196*71
J=(3,4,5,8,10,15,18)
FACT=[(P-i*M).factor_list()[1] for i in range(19)]
L=[P.diff((z,h)).exquo_ground(factorial(h)) for h in range(1,7)]
def logq(q):return (D(q.numerator)/D(q.denominator)).ln()
def decimal(q):return D(q.numerator)/D(q.denominator)
def passed(c,sg):return 2*c>M or (2*c==M and sg>0) or (c==0 and sg<0)
@cache
def miss(tests):
    mod=lcm(*(M//gcd(M,c) for j,c,sg in tests))
    units=[v for v in range(mod) if gcd(v,mod)==1]
    return F(sum(all(not passed(c*pow(v,j,M)%M,sg) for j,c,sg in tests) for v in units),len(units))
def outer(v):
    assert int(C.eval(v))%336==154
    strong=[];weak={}
    for j in J:
        a=isqrt(24*j-71)
        for s in (a,-a):
            c=(11-s)**2%24
            if 2*c>24 or (2*c==24 and s>0) or (c==0 and s<0):strong.append(s)
            else:
                factors=(C-14*s).factor_list()[1]
                assert [g.degree() for g,m in factors]==[1,2]
                assert all(m==1 for g,m in factors)
                weak[s]=factors[1][0]
    return sorted(strong),weak
@cache
def types():
    data=[]
    for row in FACT:
        entry=[]
        for f,m in row:
            assert m==1
            red=[h.rem(f) for h in L]
            assert all(not h.is_zero for h in red)
            entry.append((f,tuple(h for h,x in enumerate(red,1) if x.degree()>0)))
        data.append(entry)
    return data
@cache
def signed(v,r):
    acc=0;out=[]
    for h in range(1,6):
        coeff=int(L[h-1].eval(r));acc+=coeff*(v-r)**h
        out.append((h+1,-acc%M,coeff))
    return tuple(out)
@cache
def small(v,B,complete=()):
    loss=D('1e-26')
    bounds=sorted({F(1,16),B,F(1)}|{F(h,h+1) for h in range(1,7)}|{F(6,j) for j in range(6,97)})
    for lo,hi in zip(bounds,bounds[1:]):
        beta=(lo+hi)/2
        weight=F(0)
        for i,row in enumerate(types()):
            if i not in complete and beta>B:continue
            for f,avail in row:
                dyn=sum(beta<F(h,h+1) or h in avail for h in range(1,7))
                dyn+=max(0,int(6/beta-1)-6)
                fixed=F(1)
                if f.degree()==1:
                    r=-int(f.nth(0));h=sum(beta>F(j,j+1) for j in range(1,6))
                    fixed=miss(signed(v,r)[:h])
                weight+=fixed/2**dyn
        loss+=logq(hi/lo)*decimal(weight)
    return loss
@cache
def phase(v,f):
    levels=[]
    for j in range(2,7):
        q,r=P.div(f**j)
        assert not r.is_zero and q.domain.is_ZZ
        levels.append((j,int(r.degree()),int(q.eval(v))*int(f.eval(v))**j%M,int(r.LC())))
    return levels
def far(v,fs,B):
    cost=D(0)
    alllevels=[phase(v,f) for f in fs]
    breaks=sorted({B,F(2)}|{F(d,j) for levels in alllevels for j,d,c,sg in levels if B<F(d,j)<2})
    for lo,hi in zip(breaks,breaks[1:]):
        beta=(lo+hi)/2
        for levels in alllevels:
            active=sum(beta<F(d,j) for j,d,c,sg in levels)
            stable=tuple((j,c,sg) for j,d,c,sg in levels if beta>F(d,j))
            cost+=logq((hi-1)/(lo-1))*decimal(2*miss(stable)/2**active)
    return cost
def main():
    from math import comb
    v=243
    strong,weak=outer(v)
    assert strong==[-17,-13,-5,-1,5,7,17,19]
    print("Strong second-level roots",strong)
    print("Factor and varying derivative types",Counter((g.degree(),a) for row in types() for g,a in row))
    for a,f in weak.items():
        levels=phase(v,f)
        assert levels[1][1]==5
        third=levels[1]
        assert miss(((3,third[2],third[3]),))==F(1,2)
        print("Weak root, quadratic, discriminant, stable third coefficient and sign",a,f.as_expr(),f.discriminant(),third[2:])
    low=small(v,F(1))
    both=1-low-far(v,list(weak.values()),F(19,10))
    assert 1-low>D(".7202") and both>D(".0880")
    print("All nineteen low",1-low,"also seven high",both)
    cases=[(F(4,25),F(33,200),10,3,F(11,100),"9.5e-17"),
           (F(4,25),F(161,1000),11,4,F(1,12),"5.8e-21"),
           (F(3,20),F(151,1000),13,5,F(1,12),"3.1e-21")]
    for a,b,H,k,B,lower in cases:
        assert 6*b<1 and (H-5)*b<6*(1-6*b)+5*a and 5*a>b
        bad=sum(comb(H,i) for i in range(k))
        rel=1-6*F(bad,2**H)
        probability=decimal(rel)*(logq(b/a)/int(2/a))**6-small(v,B)
        print("a,b,H,k,N cutoffs [low,high],ordinary lower fraction",a,b,H,k,B/6,(2-a)/6,probability)
        assert probability>D(lower)
if __name__=='__main__': main()
