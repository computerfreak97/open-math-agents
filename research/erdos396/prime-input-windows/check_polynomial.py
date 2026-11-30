"""Factor the three quartic families exactly and test the p-adic digit step."""
from itertools import product
from math import log,prod
from pathlib import Path
from runpy import run_path
import sympy as sp

base=run_path(str(Path(__file__).with_name("check.py")))
factor,carries=base["factor"],base["carries"]


def quartics():
    t=sp.symbols('t')
    cases=((20,221,8,-1,(6,15),4),(28,1157,24,71,(5,10,18),3),
           (12,229,24,71,(4,),4))
    for k,c,m,constant,expected,r in cases:
        counts=[]
        for j in range(19):
            f=(t**2-c)**2+k*k*(constant-m*j)
            coefficient,factors=sp.factor_list(f,t)
            assert sp.expand(coefficient*prod(g**e for g,e in factors)-f)==0
            assert all(e==1 and sp.Poly(g,t).is_irreducible for g,e in factors)
            counts.append(len(factors))
        maximizers=tuple(j for j,cnt in enumerate(counts) if cnt==max(counts))
        assert (maximizers,max(counts))==(expected,r)
        print("K =",k,"irreducible counts",counts,"alpha",1/(1+r*log(2)))


def slope():
    f=lambda x:x**4-6*x*x+41
    fp=lambda x:4*x**3-12*x
    checked=0
    for q,s,k in product((2,3,5,7),(1,2,3),(1,2)):
        modulus=q**k
        for r in range(q**s):
            derivative=fp(r)
            if derivative==0:
                continue
            e=dict(factor(abs(derivative))).get(q,0)
            if e>=s:
                continue
            unit=derivative//q**e
            shifted=[]
            for z in range(modulus):
                n=r+q**s*z
                quotient,remainder=divmod(f(n)-f(r),q**(s+e))
                assert remainder==0 and (quotient-unit*z)%q==0
                digits=(f(n)//q**(s+e))%modulus
                shifted.append(digits)
                forced=0
                for _ in range(k):
                    digits,digit=divmod(digits,q)
                    forced+=2*digit>=q
                assert carries(f(n),q)>=forced
            assert len(set(shifted))==modulus
            checked+=modulus
    print(checked,"uniform polynomial digit strings above the derivative valuation")


def repeated_factors():
    checked=0
    for t in range(50,300):
        for g in (t-1,t+2,t*t+1):
            for e in (1,2,3,4):
                for y in (5,11,23):
                    powers=[v for q,v in factor(g) if q<=y]
                    tau=prod(e*v+1 for v in powers)
                    lower=(e+1)**len(powers)
                    assert lower<=tau and tau<=lower*2**sum(v-1 for v in powers)
                    checked+=1
    print(checked,"prime multiplicity weights in truncated divisor counts")


if __name__=="__main__":
    quartics()
    slope()
    repeated_factors()
