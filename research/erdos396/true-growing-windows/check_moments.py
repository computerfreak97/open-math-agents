"""CRT, phase, binary, and directed cutoff arithmetic for the mixed limit."""
from collections import Counter
from fractions import Fraction as F
from functools import reduce
from itertools import product
from math import factorial, gcd, isqrt, log, prod
from pathlib import Path
from runpy import run_path

def counts():
    checks=0
    for p,q in ((3,5),(3,7),(5,7)):
        for bits in (2,3,4):
            for d in (2,3):
                form=lambda x:x**d+17
                r,s=1,2
                m=p*q
                a=next(t for t in range(m) if t%p==r and t%q==s)
                period=(2**bits)*p*q
                obs=Counter()
                for t in range(a,a+m*period,m):
                    n=form(t)
                    obs[n%2**bits,(2*(n%(p*p))>=p*p),(2*(n%(q*q))>=q*q)]+=1
                binary=Counter(form(t)%2**bits for t in range(2**bits))
                pc=Counter(2*(form(r+p*t)%(p*p))>=p*p for t in range(p))
                qc=Counter(2*(form(s+q*t)%(q*q))>=q*q for t in range(q))
                for key in product(range(2**bits),(False,True),(False,True)):
                    assert obs[key]==binary[key[0]]*pc[key[1]]*qc[key[2]]
                    checks+=1
    print(checks,"exact three-modulus joint digit counts, including critical roots")


def deriv():
    checks=0
    for d in (1,2,4,6):
        for s in (d+1,d+4,d+6):
            for z in (257,547):
                for hs in product((-2,1,0),repeat=4):
                    entries=[(j,h) for j,h in enumerate(hs,1) if h]
                    if not entries:
                        continue
                    terms=[F(h*(-1)**s*prod(range(j,j+s)),z**(j+s)) for j,h in entries]
                    val=sum(terms,F(0))
                    assert val*terms[0]>0 and abs(val)>=abs(terms[0])/2
                    checks+=1
    print(checks,"inverse-phase derivative signs and dominant terms")


def binary_harmonics():
    checks=0
    for locs in product((5,7,12),repeat=3):
        for gs in product((-2,-1,0,1,2),repeat=3):
            b=sum((F(g,2**a) for g,a in zip(gs,locs)),F(0))
            assert b==0 or abs(b)>=F(1,2**max(locs))
            checks+=1
    print(checks,"binary Fourier cancellations and denominator gaps")


def analytic_constants():
    def atan_bounds(q):
        terms=[F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(35)]
        x=sum(terms[:-1],F(0))
        return x,x+terms[-1]
    alo,ahi=atan_bounds(5)
    blo,bhi=atan_bounds(239)
    pil,piu=16*alo-4*bhi,16*ahi-4*blo
    den=10**12
    assert F(398942280400,den)**2*2*piu<1
    integral=sum(F((-1)**j*3**(2*j+1),(2*j+1)*2**j*factorial(j)) for j in range(42))
    upper=F(1,2)-integral*F(398942280400,den)
    assert upper<F(".00136")
    lam=8/sum((F(8**j,factorial(j)) for j in range(60)),F(0))
    margin=F(".01666")-upper-lam
    assert margin>F(".0126")
    print("rigorous combined fraction >",float(margin),"; binary tail <",float(upper))
    for b in (13.0,13.125,19.5,31.75,64.875,128.25):
        s=int(b)
        raw=2**(1-s)*log((s+1)/b)+sum(2**(1-j)*log((j+1)/j) for j in range(s+1,s+120))
        asym=2**(1-s)*(2-b+s)/b
        assert abs(raw/asym-1)<3/b
    print("six fractional-shell numerical checks")


if __name__=="__main__":
    counts()
    deriv()
    binary_harmonics()
    analytic_constants()
