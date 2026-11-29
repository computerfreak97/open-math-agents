"""Finite check of the large-period prime projection on Salofe's linked orbit."""
from collections import defaultdict
from math import gcd, isqrt, lcm
from pathlib import Path
from runpy import run_path

seed = run_path(str(Path(__file__).resolve().parents[1]/'positive-shift-obstructions'/'verify.py'))
C = seed['N']
X = 40993688820355
Z = 4*15579892918807067794-31159785837609641327
assert X*X == 24*C-23
Y = 20000
Z_LIMIT = 85
spf=list(range(Y+3))
for p in range(2,isqrt(Y+2)+1):
    if spf[p]==p:
        for i in range(p*p,Y+3,p):
            if spf[i]==i:spf[i]=p
primes=[p for p in range(2,Y+2) if spf[p]==p]
A=12
for p in primes:
    if p>Z_LIMIT:break
    pn=p
    while pn*p<=Y+1:pn*=p
    A=lcm(A,pn)
def mul(u,v,q):
    a,b=u;c,d=v
    return (a*c+3*b*d)%q,(a*d+b*c)%q
def power(v,n,q):
    result=(1,0)
    while n:
        if n&1:result=mul(result,v,q)
        v=mul(v,v,q)
        n//=2
    return result
def distinct_factors(n):
    seen=set()
    while n>1:
        p=spf[n];seen.add(p);n//=p
    return sorted(seen)
forbidden=defaultdict(set)
ordinary={}
uncontrolled=0
double_large=0
for q in primes:
    if q>Y or q<=3 or any((C-i)%q==0 for i in range(19)):continue
    character=pow(3,(q-1)//2,q)
    rank=q-1 if character==1 else q+1
    for ell in distinct_factors(rank):
        while rank%ell==0 and power((2,1),rank//ell,q)==(1,0):
            rank//=ell
    assert power((2,1),rank,q)==(1,0)
    alpha=power((2,1),A%rank,q)
    ordinary[q]=(alpha,pow(24,-1,q))
    if A%rank==0:
        assert alpha==(1,0)
        continue
    large=[p for p in distinct_factors(rank) if p>Z_LIMIT]
    assert large
    r=max(large); step_order=rank//gcd(rank,A)
    assert step_order % r == 0 and ((q+1) % r == 0 or (q-1) % r == 0)
    uncontrolled+=1
    double_large+=len(large)>=2
    v=(X%q,Z%q);fail=[]
    for m in range(step_order):
        n=(v[0]*v[0]+23)*ordinary[q][1]%q
        if n<19:fail.append(m)
        v=mul(v,alpha,q)
    assert len(fail)<=4*19 and v==(X%q,Z%q)
    forbidden[r].update(m%r for m in fail)
survivors=[m for m in range(1,10001) if all(m%r not in bad for r,bad in forbidden.items())]
assert survivors
for m in survivors[::max(1,len(survivors)//50)]:
    for q,(step,inv24) in ordinary.items():
        x,_=mul((X,Z),power(step,m,q),q)
        assert (x*x+23)*inv24%q>=19
print('Seed, range, small core, core bits:',C,Y,Z_LIMIT,A.bit_length())
print('Nonconstant prime tests, including two large period primes:',uncontrolled,double_large)
print('Large prime moduli, surviving indices among 10000:',len(forbidden),len(survivors))
print('Largest forbidden fraction:',max((len(b)/p,len(b),p)for p,b in forbidden.items()))
