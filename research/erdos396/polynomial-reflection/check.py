"""Exact upper bounds for the reflected-window loss integrals."""
from fractions import Fraction as Q
from math import ceil

def first_negative(d, i):
    coeffs = [1]
    for j in range(d):
        nxt = [0] * (len(coeffs) + 1)
        for h, value in enumerate(coeffs):
            nxt[h] += (i-j)*value
            nxt[h+1] += value
        coeffs = nxt
    return next((h for h in range(1,d+1) if 2*coeffs[h]-(h==1)<0), None)

def upper_log(x):
    # log x = 2 atanh((x-1)/(x+1)), with a geometric remainder.
    t=(x-1)/(x+1)
    assert 0<=t<Q(1,8)
    count=12
    partial=sum(2*t**(2*j+1)/(2*j+1) for j in range(count))
    remainder=2*t**(2*count+1)/((2*count+1)*(1-t*t))
    return Q(ceil((partial+remainder)*10**25),10**25)

def mass(d, cutoff):
    terms=125
    total=Q(2,2**terms) # sum_{j>=terms} 2^-j log(1+1/(d+j))
    for j in range(terms):
        hi=min(cutoff,Q(d,d+j))
        lo=Q(d,d+j+1)
        if hi>lo:
            total+=upper_log(hi/lo)/2**j
    return total

def certified(w,d,squared=False):
    h=[1]*w if squared else [first_negative(d,i) for i in range(w)]
    old=sum(mass(d,Q(a,a+1) if a else Q(1)) for a in h)
    new=w*Q(2,2**d)*mass(d,Q(1))
    print(w,d,"old",float(old),"new",float(new),"lower",float(1-old-new))
    return 1-old-new

assert certified(19,19)>Q("0.89546936")
assert certified(19,20)>Q("0.99508974")
assert certified(19,24)>Q("0.9992207")
assert certified(19,38,True)>1-Q("9.1e-12")

from functools import cache
from itertools import combinations
from math import factorial,prod

upper_log=cache(upper_log)

def exact_old(d,i,squared=False):
    lower=upper=Q(0)
    coeff=[1]
    for j in list(range(d//2 if squared else d))*(2 if squared else 1):
        updated=[0]*(len(coeff)+1)
        for a,c in enumerate(coeff):
            updated[a]+=(i-j)*c
            updated[a+1]+=c
        coeff=updated
    coeff=[2*c for c in coeff]
    coeff[1]-=1
    last=0
    cuts=[]
    limit=d+125
    for j in range(2,limit+1):
        if j-1<=d and coeff[j-1]:
            last=j-1
        cuts.append((Q(last,j),coeff[last]))
    bottom=Q(d,limit)
    knots=sorted({bottom,Q(1),Q(1,2),*(s for s,c in cuts if bottom<s<1)})
    for lo,hi in zip(knots,knots[1:]):
        beta=(lo+hi)/2
        if any(s<beta and c<0 for s,c in cuts):
            continue
        count=sum(s>beta for s,c in cuts)
        ratio=hi/lo
        # For the width-19 computations all adjacent knots have ratio <9/7.
        term=upper_log(ratio)/2**count
        upper+=term
        if lo>=Q(1,2):
            # Upper rounding and the geometric-series error together <2e-25.
            lower+=(upper_log(ratio)-Q(2,10**25))/2**count
    upper+=Q(2,2**(limit-d))
    return lower,upper

def sharp(w,d,squared=False):
    rows=[exact_old(d,i,squared) for i in range(w)]
    old=sum(a for _,a in rows)
    new=w*Q(2,2**d)*mass(d,Q(1))
    print("sharp",w,d,"success >",float(1-old-new),"last-row upper",float(1-rows[-1][0]))
    return 1-old-new,1-rows[-1][0]

a,b=sharp(19,19)
assert a>Q("0.94553898") and b<Q("0.94554622")
assert sharp(19,20)[0]>Q("0.99999656")
assert sharp(19,24)[0]>Q("0.999999821")
assert sharp(19,38,True)[0]>1-Q("7.01e-12")

# Degree rigidity for the small widths not covered by the uniform difference bound.
for k in range(5,10):
    for r in range(2,k+1):
        def positive_weight(nodes):
            return sum(max(0,Q(1,prod(i-j for j in nodes if j!=i))) for i in nodes)
        assert any(k*positive_weight(s)<1 for s in combinations(range(k+1),r+1))
