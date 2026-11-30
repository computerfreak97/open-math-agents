"""Check divisor enumeration, carry budgets, and the complete-subset obstruction."""
from collections import Counter
from itertools import combinations, product
from math import comb, gcd, log, prod
from pathlib import Path
from runpy import run_path

base=run_path(str(Path(__file__).with_name("check.py")))
factor,window,carries=(base[k] for k in ("factor","window","carries"))


def divisors(n):
    values=[1]
    for q,e in factor(n):
        values=[v*q**k for k in range(e+1) for v in values]
    return sorted(values)


def local_demands():
    examples=0
    for n in range(60,520):
        for w,y in product((2,3,4),(11,23,40)):
            inputs=[v for h in (0,2,5) for v in divisors(n-h) if w<=v<=y]
            demand=Counter()
            for v in inputs:
                for j in range(w):
                    demand.update(dict(factor(v-j)))
            d=prod(q**e for q,e in demand.items())
            assert d==prod(window(v,w) for v in inputs)
            b=comb(2*n,n)
            v=gcd(n*(n-1)*(n-4),b)
            retained=dict(factor(v))
            assert (b%(v*d)==0)==all(carries(n,q)>=e+retained.get(q,0)
                                       for q,e in demand.items())
            for h in (0,2,5):
                m=n-h
                tau=prod(e+1 for q,e in factor(m) if q<=y)
                assert sum(v<=y for v in divisors(m))<=tau
            examples+=1
    print(examples,"divisor-indexed products with overlaps and smooth-part bounds")


def subsets():
    examples=0
    obstructions=0
    for tiny in ((2,3),(2,3,5),(2,3,5,7),(3,5,7,11)):
        ds=[prod(chosen) for j in range(len(tiny)+1) for chosen in combinations(tiny,j)]
        for q,h,w in product((13,17,23),(0,1,5),(1,3,8)):
            y=q*prod(tiny)
            for multiplier in (3,7,19):
                n=h+y*multiplier
                assert all((n-h)%(q*d)==0 and w<=q*d<=y for d in ds)
                needed=sum(dict(factor(q*d-j)).get(q,0) for d in ds for j in range(w))
                assert needed>=2**len(tiny)
                t=n
                digits=0
                while t:
                    t//=q
                    digits+=1
                if 2**len(tiny)>digits:
                    assert needed>carries(n,q)
                    obstructions+=1
                examples+=1
    print(examples,"complete subset constructions;",obstructions,"digit-cap obstructions")


def composite_slopes():
    examples=0
    for v,q,h in product(range(2,40),(2,3,5,7),(-2,0,3)):
        e=dict(factor(v)).get(q,0)
        period=q**2
        start=30
        values=[((h+v*k)//q**e)%period for k in range(start,start+period)]
        assert len(set(values))==period
        examples+=1
    print(examples,"composite progression unit-digit permutations")
    assert .59061<1/(1+log(2))<.59062
    print("critical exponent",1/(1+log(2)))


if __name__=="__main__":
    local_demands()
    subsets()
    composite_slopes()
