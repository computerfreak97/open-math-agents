"""Audit the signed branches of every six-subset of the seven square fibers."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd, isqrt
import hashlib
from pathlib import Path
import re
import sys

DIGEST = "4525404786ebb22938cfb80d3e39239b59a352b2ccc45bc01bcaefffc41071ce"
SIX_SITE_OBSTRUCTION = (-17,-13,-5,11,13)
RANK_ZERO = {(-19,-7,1,13), (-17,-5,-1,11)}


def complete_table(path):
    data=path.read_bytes()
    assert hashlib.sha256(data).hexdigest()==DIGEST
    out={}
    for line in data.decode("ascii").splitlines():
        m=re.match(r"<(\d+), \{([^}]+)\}, true, <(.*)>>",line)
        if m:
            I=tuple(map(int,m[2].split(",")))
            out[I]=[tuple(map(int,v.split(","))) for v in re.findall(r"\[([^\]]+)\]",m[3])]
    return out


def fixed_subtuple(required,table):
    """An exact tabulated five-subset, testing all nonconstant listed slopes."""
    for k in combinations(required,5):
        g=gcd(*(j-k[0] for j in k))
        v=tuple((j-k[0])//g for j in k)
        for key,reverse in ((v,False),(tuple(v[-1]-j for j in reversed(v)),True)):
            if key not in table:continue
            viable=False
            for row in table[key]:
                if reverse:row=row[::-1]
                A=Fraction(row[1]-row[0],k[1]-k[0])
                if A<=0:continue
                H=row[0]-A*k[0]
                values=[A*j+H for j in required]
                if all(y>=0 and isqrt(y.numerator)**2==y.numerator and
                       isqrt(y.denominator)**2==y.denominator for y in values):
                    viable=True
            if not viable:return True
    return False


def always_good(x,a):
    for u in range(24):
        if gcd(u,24)>1:continue
        z=((x-a)*u)**2 % 24
        if not (2*z>24 or (2*z==24 and a>0) or (z==0 and a<0)):return False
    return True


def main():
    table=complete_table(Path(sys.argv[1]))
    positions=[(j,isqrt(24*j-71)) for j in range(3,19) if isqrt(24*j-71)**2==24*j-71]
    assert [j for j,_ in positions]==[3,4,5,8,10,15,18]
    counts=Counter()
    for x in range(24):
        if x*x%24!=1:continue
        for selected in combinations(positions,6):
            required=tuple(sorted(a for j,r in selected for a in (r,-r) if not always_good(x,a)))
            if fixed_subtuple(required,table):counts['GJX tabulated five-subset']+=1
            elif any(set(r)<=set(required) for r in RANK_ZERO):counts['rank zero']+=1
            elif set(SIX_SITE_OBSTRUCTION)<=set(required):counts['41475']+=1
            else:raise AssertionError((x,selected,required))
    assert sum(counts.values())==56
    print("56 complete signed cases",dict(counts))


if __name__=="__main__":
    main()
