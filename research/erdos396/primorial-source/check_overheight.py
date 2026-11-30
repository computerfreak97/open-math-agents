"""Arithmetic checks for reciprocal switching, power padding, and the old first digit."""

from fractions import Fraction as F
from itertools import product
from math import gcd, prod
from pathlib import Path
from runpy import run_path

root=Path(__file__).resolve().parents[1]
rate=run_path(str(root/"primorial-source"/"check.py"))["rate_upper"]
delay=run_path(str(root/"complete-fraction"/"one_row.py"))["density_bounds"]
log_bounds=run_path(str(root/"fixed-shift"/"check.py"))["log_bounds"]


def switch():
    count=0
    for K in (210,2310,30030):
        for Y in (20,41,80):
            for h in (-7,-3,1,4):
                for p in (97,173,337,397,521,673):
                    if p<4*Y or gcd(p,K)>1: continue
                    r=h*pow(p,-1,K)%K
                    for v in range(Y,2*Y):
                        if (K*v+h)%p==0:
                            q=(K*v+h)//p
                            assert q==r and 0<q<K
                    actual=any((K*v+h)%p==0 for v in range(Y,2*Y))
                    assert actual==(K*Y+h<=p*r<K*2*Y+h)
                    count+=1
    print(count,"prime reciprocal interval checks")


def powers():
    count=0
    for k in (8,12,16,20):
        for exponents in ((8,14,20),(30,9,38),(41,49,53)):
            q=prod(p**e for p,e in zip((2,3,5),exponents))
            D=prod(p**(-(-e//k)) for p,e in zip((2,3,5),exponents))
            q1=q//gcd(q,D**(k-1))
            assert D**k%q==0 and D<=30**k*q1 and q1<=D
            for R,u,z in product((7,11,13),(1,7,11,13),(-3,1,2,7)):
                v=u+R*D*z
                r=pow(u,-1,q)
                inverse=r*sum((-R*D*r*z)**j for j in range(k))
                assert inverse*v%q==1
                count+=1
    print(count,"prime-power inverse polynomials and denominators")


def numeric():
    assert F(1)-28*rate(1,5)>F(".4407")
    assert F(1)-28*rate(1,10)>F(".99036")
    step=F(1,10**7)
    assert step<F(1,250000*25)
    assert F(".200000019")<(1+step)/5
    assert F(1)-28*rate(1,5)-18*log_bounds(1+step)[1]>F(".4406")
    for scale in (2,3,4,5,10):
        lo,hi=delay(20000,45,scale,1,1)
        print("shifted old row",scale,float(lo),float(hi))


if __name__=="__main__":
    switch()
    powers()
    numeric()
