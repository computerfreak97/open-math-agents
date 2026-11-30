"""Minimum two-fiber degree and an explicit fixed-prime progression, via the old certificate."""
from collections import Counter
from hashlib import sha256
from math import gcd, prod
from pathlib import Path
from runpy import run_path

source = run_path(str(Path(__file__).resolve().parents[1] / 'positive-shift-obstructions' / 'verify.py'))
c = source['N']
C = c + 1
rows = source['REFERENCE_FACTORS']
assert all(prod(p**a for p,a in row) == c-i for i,row in enumerate(rows))
old = Counter()
for row in rows:
    old.update(dict(row))
small = (2,3,5,7,11,13,17,19,23,29)


def witness(n,den,ell,omit=17):
    for p in sorted(old):
        if p == omit or den % p == 0 or (p-1) % ell:
            continue
        u = n * pow(den,-1,p) % p
        if u and pow(u,(p-1)//ell,p) != 1:
            return p
    raise AssertionError((n,den,ell))


for d, bound in ((1,31),(17,29)):
    witnesses = [(ell,witness(C,d,ell)) for ell in small if ell<bound]
    print('upward d',d,'excluded exponents/old primes:',witnesses)
# In X^D+6/A the negative sign excludes an even power directly. Use odd exponents.
print('downward d=6 excluded odd exponents/old primes:',
      [(ell,witness((c-18)//6,1,ell,omit=None)) for ell in small if ell%2])
assert len(old)==85 and all(p!=31 and (p-1)%31 for p in old)
assert sorted(p for p in old if (p-1)%29 == 0) == [230203,341614073503]
assert all(pow(C*pow(17,-1,p)%p,(p-1)//29,p)==1 for p in old if (p-1)%29==0)

D=29*31
E=465
A=17**E
assert E%31 == 0 and (E-1)%29 == 0


def root29(target, k):
    p=29
    z=next(z for z in range(1,p) if (A*pow(z,D,p*p)-target)%(p*p)==0)
    for s in range(2,k):
        q=p**s
        error=(target-A*pow(z,D,p*q))//q
        derivative=A*(D//p)*pow(z,D-1,p)%p
        z+=p**(s-1)*(error*pow(derivative,-1,p)%p)
        assert (A*pow(z,D,p*q)-target)%(p*q)==0
    return z


def valuation(n,p):
    return source['valuation'](n,p)


zbase,period=0,1
for p,demand in sorted(old.items()):
    if p==17:
        k=E+E+demand
        q=p**k
        z=-1
        # The input needs only E+demand digits at this prime.
        m=p**(E+demand)
    else:
        k,q=1,p
        while q<=2*C:
            q*=p; k+=1
        target=C-58 if p==29 else C
        m=q
        if p==29:
            z=root29(target,k)
        else:
            phi=q//p*(p-1)
            u=target*pow(A,-1,q)%q
            subgroup=phi//gcd(D,phi)
            assert gcd(D,subgroup)==1 and pow(u,subgroup,q)==1
            z=pow(u,pow(D,-1,subgroup),q)
        assert A*pow(z,D,q)%q == target%q
    n=A*pow(z,D,q)%q
    for i,row in enumerate(rows):
        assert valuation((n-i-1)%q,p)==dict(row).get(p,0)
    cuts=lambda x: {s for s in range(1,k+1) if 2*(x%(p**s))>=p**s}
    if p!=17:
        assert cuts(c) <= cuts(n)
    assert len(cuts(n)) >= demand+(E if p==17 else 0)
    zbase+=period*((z-zbase)*pow(period,-1,m)%m)
    period*=m
assert 0<=zbase<period and gcd(zbase,period)==1
fingerprint=lambda x: sha256(str(x).encode()).hexdigest()
print('least upward degree, coefficient exponent:', D,E)
print('least downward degree:',31)
print('CRT input period bits:',period.bit_length(),'base bits:',zbase.bit_length())
print('base SHA-256:', fingerprint(zbase))
print('period SHA-256:', fingerprint(period))
