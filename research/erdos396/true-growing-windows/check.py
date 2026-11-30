"""Exact checks of digit, root, and rational Weyl-denominator identities."""
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, gcd, log
from pathlib import Path
from runpy import run_path

old=run_path(str(Path(__file__).resolve().parents[1]/"prime-input-windows"/"check.py"))
carries,vfact=old["carries"],old["vfact"]


def digitsum(x,p):
    s=0
    while x:
        x,d=divmod(x,p)
        s+=d
    return s


def block_carries():
    cases=0
    for p,j in product((2,3,5,7,11),range(1,5)):
        for u in range(p**j):
            predicted=(2*digitsum(u,p)-digitsum((2*u)%(p**j),p)-(2*u)//(p**j))//(p-1)
            assert predicted==carries(u,p)
            block=(u*p**2)+p**2-1
            assert carries(block,p)>=predicted
            cases+=1
    print(cases,"uniform digit-block carry identities including incoming carries")


def window_bound():
    cases=0
    for n,r,p in product(range(70,240),range(2,23),(2,3,5,7,11,17,23,29)):
        def vp(x):
            e=0
            while x%p==0:
                x//=p
                e+=1
            return e
        floor=0
        z=r
        while z>=p:
            z//=p
            floor+=1
        demand=vfact(n,p)-vfact(n-r,p)
        assert vfact(r,p)<=demand<=Fraction(r,p-1)+floor+max(vp(n-i) for i in range(r))
        cases+=1
    print(cases,"two-sided descending-window valuation bounds")


def leading():
    count=0
    for d,p,a,lead in product((1,2,3,4,6),(11,13,17),(2,5),(1,7)):
        for hs in product((-2,0,1),repeat=4):
            nonzero=[d+j for j,h in enumerate(hs,1) if h]
            if not nonzero:
                continue
            freq=sum(Fraction(h,p**(d+j)) for j,h in enumerate(hs,1))
            q=(lead*(p*a)**d*freq).denominator
            assert q==p**(max(nonzero)-d)
            count+=1
    print(count,"exact moving prime-power Weyl denominators")


def singular():
    count=0
    f=lambda t:(t-2)**3*(t+1)**2
    derivative=lambda t:(t-2)**2*(t+1)*(5*t-1)
    for p in (7,11,13):
        for r,e in ((2,3),(-1,2)):
            for j in range(1,p):
                t=r+p*j
                v=abs(derivative(t))
                val=0
                while v%p==0 and v:
                    v//=p
                    val+=1
                assert val==e-1
                assert f(t)%p**e==0 and f(t)%p**(e+1)!=0
                count+=1
    print(count,"nondeep critical-root multiplicities and derivatives")


def local_divisors():
    count=0
    for k,e in product(range(1,8),range(51)):
        assert comb(e+k-1,e)**2 <= comb(e+k*k-1,e)
        count+=1
    print(count,"prime-power divisor-square majorants")


if __name__=="__main__":
    block_carries()
    window_bound()
    leading()
    singular()
    local_divisors()
