"""Exact quartic factor checks, signed residue tests, and outward-rounded carry margins."""
from fractions import Fraction as F
from decimal import Decimal as D, getcontext
from math import comb, factorial, gcd, isqrt
import sympy as s

getcontext().prec = 65
x = s.symbols("x")
f = (x**2 - 77)**2 + 1136
factors = []
signed_sites = []
for j in range(19):
    row = f - 384*j
    fs = s.factor_list(row)[1]
    assert all(mult == 1 for _, mult in fs)
    factors.extend(g for g, _ in fs)
    # Every divided derivative is nonzero on every moving root, away from a fixed set of primes.
    for g, _ in fs:
        assert all(s.rem(s.diff(f,x,h)/factorial(h),g,x) != 0 for h in range(1,5))
    target = 24*j-71
    if target < 0 or isqrt(target)**2 != target:
        continue
    root = isqrt(target)
    flags = []
    for aa in (-root,root):
        inner = 77+4*aa
        if inner >= 0 and isqrt(inner)**2 == inner:
            continue
        residues = {((11-aa)*u)**2 % 24 for u in range(24) if gcd(u,24)==1}
        flags.append(all(2*r > 24 or (2*r==24 and aa>0) or (r==0 and aa<0) for r in residues))
    if all(flags):
        signed_sites.append(j)
assert len(set(factors)) == len(factors) == 33
assert signed_sites == [3,4,5,15,18]
assert s.expand((x*x-121)*(x*x-33)-(f-384*8)) == 0
assert s.expand((x*x-25)*(x*x-129)-(f-384*10)) == 0
assert (6*33-154,6*129-154)==(44,620)
print("Distinct factors: 33; uniform signed rows:", signed_sites)

def dec(q):
    return D(q.numerator)/D(q.denominator)

def low_bound(B):
    # Sum through d=219 and bound the remaining positive tail by its geometric sum.
    total = D(2)**-219
    for d in range(1,220):
        lo, hi = F(4,d+2), min(B,F(4,d+1))
        if lo < hi:
            total += dec(hi/lo).ln()/D(2)**d
    return 33*total+D('1e-60')

def tail(n,r):
    return F(sum(comb(n,j) for j in range(r,n+1)),2**n)

def coupled_probability(H,r):
    # All H-3 high tests at each mark are mutually independent, even conditional
    # on the lower digit vectors. The worst coupling of the two Bin(3,1/2) counts
    # reverses their order.
    return sum(F(comb(3,j),8)*tail(H-3,max(0,r-j))*tail(H-3,max(0,r-3+j)) for j in range(4))

def price(a,b,B,r,same=False):
    H = (F(4,1)/b).__ceil__()-2
    cap = (2/a).__floor__()
    independent = tail(H-1,r)**2
    coup = coupled_probability(H,r)
    prob = max(independent,coup)
    denom = cap*(cap-1) if same else cap**2
    frac = dec(b/a).ln()**2*dec(prob)/denom-low_bound(B)-D('1e-60')
    print(str(a),str(b),str(B),r,H,cap,str(prob),str((100*frac).quantize(D('.0000001'))), 'same' if same else 'distinct')
    return frac
for a,b,B,r,target in [
    ('0.401','.499','.30',3,'.00070'),('.451','.499','.25',3,'.00023'),
    ('.401','.499','.25',4,'.00040'),('.401','.499','.21',5,'.0000317'),
    ('.401','.499','.15',6,'.00000065'),('.38','.44','.18',6,'.00000259'),
    ('.38','.44','.15',7,'.000000005'),
]:
    v=price(F(a), F(b), F(B), r)
    assert v>D(target)
for a,b,B,r in [('.49','.499','.20',3),('.451','.499','.25',4)]:
    price(F(a),F(b),F(B),r,True)
